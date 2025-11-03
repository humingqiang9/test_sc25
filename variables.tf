# Terraform variables for user input

variable "instance_name" {
  description = "Name of the instance"
  type        = string
  default     = "my-instance"
}

variable "instance_count" {
  description = "Number of instances to create"
  type        = number
  default     = 1
}

variable "instance_type" {
  description = "Type of instance to create"
  type        = string
  default     = "t2.micro"
}

variable "tags" {
  description = "Map of tags to apply to resources"
  type        = map(string)
  default = {
    Environment = "dev"
    Project     = "demo"
  }
}

variable "security_groups" {
  description = "List of security group IDs"
  type        = list(string)
  default     = ["sg-12345678"]
}

variable "enable_monitoring" {
  description = "Whether to enable detailed monitoring"
  type        = bool
  default     = true
}