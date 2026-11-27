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
  subnet_id                   = var.subnet_ids[count.index % length(var.subnet_ids)]
  associate_public_ip_address = true

  tags = {
    Name      = "${var.vpc_name}-ec2-${count.index + 1}"
    ManagedBy = "Terraform"
    Project   = "epam-devops-cloud-iac"
    Task      = "task-3"
  }
}

resource "aws_security_group" "elb_sg" {
  count = var.elb_security_group_id == "" ? 1 : 0

  name        = "${var.vpc_name}-classic-elb-sg"
  description = "Allow HTTP traffic to Classic Load Balancer"
  vpc_id      = var.vpc_id

  ingress {
    description = "HTTP from Internet"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name      = "${var.vpc_name}-classic-elb-sg"
    ManagedBy = "Terraform"
    Project   = "epam-devops-cloud-iac"
    Task      = "task-4"
  }
}

resource "aws_elb" "lab_elb" {
  name            = "${var.vpc_name}-classic-elb"
  subnets         = var.subnet_ids
  security_groups = [var.elb_security_group_id != "" ? var.elb_security_group_id : aws_security_group.elb_sg[0].id]
  instances       = aws_instance.lab_instances[*].id

  listener {
    instance_port     = 80
    instance_protocol = "HTTP"
    lb_port           = 80
    lb_protocol       = "HTTP"
  }

  health_check {
    healthy_threshold   = 2
    unhealthy_threshold = 2
    timeout             = 3
    target              = "HTTP:80/"
    interval            = 30
  }

  cross_zone_load_balancing   = true
  idle_timeout                = 60
  connection_draining         = true
  connection_draining_timeout = 300

  tags = {
    Name      = "${var.vpc_name}-classic-elb"
    ManagedBy = "Terraform"
    Project   = "epam-devops-cloud-iac"
    Task      = "task-4"
  }
}