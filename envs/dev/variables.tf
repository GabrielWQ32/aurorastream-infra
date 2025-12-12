variable "env" {
  description = "Environment name"
  type        = string
}

variable "region" {
  description = "AWS region"
  type        = string
}

variable "db_username" {
  type = string
}

variable "db_password" {
  type      = string
  sensitive = true
}
variable "api_certificate_arn" {
  description = "ACM certificate ARN for the API custom domain"
  type        = string
}
