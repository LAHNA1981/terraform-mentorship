resource "aws_sns_topic" "this" {
  name              = var.name
  kms_master_key_id = var.kms_master_key_id == "" ? null : var.kms_master_key_id

  tags = merge(var.tags, {
    Name = var.name
  })
}

resource "aws_sns_topic_subscription" "this" {
  count = var.create_subscription ? 1 : 0

  topic_arn            = aws_sns_topic.this.arn
  protocol             = "sqs"
  endpoint             = var.sqs_queue_arn
  raw_message_delivery = true
}
