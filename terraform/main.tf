terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"
    }

    local = {
      source  = "hashicorp/local"
      version = "1.4.0"
    }
  }

  backend "s3" {
    bucket = "abhay-devops-bucket-1"
    key = "dev/terraform.tfstate"
    region = "us-east-1"
    
  }
}

provider "aws" {
  # Credentials are loaded from environment variables or AWS config file
  # AWS_ACCESS_KEY_ID and AWS_SECRET_ACCESS_KEY should be set in the environment
  region = local.region
  
}



provider "azurerm" {
  # Configuration options
}

resource "local_file" "abhay" {
  filename        = "${path.module}/abhay.txt"
  content         = local.content
  file_permission = 0644
}
resource "local_file" "test" {
  filename        = "${path.module}/test1.txt"
  content         = local_file.abhay.content
  file_permission = 0644
}



locals {
content = "hi dear how are you"
region = "us-east-1"
}