resource "aws_db_instance" "this" {
  identifier          = var.identifier       # e.g., "my-eb-db"
  engine              = var.engine           # e.g., "mysql"
  instance_class      = var.instance_class   # e.g., "db.t2.micro"
  allocated_storage   = var.allocated_storage
  name                = var.db_name          # optional, DB inside instance
  username            = var.username
  password            = var.password
  skip_final_snapshot = var.skip_final_snapshot

  # Optional recommended for EB
  publicly_accessible = true
  backup_retention_period = 0
  multi_az            = false
}
