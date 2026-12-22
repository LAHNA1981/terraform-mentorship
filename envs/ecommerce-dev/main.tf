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

# ---- Data lookup for existing Route53 zone ----
data "aws_route53_zone" "this" {
  name = var.domain
}

# ---- VPC (reuse your published module) ----
module "vpc" {
  source  = "LAHNA1981/vpc-wrapper/aws"
  version = "1.0.0"

  name               = "${var.project}-${var.environment}"
  cidr               = "10.20.0.0/16"
  az_count           = 2
  enable_nat_gateway = true
}

# ---- DynamoDB (Orders table) ----
module "dynamodb" {
  source = "git::https://github.com/LAHNA1981/terraform-mentorship.git//modules/dynamodb?ref=v1.0.0-dynamodb"

  name = "${var.project}-${var.environment}"
}

# ---- SES (Email) ----
module "ses" {
  source = "git::https://github.com/LAHNA1981/terraform-mentorship.git//modules/ses?ref=v1.0.0-ses"

  domain          = var.domain
  route53_zone_id = data.aws_route53_zone.this.zone_id
  from_email      = "noreply@${var.domain}"
}

# ---- SQS Notification Queue ----
module "sqs_notifications" {
  source = "git::https://github.com/LAHNA1981/terraform-mentorship.git//modules/sqs?ref=v1.0.0-sqs"

  name              = "${var.project}-${var.environment}-notifications"
  max_receive_count = 3
}

# ---- SNS Orders Topic ----
module "sns_orders" {
  source = "git::https://github.com/LAHNA1981/terraform-mentorship.git//modules/sns?ref=v1.0.2-sns"

  name                = "${var.project}-${var.environment}-orders-topic"
  create_subscription = true
  sqs_queue_arn       = module.sqs_notifications.queue_arn
}

# ---- Lambda Email Consumer ----
module "lambda_notifications" {
  source = "git::https://github.com/LAHNA1981/terraform-mentorship.git//modules/lambda?ref=v1.0.0-lambda"

  name          = "${var.project}-${var.environment}-notifications-processor"
  sqs_queue_arn = module.sqs_notifications.queue_arn
  sqs_queue_url = module.sqs_notifications.queue_url
  runtime       = "python3.12"
  handler       = "index.handler"
}

# ---- ALB (for Order Service) ----
module "alb" {
  source = "git::https://github.com/LAHNA1981/terraform-mentorship.git//modules/alb?ref=v1.0.2-alb"

  name               = "${var.project}-${var.environment}"
  vpc_id             = module.vpc.vpc_id
  public_subnet_ids  = module.vpc.public_subnet_ids
  security_group_ids = [aws_security_group.alb.id]
  target_port        = 8080
  health_check_path  = "/health"
}

# ---- ECS (Order Service) ----
module "ecs_orders" {
  source = "git::https://github.com/LAHNA1981/terraform-mentorship.git//modules/ecs?ref=v1.0.1-ecs"

  name                  = "${var.project}-${var.environment}-orders"
  vpc_id                = module.vpc.vpc_id
  private_subnet_ids    = module.vpc.private_subnet_ids
  security_group_ids    = [aws_security_group.ecs.id]
  target_group_arn      = module.alb.target_group_arn
  container_image       = "nginx:latest"   # placeholder until real order service image
  container_port        = 8080
  cpu                   = 256
  memory                = 512
  desired_count         = 1

  environment_variables = {
    ORDERS_TABLE = module.dynamodb.orders_table_name
    SNS_TOPIC    = module.sns_orders.topic_arn
    SES_FROM     = module.ses.from_email
  }
}

# ---- Security Groups ----
resource "aws_security_group" "alb" {
  name        = "${var.project}-${var.environment}-alb-sg"
  description = "ALB SG"
  vpc_id      = module.vpc.vpc_id

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_security_group" "ecs" {
  name        = "${var.project}-${var.environment}-ecs-sg"
  description = "ECS SG"
  vpc_id      = module.vpc.vpc_id

  ingress {
    from_port       = 8080
    to_port         = 8080
    protocol        = "tcp"
    security_groups = [aws_security_group.alb.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
