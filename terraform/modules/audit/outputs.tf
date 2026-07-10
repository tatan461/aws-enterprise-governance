output "audit_bucket_id" {
  value       = aws_s3_bucket.audit_log_bucket.id
  description = "The ID of the S3 bucket storing compliance audit logs"
}
