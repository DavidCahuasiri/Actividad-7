terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
    }
  }
}

provider "aws" {
  region = var.region
}

data "aws_vpc" "default" {
  default = true
}

data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

# Módulo para instancias web
module "webservers" {
  source            = "./modules/webserver"
  for_each          = { web1 = "Web1", web2 = "Web2" }
  ami               = var.ami
  instance_type     = var.instance_type
  key_name          = var.key_name
  name              = each.value
  db_password       = var.db_password
  subnet_id         = element(data.aws_subnets.default.ids, 0)
  security_group_id = var.security_group_id
}

