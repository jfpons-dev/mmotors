# Allow ECS tasks to assume IAM roles.
data "aws_iam_policy_document" "ecs_trust" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["ecs-tasks.amazonaws.com"]
    }
  }
}

# Execution role used by ECS to start containers.
resource "aws_iam_role" "m_motors_ecs_execution_role" {
  name               = "m-motors-ecs-execution-role"
  assume_role_policy = data.aws_iam_policy_document.ecs_trust.json
}

# Grant ECS permissions to pull ECR images and send logs to CloudWatch.
resource "aws_iam_role_policy_attachment" "ecs_execution" {
  role       = aws_iam_role.m_motors_ecs_execution_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
}

# Define read and write permissions limited to customer documents in S3.
data "aws_iam_policy_document" "ecs_s3_documents" {
  statement {
    effect = "Allow"

    actions = [
      "s3:GetObject",
      "s3:PutObject"
    ]

    resources = ["${var.documents_bucket_arn}/*"]
  }
}

# Application role assumed by ECS tasks to access customer documents.
resource "aws_iam_role" "documents_ecs_task_role" {
  name               = "m-motors-ecs-task-role"
  assume_role_policy = data.aws_iam_policy_document.ecs_trust.json
}

# Attach the S3 document permissions to the application role.
resource "aws_iam_role_policy" "documents_s3_access" {
  name   = "m-motors-ecs-s3-documents"
  role   = aws_iam_role.documents_ecs_task_role.id
  policy = data.aws_iam_policy_document.ecs_s3_documents.json
}