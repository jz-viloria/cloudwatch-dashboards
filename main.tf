# Get current AWS account information
data "aws_caller_identity" "current" {}

locals {
  # Calculate dates: yesterday (before) and today (after)
  now = timestamp()
  
  # Get today at 00:00:00 UTC
  today_start = "${formatdate("YYYY-MM-DD", local.now)}T00:00:00.000Z"
  today_end   = "${formatdate("YYYY-MM-DD", local.now)}T23:59:59.000Z"
  
  # Get yesterday at 00:00:00 UTC (subtract 24 hours)
  yesterday_start = "${formatdate("YYYY-MM-DD", timeadd(local.now, "-24h"))}T00:00:00.000Z"
  yesterday_end   = "${formatdate("YYYY-MM-DD", timeadd(local.now, "-24h"))}T23:59:59.000Z"
  
  # Use provided dates or default to yesterday/today
  before_start = var.before_start != null ? var.before_start : local.yesterday_start
  before_end   = var.before_end != null ? var.before_end : local.yesterday_end
  after_start  = var.after_start != null ? var.after_start : local.today_start
  after_end    = var.after_end != null ? var.after_end : local.today_end
  
  # Template variables for dashboard
  dashboard_template_vars = {
    cluster_name = var.cluster_name
    service_name = var.service_name
    region       = var.region
    before_start = local.before_start
    before_end   = local.before_end
    after_start  = local.after_start
    after_end    = local.after_end
  }
}

resource "aws_cloudwatch_dashboard" "yjit_memory_monitoring" {
  dashboard_name = var.dashboard_name
  dashboard_body = templatefile("${path.module}/templates/dashboard.tpl.json", local.dashboard_template_vars)
}

