output "website_bucket" {
  description = "Public website bucket name"
  value       = aws_s3_bucket.website.bucket
}

output "videos_bucket" {
  description = "Private bucket for video uploads"
  value       = aws_s3_bucket.videos.bucket
}

output "logs_bucket" {
  description = "Private bucket for logs and archives"
  value       = aws_s3_bucket.logs.bucket
}
