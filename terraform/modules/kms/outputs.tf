output "key_arn" {
  value       = aws_kms_key.enterprise_key.arn
  description = "The target ARN of the Customer Managed KMS Key"
}
