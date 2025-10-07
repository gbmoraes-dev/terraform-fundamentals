variable "bucket_domain_name" {
  type        = string
  description = "Bucket domain name"
}

variable "bucket_origin_id" {
  type        = string
  description = "Bucket origin id"
}

variable "cdn_price_class" {
  type        = string
  default     = "PriceClass_200"
  description = "CDN price class"
}

variable "cdn_tags" {
  type        = map(string)
  default     = {}
  description = "CDN tags"
}
