# Infrastructure - CEU Tracker

Terraform configuration for AWS infrastructure.

## Structure

```
terraform/
├── modules/           # Reusable Terraform modules
│   ├── lambda/       # Lambda function module
│   ├── s3/           # S3 bucket module
│   ├── api-gateway/  # API Gateway module
│   └── dynamodb/     # DynamoDB table module
├── environments/     # Environment-specific configurations
│   ├── dev/         # Development environment
│   ├── staging/     # Staging environment
│   └── prod/        # Production environment
├── main.tf          # Main Terraform configuration
├── variables.tf     # Input variables
└── outputs.tf       # Output values
```

## Prerequisites

- Terraform >= 1.0
- AWS CLI configured with appropriate credentials
- S3 bucket for Terraform state (recommended)

## Usage

### Initialize Terraform

```bash
terraform init
```

### Plan Changes

```bash
# For development environment
cd environments/dev
terraform plan

# For production environment
cd environments/prod
terraform plan
```

### Apply Changes

```bash
# For development environment
cd environments/dev
terraform apply

# For production environment
cd environments/prod
terraform apply
```

### Destroy Resources

```bash
terraform destroy
```

## Modules

### Lambda Module
Configures Lambda functions with Docker container support, IAM roles, and environment variables.

### S3 Module
Sets up S3 buckets for frontend hosting with appropriate policies and CloudFront configuration.

### API Gateway Module
Configures API Gateway with Lambda integrations, CORS, and authorization.

### DynamoDB Module
Creates DynamoDB tables for data persistence with appropriate indexes and capacity settings.

## State Management

Terraform state should be stored remotely in S3 with DynamoDB locking:

```hcl
terraform {
  backend "s3" {
    bucket         = "ceu-tracker-terraform-state"
    key            = "env/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-state-lock"
    encrypt        = true
  }
}
```

## Security

- All sensitive values should be stored in AWS Secrets Manager or Parameter Store
- Never commit `.tfvars` files with sensitive data
- Use IAM roles with least privilege principle
