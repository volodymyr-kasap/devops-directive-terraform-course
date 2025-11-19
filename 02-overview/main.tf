terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

# 1. VPC
resource "aws_vpc" "example" {
  cidr_block = "10.0.0.0/16"
}

# 2. Subnet
resource "aws_subnet" "example" {
  vpc_id     = aws_vpc.example.id
  cidr_block = "10.0.1.0/24"
}

# 3. SG (required)
resource "aws_security_group" "example" {
  vpc_id = aws_vpc.example.id
  name   = "sg"
  
  egress {
    protocol   = "-1"
    from_port  = 0
    to_port    = 0
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# 4. EC2
resource "aws_instance" "example" {
  ami           = "ami-0cae6d6fe6048ca2c"
  instance_type = "t2.micro"
  subnet_id     = aws_subnet.example.id
  vpc_security_group_ids = [aws_security_group.example.id]
}
