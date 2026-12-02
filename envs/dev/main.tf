provider "aws" {
  region = var.region

  default_tags {
    tags = {
      Environment = var.environment
      Project     = var.project
      ManagedBy   = "terraform"
    }
  }
}

module "vpc" {
  source             = "../../modules/vpc"
  name_prefix        = "${var.project}-${var.environment}"
  vpc_cidr           = var.vpc_cidr
  az_count           = var.az_count
  enable_nat_gateway = false # ← dev: no NAT, save /month
}

# test quality gates
