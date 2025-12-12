output "vpc_id" {
  description = "The ID of the VPC"
  value       = aws_vpc.this.id
}

output "public_subnets" {
  description = "IDs of public subnets"
  value       = aws_subnet.public[*].id
}

output "app_subnets" {
  description = "IDs of private app subnets"
  value       = aws_subnet.private_app[*].id
}

output "data_subnets" {
  description = "IDs of private data subnets"
  value       = aws_subnet.private_data[*].id
}
