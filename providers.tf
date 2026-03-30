terraform {
  # Вимога до версії самого Terraform
  required_version = ">= 1.10.0"

  required_providers {
    aws = {
      source = "hashicorp/aws"
      # Фіксація версії провайдера для стабільності
      version = "~> 5.0"
    }
  }
}

# Налаштування провайдера AWS
provider "aws" {
  region = "eu-central-1"
}