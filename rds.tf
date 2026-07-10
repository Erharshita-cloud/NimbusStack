#########################################################
# RDS Subnet Group
#########################################################

resource "aws_db_subnet_group" "rds_subnet_group" {
  name = "threetier-rds-subnet-group"

  subnet_ids = [
    aws_subnet.private_db_1.id,
    aws_subnet.private_db_2.id
  ]

  tags = {
    Name = "threetier-rds-subnet-group"
  }
}

#########################################################
# MySQL RDS Instance
#########################################################

resource "aws_db_instance" "three_tier_rds" {

  identifier = "threetier-rds"

  engine         = "mysql"
  engine_version = "8.0"

  instance_class = "db.t3.micro"

  allocated_storage     = 20
  max_allocated_storage = 100

  storage_type      = "gp3"
  storage_encrypted = true

  db_name  = "mydb"
  username = var.db_username
  password = var.db_password

  port = 3306

  db_subnet_group_name   = aws_db_subnet_group.rds_subnet_group.name
  vpc_security_group_ids = [aws_security_group.db_sg.id]

  publicly_accessible = false

  multi_az = false

  backup_retention_period = 7
  backup_window           = "03:00-04:00"

  maintenance_window = "Sun:04:00-Sun:05:00"

  auto_minor_version_upgrade = true

  copy_tags_to_snapshot = true

  deletion_protection = false

  skip_final_snapshot       = false
  final_snapshot_identifier = "threetier-rds-final-snapshot"

  delete_automated_backups = false

  iam_database_authentication_enabled = false

  performance_insights_enabled = false
  monitoring_interval          = 0

  apply_immediately = true

  tags = {
    Name        = "ThreeTier-RDS"
    Environment = "Production"
    ManagedBy   = "Terraform"
  }
}