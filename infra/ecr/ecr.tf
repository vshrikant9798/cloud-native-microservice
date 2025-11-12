resource "aws_ecr_repository" "bookstore" {
  name = "bookstore"
  image_tag_mutability = "MUTABLE"
  image_scanning_configuration {
    scan_on_push = true
  }
}
