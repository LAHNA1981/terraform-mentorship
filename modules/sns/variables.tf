variable "name" {
  description = "Name of the SNS topic"
  type        = string
}

variable "kms_master_key_id" {
  description = "Optional KMS key ID for SSE-KMS encryption. If empty, uses AWS-managed key."
  type        = string
  default     = ""
}

variable "subscriptions" {
  description = "Map of subscription ARNs to protocols (e.g., { 'arn:aws:sqs:...' = 'sqs' })"
  type        = map(string)
  default     = {}
}

variable "tags" {
  description = "Tags to apply to the SNS topic"
  type        = map(string)
  default     = {}
}
