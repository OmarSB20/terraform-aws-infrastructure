#dev
#terraform init -backend-config="key=dev/terraform.tfstate"
terraform {
  backend "s3" {
    bucket         = "tf-iac-backup"
    region         = "us-west-1"
    dynamodb_table = "tf-iac-backup-locks"
    encrypt        = true
  }
}

provider "aws" {
  region = var.region
}

locals {
  ami    = var.ubuntu_ami[var.region]
}

data "aws_subnet" "public_subnet" {
  for_each = var.servers

  availability_zone = "${var.region}${each.value.az}"
}

module "instance-EC2" {
  source = "../../modules/instance-EC2"

  server_port   = var.server_port
  instance_type = var.instance_type
  ami_id        = local.ami
  servers = {
    for serv_id, server_data in var.servers:
    serv_id => { 
        name        = server_data.name
        subnet_id   = data.aws_subnet.public_subnet[serv_id].id
    }
  }
  environment = var.environment
}

module "loadBalancer" {
    source = "../../modules/loadBalancer"

    subnet_ids      = [for subnet in data.aws_subnet.public_subnet: subnet.id]
    instance_ids    = module.instance-EC2.instance_ids
    lb_port         = var.lb_port
    server_port     = var.server_port
    environment      = var.environment
}