variable "bucket_name" {
  description = "S3 bucket for Terraform state"
  type        = string
}

variable "region" {
  type    = string
  default = "eu-west-2"
}