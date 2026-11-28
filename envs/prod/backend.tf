terraform {
  backend "s3" {
    bucket       = "sw7-eliza-tfstate-2811" # <-- CHANGE to your state bucket name
    key          = "prod/terraform.tfstate"
    region       = "ap-southeast-1"
    use_lockfile = true # lock file in S3, no DynamoDB needed
  }
}
