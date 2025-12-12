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

# --------------------------------------------------
# APP SECURITY GROUP (for EC2 instances)
# --------------------------------------------------

resource "aws_security_group" "app_sg" {
  name        = "${var.env}-app-sg"
  description = "Security group for application EC2 instances"
  vpc_id      = var.vpc_id

  # TEMP for dev: allow port 80 from anywhere so we can test EC2 directly
  ingress {
    description = "Allow HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Required for updates, package installs
  egress {
    description = "Allow all outbound"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "${var.env}-app-sg"
    Environment = var.env
  }
}
