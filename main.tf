terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.9.0"
    }
  }
}

provider "aws" {
  region = "ap-northeast-1"
}

module "networking" {
  source              = "./modules/networking"
  vpc_cidr            = "192.168.0.0/16"
  azs                 = ["ap-northeast-1a", "ap-northeast-1c"]
  public_subnet_cidrs = ["192.168.10.0/24", "192.168.11.0/24"]
  private_subnet_cidrs= ["192.168.20.0/24", "192.168.21.0/24"]
}
