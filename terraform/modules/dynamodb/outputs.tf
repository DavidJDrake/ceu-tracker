output "table_names" {
  description = "Map of DynamoDB table names"
  value = {
    users          = aws_dynamodb_table.users.name
    certifications = aws_dynamodb_table.certifications.name
    ceus           = aws_dynamodb_table.ceus.name
  }
}

output "table_arns" {
  description = "Map of DynamoDB table ARNs"
  value = {
    users          = aws_dynamodb_table.users.arn
    certifications = aws_dynamodb_table.certifications.arn
    ceus           = aws_dynamodb_table.ceus.arn
  }
}
