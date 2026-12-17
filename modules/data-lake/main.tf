# ============================================================
# 1. KMS Key for encryption
# ============================================================
resource "aws_kms_key" "data_lake" {
  count = var.kms_key_arn == "" ? 1 : 0

  description             = "Data lake encryption key"
  deletion_window_in_days = 7
  enable_key_rotation     = true

  tags = merge(var.tags, {
    Name = "${var.name}-data-lake-key"
  })
}

resource "aws_kms_alias" "data_lake" {
  count = var.kms_key_arn == "" ? 1 : 0

  name          = "alias/${var.name}-data-lake"
  target_key_id = aws_kms_key.data_lake[0].key_id
}

locals {
  kms_key_arn = var.kms_key_arn != "" ? var.kms_key_arn : aws_kms_key.data_lake[0].arn
  zones       = ["raw", "processed", "curated"]
}

# ============================================================
# 2. S3 Buckets (one per zone)
# ============================================================
resource "aws_s3_bucket" "zones" {
  for_each = toset(local.zones)

  bucket = "${var.name}-${each.key}"

  tags = merge(var.tags, {
    Name         = "${var.name}-${each.key}"
    DataLakeZone = each.key
  })
}

# Versioning (audit trail)
resource "aws_s3_bucket_versioning" "zones" {
  for_each = aws_s3_bucket.zones

  bucket = each.value.id
  versioning_configuration {
    status = "Enabled"
  }
}

# Encryption with KMS
resource "aws_s3_bucket_server_side_encryption_configuration" "zones" {
  for_each = aws_s3_bucket.zones

  bucket = each.value.id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm     = "aws:kms"
      kms_master_key_id = local.kms_key_arn
    }
    bucket_key_enabled = true
  }
}

# Block all public access
resource "aws_s3_bucket_public_access_block" "zones" {
  for_each = aws_s3_bucket.zones

  bucket                  = each.value.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# ============================================================
# 3. Lifecycle Policies
# ============================================================
# Raw zone: transition to IA after 30 days, expire after retention
resource "aws_s3_bucket_lifecycle_configuration" "raw" {
  bucket = aws_s3_bucket.zones["raw"].id

  rule {
    id     = "raw-lifecycle"
    status = "Enabled"

    transition {
      days          = 30
      storage_class = "STANDARD_IA"
    }

    expiration {
      days = var.raw_retention_days
    }
  }
}

# Processed zone: transition to IA after 90 days, expire after retention
resource "aws_s3_bucket_lifecycle_configuration" "processed" {
  bucket = aws_s3_bucket.zones["processed"].id

  rule {
    id     = "processed-lifecycle"
    status = "Enabled"

    transition {
      days          = 90
      storage_class = "STANDARD_IA"
    }

    expiration {
      days = var.processed_retention_days
    }
  }
}

# Curated zone: no expiration (keep forever)
resource "aws_s3_bucket_lifecycle_configuration" "curated" {
  bucket = aws_s3_bucket.zones["curated"].id

  rule {
    id     = "curated-lifecycle"
    status = "Enabled"

    transition {
      days          = 180
      storage_class = "STANDARD_IA"
    }
  }
}

# ============================================================
# 4. Glue Data Catalog Database
# ============================================================
resource "aws_glue_catalog_database" "this" {
  name        = "${replace(var.name, "-", "_")}_db"
  description = "Data lake catalog for ${var.name}"

  tags = var.tags
}

# ============================================================
# 5. Glue Crawler (discovers schema from raw zone)
# ============================================================
resource "aws_iam_role" "glue" {
  name = "${var.name}-glue-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action = "sts:AssumeRole"
      Effect = "Allow"
      Principal = {
        Service = "glue.amazonaws.com"
      }
    }]
  })

  tags = var.tags
}

resource "aws_iam_role_policy_attachment" "glue_service" {
  role       = aws_iam_role.glue.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSGlueServiceRole"
}

resource "aws_iam_role_policy" "glue_s3" {
  name = "${var.name}-glue-s3-policy"
  role = aws_iam_role.glue.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:ListBucket",
          "s3:DeleteObject"
        ]
        Resource = [
          for zone in local.zones : aws_s3_bucket.zones[zone].arn
        ]
      },
      {
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:ListBucket",
          "s3:DeleteObject"
        ]
        Resource = [
          for zone in local.zones : "${aws_s3_bucket.zones[zone].arn}/*"
        ]
      },
      {
        Effect = "Allow"
        Action = [
          "kms:Decrypt",
          "kms:Encrypt",
          "kms:GenerateDataKey"
        ]
        Resource = [local.kms_key_arn]
      }
    ]
  })
}

resource "aws_glue_crawler" "raw" {
  name          = "${var.name}-raw-crawler"
  role          = aws_iam_role.glue.arn
  database_name = aws_glue_catalog_database.this.name

  s3_target {
    path = "s3://${aws_s3_bucket.zones["raw"].id}/"
  }

  schema_change_policy {
    delete_behavior = "LOG"
    update_behavior = "UPDATE_IN_DATABASE"
  }

  configuration = jsonencode({
    Version = 1.0
    Grouping = {
      TableGroupingPolicy = "CombineCompatibleSchemas"
    }
  })

  tags = var.tags
}

# ============================================================
# 6. Athena Workgroup
# ============================================================
resource "aws_athena_workgroup" "this" {
  name = "${var.name}-workgroup"

  configuration {
    enforce_workgroup_configuration    = true
    publish_cloudwatch_metrics_enabled = true

    result_configuration {
      output_location = "s3://${aws_s3_bucket.zones["curated"].id}/athena-results/"

      encryption_configuration {
        encryption_option = "SSE_KMS"
        kms_key_arn       = local.kms_key_arn
      }
    }
  }

  tags = var.tags
}
