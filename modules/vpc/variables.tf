
variable "name_prefix" {
  type        = string
  description = "Prefix for all resource names (e.g. terraform-mentorship-dev)"
}

variable "cidr_block" {
  type        = string
  description = "CIDR for the VPC"
}

variable "az_count" {
  type        = number
  description = "Number of AZs"
  default     = 2
}

variable "enable_nat_gateway" {
  type        = bool
  description = "Create a NAT gateway for private subnet egress"
  default     = true
}

variable "tags" {
  type        = map(string)
  description = "Additional tags"
  default     = {}
}
