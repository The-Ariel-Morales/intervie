variable "project_name" {
  description = "A name for the project, which will be used to tag all resources."
  type        = string
  default     = "TerraformInterview"
}

variable "aws_region" {
  description = "The AWS region where all resources will be deployed."
  type        = string
  default     = "us-east-1"
}

variable "ec2_instance_type" {
  description = "The instance type for the EC2 machine."
  type        = string
  default     = "t2.micro"
}

