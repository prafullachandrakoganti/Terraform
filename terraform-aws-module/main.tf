/**
 * # terraform-aws-module
 *
 * This module provisions AWS resources following best practices.
 * See README.md for full documentation.
 */

locals {
  name_prefix = "${var.environment}-${var.name}"

  common_tags = merge(
    var.tags,
    {
      Name        = local.name_prefix
      Environment = var.environment
      ManagedBy   = "terraform"
      Module      = "terraform-aws-module"
    }
  )
}

# Example: S3 bucket with best-practice configuration
resource "aws_s3_bucket" "main" {
  bucket = local.name_prefix

  tags = local.common_tags
}

resource "aws_s3_bucket_versioning" "main" {
  bucket = aws_s3_bucket.main.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "main" {
  bucket = aws_s3_bucket.main.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "aws:kms"
    }
    bucket_key_enabled = true
  }
}

resource "aws_s3_bucket_public_access_block" "main" {
  bucket = aws_s3_bucket.main.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_lifecycle_configuration" "main" {
  bucket = aws_s3_bucket.main.id

  rule {
    id     = "expire-old-objects"
    status = "Enabled"

    expiration {
      days = var.retention_days
    }

    noncurrent_version_expiration {
      noncurrent_days = 30
    }
  }
}

# CloudWatch log group (when monitoring enabled)
resource "aws_cloudwatch_log_group" "main" {
  count = var.enable_monitoring ? 1 : 0

  name              = "/aws/${local.name_prefix}"
  retention_in_days = var.retention_days

  tags = local.common_tags
}
