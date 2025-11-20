variable "dashboard_name" {
  description = "Name of the CloudWatch dashboard"
  type        = string
  default     = "ECS-YJIT-Memory-Monitoring"
}

variable "cluster_name" {
  description = "Name of the ECS cluster"
  type        = string
}

variable "service_name" {
  description = "Name of the ECS service"
  type        = string
}

variable "task_definition_family" {
  description = "Family name of the ECS task definition (used for filtering metrics)"
  type        = string
}

variable "environment" {
  description = "Environment name (e.g., testing, staging, production)"
  type        = string
  default     = "testing"
}

variable "yjit_enabled_tag" {
  description = "Tag value to identify if YJIT is enabled (e.g., 'yjit-enabled', 'yjit-disabled')"
  type        = string
  default     = "yjit-enabled"
}

variable "yjit_disabled_tag" {
  description = "Tag value to identify if YJIT is disabled"
  type        = string
  default     = "yjit-disabled"
}

variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-west-1"
}

variable "tags" {
  description = "Additional tags to apply to resources"
  type        = map(string)
  default     = {}
}

variable "before_start" {
  description = "Start date/time for BEFORE YJIT period in ISO 8601 format (e.g., 2025-11-19T00:00:00.000Z). If not provided, defaults to yesterday at 00:00:00 UTC"
  type        = string
  default     = null
}

variable "before_end" {
  description = "End date/time for BEFORE YJIT period in ISO 8601 format (e.g., 2025-11-19T23:59:59.000Z). If not provided, defaults to yesterday at 23:59:59 UTC"
  type        = string
  default     = null
}

variable "after_start" {
  description = "Start date/time for AFTER YJIT period in ISO 8601 format (e.g., 2025-11-20T00:00:00.000Z). If not provided, defaults to today at 00:00:00 UTC"
  type        = string
  default     = null
}

variable "after_end" {
  description = "End date/time for AFTER YJIT period in ISO 8601 format (e.g., 2025-11-20T23:59:59.000Z). If not provided, defaults to today at 23:59:59 UTC"
  type        = string
  default     = null
}

