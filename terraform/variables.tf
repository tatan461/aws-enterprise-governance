variable "aws_region" {
  type        = string
  description = "Target AWS region for enterprise deployment"
  default     = "us-east-1"
}

variable "environment" {
  type        = string
  description = "Enterprise core infrastructure environment prefix"
  default     = "enterprise-prod"
}
