locals {
  tables = {
    products = { hash_key = "tenant_id", range_key = "product_id", ttl = false }
    cart     = { hash_key = "tenant_id", range_key = "cart_id", ttl = true }
    users    = { hash_key = "tenant_id", range_key = "user_id", ttl = false }
    orders   = { hash_key = "tenant_id", range_key = "order_id", ttl = false }
  }
}

resource "aws_dynamodb_table" "this" {
  for_each = local.tables

  name         = "${var.name}-${each.key}"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = each.value.hash_key
  range_key    = each.value.range_key


  attribute {
    name = each.value.hash_key
    type = "S"
  }

  attribute {
    name = each.value.range_key
    type = "S"
  }

  # Enable server-side encryption with KMS or AWS-managed key
  server_side_encryption {
    enabled     = true
    kms_key_arn = var.kms_key_arn == "" ? null : var.kms_key_arn
  }

  point_in_time_recovery {
    enabled = var.enable_point_in_time_recovery
  }

  # Only cart items get TTL (auto-delete after 30 days)
  dynamic "ttl" {
    for_each = each.value.ttl ? [1] : []
    content {
      attribute_name = "ttl"
      enabled        = true
    }
  }

  deletion_protection_enabled = var.deletion_protection

  tags = merge(var.tags, {
    Name = "${var.name}-${each.key}"
  })
}
