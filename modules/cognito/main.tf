resource "aws_cognito_user_pool" "this" {
  name                     = "${var.name}-user-pool"
  username_attributes      = ["email"]
  auto_verified_attributes = ["email"]

  # Custom attribute for multi-tenancy
  schema {
    name                     = "tenant_id"
    attribute_data_type      = "String"
    required                 = false
    mutable                  = true # immutable after creation
    developer_only_attribute = false

    string_attribute_constraints {
      min_length = 1
      max_length = 64
    }
  }

  password_policy {
    minimum_length    = 8
    require_uppercase = true
    require_lowercase = true
    require_numbers   = true
    require_symbols   = true
  }

  tags = var.tags

  lifecycle {
    ignore_changes = [schema]   # ← ADD THIS
  }
}

resource "aws_cognito_user_pool_client" "this" {
  name         = "${var.name}-app-client"
  user_pool_id = aws_cognito_user_pool.this.id

  generate_secret = false # Required for public frontend clients
  explicit_auth_flows = [
    "ALLOW_USER_PASSWORD_AUTH",
    "ALLOW_REFRESH_TOKEN_AUTH",
    "ALLOW_USER_SRP_AUTH",
  ]

  # Prevent user enumeration attacks
  prevent_user_existence_errors = "ENABLED"
  # Include tenant_id in the ID token
  read_attributes = [
    "email",
    "email_verified",
    "custom:tenant_id",
  ]

  callback_urls                        = ["http://localhost:5173/callback", "https://inventory.tamda.cloud/callback"]
  logout_urls                          = ["http://localhost:5173/", "https://inventory.tamda.cloud/"]
  allowed_oauth_flows                  = ["code"]
  allowed_oauth_scopes                 = ["email", "openid", "profile"]
  allowed_oauth_flows_user_pool_client = true
  supported_identity_providers         = ["COGNITO"]
}

resource "aws_cognito_user_pool_domain" "this" {
  domain       = "${var.name}-auth"
  user_pool_id = aws_cognito_user_pool.this.id
}
