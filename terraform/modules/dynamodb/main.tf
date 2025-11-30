# Users table
resource "aws_dynamodb_table" "users" {
  name           = "${var.project_name}-users-${var.environment}"
  billing_mode   = "PAY_PER_REQUEST"
  hash_key       = "user_id"

  attribute {
    name = "user_id"
    type = "S"
  }

  attribute {
    name = "email"
    type = "S"
  }

  global_secondary_index {
    name            = "email-index"
    hash_key        = "email"
    projection_type = "ALL"
  }

  tags = {
    Name = "${var.project_name}-users-${var.environment}"
  }
}

# Certifications table
resource "aws_dynamodb_table" "certifications" {
  name           = "${var.project_name}-certifications-${var.environment}"
  billing_mode   = "PAY_PER_REQUEST"
  hash_key       = "certification_id"

  attribute {
    name = "certification_id"
    type = "S"
  }

  attribute {
    name = "user_id"
    type = "S"
  }

  global_secondary_index {
    name            = "user-index"
    hash_key        = "user_id"
    projection_type = "ALL"
  }

  tags = {
    Name = "${var.project_name}-certifications-${var.environment}"
  }
}

# CEUs table
resource "aws_dynamodb_table" "ceus" {
  name           = "${var.project_name}-ceus-${var.environment}"
  billing_mode   = "PAY_PER_REQUEST"
  hash_key       = "ceu_id"

  attribute {
    name = "ceu_id"
    type = "S"
  }

  attribute {
    name = "user_id"
    type = "S"
  }

  attribute {
    name = "certification_id"
    type = "S"
  }

  global_secondary_index {
    name            = "user-index"
    hash_key        = "user_id"
    projection_type = "ALL"
  }

  global_secondary_index {
    name            = "certification-index"
    hash_key        = "certification_id"
    projection_type = "ALL"
  }

  tags = {
    Name = "${var.project_name}-ceus-${var.environment}"
  }
}
