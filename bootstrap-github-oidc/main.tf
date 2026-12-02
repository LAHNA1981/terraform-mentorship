terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
  # Intentionally NO backend here — this is a one-time local setup.
}

provider "aws" {
  region = "eu-west-3"
}

module "github_oidc" {
  source           = "../modules/iam-github-oidc"
  github_org       = "LAHNA1981"
  github_repo      = "terraform-mentorship"
  role_name        = "github-actions-terraform"
  allowed_branches = ["main"]
  tags = {
    Project   = "terraform-mentorship"
    ManagedBy = "terraform"
  }
}

output "role_arn" {
  value = module.github_oidc.role_arn
}
