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
  source = "../../modules/vpc"

  name_prefix         = "${var.project}-${var.environment}"
  vpc_cidr            = var.vpc_cidr
  az_count            = var.az_count
  enable_nat_gateway  = false    # ← dev: no NAT, save $35/month
}
# Test CI/CD workflow - 2026-11-30 18:44:56

# retry CI

# retry after OIDC fix

# retry after OIDC fix v2

# retry v3

# retry v5

# retry v6 with immutable sub fix
