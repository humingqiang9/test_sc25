# Terraform configuration for a virtual machine
terraform {
  required_providers {
    # Example using a common provider like AWS
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Define variables
variable "instance_type" {
  description = "The type of instance to provision"
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "The AMI ID for the virtual machine"
  type        = string
  default     = "ami-0c55b159cbfafe1d0" # Amazon Linux 2 AMI
}

variable "key_name" {
  description = "Name of the AWS key pair"
  type        = string
  default     = "my-key-pair"
}

# Virtual Machine resource
resource "aws_instance" "vm" {
  ami           = var.ami_id
  instance_type = var.instance_type
  key_name      = var.key_name

  tags = {
    Name = "terraform-vm"
  }
}

# Output the instance ID
output "instance_id" {
  description = "ID of the created instance"
  value       = aws_instance.vm.id
}