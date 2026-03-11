################################################################################
# SNS Topic
################################################################################

resource "aws_sns_topic" "this" {
  name         = "${var.project_name}-${var.environment}-${var.topic_name}"
  display_name = var.display_name

  kms_master_key_id = var.kms_master_key_id

  tags = merge(var.tags, {
    Name = "${var.project_name}-${var.environment}-${var.topic_name}"
  })
}

################################################################################
# SNS Topic Policy (Optional)
################################################################################

resource "aws_sns_topic_policy" "this" {
  count = var.topic_policy != null ? 1 : 0

  arn    = aws_sns_topic.this.arn
  policy = var.topic_policy
}

################################################################################
# SNS Subscriptions
################################################################################

resource "aws_sns_topic_subscription" "this" {
  for_each = { for idx, sub in var.subscriptions : idx => sub }

  topic_arn = aws_sns_topic.this.arn
  protocol  = each.value.protocol
  endpoint  = each.value.endpoint

  filter_policy = lookup(each.value, "filter_policy", null)
  raw_message_delivery = lookup(each.value, "raw_message_delivery", false)
}
