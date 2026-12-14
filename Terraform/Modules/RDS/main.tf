#Creates DB subnet group for existing SNs
resource "aws_db_subnet_group" "main" {
  name       = "${var.environment}-db-subnet-group"
  subnet_ids = var.private_subnet_ids

  tags = {
    Name = "${var.environment}-db-subnet-group"
  }
}

#Creates RDS SQL Server
resource "aws_db_instance" "main" {
  identifier        = "${var.environment}-sql-server"
  engine            = "sqlserver-ex"
  instance_class    = var.instance_class
  allocated_storage = var.allocated_storage
  license_model     = "license-included"

  username = var.db_username
  password = var.db_password
  port     = 1433

  db_subnet_group_name   = aws_db_subnet_group.main.name
  vpc_security_group_ids = [var.rds_security_group_id]

  publicly_accessible = false
  storage_encrypted   = true
  multi_az            = false
  skip_final_snapshot = true

  tags = {
    Name = "${var.environment}-sql-server"
  }
}