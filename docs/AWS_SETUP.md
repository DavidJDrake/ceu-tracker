# AWS Setup Guide for CEU Tracker

This guide will walk you through setting up the AWS resources needed for the CEU Tracker application.

## Prerequisites

- AWS Account with appropriate permissions
- AWS CLI installed and configured
- Terraform installed (version >= 1.0)

## Option 1: Automated Setup (Recommended)

Use the provided setup script to automatically create all required AWS resources:

```bash
cd /home/jay/Projects/Claude/ceu-tracker
./scripts/setup-aws.sh
```

This script will create:
- **ECR Repository**: `ceu-tracker-backend` for Docker container images
- **S3 Bucket**: `ceu-tracker-terraform-state` for Terraform state storage
- **DynamoDB Table**: `ceu-tracker-terraform-locks` for Terraform state locking

## Option 2: Manual Setup

### 1. Create ECR Repository

```bash
aws ecr create-repository \
    --repository-name ceu-tracker-backend \
    --region us-east-2 \
    --image-scanning-configuration scanOnPush=true \
    --encryption-configuration encryptionType=AES256
```

Save the repository URI (you'll need it later):
```
123456789012.dkr.ecr.us-east-2.amazonaws.com/ceu-tracker-backend
```

### 2. Create S3 Bucket for Terraform State

```bash
# Create bucket
aws s3api create-bucket \
    --bucket ceu-tracker-terraform-state \
    --region us-east-2 \
    --create-bucket-configuration LocationConstraint=us-east-2

# Enable versioning
aws s3api put-bucket-versioning \
    --bucket ceu-tracker-terraform-state \
    --versioning-configuration Status=Enabled

# Enable encryption
aws s3api put-bucket-encryption \
    --bucket ceu-tracker-terraform-state \
    --server-side-encryption-configuration '{
        "Rules": [{
            "ApplyServerSideEncryptionByDefault": {
                "SSEAlgorithm": "AES256"
            }
        }]
    }'

# Block public access
aws s3api put-public-access-block \
    --bucket ceu-tracker-terraform-state \
    --public-access-block-configuration \
        BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=true,RestrictPublicBuckets=true
```

### 3. Create DynamoDB Table for State Locking

```bash
aws dynamodb create-table \
    --table-name ceu-tracker-terraform-locks \
    --attribute-definitions AttributeName=LockID,AttributeType=S \
    --key-schema AttributeName=LockID,KeyType=HASH \
    --billing-mode PAY_PER_REQUEST \
    --region us-east-2
```

## Post-Setup Configuration

### 1. Update Terraform Variables

Copy the example file and update with your ECR repository URL:

```bash
cd terraform/environments/dev
cp terraform.tfvars.example terraform.tfvars
```

Edit `terraform.tfvars` and replace the ECR URL with yours:
```hcl
aws_region         = "us-east-2"
project_name       = "ceu-tracker"
ecr_repository_url = "YOUR_ACCOUNT_ID.dkr.ecr.us-east-2.amazonaws.com/ceu-tracker-backend"
```

Repeat for `staging` and `prod` environments as needed.

### 2. Enable Remote State Backend

Uncomment the backend configuration in:
- `terraform/backend.tf`
- `terraform/environments/dev/main.tf`
- `terraform/environments/staging/main.tf`
- `terraform/environments/prod/main.tf`

### 3. Initialize Terraform

```bash
cd terraform/environments/dev
terraform init
```

You should see a message about successfully configuring the backend.

## Verify Setup

Run the following command to verify your setup:

```bash
terraform plan
```

This should run without errors and show you the resources that will be created.

## AWS Costs

The following resources will incur costs:
- **ECR**: Charged per GB of storage used
- **S3**: Minimal cost for state file storage
- **DynamoDB**: Pay-per-request pricing for state locking (minimal)
- **Lambda**: Charged per invocation and compute time
- **API Gateway**: Charged per request
- **DynamoDB (application)**: Pay-per-request pricing

Consider using AWS Cost Explorer and setting up billing alerts.

## Security Best Practices

1. **Enable MFA** on your AWS account
2. **Use IAM roles** instead of access keys where possible
3. **Enable CloudTrail** for audit logging
4. **Review IAM policies** to ensure least privilege
5. **Rotate credentials** regularly
6. **Enable encryption** for all data at rest and in transit

## Troubleshooting

### AWS CLI Not Found
Install the AWS CLI: https://aws.amazon.com/cli/

### Credentials Not Configured
Run `aws configure` and enter your AWS credentials

### Region Mismatch
Ensure all commands use `us-east-2` region

### Terraform Backend Initialization Failed
- Verify S3 bucket and DynamoDB table exist
- Check AWS credentials have proper permissions
- Ensure backend configuration is uncommented

## Next Steps

After completing the AWS setup:
1. Deploy infrastructure using Terraform
2. Build and push Docker images to ECR
3. Deploy Lambda functions
4. Deploy frontend to S3

See the main [README.md](../README.md) for deployment instructions.
