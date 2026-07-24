terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "us-east-1"
}

# Create S3 bucket
resource "aws_s3_bucket" "first_bucket" {
  bucket = "techtutorialswithsam-bucket"

  tags = {
    Name        = "My bucket 2.0"
    Environment = "Dev"
  }
}