#Networking outputs
output "vpc_id" {
  value = module.networking.vpc_id
}

output "private_subnet_ids" {
  value = module.networking.private_subnet_ids
}

#RDS outputs
output "db_address" {
  value = module.rds.db_address
}

output "db_port" {
  value = module.rds.db_port
}

#Lambda outputs
output "lambda_function_name" {
  value = module.lambda.lambda_function_name
}

output "lambda_arn" {
  value = module.lambda.lambda_arn
}

#API Gateway outputs
output "api_endpoint" {
  value = module.api_gateway.api_endpoint
}