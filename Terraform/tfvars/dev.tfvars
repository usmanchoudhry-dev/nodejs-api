#General
environment = "dev"
region      = "eu-west-2"

#Networking
cidr_block            = "10.0.0.0/16"
private_subnet_1_cidr = "10.0.1.0/24"
private_subnet_2_cidr = "10.0.2.0/24"
availability_zone_1   = "eu-west-2a"
availability_zone_2   = "eu-west-2b"

#RDS
instance_class    = "db.t3.medium"
allocated_storage = 20
db_username       = "dbadmin"

#Lambda
runtime     = "nodejs22.x"
filename    = "application.zip"
memory_size = 256
timeout     = 30