resource "aws_s3_bucket" "bucket" {
  bucket = var.bucket_name
  tags = { Name = var.bucket_name }
}

resource "aws_s3_bucket_versioning" "versioning" {
  bucket = aws_s3_bucket.bucket.id
  versioning_configuration {
    status = "Enabled"
  }
}
