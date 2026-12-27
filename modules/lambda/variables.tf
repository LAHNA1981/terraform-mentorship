variable "name" {
  description = "Name of the Lambda function"
  type        = string
}

variable "sqs_queue_arn" {
  description = "ARN of the SQS queue to trigger the Lambda"
  type        = string
}

variable "sqs_queue_url" {
  description = "URL of the SQS queue to trigger the Lambda"
  type        = string
}

variable "runtime" {
  description = "Lambda runtime (e.g., python3.12)"
  type        = string
  default     = "python3.12"
}

variable "handler" {
  description = "Lambda handler (e.g., index.handler)"
  type        = string
  default     = "index.handler"
}

variable "timeout" {
  description = "Lambda timeout in seconds"
  type        = number
  default     = 30
}

variable "memory_size" {
  description = "Lambda memory size in MB"
  type        = number
  default     = 128
}

variable "batch_size" {
  description = "Number of SQS messages per Lambda invocation"
  type        = number
  default     = 10
}

variable "tags" {
  description = "Tags to apply to the Lambda resources"
  type        = map(string)
  default     = {}
}

variable "environment_variables" {
  description = "Environment variables for the Lambda function"
  type        = map(string)
  default     = {}
}
