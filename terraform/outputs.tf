output "db_endpoint" {
  description = "RDS endpoint for the primary database"
  value       = aws_db_instance.primary.endpoint
}

output "uploads_bucket" {
  description = "S3 bucket for user uploads"
  value       = aws_s3_bucket.uploads.bucket
}

output "deploy_access_key_id" {
  description = "IAM access key id for deploy automation"
  value       = aws_iam_access_key.deploy_key.id
  sensitive   = true
}
