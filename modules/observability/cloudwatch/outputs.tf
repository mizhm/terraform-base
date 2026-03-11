output "log_group_arns" {
  description = "Map of log group name to ARN"
  value       = { for k, v in aws_cloudwatch_log_group.this : k => v.arn }
}

output "log_group_names" {
  description = "Map of log group key to full name"
  value       = { for k, v in aws_cloudwatch_log_group.this : k => v.name }
}

output "alarm_arns" {
  description = "Map of alarm name to ARN"
  value       = { for k, v in aws_cloudwatch_metric_alarm.this : k => v.arn }
}

output "dashboard_arn" {
  description = "ARN of the CloudWatch dashboard"
  value       = var.dashboard_body != null ? aws_cloudwatch_dashboard.this[0].dashboard_arn : null
}
