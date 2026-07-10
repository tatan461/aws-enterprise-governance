output "sns_topic_arn" {
  value       = aws_sns_topic.security_alerts.arn
  description = "The ARN of the centralized SNS alerts topic"
}
