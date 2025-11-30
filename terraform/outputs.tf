output "frontend_bucket_name" {
  description = "S3 bucket name for frontend hosting"
  value       = module.frontend.bucket_name
}

output "frontend_bucket_website_endpoint" {
  description = "Website endpoint for S3 bucket"
  value       = module.frontend.website_endpoint
}

output "api_gateway_url" {
  description = "API Gateway endpoint URL"
  value       = module.api_gateway.api_endpoint
}

output "dynamodb_table_names" {
  description = "DynamoDB table names"
  value       = module.database.table_names
}

output "lambda_function_names" {
  description = "Lambda function names"
  value       = module.lambda_functions.function_names
}
