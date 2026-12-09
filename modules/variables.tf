variable "environment" {
  description = "Deployment environment (test, prod)"
  type        = string
  validation {
    condition     = contains(["test", "prod"], var.environment)
    error_message = "Environment must be test, or prod."
  }
  default     = "test"
}

variable "tags" {
  description = "Default tags applied to all supported resources"
  type        = map(string)
  default     = {}
}

variable "aws_region" {
  description = "AWS region where resources will be provisioned"
  type        = string
  default     = "eu-central-1"
}

variable "availability_zones" {
  description = "List of availability zones for high availability"
  type        = list(string)
  default     = ["eu-central-1a", "eu-central-1b"]
}

variable "instance_type" {
  description = "Compute size for virtual machines or instances"
  type        = string
  default     = "t3.micro"
}

variable "desired_capacity" {
  description = "Target number of running instances or containers"
  type        = number
  default     = 2
}

variable "db_username" {
  description = "Master username for the database"
  type        = string
  sensitive   = true
}

variable "db_password" {
  description = "Master password for the database"
  type        = string
  sensitive   = true
}
