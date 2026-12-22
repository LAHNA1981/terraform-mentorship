output "alb_dns_name" { value = module.alb.alb_dns_name }
output "orders_table" { value = module.dynamodb.orders_table_name }
output "sns_topic_arn" { value = module.sns_orders.topic_arn }
output "sqs_notifications_url" { value = module.sqs_notifications.queue_url }
output "lambda_notifications" { value = module.lambda_notifications.function_name }
output "ses_from_email" { value = module.ses.from_email }
