variable "project_name" {
  description = "Name of the project"
  type        = string
}

variable "environment" {
  description = "Environment name (e.g. dev, staging, prod)"
  type        = string
}

# --- Log Groups ---

variable "log_groups" {
  description = "Map of log groups to create. Key is the log group suffix, value is a map with optional retention_days"
  type        = map(any)
  default     = {}
}

variable "default_retention_days" {
  description = "Default log retention in days (applies when not set per log group)"
  type        = number
  default     = 30
}

# --- Metric Alarms ---

variable "metric_alarms" {
  description = "Map of CloudWatch metric alarms to create"
  type = map(object({
    description         = string
    comparison_operator = string
    evaluation_periods  = number
    metric_name         = string
    namespace           = string
    period              = number
    statistic           = string
    threshold           = number
    treat_missing_data  = optional(string, "missing")
    dimensions          = optional(map(string), {})
  }))
  default = {}
}

variable "alarm_actions" {
  description = "List of ARNs to notify when alarm triggers (e.g. SNS topic ARNs)"
  type        = list(string)
  default     = []
}

variable "ok_actions" {
  description = "List of ARNs to notify when alarm returns to OK"
  type        = list(string)
  default     = []
}

variable "insufficient_data_actions" {
  description = "List of ARNs to notify on insufficient data"
  type        = list(string)
  default     = []
}

# --- Dashboard ---

variable "dashboard_body" {
  description = "JSON body for the CloudWatch dashboard (optional)"
  type        = string
  default     = null
}

variable "tags" {
  description = "Additional tags to apply to all resources"
  type        = map(string)
  default     = {}
}
