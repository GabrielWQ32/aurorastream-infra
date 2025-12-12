output "domain_name" {
  description = "Custom API domain name"
  value       = aws_apigatewayv2_domain_name.api_domain.domain_name
}

output "domain_target" {
  description = "Target domain name for Route 53 alias"
  value       = aws_apigatewayv2_domain_name.api_domain.domain_name_configuration[0].target_domain_name
}

output "hosted_zone_id" {
  description = "Hosted zone ID for API Gateway domain"
  value       = aws_apigatewayv2_domain_name.api_domain.domain_name_configuration[0].hosted_zone_id
}
