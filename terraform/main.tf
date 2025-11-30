terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Uncomment and configure for remote state
  # backend "s3" {
  #   bucket         = "ceu-tracker-terraform-state"
  #   key            = "terraform.tfstate"
  #   region         = "us-east-1"
  #   dynamodb_table = "terraform-state-lock"
  #   encrypt        = true
  # }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "ceu-tracker"
      Environment = var.environment
      ManagedBy   = "Terraform"
    }
  }
}

# S3 bucket for frontend hosting
module "frontend" {
  source = "./modules/s3"

  bucket_name = "${var.project_name}-frontend-${var.environment}"
  environment = var.environment
}

# DynamoDB tables
module "database" {
  source = "./modules/dynamodb"

  project_name = var.project_name
  environment  = var.environment
}

# Lambda functions
module "lambda_functions" {
  source = "./modules/lambda"

  project_name    = var.project_name
  environment     = var.environment
  ecr_repository  = var.ecr_repository_url
  db_table_names  = module.database.table_names
}

# API Gateway
module "api_gateway" {
  source = "./modules/api-gateway"

  project_name      = var.project_name
  environment       = var.environment
  lambda_functions  = module.lambda_functions.function_arns
}
