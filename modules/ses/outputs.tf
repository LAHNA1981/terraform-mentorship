output "domain_identity_arn" {
  description = "SES domain identity ARN"
  value       = aws_ses_domain_identity.this.arn
}

output "from_email" {
  description = "From email address"
  value       = var.from_email
}

output "dkim_tokens" {
  description = "DKIM tokens"
  value       = aws_ses_domain_dkim.this.dkim_tokens
}
