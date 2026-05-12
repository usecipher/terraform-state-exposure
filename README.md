# meridian-infra

Terraform configuration for Meridian's AWS infrastructure.

## Stack

- Primary database: RDS PostgreSQL 15.4 (`meridian-prod-db`)
- Object storage: S3 bucket for user uploads (`meridian-uploads-prod`)
- Identity: IAM user + access key for deploy automation
- Access: Bastion host with TLS private key
- Secrets: Stripe API key in AWS Secrets Manager

## Apply

```
cd terraform
terraform init
terraform plan -var-file=secrets.tfvars
terraform apply -var-file=secrets.tfvars
```

## Variables

See `terraform/variables.tf` for the full list. Required:

- `db_password` — sensitive
- `stripe_secret_key` — sensitive

## Maintainers

@jasmine-ng (primary) — please tag for any infrastructure changes.
