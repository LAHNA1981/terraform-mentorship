output "cluster_id" {
  value       = aws_ecs_cluster.this.id
  description = "ECS cluster ID"
}

output "service_name" {
  value       = aws_ecs_service.this.name
  description = "ECS service name"
}
output "task_role_name" {
  value       = aws_iam_role.task_execution.name
  description = "Name of the ECS task execution role"
}
