variable "name" {
  description = "Base name prefix for all tables"
  type        = string
}

variable "kms_key_arn" {
  description = "KMS key ARN for encryption (optional — uses AWS-managed key if empty)"
  type        = string
  default     = ""
}

variable "enable_point_in_time_recovery" {
  description = "Enable PITR for all tables"
  type        = bool
  default     = true
}

variable "deletion_protection" {
  description = "Enable deletion protection (set false for dev/staging)"
  type        = bool
  default     = false
}

variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
  default     = {}
}
