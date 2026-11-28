variable "project" {
  type = string
}

variable "env" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "s3_prefix_list_id" {
  description = "Prefix list ID of the S3 gateway endpoint"
  type        = string
}
