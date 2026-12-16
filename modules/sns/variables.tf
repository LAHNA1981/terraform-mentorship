variable "name" {
  description = "Name of the SNS topic"
  type        = string
}

variable "create_subscription" {
  description = "Whether to create the SQS subscription"
  type        = bool
  default     = true
}

variable "sqs_queue_arn" {
  description = "ARN of the SQS queue (required if create_subscription is true)"
  type        = string
  default     = ""
}

variable "kms_master_key_id" {
  description = "Optional KMS key ID for SSE-KMS encryption. If empty, uses AWS-managed key."
  type        = string
  default     = ""
}

variable "tags" {
  description = "Tags to apply to the SNS topic"
  type        = map(string)
  default     = {}
}
