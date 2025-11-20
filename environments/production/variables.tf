# Variables for production environment
# See ../variables.tf for full descriptions

variable "cluster_name" {
  description = "Name of the ECS cluster"
  type        = string
}

variable "service_name" {
  description = "Name of the ECS service"
  type        = string
}

variable "task_definition_family" {
  description = "Family name of the ECS task definition"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "production"
}

variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-west-1"
}

variable "dashboard_name" {
  description = "Name of the CloudWatch dashboard"
  type        = string
  default     = "ECS-YJIT-Memory-Monitoring-Production"
}

variable "before_start" {
  description = "Start date/time for BEFORE YJIT period (optional - defaults to yesterday)"
  type        = string
  default     = null
}

variable "before_end" {
  description = "End date/time for BEFORE YJIT period (optional - defaults to yesterday)"
  type        = string
  default     = null
}

variable "after_start" {
  description = "Start date/time for AFTER YJIT period (optional - defaults to today)"
  type        = string
  default     = null
}

variable "after_end" {
  description = "End date/time for AFTER YJIT period (optional - defaults to today)"
  type        = string
  default     = null
}

variable "tags" {
  description = "Additional tags"
  type        = map(string)
  default     = {}
}

