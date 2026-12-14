# Generate the trust policy JSON
data "aws_iam_policy_document" "ec2_trust" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["ec2.amazonaws.com"]
    }
  }
}

# Define the IAM role for the developer workstation
resource "aws_iam_role" "ssm" {
  name               = "m-motors-dev-ssm-role"
  assume_role_policy = data.aws_iam_policy_document.ec2_trust.json
}

# Grant the instance permissions to communicate with AWS Systems Manager.
resource "aws_iam_role_policy_attachment" "ssm" {
  role       = aws_iam_role.ssm.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

# Make the SSM role available to the EC2 instance.
resource "aws_iam_instance_profile" "dev" {
  name = "m-motors-dev-instance-profile"
  role = aws_iam_role.ssm.name
}


# Allow EventBridge Scheduler to assume the execution role.
data "aws_iam_policy_document" "scheduler_trust" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["scheduler.amazonaws.com"]
    }
  }
}

# Create the execution role for EventBridge Scheduler.
resource "aws_iam_role" "scheduler" {
  name               = "m-motors-dev-scheduler-role"
  assume_role_policy = data.aws_iam_policy_document.scheduler_trust.json
}

# Define start and stop permissions for the developer workstations.
data "aws_iam_policy_document" "scheduler_ec2" {
  statement {
    effect    = "Allow"
    actions   = ["ec2:StartInstances", "ec2:StopInstances"]
    resources = [for instance in aws_instance.dev : instance.arn]
  }
}

# Add the EC2 permissions directly to the Scheduler role.
resource "aws_iam_role_policy" "scheduler_ec2" {
  name   = "m-motors-dev-start-stop"
  role   = aws_iam_role.scheduler.name
  policy = data.aws_iam_policy_document.scheduler_ec2.json
}