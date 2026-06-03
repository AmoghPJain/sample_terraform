provider "aws" {
  region = "us-east-1"
}

terraform {
  required_version = ">= 1.4.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0" # set to a version >= the one that created the state
    }
  }


backend "s3" {
    bucket = "amogh-s3bucket"
    key = "devjune2026.tfstate"
    region = "us-east-1"
    }
}