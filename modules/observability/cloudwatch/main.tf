################################################################################
# CloudWatch Log Group
################################################################################

resource "aws_cloudwatch_log_group" "this" {
  for_each = var.log_groups

  name              = "/${var.project_name}/${var.environment}/${each.key}"
  retention_in_days = lookup(each.value, "retention_days", var.default_retention_days)

  tags = merge(var.tags, {
    Name = "${var.project_name}-${var.environment}-${each.key}"
  })
}

################################################################################
# CloudWatch Metric Alarms
################################################################################

resource "aws_cloudwatch_metric_alarm" "this" {
  for_each = var.metric_alarms

  alarm_name          = "${var.project_name}-${var.environment}-${each.key}"
  alarm_description   = each.value.description
  comparison_operator = each.value.comparison_operator
  evaluation_periods  = each.value.evaluation_periods
  metric_name         = each.value.metric_name
  namespace           = each.value.namespace
  period              = each.value.period
  statistic           = each.value.statistic
  threshold           = each.value.threshold
  treat_missing_data  = lookup(each.value, "treat_missing_data", "missing")

  dimensions = lookup(each.value, "dimensions", {})

  alarm_actions             = var.alarm_actions
  ok_actions                = var.ok_actions
  insufficient_data_actions = var.insufficient_data_actions

  tags = merge(var.tags, {
    Name = "${var.project_name}-${var.environment}-${each.key}"
  })
}

################################################################################
# CloudWatch Dashboard (Optional)
################################################################################

resource "aws_cloudwatch_dashboard" "this" {
  count = var.dashboard_body != null ? 1 : 0

  dashboard_name = "${var.project_name}-${var.environment}"
  dashboard_body = var.dashboard_body
}
