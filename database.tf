# RDS Database Subnet Group
resource "aws_db_subnet_group" "main" {
  name = "task4-database-subnet-group"

  subnet_ids = [
    aws_subnet.private_a.id,
    aws_subnet.private_b.id
  ]

  tags = {
    Name = "Task4-Database-Subnet-Group"
  }
}

# Multi-AZ Relational Database
resource "aws_db_instance" "main" {
  identifier        = "task4-multi-az-database"
  engine            = "postgres"
  instance_class    = "db.t3.micro"
  allocated_storage = 20

  db_name  = "task4db"
  username = var.db_username
  password = var.db_password

  multi_az               = true
  publicly_accessible    = false
  storage_encrypted      = true
  backup_retention_period = 7

  db_subnet_group_name   = aws_db_subnet_group.main.name
  vpc_security_group_ids = [
    aws_security_group.database.id
  ]

  skip_final_snapshot = true
}

# Database Username
variable "db_username" {
  description = "Database administrator username"
  type        = string
  sensitive   = true
}

# Database Password
variable "db_password" {
  description = "Database administrator password"
  type        = string
  sensitive   = true
}