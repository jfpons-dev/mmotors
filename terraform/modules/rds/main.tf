resource "aws_db_subnet_group" "main" {
  name       = "m-motors-db-subnet-group"
  subnet_ids = values(var.private_subnet_db_ids)
}

resource "aws_db_instance" "main" {
  identifier = "m-motors-postgres"
  engine     = "postgres"
  multi_az   = false # true for production, false for development

  db_subnet_group_name   = aws_db_subnet_group.main.name
  vpc_security_group_ids = [var.rds_security_group_id]

  instance_class      = "db.t4g.micro"
  allocated_storage   = 20
  storage_type        = "gp3" # SSD recommended by AWS
  storage_encrypted   = true
  publicly_accessible = false

  db_name                     = "mmotors"       # This is the name of the database to be created
  username                    = "mmotors_admin" # This is the username for the database
  manage_master_user_password = true            # AWS generates and stores the admin password in Secrets Manager

  backup_retention_period = 1 # Free plan limit; production target: 7 days  copy_tags_to_snapshot   = true # Copy resource tags to snapshots 

  deletion_protection       = true  # Prevent accidental database deletion
  skip_final_snapshot       = false # Create a final snapshot before deletion
  final_snapshot_identifier = "m-motors-postgres-final"

}

