variable "aws_region" {
  description = "AWS region for resources"
  type        = string
  default     = "us-east-2"
}

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "ceu-tracker"
}

variable "ecr_repository_url" {
  description = "ECR repository URL for Lambda container images"
  type        = string
}
