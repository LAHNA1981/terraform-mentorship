variable "domain" {
  description = "Domain to verify with SES (e.g., tamda.cloud)"
  type        = string
}

variable "route53_zone_id" {
  description = "Route53 hosted zone ID for the domain"
  type        = string
}

variable "from_email" {
  description = "Default From email address (e.g., noreply@tamda.cloud)"
  type        = string
}

variable "tags" {
  description = "Tags to apply"
  type        = map(string)
  default     = {}
}
