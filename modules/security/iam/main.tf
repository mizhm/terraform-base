################################################################################
# IAM Role
################################################################################

resource "aws_iam_role" "this" {
  name = "${var.project_name}-${var.environment}-${var.role_name}"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = var.trusted_services
        }
      }
    ]
  })

  tags = merge(var.tags, {
    Name = "${var.project_name}-${var.environment}-${var.role_name}"
  })
}

################################################################################
# Managed Policy Attachments
################################################################################

resource "aws_iam_role_policy_attachment" "managed" {
  for_each = toset(var.managed_policy_arns)

  role       = aws_iam_role.this.name
  policy_arn = each.value
}

################################################################################
# Inline Policy (Optional)
################################################################################

resource "aws_iam_role_policy" "inline" {
  count = var.inline_policy != null ? 1 : 0

  name   = "${var.project_name}-${var.environment}-${var.role_name}-inline"
  role   = aws_iam_role.this.id
  policy = var.inline_policy
}

################################################################################
# Instance Profile (for EC2)
################################################################################

resource "aws_iam_instance_profile" "this" {
  count = var.create_instance_profile ? 1 : 0

  name = "${var.project_name}-${var.environment}-${var.role_name}-profile"
  role = aws_iam_role.this.name

  tags = merge(var.tags, {
    Name = "${var.project_name}-${var.environment}-${var.role_name}-profile"
  })
}
