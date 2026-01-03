terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.12.0"
    }
  }
}

provider "aws" {
    region     = "ap-south-1"
}

# main vpc creation
resource "aws_vpc" "my-vpc" {
  cidr_block       = "10.0.0.0/16"
  instance_tenancy = "default"

  tags = {
    Name = "Terra-vpc"
  }
}

#PUBLIC SUBNET CREATION
resource "aws_subnet" "pubsub" {
  vpc_id     = aws_vpc.my-vpc.id
  cidr_block = "10.0.1.0/24"

  tags = {
    Name = "Terra-Public-Subnet"
  }
}

#PRIVATE SUBNET CREATION
resource "aws_subnet" "prisub" {
  vpc_id     = aws_vpc.my-vpc.id
  cidr_block = "10.0.2.0/24"

  tags = {
    Name = "Terra-Private-Subnet"
  }
}

#s3 BUCKET
resource "aws_s3_bucket" "s3" {
  bucket = "my-tf-test-bucket-2404"

  tags = {
    Name        = "My bucket"
    Environment = "Dev"
  }
}