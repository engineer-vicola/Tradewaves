resource "aws_s3_bucket" "airbyte-prod-bucket" {
  bucket = "airbyte-prod-bucket"

  tags = {
    Name        = "airbyte-prod-bucket"
    Environment = "Production"
  }
}

resource "aws_s3_bucket_versioning" "airbyte-prod-bucket_versioning" {
  bucket = aws_s3_bucket.airbyte-prod-bucket.id
  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_lifecycle_configuration" "airbyte-prod-bucket_lifecycle" {
  bucket = aws_s3_bucket.airbyte-prod-bucket.id

  rule {
    id     = "my-bucket-versioning"
    status = "Enabled"

    expiration {
      days = 90
    }

    transition {
      days          = 30
      storage_class = "STANDARD_IA"
    }

    transition {
      days          = 60
      storage_class = "GLACIER"
    }
  }
}