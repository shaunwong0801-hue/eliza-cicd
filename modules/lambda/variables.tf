variable "project" {
  type = string
}

variable "env" {
  type = string
}

variable "source_dir" {
  description = "Folder containing app.py"
  type        = string
}

variable "bucket_name" {
  type = string
}

variable "bucket_arn" {
  type = string
}

variable "photo_key" {
  description = "File name of the photo inside the bucket"
  type        = string
}

variable "subnet_ids" {
  type = list(string)
}

variable "security_group_ids" {
  type = list(string)
}
