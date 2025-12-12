variable "env" {
  description = "Environment name (dev, stage, prod)"
  type        = string
}

variable "region" {
  description = "AWS Region"
  type        = string
}

variable "list_videos_zip" {
  type = string
}

variable "user_profile_zip" {
  type = string
}

variable "private_subnet_ids" {
  type = list(string)
}

variable "vpc_id" {
  type = string
}

variable "lambda_role_name" {
  type = string
}

variable "cognito_user_pool_client_id" {
  description = "Cognito App Client ID for JWT authorizer"
  type        = string
}

variable "cognito_issuer_url" {
  description = "Cognito issuer URL for JWT validation"
  type        = string
}
