provider "aws" {
  region  = var.aws_region
  profile = "terraform"

  default_tags {
    tags = {
      Project     = "aws-cloud-architecture"
      Environment = var.environment
      ManagedBy   = "Terraform"
      Owner       = "Robel"
    }
  }
}