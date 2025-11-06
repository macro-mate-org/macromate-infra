provider "aws" {
  region = var.region
}

resource "aws_cognito_user_pool" "macromate_users" {
  name                    = "macromate-users"
  username_attributes      = ["email"]
  auto_verified_attributes = ["email"]
  mfa_configuration        = "OFF"
}

resource "aws_cognito_user_pool_client" "macromate_web" {
  name         = "macromate-web"
  user_pool_id = aws_cognito_user_pool.macromate_users.id

  generate_secret                     = false
  explicit_auth_flows                 = ["ALLOW_USER_PASSWORD_AUTH", "ALLOW_REFRESH_TOKEN_AUTH"]
  allowed_oauth_flows_user_pool_client = false   # disable hosted UI OAuth
}

resource "aws_cognito_user_pool_domain" "macromate_domain" {
  domain       = "macromate-users"
  user_pool_id = aws_cognito_user_pool.macromate_users.id
}