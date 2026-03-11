variable "project_name" {
  description = "Name of the project"
  type        = string
}

variable "environment" {
  description = "Environment name (e.g. dev, staging, prod)"
  type        = string
}

variable "queue_name" {
  description = "Suffix for the SQS queue name"
  type        = string
}

# --- Queue Settings ---

variable "visibility_timeout_seconds" {
  description = "Visibility timeout in seconds"
  type        = number
  default     = 30
}

variable "message_retention_seconds" {
  description = "Message retention period in seconds (default 4 days)"
  type        = number
  default     = 345600
}

variable "max_message_size" {
  description = "Maximum message size in bytes (default 256 KB)"
  type        = number
  default     = 262144
}

variable "delay_seconds" {
  description = "Delay in seconds before messages become visible"
  type        = number
  default     = 0
}

variable "receive_wait_time_seconds" {
  description = "Long polling wait time in seconds (0 = short polling)"
  type        = number
  default     = 0
}

# --- Encryption ---

variable "sqs_managed_sse_enabled" {
  description = "Enable SQS-managed server-side encryption"
  type        = bool
  default     = true
}

variable "kms_master_key_id" {
  description = "KMS key ID for encryption (overrides SQS-managed SSE)"
  type        = string
  default     = null
}

# --- Dead Letter Queue ---

variable "enable_dlq" {
  description = "Create a dead letter queue"
  type        = bool
  default     = true
}

variable "max_receive_count" {
  description = "Number of receive attempts before sending to DLQ"
  type        = number
  default     = 3
}

variable "dlq_message_retention_seconds" {
  description = "Message retention for the DLQ in seconds (default 14 days)"
  type        = number
  default     = 1209600
}

# --- Policy ---

variable "queue_policy" {
  description = "JSON-encoded queue policy (optional)"
  type        = string
  default     = null
}

variable "tags" {
  description = "Additional tags to apply to all resources"
  type        = map(string)
  default     = {}
}
