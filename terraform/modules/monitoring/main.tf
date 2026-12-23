# Create notification channel for monitoring alarms
resource "aws_sns_topic" "monitoring" {
  name = "m-motors-monitoring"
}

# Subscribe to monitoring notifications by email
resource "aws_sns_topic_subscription" "email" {
  topic_arn = aws_sns_topic.monitoring.arn
  protocol  = "email"
  endpoint  = var.monitoring_email
}