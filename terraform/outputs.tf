output "db_endpoint" {
  description = "RDS endpoint for the primary database"
  value       = aws_db_instance.primary.endpoint
}

output "deploy_access_key_id" {
  description = "IAM access key id for deploy automation"
  value       = aws_iam_access_key.deploy_key.id
  sensitive   = true
}
