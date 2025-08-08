output "ec2_instance_id" {
  description = "The ID of the deployed EC2 instance."
  value       = module.ec2.instance_id
}

output "s3_bucket_arn" {
  description = "The ARN of the deployed S3 bucket."
  value       = module.s3.bucket_arn
}

output "vpc_id" {
  description = "The ID of the VPC."
  value       = module.network.vpc_id
}

