output "db_address" {
  description = "The hostname of the RDS instance"
  value       = aws_db_instance.main.address
}

output "db_port" {
  description = "The port of the RDS instance"
  value       = aws_db_instance.main.port
}