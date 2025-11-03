# Example Terraform configuration using the variables

terraform {
  required_version = ">= 1.0"
  # Add required providers here as needed
  # Example:
  # required_providers {
  #   aws = {
  #     source  = "hashicorp/aws"
  #     version = "~> 5.0"
  #   }
  # }
}

# Example resource using the variables
output "instance_info" {
  value = {
    name        = var.instance_name
    count       = var.instance_count
    type        = var.instance_type
    monitoring  = var.enable_monitoring
    tags        = var.tags
    security_groups = var.security_groups
  }
}