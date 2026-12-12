variable "name" {
  description = "Prefix name for the Cognito User Pool and App Client"
  type        = string
}

variable "tags" {
  description = "Map of tags to apply to the Cognito User Pool"
  type        = map(string)
  default     = {}
}
