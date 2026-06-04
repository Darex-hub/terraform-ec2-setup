provider "aws" {
region = "us-east-1"
}

#creating vpc

resource "aws_vpc" "darexvpc" {
 cidr_block = "10.0.0.0/16"
 instance_tenancy = "default"
 tags = {
   Name = "darexx"
 }
}

#creating s3 bucket

resource "aws_s3_bucket" "darexyy_bucket" {
  bucket = "darex-demo-bucket"
}

#creating ec2 instance

data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}

resource "aws_instance" "darex_ec2" {
  ami           = data.aws_ami.amazon_linux.id
  instance_type = "t2.micro"

  tags = {
    Name = "darex-ec2-instance"
  }
}

