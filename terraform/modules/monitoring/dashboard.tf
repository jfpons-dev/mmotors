resource "aws_cloudwatch_dashboard" "main" {
  dashboard_name = "m-motors-monitoring"

  dashboard_body = jsonencode({
    start = "-PT6H"

    widgets = [
      # Alarm status overview
      {
        type   = "alarm"
        x      = 0
        y      = 0
        width  = 24
        height = 4

        properties = {
          alarms = [
            aws_cloudwatch_metric_alarm.ecs_cpu.arn,
            aws_cloudwatch_metric_alarm.healthy_targets.arn,
            aws_cloudwatch_metric_alarm.backend_errors.arn,
            aws_cloudwatch_metric_alarm.backend_response_time.arn
          ]
        }
      },

      # Infrastructure - CPU utilization
      {
        type   = "metric"
        x      = 0
        y      = 4
        width  = 12
        height = 6

        properties = {
          title  = "Backend CPU utilization"
          region = "eu-west-3"
          view   = "timeSeries"

          annotations = {
            alarms = [aws_cloudwatch_metric_alarm.ecs_cpu.arn]
          }
        }
      },

      # Infrastructure - Healthy targets
      {
        type   = "metric"
        x      = 12
        y      = 4
        width  = 12
        height = 6

        properties = {
          title  = "Healthy backend targets"
          region = "eu-west-3"
          view   = "timeSeries"

          annotations = {
            alarms = [aws_cloudwatch_metric_alarm.healthy_targets.arn]
          }
        }
      },

      # Application - Backend errors
      {
        type   = "metric"
        x      = 0
        y      = 10
        width  = 12
        height = 6

        properties = {
          title  = "Backend application errors"
          region = "eu-west-3"
          view   = "timeSeries"

          annotations = {
            alarms = [aws_cloudwatch_metric_alarm.backend_errors.arn]
          }
        }
      },

      # Application - Response time
      {
        type   = "metric"
        x      = 12
        y      = 10
        width  = 12
        height = 6

        properties = {
          title  = "Backend response time"
          region = "eu-west-3"
          view   = "timeSeries"

          annotations = {
            alarms = [aws_cloudwatch_metric_alarm.backend_response_time.arn]
          }
        }
      }
    ]
  })
}