# Required IAM Permissions for CEU Tracker

Your AWS IAM user `ceu_tracker` needs the following permissions to run the setup script and deploy the application.

## Required Permissions

### For Initial Setup (setup-aws.sh script):

1. **ECR (Elastic Container Registry)**
   - `ecr:CreateRepository`
   - `ecr:DescribeRepositories`
   - `ecr:PutImageScanningConfiguration`

2. **S3**
   - `s3:CreateBucket`
   - `s3:ListBucket`
   - `s3:PutBucketVersioning`
   - `s3:PutEncryptionConfiguration`
   - `s3:PutBucketPublicAccessBlock`
   - `s3:PutObject`
   - `s3:GetObject`
   - `s3:DeleteObject`

3. **DynamoDB**
   - `dynamodb:CreateTable`
   - `dynamodb:DescribeTable`
   - `dynamodb:PutItem`
   - `dynamodb:GetItem`
   - `dynamodb:DeleteItem`

### For Terraform Deployment:

4. **Lambda**
   - `lambda:CreateFunction`
   - `lambda:UpdateFunctionCode`
   - `lambda:UpdateFunctionConfiguration`
   - `lambda:GetFunction`
   - `lambda:DeleteFunction`

5. **API Gateway**
   - `apigateway:*` (for creating and managing API Gateway)

6. **IAM**
   - `iam:CreateRole`
   - `iam:AttachRolePolicy`
   - `iam:GetRole`
   - `iam:PassRole`
   - `iam:PutRolePolicy`

## Option 1: Attach AWS Managed Policies (Easiest)

Attach these AWS-managed policies to your `ceu_tracker` user:

```
- AmazonEC2ContainerRegistryFullAccess
- AmazonS3FullAccess
- AmazonDynamoDBFullAccess
- AWSLambda_FullAccess
- AmazonAPIGatewayAdministrator
- IAMFullAccess (or a more restricted policy for role creation)
```

### How to Attach Managed Policies:

1. Go to AWS Console → IAM → Users → ceu_tracker
2. Click "Add permissions" → "Attach policies directly"
3. Search for and select each policy above
4. Click "Next" then "Add permissions"

## Option 2: Create Custom Policy (More Secure)

Create a custom policy with only the permissions needed:

```json
{
    "Version": "2012-10-17",
    "Statement": [
        {
            "Sid": "ECRPermissions",
            "Effect": "Allow",
            "Action": [
                "ecr:CreateRepository",
                "ecr:DescribeRepositories",
                "ecr:PutImageScanningConfiguration",
                "ecr:BatchCheckLayerAvailability",
                "ecr:GetDownloadUrlForLayer",
                "ecr:BatchGetImage",
                "ecr:PutImage",
                "ecr:InitiateLayerUpload",
                "ecr:UploadLayerPart",
                "ecr:CompleteLayerUpload",
                "ecr:GetAuthorizationToken"
            ],
            "Resource": "*"
        },
        {
            "Sid": "S3Permissions",
            "Effect": "Allow",
            "Action": [
                "s3:CreateBucket",
                "s3:ListBucket",
                "s3:GetBucketLocation",
                "s3:PutBucketVersioning",
                "s3:PutEncryptionConfiguration",
                "s3:PutBucketPublicAccessBlock",
                "s3:PutBucketWebsite",
                "s3:PutBucketPolicy",
                "s3:PutObject",
                "s3:GetObject",
                "s3:DeleteObject"
            ],
            "Resource": [
                "arn:aws:s3:::ceu-tracker-*",
                "arn:aws:s3:::ceu-tracker-*/*"
            ]
        },
        {
            "Sid": "DynamoDBPermissions",
            "Effect": "Allow",
            "Action": [
                "dynamodb:CreateTable",
                "dynamodb:DescribeTable",
                "dynamodb:PutItem",
                "dynamodb:GetItem",
                "dynamodb:DeleteItem",
                "dynamodb:Scan",
                "dynamodb:Query",
                "dynamodb:UpdateItem",
                "dynamodb:UpdateTable"
            ],
            "Resource": "arn:aws:dynamodb:us-east-2:989232581535:table/ceu-tracker-*"
        },
        {
            "Sid": "LambdaPermissions",
            "Effect": "Allow",
            "Action": [
                "lambda:CreateFunction",
                "lambda:UpdateFunctionCode",
                "lambda:UpdateFunctionConfiguration",
                "lambda:GetFunction",
                "lambda:DeleteFunction",
                "lambda:PublishVersion",
                "lambda:ListVersionsByFunction",
                "lambda:GetFunctionConfiguration"
            ],
            "Resource": "arn:aws:lambda:us-east-2:989232581535:function:ceu-tracker-*"
        },
        {
            "Sid": "APIGatewayPermissions",
            "Effect": "Allow",
            "Action": [
                "apigateway:*"
            ],
            "Resource": "*"
        },
        {
            "Sid": "IAMPermissions",
            "Effect": "Allow",
            "Action": [
                "iam:CreateRole",
                "iam:GetRole",
                "iam:PassRole",
                "iam:AttachRolePolicy",
                "iam:PutRolePolicy",
                "iam:DeleteRole",
                "iam:DeleteRolePolicy",
                "iam:DetachRolePolicy"
            ],
            "Resource": "arn:aws:iam::989232581535:role/ceu-tracker-*"
        }
    ]
}
```

### How to Create and Attach Custom Policy:

1. Go to AWS Console → IAM → Policies
2. Click "Create policy"
3. Click "JSON" tab
4. Paste the policy above
5. Click "Next: Tags" → "Next: Review"
6. Name it: `CEUTrackerDeploymentPolicy`
7. Click "Create policy"
8. Go to IAM → Users → ceu_tracker
9. Click "Add permissions" → "Attach policies directly"
10. Search for `CEUTrackerDeploymentPolicy`
11. Click "Next" → "Add permissions"

## Verify Permissions

After adding permissions, verify by running:

```bash
cd /home/jay/Projects/Claude/ceu-tracker
./scripts/setup-aws.sh
```

## Security Best Practices

1. Use the custom policy (Option 2) for production
2. Consider using separate IAM users for dev/staging/prod
3. Enable MFA on your AWS account
4. Regularly audit and rotate credentials
5. Use AWS Organizations and SCPs for additional security layers

## Troubleshooting

If you still get permission errors:
- Wait a few minutes for IAM changes to propagate
- Ensure you're using the correct AWS region (us-east-2)
- Check CloudTrail logs for detailed error information
- Verify your account isn't hitting service quotas
