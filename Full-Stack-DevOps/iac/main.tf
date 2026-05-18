# Terraform block

# This block tells terraform:
# 1. Which providers are required
# 2. Where to download them from
# 3. Which version to use

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.43.0"
    }
  }
}

# Provider configuration
# This tells Terraform: 
# - Which cloud to talk to (AWS)
# - Which region to create resources in

provider "aws" {
    region = "us-east-1"
}

# Resource block
# This block defines an AWS EC2 instance

resource "aws_instance" "demo_ec2" {
    ami = "ami-0ed094fb1304fd857"
    instance_type = "t3.micro"
    subnet_id = "subnet-04f13a4993d6c8da4"

    tags = {
        Name = "terraform-demo"
    }
}