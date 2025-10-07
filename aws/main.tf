module "s3" {
  source      = "./modules/s3"
  bucket_name = "fundamentals-iac"
  s3_tags = {
    Iac = true
  }
}

module "cloudfront" {
  source             = "./modules/cloudfront"
  bucket_origin_id   = module.s3.bucket_origin_id
  bucket_domain_name = module.s3.bucket_domain_name
  cdn_price_class    = "PriceClass_200"
  cdn_tags = {
    Iac = true
  }

  depends_on = [module.s3]
}

/*module "sqs" {
  source     = "terraform-aws-modules/sqs/aws"
  name       = "fundamentals-sqs"
  create_dlq = true

  tags = {
    Iac = true
  }
}*/
