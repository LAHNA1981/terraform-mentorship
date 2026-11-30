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
  vpc_cidr            = var.vpc_cidr      # ← different from dev (10.0.0.0/16)
  az_count            = var.az_count                 # ← 3 AZs (HA)
  enable_nat_gateway  = true                # ← NAT enabled (prod needs egress)
}