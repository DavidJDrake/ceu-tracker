# Staging Environment Configuration

terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Uncomment after creating S3 bucket and DynamoDB table
  # backend "s3" {
  #   bucket         = "ceu-tracker-terraform-state"
  #   key            = "staging/terraform.tfstate"
  #   region         = "us-east-2"
  #   dynamodb_table = "ceu-tracker-terraform-locks"
  #   encrypt        = true
  # }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "ceu-tracker"
      Environment = "staging"
      ManagedBy   = "Terraform"
    }
  }
}

# Use the parent modules
module "infrastructure" {
  source = "../.."

  aws_region         = var.aws_region
  environment        = "staging"
  project_name       = var.project_name
  ecr_repository_url = var.ecr_repository_url
}
