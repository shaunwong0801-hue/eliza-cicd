# Your account ID makes the bucket name globally unique
data "aws_caller_identity" "current" {}

resource "aws_s3_bucket" "photos" {
  bucket = "${var.project}-${var.env}-photos-${data.aws_caller_identity.current.account_id}"

  # Practice setting: lets "terraform destroy" delete the bucket even with the photo inside
  force_destroy = true
}

# Private bucket: only the Lambda role can read it
resource "aws_s3_bucket_public_access_block" "photos" {
  bucket = aws_s3_bucket.photos.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
