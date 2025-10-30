{\rtf1}terraform {
  backend "s3" {
    bucket         = var.tfstate_bucket
    key            = "${var.environment}/ssm-maintenance/terraform.tfstate"
    region         = var.aws_region
    dynamodb_table = var.tfstate_lock_table
    encrypt        = true
  }
  required_version = ">= 1.2.0"
}
