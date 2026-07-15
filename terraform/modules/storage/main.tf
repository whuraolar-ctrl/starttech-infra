resource "aws_s3_bucket" "frontend" {
  bucket = "starttech-frontend-233096559135"

  tags = {
    Name = "starttech-frontend-233096559135"
  }
}

resource "aws_s3_bucket_public_access_block" "frontend" {
  bucket = aws_s3_bucket.frontend.id

  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
}

/*
resource "aws_ecr_repository" "backend" {
  name = "${var.project_name}-backend-api"

  image_scanning_configuration {
    scan_on_push = true
  }

  image_tag_mutability = "MUTABLE"
}
*/
