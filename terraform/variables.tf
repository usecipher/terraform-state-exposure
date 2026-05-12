variable "aws_region" {
  description = "AWS region for all resources"
  type        = string
  default     = "us-east-1"
}

variable "db_password" {
  description = "Master password for the primary RDS instance"
  type        = string
  sensitive   = true
}

variable "stripe_secret_key" {
  description = "Stripe live secret key"
  type        = string
  sensitive   = true
}
