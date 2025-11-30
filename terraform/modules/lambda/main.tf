# IAM role for Lambda functions
resource "aws_iam_role" "lambda_execution" {
  name = "${var.project_name}-lambda-execution-${var.environment}"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "lambda.amazonaws.com"
        }
      }
    ]
  })
}

# Attach basic Lambda execution policy
resource "aws_iam_role_policy_attachment" "lambda_basic" {
  role       = aws_iam_role.lambda_execution.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

# DynamoDB access policy
resource "aws_iam_role_policy" "lambda_dynamodb" {
  name = "${var.project_name}-lambda-dynamodb-${var.environment}"
  role = aws_iam_role.lambda_execution.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "dynamodb:GetItem",
          "dynamodb:PutItem",
          "dynamodb:UpdateItem",
          "dynamodb:DeleteItem",
          "dynamodb:Query",
          "dynamodb:Scan"
        ]
        Resource = "arn:aws:dynamodb:*:*:table/${var.project_name}-*-${var.environment}"
      }
    ]
  })
}

# Auth Lambda function
resource "aws_lambda_function" "auth" {
  function_name = "${var.project_name}-auth-${var.environment}"
  role          = aws_iam_role.lambda_execution.arn
  package_type  = "Image"
  image_uri     = "${var.ecr_repository}:auth-latest"
  timeout       = 30
  memory_size   = 512

  environment {
    variables = {
      ENVIRONMENT        = var.environment
      USERS_TABLE        = var.db_table_names["users"]
    }
  }
}

# Users Lambda function
resource "aws_lambda_function" "users" {
  function_name = "${var.project_name}-users-${var.environment}"
  role          = aws_iam_role.lambda_execution.arn
  package_type  = "Image"
  image_uri     = "${var.ecr_repository}:users-latest"
  timeout       = 30
  memory_size   = 512

  environment {
    variables = {
      ENVIRONMENT        = var.environment
      USERS_TABLE        = var.db_table_names["users"]
    }
  }
}

# Certifications Lambda function
resource "aws_lambda_function" "certifications" {
  function_name = "${var.project_name}-certifications-${var.environment}"
  role          = aws_iam_role.lambda_execution.arn
  package_type  = "Image"
  image_uri     = "${var.ecr_repository}:certifications-latest"
  timeout       = 30
  memory_size   = 512

  environment {
    variables = {
      ENVIRONMENT            = var.environment
      CERTIFICATIONS_TABLE   = var.db_table_names["certifications"]
    }
  }
}

# CEUs Lambda function
resource "aws_lambda_function" "ceus" {
  function_name = "${var.project_name}-ceus-${var.environment}"
  role          = aws_iam_role.lambda_execution.arn
  package_type  = "Image"
  image_uri     = "${var.ecr_repository}:ceus-latest"
  timeout       = 30
  memory_size   = 512

  environment {
    variables = {
      ENVIRONMENT        = var.environment
      CEUS_TABLE         = var.db_table_names["ceus"]
    }
  }
}
