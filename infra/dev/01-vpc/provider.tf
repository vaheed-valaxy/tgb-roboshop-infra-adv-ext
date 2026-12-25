terraform {

  # Minimum Terraform CLI version required
  # required_version = ">= 1.12.0"

  # Required providers and version constraints
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.0"   # "~> 5.0"
    }
  }

  # Remote Backend
  backend "s3" {
    bucket         = "roboshop-dev-tfstate-123"
    key            = "vpc/terraform.tfstate"
    region         = "us-east-1"
    use_lockfile   = true               # Enables native S3 state locking (Terraform 1.10+)
    # encrypt        = true
  }

}

provider "aws" {
  # AWS region to use for all resources to be created in (from variables)
  region = var.region     # "us-east-1"

  # default_tags {
  #   tags = {
  #     Project     = "roboshop"
  #     Env         = "dev"
  #     ManagedBy   = "terraform"
  #   }
  # }
}
