provider "aws" {
  region = "us-east-1"

  # Optional: Assume a dedicated test/sandbox IAM role
  assume_role {
    role_arn     = "arn:aws:iam::123456789012:role/TerraformTestRole"
    session_name = "TerraformTestSession"
  }

  # Optional: Tag all test resources for easy identification and cleanup
  default_tags {
    tags = {
      Environment = "Test"
      ManagedBy   = "TerraformTest"
    }
  }
}

