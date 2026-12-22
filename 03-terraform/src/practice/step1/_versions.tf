terraform {
  required_version = ">= 1.11.4"

  required_providers {
    aws = {
      version = ">= 6.6.0"
      source  = "hashicorp/aws"
    }
  }
}

provider "aws" {
  region = "ap-northeast-1"

  default_tags {
    tags = {
      Owner = var.name
    }
  }
}
