terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    tls = {
      source  = "hashicorp/tls"
      version = "~> 4.0"
    }
  }
  required_version = ">= 1.5"
}

provider "aws" {
  region = var.aws_region
}

# Primary application database
resource "aws_db_instance" "primary" {
  identifier              = "meridian-prod-db"
  engine                  = "postgres"
  engine_version          = "15.4"
  instance_class          = "db.t3.medium"
  allocated_storage       = 100
  username                = "dbadmin"
  password                = var.db_password
  publicly_accessible     = false
  backup_retention_period = 7
  skip_final_snapshot     = true
}

# User upload storage
resource "aws_s3_bucket" "uploads" {
  bucket = "meridian-uploads-prod"
}

# Deploy automation IAM user + key
resource "aws_iam_user" "deploy" {
  name = "meridian-deploy"
}

resource "aws_iam_access_key" "deploy_key" {
  user = aws_iam_user.deploy.name
}

# Bastion host SSH key
resource "tls_private_key" "bastion_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

# Stripe API key stored in Secrets Manager
resource "aws_secretsmanager_secret" "stripe_key" {
  name = "meridian/stripe-secret-key"
}

resource "aws_secretsmanager_secret_version" "stripe_key" {
  secret_id     = aws_secretsmanager_secret.stripe_key.id
  secret_string = jsonencode({
    stripe_secret_key = var.stripe_secret_key
  })
}
