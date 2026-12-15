# 1. Dead Letter Queue (DLQ)
resource "aws_sqs_queue" "dlq" {
  name                      = "${var.name}-dlq"
  message_retention_seconds = 1209600 # 14 days
  sqs_managed_sse_enabled   = var.kms_master_key_id == "" ? true : null
  kms_master_key_id         = var.kms_master_key_id == "" ? null : var.kms_master_key_id
  tags = merge(var.tags, {
    Name = "${var.name}-dlq"
    Role = "dead-letter-queue"
  })
}

# 2. Main SQS Queue with Redrive Policy
resource "aws_sqs_queue" "this" {
  name                       = var.name
  visibility_timeout_seconds = var.visibility_timeout_seconds
  message_retention_seconds  = var.message_retention_seconds
  sqs_managed_sse_enabled    = var.kms_master_key_id == "" ? true : null
  kms_master_key_id          = var.kms_master_key_id == "" ? null : var.kms_master_key_id
  redrive_policy = jsonencode({
    deadLetterTargetArn = aws_sqs_queue.dlq.arn
    maxReceiveCount     = var.max_receive_count
  })

  tags = merge(var.tags, {
    Name = var.name
  })
}

# 3. Allow DLQ to accept redriven messages only from the main queue
resource "aws_sqs_queue_redrive_allow_policy" "dlq" {
  queue_url = aws_sqs_queue.dlq.id
  redrive_allow_policy = jsonencode({
    redrivePermission = "byQueue"
    sourceQueueArns   = [aws_sqs_queue.this.arn]
  })
}
