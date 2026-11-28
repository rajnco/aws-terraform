terraform {
  required_version = ">= 1.0.0"
  cloud {
    organization = "rajnco"
    workspaces {
      name = "aws-terraform"
    }
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}
