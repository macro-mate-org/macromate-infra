output "artifact_bucket_name" {
  value = aws_s3_bucket.artifact_bucket.bucket
}

output "lambda_execution_role_arn" {
  value = aws_iam_role.lambda_execution_role.arn
}

output "api_gateway_endpoint" {
  value = aws_apigatewayv2_api.macromate_api.api_endpoint
}

output "cloudwatch_log_group_name" {
  value = aws_cloudwatch_log_group.shared_logs.name
}
