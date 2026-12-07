variable "name" {
  type        = string
  description = "Name prefix for all resources (e.g. terraform-mentorship-dev)"
}

variable "cidr" {
  type        = string
  description = "CIDR block for the VPC"
}

variable "az_count" {
  type        = number
  description = "Number of availability zones to use"
  default     = 2
}

variable "enable_nat_gateway" {
  type        = bool
  description = "Create NAT gateway for private subnet egress"
  default     = false
}

variable "tags" {
  type        = map(string)
  description = "Additional tags for all resources"
  default     = {}
}
