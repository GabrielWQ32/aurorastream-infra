terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.region
}

# ------------------------------------------------------------
# API GATEWAY CUSTOM DOMAIN
# ------------------------------------------------------------
resource "aws_apigatewayv2_domain_name" "api_domain" {
  domain_name = var.domain_name

  domain_name_configuration {
    certificate_arn = var.certificate_arn
    endpoint_type   = "REGIONAL"
    security_policy = "TLS_1_2"
  }

  tags = {
    Environment = var.env
    Project     = "AuroraStream"
  }
}

# ------------------------------------------------------------
# API MAPPING (DOMAIN → API STAGE)
# ------------------------------------------------------------
resource "aws_apigatewayv2_api_mapping" "api_mapping" {
  api_id      = var.api_id
  domain_name = aws_apigatewayv2_domain_name.api_domain.id
  stage       = var.env
}
