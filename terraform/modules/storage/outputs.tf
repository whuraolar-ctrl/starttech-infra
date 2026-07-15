output "bucket_name" {
  value = aws_s3_bucket.frontend.bucket
}

output "bucket_arn" {
  value = aws_s3_bucket.frontend.arn
}

/*
output "ecr_repository_url" {
  value = aws_ecr_repository.backend.repository_url
}
*/
