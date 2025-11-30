# Terraform Backend Configuration
# Uncomment after creating the S3 bucket and DynamoDB table

# terraform {
#   backend "s3" {
#     bucket         = "ceu-tracker-terraform-state"
#     key            = "global/terraform.tfstate"
#     region         = "us-east-2"
#     dynamodb_table = "ceu-tracker-terraform-locks"
#     encrypt        = true
#   }
# }
