# Optional RDS example (commented by default). Uncomment and fill values to use.
/*
resource "aws_db_instance" "bookstore" {
  allocated_storage    = 20
  engine               = "postgres"
  engine_version       = "13.7"
  instance_class       = "db.t3.micro"
  name                 = "bookstoredb"
  username             = "bookuser"
  password             = var.db_password
  skip_final_snapshot  = true
  publicly_accessible  = false
  vpc_security_group_ids = []
}
*/
