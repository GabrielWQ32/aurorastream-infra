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
# DB SECURITY GROUP
# --------------------------------------------------

resource "aws_security_group" "db_sg" {
  name        = "${var.env}-db-sg"
  description = "Security group for RDS instance"
  vpc_id      = var.vpc_id

  ingress {
    description = "Postgres access from app servers"
    from_port   = 5432
    to_port     = 5432
    protocol    = "tcp"
    security_groups = [var.app_sg_id]
  }

  egress {
    description = "Allow all outbound"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "${var.env}-db-sg"
    Environment = var.env
  }
}

# --------------------------------------------------
# SUBNET GROUP
# --------------------------------------------------

resource "aws_db_subnet_group" "db_subnets" {
  name       = "${var.env}-db-subnet-group"
  subnet_ids = var.data_subnets

  tags = {
    Name        = "${var.env}-db-subnet-group"
    Environment = var.env
  }
}

# --------------------------------------------------
# RDS INSTANCE (DEV)
# --------------------------------------------------

resource "aws_db_instance" "postgres" {
  identifier           = "${var.env}-postgres-db"
  engine               = "postgres"
  engine_version       = "15.7"
  instance_class       = var.instance_class

  allocated_storage    = 20
  max_allocated_storage = 50

  db_subnet_group_name = aws_db_subnet_group.db_subnets.name
  vpc_security_group_ids = [aws_security_group.db_sg.id]

  multi_az             = false          # dev only
  publicly_accessible  = false
  storage_type         = "gp3"

  username             = var.db_username
  password             = var.db_password

  skip_final_snapshot = true

  tags = {
    Name        = "${var.env}-postgres-db"
    Environment = var.env
  }
}
