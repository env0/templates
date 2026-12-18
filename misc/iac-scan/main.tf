terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Plans without AWS credentials. This folder only feeds env0's IaC scan e2e test: never apply it.
provider "aws" {
  region                      = "us-east-1"
  access_key                  = "plan-only"
  secret_key                  = "plan-only"
  skip_credentials_validation = true
  skip_requesting_account_id  = true
  skip_metadata_api_check     = true
}

# Fails CKV_AWS_24: SSH open to the internet.
resource "aws_security_group" "ssh_open_to_the_world" {
  name        = "iac-scan-e2e-ssh-open"
  description = "SSH from anywhere"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
