output "api_base_url" {
  description = "Base URL for the AuroraStream API"
  value       = "${aws_apigatewayv2_api.aurora_api.api_endpoint}/${aws_apigatewayv2_stage.dev_stage.name}"
}
output "api_id" {
  description = "API Gateway HTTP API ID"
  value       = aws_apigatewayv2_api.aurora_api.id
}
