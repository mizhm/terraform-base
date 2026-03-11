variable "project_name" {
  description = "Name of the project"
  type        = string
}

variable "environment" {
  description = "Environment name (e.g. dev, staging, prod)"
  type        = string
}

variable "role_name" {
  description = "Name suffix for the IAM role (e.g. ec2-app, lambda-worker)"
  type        = string
}

variable "trusted_services" {
  description = "List of AWS service principals that can assume this role"
  type        = list(string)
  default     = ["ec2.amazonaws.com"]
}

variable "managed_policy_arns" {
  description = "List of managed IAM policy ARNs to attach"
  type        = list(string)
  default     = []
}

variable "inline_policy" {
  description = "JSON-encoded inline policy document (optional)"
  type        = string
  default     = null
}

variable "create_instance_profile" {
  description = "Whether to create an IAM instance profile (for EC2)"
  type        = bool
  default     = true
}

variable "tags" {
  description = "Additional tags to apply to all resources"
  type        = map(string)
  default     = {}
}
