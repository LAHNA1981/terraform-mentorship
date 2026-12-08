output "db_instance_id" {
  value       = aws_db_instance.this.id
  description = "RDS instance ID"
}

output "db_endpoint" {
  value       = aws_db_instance.this.endpoint
  description = "RDS endpoint"
  sensitive   = true
}

output "db_security_group_id" {
  value       = aws_security_group.rds.id
  description = "RDS security group ID"
}
