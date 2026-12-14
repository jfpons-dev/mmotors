resource "aws_scheduler_schedule" "stop_dev" {
  name                         = "m-motors-dev-stop"
  schedule_expression          = "cron(0 20 ? * MON-FRI *)" # Stop the developer workstations at 20:00 every weekday.
  schedule_expression_timezone = "Europe/Paris"

  flexible_time_window {
    mode = "OFF"
  }

  target {
    arn      = "arn:aws:scheduler:::aws-sdk:ec2:stopInstances"
    role_arn = aws_iam_role.scheduler.arn

    input = jsonencode({
      InstanceIds = [for instance in aws_instance.dev : instance.id] # Parse the instance IDs from the developer workstations.
    })
  }

  depends_on = [aws_iam_role_policy.scheduler_ec2] # Depend on the IAM role policy for the scheduled EC2 actions.
}

resource "aws_scheduler_schedule" "start_dev" {
  name                         = "m-motors-dev-start"
  schedule_expression          = "cron(0 8 ? * MON-FRI *)" # Start the developer workstations at 08:00 every weekday.
  schedule_expression_timezone = "Europe/Paris"

  flexible_time_window {
    mode = "OFF"
  }

  target {
    arn      = "arn:aws:scheduler:::aws-sdk:ec2:startInstances"
    role_arn = aws_iam_role.scheduler.arn

    input = jsonencode({
      InstanceIds = [for instance in aws_instance.dev : instance.id] # Parse the instance IDs from the developer workstations.
    })
  }

  depends_on = [aws_iam_role_policy.scheduler_ec2] # Depend on the IAM role policy for the scheduled EC2 actions.
}
