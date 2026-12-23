variable "monitoring_email" {
  description = "Email address for monitoring notifications"
  type        = string
  sensitive   = true
}

variable "ecs_cluster_name" {
  description = "Name of the ECS cluster"
  type        = string
}

variable "ecs_service_name" {
  description = "Name of the ECS service"
  type        = string
}

variable "alb_arn_suffix" {
  description = "ARN suffix of the ALB"
  type        = string
}

variable "target_group_arn_suffix" {
  description = "ARN suffix of the target group"
  type        = string
}

variable "backend_log_group_name" {
  description = "CloudWatch log group of the backend application"
  type        = string
}

variable "monthly_budget_usd" {
  description = "Monthly budget in USD"
  type        = number
}

variable "ec2_monthly_budget_usd" {
  description = "Monthly EC2 compute budget in USD"
  type        = number
}