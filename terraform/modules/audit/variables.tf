variable "environment" {
  type        = string
  description = "Environment prefix passed from root"
}

variable "kms_key_arn" {
  type        = string
  description = "The ARN of the KMS master key to encrypt CloudTrail logs"
}
