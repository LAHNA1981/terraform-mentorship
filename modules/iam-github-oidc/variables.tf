variable "github_org" {
  type        = string
  description = "GitHub username or org (e.g. LAHNA1981)"
}

variable "github_repo" {
  type        = string
  description = "GitHub repository name (e.g. terraform-mentorship)"
}

variable "role_name" {
  type        = string
  description = "Name of the IAM role GitHub Actions will assume"
  default     = "github-actions-terraform"
}

variable "allowed_branches" {
  type        = list(string)
  description = "Branches allowed to assume the role"
  default     = ["main"]
}

variable "tags" {
  type    = map(string)
  default = {}
}
