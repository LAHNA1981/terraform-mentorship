provider "aws" {
  region = "eu-west-3"

  default_tags {
    tags = {
      Environment = "prod"
      Project     = "terraform-mentorship"
      ManagedBy   = "terraform"
    }
  }
}

module "vpc" {
  source = "../../modules/vpc"

  name_prefix         = "terraform-mentorship-prod"
  vpc_cidr            = "10.1.0.0/16"      # ← different from dev (10.0.0.0/16)
  az_count            = 3                   # ← 3 AZs (HA)
  enable_nat_gateway  = true                # ← NAT enabled (prod needs egress)
}