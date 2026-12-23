# Monitor monthly AWS spending
resource "aws_budgets_budget" "monthly" {
  name         = "m-motors-monthly-budget"
  budget_type  = "COST"
  limit_amount = var.monthly_budget_usd
  limit_unit   = "USD"
  time_unit    = "MONTHLY"

  notification {
    comparison_operator        = "GREATER_THAN"
    threshold                  = 80
    threshold_type             = "PERCENTAGE"
    notification_type          = "ACTUAL"
    subscriber_email_addresses = [var.monitoring_email]
  }
}

# Monitor monthly EC2 compute costs
resource "aws_budgets_budget" "ec2" {
  name         = "m-motors-ec2-budget"
  budget_type  = "COST"
  limit_amount = var.ec2_monthly_budget_usd
  limit_unit   = "USD"
  time_unit    = "MONTHLY"

  cost_filter {
    name   = "Service"
    values = ["Amazon Elastic Compute Cloud - Compute"]
  }

  notification {
    comparison_operator        = "GREATER_THAN"
    threshold                  = 50
    threshold_type             = "PERCENTAGE"
    notification_type          = "ACTUAL"
    subscriber_email_addresses = [var.monitoring_email]
  }
}