resource "aws_db_instance" "three_tier_rds" {
  identifier = "threetier-rds"

  engine         = "mysql"
  engine_version = "8.0"

  instance_class = "db.t3.micro"

  allocated_storage = 20
  storage_type      = "gp3"
  storage_encrypted = true

  db_name  = "mydb"
  username = var.db_username
  password = var.db_password

  port = 3306

  publicly_accessible = false
  multi_az            = false

  backup_retention_period = 1

  deletion_protection = true
  skip_final_snapshot = true

  iam_database_authentication_enabled = false
  performance_insights_enabled         = false
  monitoring_interval                  = 0

  db_subnet_group_name   = aws_db_subnet_group.rds_subnet_group.name
  vpc_security_group_ids = [aws_security_group.db_sg.id]

  tags = {
    Name = "threetier-rds"
  }
}