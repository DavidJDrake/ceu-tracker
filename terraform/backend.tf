# Terraform Backend Configuration

terraform {
  backend "s3" {
    bucket         = "ceu-tracker-terraform-state"
    key            = "global/terraform.tfstate"
    region         = "us-east-2"
    dynamodb_table = "ceu-tracker-terraform-locks"
    encrypt        = true
  }
}
