variable "project_name" {
  description = "Name of the project"
  type        = string
}

variable "environment" {
  description = "Environment name (e.g. dev, staging, prod)"
  type        = string
}

# --- S3 Origin ---

variable "s3_bucket_regional_domain_name" {
  description = "Regional domain name of the S3 origin bucket"
  type        = string
}

# --- Custom Origins ---

variable "custom_origins" {
  description = "List of custom origins (e.g. ALB)"
  type = list(object({
    domain_name     = string
    origin_id       = string
    http_port       = optional(number, 80)
    https_port      = optional(number, 443)
    protocol_policy = optional(string, "https-only")
    ssl_protocols   = optional(list(string), ["TLSv1.2"])
  }))
  default = []
}

# --- Default Cache Behavior ---

variable "default_root_object" {
  description = "Default root object (e.g. index.html)"
  type        = string
  default     = "index.html"
}

variable "default_allowed_methods" {
  description = "Allowed HTTP methods for default behavior"
  type        = list(string)
  default     = ["GET", "HEAD", "OPTIONS"]
}

variable "default_cached_methods" {
  description = "Cached HTTP methods for default behavior"
  type        = list(string)
  default     = ["GET", "HEAD"]
}

variable "viewer_protocol_policy" {
  description = "Protocol policy for viewers"
  type        = string
  default     = "redirect-to-https"
}

variable "cache_policy_id" {
  description = "Managed cache policy ID (optional, overrides TTL settings)"
  type        = string
  default     = null
}

variable "origin_request_policy_id" {
  description = "Managed origin request policy ID (optional)"
  type        = string
  default     = null
}

variable "min_ttl" {
  description = "Minimum TTL in seconds"
  type        = number
  default     = 0
}

variable "default_ttl" {
  description = "Default TTL in seconds"
  type        = number
  default     = 86400
}

variable "max_ttl" {
  description = "Maximum TTL in seconds"
  type        = number
  default     = 31536000
}

# --- Additional Cache Behaviors ---

variable "ordered_cache_behaviors" {
  description = "Additional ordered cache behaviors"
  type        = list(any)
  default     = []
}

# --- Error Responses ---

variable "custom_error_responses" {
  description = "Custom error responses"
  type = list(object({
    error_code            = number
    response_code         = optional(number)
    response_page_path    = optional(string)
    error_caching_min_ttl = optional(number, 300)
  }))
  default = []
}

# --- SSL / Domain ---

variable "acm_certificate_arn" {
  description = "ACM certificate ARN for custom domain (must be in us-east-1)"
  type        = string
  default     = null
}

variable "aliases" {
  description = "Custom domain names (CNAMEs)"
  type        = list(string)
  default     = []
}

# --- Access Control ---

variable "price_class" {
  description = "CloudFront price class"
  type        = string
  default     = "PriceClass_200"
}

variable "web_acl_id" {
  description = "WAF Web ACL ID to associate (optional)"
  type        = string
  default     = null
}

variable "geo_restriction_type" {
  description = "Geo restriction type (none, whitelist, blacklist)"
  type        = string
  default     = "none"
}

variable "geo_restriction_locations" {
  description = "List of country codes for geo restriction"
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "Additional tags to apply to all resources"
  type        = map(string)
  default     = {}
}
