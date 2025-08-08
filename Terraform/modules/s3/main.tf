# It is a good practice to add a random suffix to bucket names to ensure they are globally unique.
resource "random_string" "bucket_suffix" {
  length  = 8
  special = false
  upper   = false
}

resource "aws_s3_bucket" "main" {
  bucket = "${lower(var.project_name)}-bucket-${random_string.bucket_suffix.result}"
  
  tags = {
    Name = "${var.project_name}-storage-bucket"
  }
}

resource "aws_s3_bucket_acl" "main" {
  bucket = aws_s3_bucket.main.id
  acl    = "private"
}

