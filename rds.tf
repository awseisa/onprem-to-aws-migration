variable "db_password" {
  type      = string
  sensitive = true
}

resource "aws_db_subnet_group" "main" {
  name       = "migration-lab-db-subnets"
  subnet_ids = aws_subnet.private[*].id
  tags       = { Name = "migration-lab-db-subnets" }
}

resource "aws_db_instance" "main" {
  identifier              = "migration-lab-db"
  engine                  = "mysql"
  engine_version          = "8.4"
  instance_class          = "db.t3.micro"
  allocated_storage       = 20
  storage_type            = "gp3"
  storage_encrypted       = true
  db_name                 = "wpdb"
  username                = "wpuser"
  password                = var.db_password
  db_subnet_group_name    = aws_db_subnet_group.main.name
  vpc_security_group_ids  = [aws_security_group.db.id]
  publicly_accessible     = false
  multi_az                = false
  backup_retention_period = 1
  skip_final_snapshot     = true

  tags = { Name = "migration-lab-db" }
}

output "rds_endpoint" {
  value = aws_db_instance.main.address
}