terraform {
  required_providers {
    aws = { source = "hashicorp/aws", version = "6.75.0" }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "state_bucket" {
  bucket = "abhay-devops-bucket-12"
}

resource "aws_secretsmanager_secret" "abhay-secret-manager" {
  name = "my-secret-manager-1"
}

