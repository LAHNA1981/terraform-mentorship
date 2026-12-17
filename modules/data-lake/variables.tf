variable "name" {
  description = "Base name for all data lake resources"
  type        = string
}

variable "kms_key_arn" {
  description = "KMS key ARN for encryption (optional — creates a new key if empty)"
  type        = string
  default     = ""
}

variable "raw_retention_days" {
  description = "Days before raw data expires (default 365)"
  type        = number
  default     = 365
}

variable "processed_retention_days" {
  description = "Days before processed data expires (default 730)"
  type        = number
  default     = 730
}

variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
  default     = {}
}
