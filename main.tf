terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}
provider "aws" {
  shared_credentials_files = [var.creds_file]
  region                   = "us-west-2"
}
variable "creds_file" {
  description = "Path to your AWS credentials file, e.g. ~/.aws/credentials"
  type        = string
}
# Replace these with real IDs (or convert to variables if you prefer)
variable "subnet_id" {
  description = "Subnet ID where the instance will be launched"
  type        = string
}
variable "security_group_ids" {
  description = "List of security group IDs to attach to the instance"
  type        = list(string)
}
resource "aws_instance" "docker_server" {
  ami                         = "resolve:ssm:/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
  instance_type               = "t3.medium"
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = var.security_group_ids
  tags = {
    Name = "DockerServer"
  }
  # Terraform 0.12+ doesn't need ${...} for functions
  user_data = file("init.sh")
}
