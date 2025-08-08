variable "project_name" {
  description = "The name of the project, used for tagging the EC2 instance."
  type        = string
}

variable "private_subnet_id" {
  description = "The ID of the private subnet to launch the EC2 instance in."
  type        = string
}

variable "iam_instance_profile_name" {
  description = "The name of the IAM instance profile to attach to the EC2 instance."
  type        = string
}

variable "instance_type" {
  description = "The type of the EC2 instance."
  type        = string
  default     = "t2.micro"
}

