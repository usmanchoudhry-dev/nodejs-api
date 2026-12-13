
#Networking
module "networking" {
  source = "./Modules/Networking"

  environment           = var.environment
  cidr_block            = var.cidr_block
  private_subnet_1_cidr = var.private_subnet_1_cidr
  private_subnet_2_cidr = var.private_subnet_2_cidr
  availability_zone_1   = var.availability_zone_1
  availability_zone_2   = var.availability_zone_2
}

#RDS SQL Server
module "rds" {
  source = "./Modules/RDS"

  environment       = var.environment
  instance_class    = var.instance_class
  allocated_storage = var.allocated_storage
  db_username       = var.db_username
  db_password       = var.db_password

  private_subnet_ids    = module.networking.private_subnet_ids
  rds_security_group_id = module.networking.rds_security_group_id
}

#Lambda
module "lambda" {
  source = "./Modules/Lambda"

  environment = var.environment
  runtime     = var.runtime
  filename    = var.filename
  memory_size = var.memory_size
  timeout     = var.timeout

  private_subnet_ids       = module.networking.private_subnet_ids
  lambda_security_group_id = module.networking.lambda_security_group_id

  db_address  = module.rds.db_address
  db_port     = module.rds.db_port
  db_username = var.db_username
  db_password = var.db_password
}

#API Gateway
module "api_gateway" {
  source = "./Modules/API-Gateway"

  environment          = var.environment
  lambda_invoke_arn    = module.lambda.lambda_invoke_arn
  lambda_function_name = module.lambda.lambda_function_name
}