resource "aws_s3_bucket" "my_S3bucket" {
  bucket = var.bucket_name
  tags = {
    Name        = "My S3 Bucket"
    Environment = "Dev"
  }
}

resource "aws_s3_bucket_ownership_controls" "ownership" {
  bucket = aws_s3_bucket.my_S3bucket.id

  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}

resource "aws_s3_bucket_acl" "acl" {
  depends_on = [aws_s3_bucket_ownership_controls.ownership]

  bucket = aws_s3_bucket.my_S3bucket.id
  acl    = "private"
}

resource "aws_s3_bucket" "this" {
  bucket = "amogh-s3bucket"

  lifecycle {
    prevent_destroy = true
  }
}