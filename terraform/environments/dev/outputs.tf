output "frontend_bucket_name" {
  description = "S3 bucket name for frontend hosting"
  value       = module.infrastructure.frontend_bucket_name
}

output "frontend_bucket_website_endpoint" {
  description = "Website endpoint for S3 bucket"
  value       = module.infrastructure.frontend_bucket_website_endpoint
}

output "api_gateway_url" {
  description = "API Gateway endpoint URL"
  value       = module.infrastructure.api_gateway_url
}

output "dynamodb_table_names" {
  description = "DynamoDB table names"
  value       = module.infrastructure.dynamodb_table_names
}

output "lambda_function_names" {
  description = "Lambda function names"
  value       = module.infrastructure.lambda_function_names
}
