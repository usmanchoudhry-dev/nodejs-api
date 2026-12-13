output "vpc_id" {
  description = "The ID of the VPC"
  value       = aws_vpc.main.id
}


output "private_subnet_ids" {
  description = "Both SN IDS"
  value = [
    aws_subnet.private_1.id,
    aws_subnet.private_2.id
  ]
}

output "lambda_security_group_id" {
  description = "Lambda Egress SG ID"
  value       = aws_security_group.lambda.id
}

output "rds_security_group_id" {
  description = "RDS Ingress SG ID"
  value       = aws_security_group.rds.id
}