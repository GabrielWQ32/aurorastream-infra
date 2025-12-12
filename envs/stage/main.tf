terraform {
  required_version = ">= 1.0"
}

provider "aws" {
  region = var.region
}

module "network" {
  source = "../../modules/network"

  env   = "dev"
  region = var.region

  vpc_cidr = "10.0.0.0/16"

  public_subnet_cidrs = [
    "10.0.1.0/24",
    "10.0.2.0/24"
  ]

  app_subnet_cidrs = [
    "10.0.3.0/24",
    "10.0.4.0/24"
  ]

  data_subnet_cidrs = [
    "10.0.5.0/24",
    "10.0.6.0/24"
  ]

  azs = [
    "us-east-1a",
    "us-east-1b"
  ]
}
module "security" {
  source = "../../modules/security"

  env     = "dev"
  region  = var.region
  vpc_id  = module.network.vpc_id
}
module "compute" {
  source = "../../modules/compute"

  env     = "dev"
  region  = var.region

  # AMI for Ubuntu 22.04 in us-east-1 (official from Canonical)
  ami_id          = "ami-080e1f13689e07408"
  instance_type   = "t3.micro"

  min_size        = 1
  max_size        = 2
  desired_capacity = 1

  app_subnets = module.network.app_subnets
  app_sg_id   = module.security.app_sg_id
}
module "edge" {
  source = "../../modules/edge"

  env    = "dev"
  region = var.region

  vpc_id         = module.network.vpc_id
  public_subnets = module.network.public_subnets

  asg_name = module.compute.autoscaling_group_name
}
module "database" {
  source = "../../modules/database"

  env     = "dev"
  region  = var.region

  vpc_id       = module.network.vpc_id
  app_sg_id    = module.security.app_sg_id
  data_subnets = module.network.data_subnets

  instance_class = "db.t3.micro"

  db_username = var.db_username
  db_password = var.db_password
}
module "storage" {
  source = "../../modules/storage"

  env    = "dev"
  region = var.region
}
module "api" {
  source = "../../modules/api"

  env    = var.env
  region = var.region

  list_videos_zip  = "${path.module}/../../modules/api/lambda/list_videos.zip"
  user_profile_zip = "${path.module}/../../modules/api/lambda/user_profile.zip"

  private_subnet_ids = module.network.app_subnets
  vpc_id             = module.network.vpc_id
  lambda_role_name   = "aurorastream-dev-lambda-role"

  cognito_user_pool_client_id = module.auth.cognito_user_pool_client_id
  cognito_issuer_url          = module.auth.cognito_issuer_url
}

module "auth" {
  source = "../../modules/auth"
  env    = var.env
  region = var.region
}
module "domain" {
  source = "../../modules/domain"

  env             = var.env
  region          = var.region
  domain_name     = "api.aurorastream.dev"
  api_id          = module.api.api_id
  certificate_arn = var.api_certificate_arn
}
