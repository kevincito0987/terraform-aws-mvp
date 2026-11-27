terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

resource "aws_instance" "lab_instances" {
  count = var.instance_count

  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  associate_public_ip_address = true

  tags = {
    Name      = "${var.vpc_name}-ec2-${count.index + 1}"
    ManagedBy = "Terraform"
    Project   = "epam-devops-cloud-iac"
    Task      = "task-3"
  }
}