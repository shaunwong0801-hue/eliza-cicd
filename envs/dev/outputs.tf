output "website_url" {
  description = "Open this in your browser"
  value       = module.lambda.function_url
}

output "photo_bucket" {
  description = "Upload the photo here"
  value       = module.s3.bucket_name
}
