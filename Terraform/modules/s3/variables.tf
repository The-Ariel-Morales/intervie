variable "project_name" {
  description = "The name of the project, used for tagging the S3 bucket."
  type        = string
}

variable "aws_region" {
  description = "The AWS region where the S3 bucket will be created."
  type        = string
}

