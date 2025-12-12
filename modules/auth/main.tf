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

# -----------------------------
# Cognito User Pool
# -----------------------------
resource "aws_cognito_user_pool" "this" {
  name = "${var.env}-aurorastream-users"

  # Use email as the sign-in identifier
  username_attributes      = ["email"]
  auto_verified_attributes = ["email"]

  # Keep passwords reasonably strong
  password_policy {
    minimum_length    = 10
    require_lowercase = true
    require_uppercase = true
    require_numbers   = true
    require_symbols   = false
  }

  # Basic account recovery by email
  account_recovery_setting {
    recovery_mechanism {
      name     = "verified_email"
      priority = 1
    }
  }

  # Optional: prevent user enumeration
  # (client setting also helps)
  deletion_protection = "INACTIVE"

  tags = {
    Environment = var.env
    Project     = "AuroraStream"
  }
}

# -----------------------------
# User Pool Client (for JWTs)
# -----------------------------
resource "aws_cognito_user_pool_client" "this" {
  name         = "${var.env}-aurorastream-client"
  user_pool_id = aws_cognito_user_pool.this.id

  # We want JWTs directly (no client secret for public apps)
  generate_secret = false

  # Cognito-hosted / direct auth flows (simple + secure)
  explicit_auth_flows = [
    "ALLOW_USER_SRP_AUTH",
    "ALLOW_REFRESH_TOKEN_AUTH",
    "ALLOW_USER_PASSWORD_AUTH"
  ]

  prevent_user_existence_errors = "ENABLED"

  access_token_validity  = 60
  id_token_validity      = 60
  refresh_token_validity = 30

  token_validity_units {
    access_token  = "minutes"
    id_token      = "minutes"
    refresh_token = "days"
  }

  supported_identity_providers = ["COGNITO"]
}
