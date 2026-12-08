variable "name" {
  type        = string
  description = "Name prefix for all resources"
}

variable "vpc_id" {
  type        = string
  description = "VPC ID"
}

variable "private_subnet_ids" {
  type        = list(string)
  description = "Private subnet IDs for ECS"
}

variable "security_group_ids" {
  type        = list(string)
  description = "Security group IDs for ECS"
}

variable "target_group_arn" {
  type        = string
  description = "ALB target group ARN"
}

variable "container_image" {
  type        = string
  description = "Container image (e.g. nginx:latest)"
  default     = "nginx:latest"
}

variable "container_port" {
  type        = number
  description = "Container port"
  default     = 80
}

variable "cpu" {
  type        = number
  description = "CPU units (256, 512, 1024, etc.)"
  default     = 256
}

variable "memory" {
  type        = number
  description = "Memory in MB"
  default     = 512
}

variable "desired_count" {
  type        = number
  description = "Number of ECS tasks"
  default     = 1
}

variable "environment_variables" {
  type        = map(string)
  description = "Environment variables for the container"
  default     = {}
}

variable "tags" {
  type        = map(string)
  description = "Additional tags"
  default     = {}
}
