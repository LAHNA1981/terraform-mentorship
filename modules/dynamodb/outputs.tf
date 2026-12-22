output "table_names" {
  description = "Map of table names"
  value       = { for k, v in aws_dynamodb_table.this : k => v.name }
}

output "table_arns" {
  description = "Map of table ARNs"
  value       = { for k, v in aws_dynamodb_table.this : k => v.arn }
}

output "orders_table_name" {
  description = "Orders table name"
  value       = aws_dynamodb_table.this["orders"].name
}

output "products_table_name" {
  description = "Products table name"
  value       = aws_dynamodb_table.this["products"].name
}

output "cart_table_name" {
  description = "Cart table name"
  value       = aws_dynamodb_table.this["cart"].name
}

output "users_table_name" {
  description = "Users table name"
  value       = aws_dynamodb_table.this["users"].name
}
