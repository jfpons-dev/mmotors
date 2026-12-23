output "target_group_arn" {
  value = aws_lb_target_group.app_tg.arn
}

output "alb_arn_suffix" {
  value = aws_lb.main.arn_suffix
}

output "target_group_arn_suffix" {
  value = aws_lb_target_group.app_tg.arn_suffix
}