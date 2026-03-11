variable "project_name" {
  description = "Name of the project"
  type        = string
}

variable "environment" {
  description = "Environment name (e.g. dev, staging, prod)"
  type        = string
}

variable "topic_name" {
  description = "Suffix for the SNS topic name"
  type        = string
}

variable "display_name" {
  description = "Display name for SMS subscriptions"
  type        = string
  default     = ""
}

variable "kms_master_key_id" {
  description = "KMS key ID for server-side encryption (optional)"
  type        = string
  default     = null
}

variable "topic_policy" {
  description = "JSON-encoded SNS topic policy (optional)"
  type        = string
  default     = null
}

variable "subscriptions" {
  description = "List of subscriptions (protocol: email, sqs, lambda, https, etc.)"
  type = list(object({
    protocol             = string
    endpoint             = string
    filter_policy        = optional(string)
    raw_message_delivery = optional(bool, false)
  }))
  default = []
}

variable "tags" {
  description = "Additional tags to apply to all resources"
  type        = map(string)
  default     = {}
}
