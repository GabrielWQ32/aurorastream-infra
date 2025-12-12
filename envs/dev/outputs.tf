output "alb_dns_name" {
  description = "DNS name of the ALB for the dev environment"
  value       = module.edge.alb_dns_name
}

output "alb_arn" {
  value = module.edge.alb_arn
}

output "target_group_arn" {
  value = module.edge.target_group_arn
}
output "db_endpoint" {
  value = module.database.db_endpoint
}

output "db_port" {
  value = module.database.db_port
}

output "db_sg_id" {
  value = module.database.db_sg_id
}

output "db_subnet_group" {
  value = module.database.db_subnet_group
}
output "website_bucket" {
  value = module.storage.website_bucket
}

output "videos_bucket" {
  value = module.storage.videos_bucket
}

output "logs_bucket" {
  value = module.storage.logs_bucket
}
output "api_base_url" {
  description = "Base URL for the AuroraStream API"
  value       = module.api.api_base_url
}
output "cognito_user_pool_id" {
  value = module.auth.user_pool_id
}

output "cognito_user_pool_client_id" {
  value = module.auth.user_pool_client_id
}

output "cognito_issuer_url" {
  value = module.auth.issuer_url
}
