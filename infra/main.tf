terraform {
  required_version = ">= 1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 4.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

module "vpc" {
  source = "./vpc"
}

module "ecr" {
  source = "./ecr"
}

module "eks" {
  source = "./eks"
}

output "cluster_name" {
  value = module.eks.cluster_name
}

output "ecr_repository" {
  value = aws_ecr_repository.bookstore.repository_url
}
