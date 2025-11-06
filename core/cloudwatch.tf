resource "aws_cloudwatch_log_group" "shared_logs" {
  name              = "/macromate/${var.env}/shared"
  retention_in_days = 30
}
