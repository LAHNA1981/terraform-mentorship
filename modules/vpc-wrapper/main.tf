# ---- Availability zones ----
data "aws_availability_zones" "available" {
  state = "available"
}

# ---- Call the industry module ----
module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 6.0"
  name = var.name
  cidr = var.cidr

  azs = slice(data.aws_availability_zones.available.names, 0, var.az_count)

  # Subnets — use the same CIDR math as your original module
  public_subnets  = [for i in range(var.az_count) : cidrsubnet(var.cidr, 8, i)]
  private_subnets = [for i in range(var.az_count) : cidrsubnet(var.cidr, 8, i + 100)]

  # NAT gateway
  enable_nat_gateway = var.enable_nat_gateway
  single_nat_gateway = true # one NAT for all AZs (cheaper)

  # DNS
  enable_dns_hostnames = true
  enable_dns_support   = true
  map_public_ip_on_launch = true  # ← ADD THIS LINE
  enable_flow_log = false # CRITICAL: Ensure flow logs are disabled to avoid the removed log_group_name argument

  # Tags — merge user tags with module defaults
  tags = merge(var.tags, {
    ManagedBy = "terraform"
  })
}

# test terratest CI
