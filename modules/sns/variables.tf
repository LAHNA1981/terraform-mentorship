variable "name" {
  description = "Name of the SNS topic"
  type        = string
}

variable "sqs_queue_arn" {
  description = "ARN of the SQS queue to subscribe to the topic. If empty, no subscription is created."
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
