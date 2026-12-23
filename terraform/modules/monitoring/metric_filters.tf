# Filter backend errors and count them
resource "aws_cloudwatch_log_metric_filter" "backend_errors" {
  name           = "m-motors-backend-errors"
  log_group_name = var.backend_log_group_name
  pattern        = "ERROR"

  metric_transformation {
    name          = "BackendErrorCount"
    namespace     = "M-Motors/Application"
    value         = "1"
    default_value = 0
  }
}