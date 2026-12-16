# 1. SNS Topic
resource "aws_sns_topic" "this" {
  name              = var.name
  kms_master_key_id = var.kms_master_key_id == "" ? null : var.kms_master_key_id

  tags = merge(var.tags, {
    Name = var.name
  })
}

# 2. Subscriptions (optional — SQS queues subscribe to this topic)
resource "aws_sns_topic_subscription" "this" {
  count = var.sqs_queue_arn == "" ? 0 : 1
  topic_arn = aws_sns_topic.this.arn
  protocol  = each.value
  endpoint  = each.key

  # For SQS subscriptions, raw message delivery is often desired
  raw_message_delivery = each.value == "sqs" ? true : false
}
