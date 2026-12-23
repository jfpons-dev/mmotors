output "backend_service_arn" {
  value = aws_ecs_service.backend.arn
}

output "backend_task_definition_family_arn" {
  value = aws_ecs_task_definition.backend.arn_without_revision
}

output "backend_task_role_arns" {
  value = [
    aws_iam_role.m_motors_ecs_execution_role.arn,
    aws_iam_role.documents_ecs_task_role.arn,
  ]
}

output "ecs_cluster_name" {
  value = aws_ecs_cluster.main.name
}

output "ecs_service_name" {
  value = aws_ecs_service.backend.name
}

output "backend_log_group_name" {
  value = aws_cloudwatch_log_group.m_motors_backend.name
}