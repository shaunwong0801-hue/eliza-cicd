output "vpc_id" {
  value = aws_vpc.this.id
}

output "subnet_ids" {
  value = aws_subnet.private[*].id
}

output "s3_prefix_list_id" {
  description = "AWS-managed list of S3 IP ranges, used by the security group"
  value       = aws_vpc_endpoint.s3.prefix_list_id
}
