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
  source = "git::https://github.com/LAHNA1981/terraform-mentorship.git//modules/vpc-wrapper?ref=v1.0.2-wrapper"

  name               = "${var.project}-${var.environment}"
  cidr               = var.vpc_cidr
  az_count           = var.az_count
  enable_nat_gateway = false

  tags = {
    Environment = var.environment
    Project     = var.project
  }
}

# test wrapper v1.0.1

# test infracost
