terraform {
  required_version = ">= 1.0"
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
# IAM ROLE FOR LAMBDA
# ------------------------------------------------------------
resource "aws_iam_role" "lambda_role" {
  name = "${var.env}-lambda-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "lambda.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })
}

# Attach AWS-managed basic execution permissions
resource "aws_iam_role_policy_attachment" "lambda_basic_execution" {
  role       = aws_iam_role.lambda_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

# ------------------------------------------------------------
# LAMBDA FUNCTION - LIST VIDEOS (simple placeholder)
# ------------------------------------------------------------
resource "aws_lambda_function" "videos_function" {
  function_name = "${var.env}-list-videos"
  role          = aws_iam_role.lambda_role.arn
  handler       = "lambda_function.lambda_handler"
  runtime       = "python3.10"

  filename = "${path.module}/lambda/list_videos.zip"

  environment {
    variables = {
      ENV = var.env
    }
  }

  tags = {
    Environment = var.env
  }
}

# ------------------------------------------------------------
# LAMBDA FUNCTION - USER PROFILE
# ------------------------------------------------------------
resource "aws_lambda_function" "user_profile_function" {
  function_name = "${var.env}-user-profile"
  role          = aws_iam_role.lambda_role.arn
  handler       = "lambda_function.lambda_handler"
  runtime       = "python3.10"

  filename = "${path.module}/lambda/user_profile.zip"

  environment {
    variables = {
      ENV = var.env
    }
  }

  tags = {
    Environment = var.env
  }
}

# ------------------------------------------------------------
# API GATEWAY - HTTP API
# ------------------------------------------------------------
resource "aws_apigatewayv2_api" "aurora_api" {
  name          = "${var.env}-aurorastream-api"
  protocol_type = "HTTP"
}

# ------------------------------------------------------------
# ROUTES
# ------------------------------------------------------------
resource "aws_apigatewayv2_route" "videos_route" {
  api_id    = aws_apigatewayv2_api.aurora_api.id
  route_key = "GET /videos"
  target    = "integrations/${aws_apigatewayv2_integration.videos_integration.id}"
}

resource "aws_apigatewayv2_route" "user_route" {
  api_id    = aws_apigatewayv2_api.aurora_api.id
  route_key = "GET /user/profile"
  target    = "integrations/${aws_apigatewayv2_integration.user_profile_integration.id}"

  authorization_type = "JWT"
  authorizer_id      = aws_apigatewayv2_authorizer.cognito_authorizer.id
}

# ------------------------------------------------------------
# INTEGRATIONS (API → Lambda)
# ------------------------------------------------------------
resource "aws_apigatewayv2_integration" "videos_integration" {
  api_id                  = aws_apigatewayv2_api.aurora_api.id
  integration_type        = "AWS_PROXY"
  integration_uri         = aws_lambda_function.videos_function.invoke_arn
  payload_format_version  = "2.0"
}

resource "aws_apigatewayv2_integration" "user_profile_integration" {
  api_id                  = aws_apigatewayv2_api.aurora_api.id
  integration_type        = "AWS_PROXY"
  integration_uri         = aws_lambda_function.user_profile_function.invoke_arn
  payload_format_version  = "2.0"
}

# ------------------------------------------------------------
# PERMISSIONS FOR API GATEWAY TO INVOKE LAMBDA
# ------------------------------------------------------------
resource "aws_lambda_permission" "videos_permission" {
  statement_id  = "AllowAPIGatewayInvokeVideos"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.videos_function.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_apigatewayv2_api.aurora_api.execution_arn}/*"
}

resource "aws_lambda_permission" "user_permission" {
  statement_id  = "AllowAPIGatewayInvokeUserProfile"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.user_profile_function.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_apigatewayv2_api.aurora_api.execution_arn}/*"
}

# ------------------------------------------------------------
# STAGE
# ------------------------------------------------------------
resource "aws_apigatewayv2_stage" "dev_stage" {
  api_id      = aws_apigatewayv2_api.aurora_api.id
  name        = var.env
  auto_deploy = true
}
resource "aws_apigatewayv2_authorizer" "cognito_authorizer" {
  api_id           = aws_apigatewayv2_api.aurora_api.id
  authorizer_type  = "JWT"
  identity_sources = ["$request.header.Authorization"]
  name             = "${var.env}-cognito-authorizer"

  jwt_configuration {
    audience = [var.cognito_user_pool_client_id]
    issuer   = var.cognito_issuer_url
  }
}
