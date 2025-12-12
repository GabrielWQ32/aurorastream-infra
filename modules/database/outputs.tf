output "db_endpoint" {
  description = "The endpoint of the RDS instance"
  value       = aws_db_instance.postgres.address
}

output "db_port" {
  description = "RDS Postgres port"
  value       = aws_db_instance.postgres.port
}

output "db_sg_id" {
  description = "Security group ID for the RDS instance"
  value       = aws_security_group.db_sg.id
}

output "db_subnet_group" {
  description = "DB subnet group name"
  value       = aws_db_subnet_group.db_subnets.name
}
