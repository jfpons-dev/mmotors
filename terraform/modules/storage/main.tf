resource "aws_s3_bucket" "frontend" {
  bucket_prefix = "m-motors-frontend-"

  tags = {
    Name = "m-motors-frontend"
  }
}

# Block all direct public access to S3. Only CloudFront will be granted access through OAC.
resource "aws_s3_bucket_public_access_block" "frontend" {
  # Bucket S3 sur lequel appliquer les restrictions
  bucket = aws_s3_bucket.frontend.id

  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
}

# Encrypt all objects stored in the bucket using AWS-managed AES-256 encryption.
resource "aws_s3_bucket_server_side_encryption_configuration" "frontend" {
  bucket = aws_s3_bucket.frontend.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

# Keep previous versions of files to allow recovery after accidental changes or deletions.
resource "aws_s3_bucket_versioning" "frontend" {
  bucket = aws_s3_bucket.frontend.id

  versioning_configuration {
    status = "Enabled"
  }
}

# Store customer documents securely, without public or CloudFront access.
resource "aws_s3_bucket" "documents" {
  bucket_prefix = "m-motors-documents-"

  tags = {
    Name = "m-motors-documents"
  }
}

# Block all public access to customer documents; only authorized AWS services can access them through IAM.
resource "aws_s3_bucket_public_access_block" "documents" {
  bucket = aws_s3_bucket.documents.id

  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
}

# Encrypt customer documents at rest using AWS-managed AES-256 encryption.
resource "aws_s3_bucket_server_side_encryption_configuration" "documents" {
  bucket = aws_s3_bucket.documents.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

# Keep previous versions of customer documents to protect against accidental deletion or modification.
resource "aws_s3_bucket_versioning" "documents" {
  bucket = aws_s3_bucket.documents.id

  versioning_configuration {
    status = "Enabled"
  }
}