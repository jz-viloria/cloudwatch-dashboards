provider "aws" {
  region = var.region

  # Optional: Specify profile if using named profiles
  # profile = "your-aws-profile"

  # Optional: Specify credentials explicitly (not recommended for production)
  # access_key = "your-access-key"
  # secret_key = "your-secret-key"

  default_tags {
    tags = merge(
      {
        Environment = var.environment
        ManagedBy   = "Terraform"
        Project     = "YJIT-Monitoring"
      },
      var.tags
    )
  }
}

