# 1. Create a centralized CloudWatch Log Group for infrastructure tracking
resource "aws_cloudwatch_log_group" "security_log_group" {
  name              = "/aws/enterprise/${var.environment}-security-logs"
  retention_in_days = 90
}

# 2. Provision an Amazon SNS Topic for real-time security alerts routing
resource "aws_sns_topic" "security_alerts" {
  name = "${var.environment}-security-alerts-topic"
}

# 3. Create a metric filter to scan log streams for security authorization failures
resource "aws_cloudwatch_log_metric_filter" "auth_failures" {
  name           = "AuthorizationFailuresFilter"
  pattern        = "{ ($.errorCode = \"*UnauthorizedOperation\") || ($.errorCode = \"AccessDenied\") }"
  log_group_name = aws_cloudwatch_log_group.security_log_group.name

  metric_transformation {
    name      = "AuthorizationFailuresCount"
    namespace = "EnterpriseSecurityMetrics"
    value     = "1"
  }
}

# 4. Establish a CloudWatch Alarm triggered when authorization issues cross baseline thresholds
resource "aws_cloudwatch_metric_alarm" "security_alarm" {
  alarm_name          = "${var.environment}-unauthorized-activity-alarm"
  comparison_operator = "GreaterThanOrEqualToThreshold"
  evaluation_periods  = "1"
  metric_name         = aws_cloudwatch_log_metric_filter.auth_failures.metric_transformation[0].name
  namespace           = aws_cloudwatch_log_metric_filter.auth_failures.metric_transformation[0].namespace
  period              = "300"
  statistic           = "Sum"
  threshold           = "3"
  alarm_description   = "This alarm triggers when multiple unauthorized actions are detected within 5 minutes."
  alarm_actions       = [aws_sns_topic.security_alerts.arn]
}
