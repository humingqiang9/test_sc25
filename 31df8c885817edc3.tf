# Terraform variables file with random name as requested

variable "project_name" {
  description = "Name of the project"
  type        = string
}

variable "environment" {
  description = "Environment name (e.g., dev, staging, prod)"
  type        = string
  default     = "dev"
}

variable "region" {
  description = "Cloud region to deploy resources"
  type        = string
  default     = "us-east-1"
}

variable "instance_size" {
  description = "Size of the instances to create"
  type        = string
  default     = "small"
}

variable "backup_enabled" {
  description = "Whether to enable automatic backups"
  type        = bool
  default     = false
}