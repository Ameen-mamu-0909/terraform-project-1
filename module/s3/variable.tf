variable "bucket_name" {
  type    = string
  default = "ameen-terraform-bucket-2026"
}

variable "project_name" {
  type = string
  default = "Terraform-Module"
}

variable "environment" {
  type = string
  default = "dev"
}

variable "s3_tags" {
  type = map(string)
  default = {}
}