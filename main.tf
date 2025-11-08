terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.region
}

data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical
  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }
}

resource "random_id" "rand" {
  byte_length = 4
}

resource "aws_key_pair" "thejus_key" {
  key_name   = "thejus-key-${random_id.rand.hex}"
  public_key = file(var.ssh_public_key_path)
}

data "aws_vpc" "default" {
  default = true
}

resource "aws_security_group" "thejus_sg" {
  name        = "thejus-sg"
  description = "Allow SSH and Thejus app port"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.allowed_ssh_cidr]
  }

  ingress {
    description = "Flask App"
    from_port   = var.host_port
    to_port     = var.host_port
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "thejus-sg"
  }
}

resource "aws_instance" "thejus_ec2" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  key_name               = aws_key_pair.thejus_key.key_name
  vpc_security_group_ids = [aws_security_group.thejus_sg.id]

  tags = {
    Name = "Thejus-EC2"
  }
}