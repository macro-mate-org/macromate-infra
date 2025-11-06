resource "aws_apigatewayv2_api" "macromate_api" {
  name          = "${var.project}-api"
  protocol_type = "HTTP"
}
