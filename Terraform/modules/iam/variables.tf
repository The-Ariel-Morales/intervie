variable "project_name" {
  description = "The name of the project, used for naming IAM resources."
  type        = string
}

variable "s3_bucket_arn" {
  description = "The ARN of the S3 bucket that the EC2 instance needs access to."
  type        = string
}

