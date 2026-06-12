terraform {
  required_version = ">= 1.0"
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

# Data source for Ubuntu 24.04 LTS AMI
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# Get default VPC
data "aws_vpc" "default" {
  default = true
}

# Get default subnets
data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

# Key pair for SSH access
resource "aws_key_pair" "rke2_key" {
  key_name   = "rke2-cluster-key"
  public_key = var.public_key
}

# Master node
resource "aws_instance" "master" {
  ami                         = data.aws_ami.ubuntu.id
  instance_type               = "m7i-flex.large"
  key_name                    = aws_key_pair.rke2_key.key_name
  vpc_security_group_ids      = [aws_security_group.rke2_master.id]
  subnet_id                   = data.aws_subnets.default.ids[0]
  associate_public_ip_address = true

  root_block_device {
    volume_type = "gp3"
    volume_size = 50
    encrypted   = true
  }

  user_data = templatefile("${path.module}/scripts/master-init.sh", {
    worker_token = random_password.rke2_token.result
  })

  tags = {
    Name = "rke2-master"
    Type = "master"
  }

  lifecycle {
    create_before_destroy = true
  }
}

# Worker node
resource "aws_instance" "worker" {
  ami                         = data.aws_ami.ubuntu.id
  instance_type               = "m7i-flex.large"
  key_name                    = aws_key_pair.rke2_key.key_name
  vpc_security_group_ids      = [aws_security_group.rke2_worker.id]
  subnet_id                   = data.aws_subnets.default.ids[0]
  associate_public_ip_address = true

  root_block_device {
    volume_type = "gp3"
    volume_size = 30
    encrypted   = true
  }

  user_data = templatefile("${path.module}/scripts/worker-init.sh", {
    master_ip    = aws_instance.master.private_ip
    worker_token = random_password.rke2_token.result
  })

  tags = {
    Name = "rke2-worker"
    Type = "worker"
  }

  depends_on = [aws_instance.master]

  lifecycle {
    create_before_destroy = true
  }
}

# Generate random token for RKE2 cluster
resource "random_password" "rke2_token" {
  length  = 32
  special = true
}
