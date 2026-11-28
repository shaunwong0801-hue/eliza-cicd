provider "aws" {
  region = var.region

  # Added to every resource automatically
  default_tags {
    tags = {
      Project   = var.project
      Env       = var.env
      ManagedBy = "terraform"
    }
  }
}

locals {
  azs = ["${var.region}a", "${var.region}b"]
}

module "vpc" {
  source       = "../../modules/vpc"
  project      = var.project
  env          = var.env
  region       = var.region
  vpc_cidr     = var.vpc_cidr
  subnet_cidrs = var.subnet_cidrs
  azs          = local.azs
}

module "security" {
  source            = "../../modules/security"
  project           = var.project
  env               = var.env
  vpc_id            = module.vpc.vpc_id
  s3_prefix_list_id = module.vpc.s3_prefix_list_id
}

module "s3" {
  source  = "../../modules/s3"
  project = var.project
  env     = var.env
}

module "lambda" {
  source             = "../../modules/lambda"
  project            = var.project
  env                = var.env
  source_dir         = "${path.root}/../../app"
  bucket_name        = module.s3.bucket_name
  bucket_arn         = module.s3.bucket_arn
  photo_key          = var.photo_key
  subnet_ids         = module.vpc.subnet_ids
  security_group_ids = [module.security.lambda_sg_id]
}
