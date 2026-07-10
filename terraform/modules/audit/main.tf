# 1. Fetch current AWS account metadata for configuration
data "aws_caller_identity" "current" {}
data "aws_region" "current" {}

# 2. Provision the security S3 Bucket for centralized enterprise log storage
resource "aws_s3_bucket" "audit_log_bucket" {
  bucket        = "${var.environment}-compliance-trail-logs-tatan"
  force_destroy = true # Allows clean automated destruction later
}

# 3. Apply server-side encryption linking back to our custom KMS Key
resource "aws_s3_bucket_server_side_encryption_configuration" "audit_encrypt" {
  bucket = aws_s3_bucket.audit_log_bucket.id

  rule {
    apply_server_side_encryption_by_default {
      kms_master_key_id = var.kms_key_arn
      sse_algorithm     = "aws:kms"
    }
  }
}
