output "raw_bucket" {
  description = "Raw zone S3 bucket name"
  value       = aws_s3_bucket.zones["raw"].id
}

output "processed_bucket" {
  description = "Processed zone S3 bucket name"
  value       = aws_s3_bucket.zones["processed"].id
}

output "curated_bucket" {
  description = "Curated zone S3 bucket name"
  value       = aws_s3_bucket.zones["curated"].id
}

output "glue_database_name" {
  description = "Glue Data Catalog database name"
  value       = aws_glue_catalog_database.this.name
}

output "glue_crawler_name" {
  description = "Glue crawler name"
  value       = aws_glue_crawler.raw.name
}

output "athena_workgroup" {
  description = "Athena workgroup name"
  value       = aws_athena_workgroup.this.name
}

output "kms_key_arn" {
  description = "KMS key ARN used for encryption"
  value       = local.kms_key_arn
}
