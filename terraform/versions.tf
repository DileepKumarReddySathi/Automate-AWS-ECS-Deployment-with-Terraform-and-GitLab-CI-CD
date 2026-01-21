terraform {
  required_version = ">= 1.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    # Replace these with your actual bucket and key
    # You can also use -backend-config during init to avoid hardcoding here
    bucket         = "terraform-state-bucket-placeholder"
    key            = "ecs-demo-app/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    dynamodb_table = "terraform-lock-table-placeholder"
  }
}

provider "aws" {
  region = var.aws_region
}
