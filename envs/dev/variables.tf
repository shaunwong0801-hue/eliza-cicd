variable "project" {
  description = "Project name"
  type        = string
  default     = "eliza-cicd"
}

variable "env" {
  description = "Environment name"
  type        = string

  validation {
    condition     = contains(["dev", "prod"], var.env)
    error_message = "env must be dev or prod."
  }
}

variable "region" {
  description = "AWS region"
  type        = string
  default     = "ap-southeast-1"
}

variable "vpc_cidr" {
  description = "VPC CIDR range"
  type        = string
}

variable "subnet_cidrs" {
  description = "Private subnet CIDRs, one per AZ"
  type        = list(string)
}

variable "photo_key" {
  description = "Photo file name in the S3 bucket"
  type        = string
  default     = "eliza.jpg"
}
