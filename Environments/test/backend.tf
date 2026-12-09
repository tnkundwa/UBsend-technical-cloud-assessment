terraform {
  required_version = "~> 1.9"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "eu-central-1"

  assume_role {
    role_arn     = "arn:aws:iam::123456789012:role/TerraformProdRole"
    session_name = "terraform-prod-session"
  }

  default_tags {
    tags = {
      Environment = "test"
      ManagedBy   = "Terraform"
      Temporary = "true" 
    }
  }
}