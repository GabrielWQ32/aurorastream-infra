output "app_sg_id" {
  description = "Security group ID for the application EC2 instances"
  value       = aws_security_group.app_sg.id
}
