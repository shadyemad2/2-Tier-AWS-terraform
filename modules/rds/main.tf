# Creating DB Subnet Group
resource "aws_db_subnet_group" "db_subnet_group" {
  name       = var.db_subnet_group_name
  subnet_ids = [var.private_subnet_1_id, var.private_subnet_2_id]

  tags = {
    Name = "rds-subnet-group"
  }
}

# Creating RDS MySQL Instance (Primary)
resource "aws_db_instance" "rds_instance" {
  identifier        = var.rds_name
  engine            = "mysql"
  instance_class    = "db.t3.micro"     
  password          = var.rds_pwd
  db_name           = var.db_name
  username = var.rds_username
  allocated_storage = 20
  db_subnet_group_name   = aws_db_subnet_group.db_subnet_group.name
  vpc_security_group_ids = [var.database_sg_id]
  skip_final_snapshot    = true

  tags = {
    Name = var.rds_name
  }
}
