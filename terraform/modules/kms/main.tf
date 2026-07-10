# 1. Fetch current AWS account details to build secure IAM root policies
data "aws_caller_identity" "current" {}

# 2. Provision the Customer Managed Key (CMK) for enterprise data encryption
resource "aws_kms_key" "enterprise_key" {
  description             = "Master encryption key for enterprise core data storage"
  deletion_window_in_days = 7
  enable_key_rotation     = true

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "Enable Root Account Access"
        Effect = "Allow"
        Principal = {
          AWS = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:root"
        }
        Action   = "kms:*"
        Resource = "*"
      }
    ]
  })

  tags = {
    Name        = "${var.environment}-kms-key"
    Environment = var.environment
  }
}

# 3. Create a clean human-readable alias for the cryptographic key
resource "aws_kms_alias" "key_alias" {
  name          = "alias/${var.environment}-master-key"
  target_key_id = aws_kms_key.enterprise_key.key_id
}
