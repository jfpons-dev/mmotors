# Monitor backend CPU utilization warn over 80% more than 5 minutes
resource "aws_cloudwatch_metric_alarm" "ecs_cpu" {
  alarm_name          = "m-motors-ecs-high-cpu"
  namespace           = "AWS/ECS"
  metric_name         = "CPUUtilization"
  statistic           = "Average"
  period              = 60
  evaluation_periods  = 5
  threshold           = 80
  comparison_operator = "GreaterThanThreshold"

  dimensions = {
    ClusterName = var.ecs_cluster_name
    ServiceName = var.ecs_service_name
  }

  alarm_actions = [aws_sns_topic.monitoring.arn]
  ok_actions    = [aws_sns_topic.monitoring.arn]
}

# Monitor backend target availability, warn under 2 healthy targets
resource "aws_cloudwatch_metric_alarm" "healthy_targets" {
  alarm_name          = "m-motors-low-healthy-targets"
  namespace           = "AWS/ApplicationELB"
  metric_name         = "HealthyHostCount"
  statistic           = "Minimum"
  period              = 60
  evaluation_periods  = 1
  threshold           = 2
  comparison_operator = "LessThanThreshold"

  dimensions = {
    LoadBalancer = var.alb_arn_suffix
    TargetGroup  = var.target_group_arn_suffix
  }

  alarm_actions = [aws_sns_topic.monitoring.arn]
  ok_actions    = [aws_sns_topic.monitoring.arn]
}

# Monitor backend errors, warn over 1 error more than 1 minute, notbreaching prevents alarm from being triggered if there are no errors
resource "aws_cloudwatch_metric_alarm" "backend_errors" {
  alarm_name          = "m-motors-backend-errors"
  comparison_operator = "GreaterThanOrEqualToThreshold"
  evaluation_periods  = 1
  metric_name         = "BackendErrorCount"
  namespace           = "M-Motors/Application"
  period              = 60
  statistic           = "Sum"
  threshold           = 1
  alarm_description   = "Monitor backend application errors"

  alarm_actions             = [aws_sns_topic.monitoring.arn]
  ok_actions                = [aws_sns_topic.monitoring.arn]
  insufficient_data_actions = []
  treat_missing_data        = "notBreaching"
}


# Monitor backend response time, warn over 1 second more than 5 minutes
resource "aws_cloudwatch_metric_alarm" "backend_response_time" {
  alarm_name          = "m-motors-high-response-time"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 5
  metric_name         = "TargetResponseTime"
  namespace           = "AWS/ApplicationELB"
  period              = 60
  statistic           = "Average"
  threshold           = 1
  alarm_description   = "Monitor backend response time"

  dimensions = {
    LoadBalancer = var.alb_arn_suffix
    TargetGroup  = var.target_group_arn_suffix
  }

  alarm_actions = [aws_sns_topic.monitoring.arn]
  ok_actions    = [aws_sns_topic.monitoring.arn]
}