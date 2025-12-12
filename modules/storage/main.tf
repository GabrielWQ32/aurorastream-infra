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

# ----------------------------------------------
# WEBSITE BUCKET (marketing site)
# ----------------------------------------------

resource "aws_s3_bucket" "website" {
  bucket = "aurorastream-${var.env}-website"

  tags = {
    Name        = "aurorastream-${var.env}-website"
    Environment = var.env
  }
}

resource "aws_s3_bucket_public_access_block" "website_public_block" {
  bucket = aws_s3_bucket.website.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

# Enable static website hosting
resource "aws_s3_bucket_website_configuration" "website_config" {
  bucket = aws_s3_bucket.website.id

  index_document {
    suffix = "index.html"
  }
}

# ----------------------------------------------
# VIDEO UPLOADS BUCKET (private)
# ----------------------------------------------

resource "aws_s3_bucket" "videos" {
  bucket = "aurorastream-${var.env}-videos"

  tags = {
    Name        = "aurorastream-${var.env}-videos"
    Environment = var.env
  }
}

resource "aws_s3_bucket_versioning" "videos_versioning" {
  bucket = aws_s3_bucket.videos.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_lifecycle_configuration" "videos_lifecycle" {
  bucket = aws_s3_bucket.videos.id

  rule {
    id     = "move-old-videos-to-glacier"
    status = "Enabled"

    transition {
      days          = 30
      storage_class = "GLACIER"
    }
  }
}

resource "aws_s3_bucket_public_access_block" "videos_public_block" {
  bucket = aws_s3_bucket.videos.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# ----------------------------------------------
# LOGS BUCKET (private, with lifecycle)
# ----------------------------------------------

resource "aws_s3_bucket" "logs" {
  bucket = "aurorastream-${var.env}-logs"

  tags = {
    Name        = "aurorastream-${var.env}-logs"
    Environment = var.env
  }
}

resource "aws_s3_bucket_versioning" "logs_versioning" {
  bucket = aws_s3_bucket.logs.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_lifecycle_configuration" "logs_lifecycle" {
  bucket = aws_s3_bucket.logs.id

  rule {
    id     = "expire-logs"
    status = "Enabled"

    expiration {
      days = 90
    }
  }
}

resource "aws_s3_bucket_public_access_block" "logs_public_block" {
  bucket = aws_s3_bucket.logs.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
