variable "project" {
  description = "Project name, used in resource names"
  type        = string
}

variable "env" {
  description = "Environment name (dev or prod)"
  type        = string
}

variable "region" {
  description = "AWS region, needed for the S3 endpoint service name"
  type        = string
}

variable "vpc_cidr" {
  description = "VPC CIDR range, e.g. 172.16.0.0/16"
  type        = string
}

variable "subnet_cidrs" {
  description = "One CIDR per private subnet"
  type        = list(string)
}

variable "azs" {
  description = "One availability zone per subnet (same order as subnet_cidrs)"
  type        = list(string)
}
