output "user_pool_id" {
  value = aws_cognito_user_pool.macromate_users.id
}

output "app_client_id" {
  value = aws_cognito_user_pool_client.macromate_web.id
}

output "jwks_url" {
  value = "https://cognito-idp.${var.region}.amazonaws.com/${aws_cognito_user_pool.macromate_users.id}/.well-known/jwks.json"
}

output "login_url" {
  value = "https://${aws_cognito_user_pool.macromate_users.name}.auth.${var.region}.amazoncognito.com/login"
}
