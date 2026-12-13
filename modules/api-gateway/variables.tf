variable "name" {
  description = "Prefix name for the API Gateway, VPC Link, and JWT Authorizer"
  type        = string
}

variable "security_group_ids" {
  description = "List of Security Group IDs attached to the VPC Link (allowing egress to the ALB)"
  type        = list(string)
}

variable "private_subnet_ids" {
  description = "List of private subnet IDs where the VPC Link ENIs will be created"
  type        = list(string)
}

variable "cognito_app_client_id" {
  description = "Cognito User Pool App Client ID used as the JWT audience"
  type        = string
}

variable "cognito_endpoint" {
  description = "Cognito User Pool endpoint (without https://) used as the JWT issuer"
  type        = string
}

variable "alb_listener_arn" {
  description = "ARN of the ALB listener that API Gateway routes traffic to via the VPC Link"
  type        = string
}

variable "tags" {
  type        = map(string)
  description = "Additional tags for all resources"
  default     = {}
}
