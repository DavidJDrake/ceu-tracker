output "function_names" {
  description = "Map of Lambda function names"
  value = {
    auth           = aws_lambda_function.auth.function_name
    users          = aws_lambda_function.users.function_name
    certifications = aws_lambda_function.certifications.function_name
    ceus           = aws_lambda_function.ceus.function_name
  }
}

output "function_arns" {
  description = "Map of Lambda function ARNs"
  value = {
    auth           = aws_lambda_function.auth.arn
    users          = aws_lambda_function.users.arn
    certifications = aws_lambda_function.certifications.arn
    ceus           = aws_lambda_function.ceus.arn
  }
}

output "function_invoke_arns" {
  description = "Map of Lambda function invoke ARNs"
  value = {
    auth           = aws_lambda_function.auth.invoke_arn
    users          = aws_lambda_function.users.invoke_arn
    certifications = aws_lambda_function.certifications.invoke_arn
    ceus           = aws_lambda_function.ceus.invoke_arn
  }
}
