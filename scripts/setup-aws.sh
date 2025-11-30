#!/bin/bash

# CEU Tracker - AWS Setup Script
# This script creates the necessary AWS resources for the project

# Add AWS CLI to PATH
export PATH=$HOME/bin:$PATH

set -e

# Configuration
AWS_REGION="us-east-2"
PROJECT_NAME="ceu-tracker"
ECR_REPO_NAME="${PROJECT_NAME}-backend"
STATE_BUCKET="${PROJECT_NAME}-terraform-state"
LOCK_TABLE="${PROJECT_NAME}-terraform-locks"

echo "=================================="
echo "CEU Tracker - AWS Setup"
echo "=================================="
echo ""
echo "This script will create:"
echo "1. ECR repository: ${ECR_REPO_NAME}"
echo "2. S3 bucket: ${STATE_BUCKET}"
echo "3. DynamoDB table: ${LOCK_TABLE}"
echo ""
read -p "Continue? (y/n) " -n 1 -r
echo ""
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Aborted."
    exit 1
fi

# Check if AWS CLI is installed
if ! command -v aws &> /dev/null; then
    echo "ERROR: AWS CLI is not installed."
    echo "Please install it first: https://aws.amazon.com/cli/"
    exit 1
fi

# Check AWS credentials
echo "Checking AWS credentials..."
if ! aws sts get-caller-identity &> /dev/null; then
    echo "ERROR: AWS credentials not configured."
    echo "Run: aws configure"
    exit 1
fi

ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)
echo "AWS Account ID: ${ACCOUNT_ID}"
echo ""

# Create ECR repository
echo "Creating ECR repository..."
if aws ecr describe-repositories --repository-names ${ECR_REPO_NAME} --region ${AWS_REGION} &> /dev/null; then
    echo "ECR repository already exists: ${ECR_REPO_NAME}"
else
    aws ecr create-repository \
        --repository-name ${ECR_REPO_NAME} \
        --region ${AWS_REGION} \
        --image-scanning-configuration scanOnPush=true \
        --encryption-configuration encryptionType=AES256
    echo "ECR repository created: ${ECR_REPO_NAME}"
fi

ECR_URL="${ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com/${ECR_REPO_NAME}"
echo "ECR URL: ${ECR_URL}"
echo ""

# Create S3 bucket for Terraform state
echo "Creating S3 bucket for Terraform state..."
if aws s3 ls "s3://${STATE_BUCKET}" 2>&1 | grep -q 'NoSuchBucket'; then
    aws s3api create-bucket \
        --bucket ${STATE_BUCKET} \
        --region ${AWS_REGION} \
        --create-bucket-configuration LocationConstraint=${AWS_REGION}

    # Enable versioning
    aws s3api put-bucket-versioning \
        --bucket ${STATE_BUCKET} \
        --versioning-configuration Status=Enabled

    # Enable encryption
    aws s3api put-bucket-encryption \
        --bucket ${STATE_BUCKET} \
        --server-side-encryption-configuration '{
            "Rules": [{
                "ApplyServerSideEncryptionByDefault": {
                    "SSEAlgorithm": "AES256"
                }
            }]
        }'

    # Block public access
    aws s3api put-public-access-block \
        --bucket ${STATE_BUCKET} \
        --public-access-block-configuration \
            BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=true,RestrictPublicBuckets=true

    echo "S3 bucket created: ${STATE_BUCKET}"
else
    echo "S3 bucket already exists: ${STATE_BUCKET}"
fi
echo ""

# Create DynamoDB table for state locking
echo "Creating DynamoDB table for Terraform state locking..."
if aws dynamodb describe-table --table-name ${LOCK_TABLE} --region ${AWS_REGION} &> /dev/null; then
    echo "DynamoDB table already exists: ${LOCK_TABLE}"
else
    aws dynamodb create-table \
        --table-name ${LOCK_TABLE} \
        --attribute-definitions AttributeName=LockID,AttributeType=S \
        --key-schema AttributeName=LockID,KeyType=HASH \
        --billing-mode PAY_PER_REQUEST \
        --region ${AWS_REGION}
    echo "DynamoDB table created: ${LOCK_TABLE}"
fi
echo ""

# Summary
echo "=================================="
echo "Setup Complete!"
echo "=================================="
echo ""
echo "Resources created:"
echo "  ECR Repository: ${ECR_URL}"
echo "  S3 Bucket: ${STATE_BUCKET}"
echo "  DynamoDB Table: ${LOCK_TABLE}"
echo ""
echo "Next steps:"
echo "1. Update terraform.tfvars in each environment with:"
echo "   ecr_repository_url = \"${ECR_URL}\""
echo ""
echo "2. Uncomment backend configuration in:"
echo "   - terraform/backend.tf"
echo "   - terraform/environments/*/main.tf"
echo ""
echo "3. Initialize Terraform:"
echo "   cd terraform/environments/dev"
echo "   terraform init"
echo ""
