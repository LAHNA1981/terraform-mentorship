variable "name" {
  type        = string
  description = "Name prefix for all resources"
}

variable "vpc_id" {
  type        = string
  description = "VPC ID"
}

variable "public_subnet_ids" {
  type        = list(string)
  description = "Public subnet IDs for ALB"
}

variable "security_group_ids" {
  type        = list(string)
  description = "Security group IDs for ALB"
}

variable "target_port" {
  type        = number
  description = "Port the ECS service listens on"
  default     = 80
}

variable "health_check_path" {
  type        = string
  description = "Health check path"
  default     = "/"
}

variable "tags" {
  type        = map(string)
  description = "Additional tags"
  default     = {}
}
