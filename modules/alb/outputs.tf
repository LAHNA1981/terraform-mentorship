output "alb_arn" {
  value       = aws_lb.this.arn
  description = "ALB ARN"
}
output "alb_zone_id" {
  value       = aws_lb.this.zone_id
  description = "ALB zone ID for Route53 alias"
}

output "alb_dns_name" {
  value       = aws_lb.this.dns_name
  description = "ALB DNS name"
}

output "target_group_arn" {
  value       = aws_lb_target_group.this.arn
  description = "Target group ARN"
}

output "alb_listener_arn" {
  value       = aws_lb_listener.http.arn
  description = "ALB HTTP listener ARN"
}
