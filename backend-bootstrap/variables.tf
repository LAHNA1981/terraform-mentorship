variable "namespace" {
  type        = string
  description = "Short env/project prefix, max 10 chars"
  validation {
    condition     = length(var.namespace) <= 10
    error_message = "namespace must be <= 10 chars so random suffix fits."
  }
}


variable "region" {
  type = string

}
variable "lock_table_name" {
  type = string
}
