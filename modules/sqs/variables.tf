variable "name" {
  description = "Base name for the SQS queue and its Dead Letter Queue"
  type        = string
}

variable "visibility_timeout_seconds" {
  description = "Visibility timeout for the main queue in seconds (should be >= 6x Lambda timeout)"
  type        = number
  default     = 180
}

variable "message_retention_seconds" {
  description = "Number of seconds Amazon SQS retains a message"
  type        = number
  default     = 1209600 # 14 days
}

variable "max_receive_count" {
  description = "Number of failed processing attempts before sending message to DLQ"
  type        = number
  default     = 3
}

variable "kms_master_key_id" {
  description = "Optional KMS key ID for SSE-KMS encryption. If empty, uses SSE-SQS."
  type        = string
  default     = ""
}

variable "tags" {
  description = "Tags to apply to the SQS queues"
  type        = map(string)
  default     = {}
}
