resource "aws_ecr_repository" "app" {
  for_each = toset(["notes-backend", "notes-nginx"])

  name         = each.key
  force_delete = true

  image_scanning_configuration {
    scan_on_push = true
  }
}