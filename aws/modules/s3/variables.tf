variable "bucket_name" {
  type        = string
  description = "Bucket name"
}

variable "s3_tags" {
  type        = map(string)
  default     = {}
  description = "S3 tags"
}
