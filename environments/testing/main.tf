# This example uses the parent directory as a module
# The parent directory contains all the actual Terraform resources

locals {
  # Calculate dates for 2 weeks from today at 10am NZ time
  # New Zealand is UTC+12 (NZST) or UTC+13 (NZDT) - using UTC+12 as baseline
  # Adjust nz_offset_hours if needed for daylight saving time (use 13 for NZDT)
  nz_offset_hours = 12  # UTC+12 for NZST (use 13 for NZDT during daylight saving)
  
  now_utc = timestamp()
  
  # Get current time in NZ (add offset to UTC)
  now_nz = timeadd(local.now_utc, "${local.nz_offset_hours}h")
  
  # Get today's date in NZ time
  today_nz_date = formatdate("YYYY-MM-DD", local.now_nz)
  
  # Today at 10am NZ time, converted to UTC
  # For UTC+12: 10am NZ = 22:00 UTC previous day
  # For UTC+13: 10am NZ = 21:00 UTC previous day
  # Calculate UTC hour: 10 - offset (negative means previous day)
  utc_hour_raw = 10 - local.nz_offset_hours
  days_back = local.utc_hour_raw < 0 ? 1 : 0
  utc_hour = local.utc_hour_raw < 0 ? 24 + local.utc_hour_raw : local.utc_hour_raw
  
  # Calculate today at 10am NZ in UTC
  today_10am_nz_date_utc_raw = timeadd(local.now_nz, "-${local.nz_offset_hours}h")
  today_10am_nz_date_utc = formatdate("YYYY-MM-DD", timeadd(local.today_10am_nz_date_utc_raw, "-${local.days_back * 24}h"))
  today_10am_nz_utc = "${local.today_10am_nz_date_utc}T${format("%02d", local.utc_hour)}:00:00.000Z"
  
  # Calculate 2 weeks ago at 10am NZ in UTC
  two_weeks_ago_nz = timeadd(local.now_nz, "-336h")  # 14 days = 336 hours
  two_weeks_ago_nz_date = formatdate("YYYY-MM-DD", local.two_weeks_ago_nz)
  two_weeks_ago_date_utc_raw = timeadd(local.two_weeks_ago_nz, "-${local.nz_offset_hours}h")
  two_weeks_ago_date_utc = formatdate("YYYY-MM-DD", timeadd(local.two_weeks_ago_date_utc_raw, "-${local.days_back * 24}h"))
  two_weeks_ago_10am_nz_utc = "${local.two_weeks_ago_date_utc}T${format("%02d", local.utc_hour)}:00:00.000Z"
  
  # Calculate 1 week ago at 10am NZ in UTC
  one_week_ago_nz = timeadd(local.now_nz, "-168h")  # 7 days = 168 hours
  one_week_ago_nz_date = formatdate("YYYY-MM-DD", local.one_week_ago_nz)
  one_week_ago_date_utc_raw = timeadd(local.one_week_ago_nz, "-${local.nz_offset_hours}h")
  one_week_ago_date_utc = formatdate("YYYY-MM-DD", timeadd(local.one_week_ago_date_utc_raw, "-${local.days_back * 24}h"))
  one_week_ago_10am_nz_utc = "${local.one_week_ago_date_utc}T${format("%02d", local.utc_hour)}:00:00.000Z"
  
  # Week 1 (With YJIT): 2 weeks ago at 10am NZ to 1 week ago at 10am NZ
  week1_start = local.two_weeks_ago_10am_nz_utc
  week1_end = local.one_week_ago_10am_nz_utc
  
  # Week 2 (Without YJIT): 1 week ago at 10am NZ to today at 10am NZ
  week2_start = local.one_week_ago_10am_nz_utc
  week2_end = local.today_10am_nz_utc
}

module "yjit_dashboard" {
  source = "../.."

  cluster_name            = var.cluster_name
  service_name            = var.service_name
  task_definition_family  = var.task_definition_family
  environment             = var.environment
  region                  = var.region
  dashboard_name          = var.dashboard_name

  # Date ranges - set to 2 weeks from today at 10am NZ time
  # Use provided dates if specified, otherwise use calculated 2-week period
  before_start = var.before_start != null ? var.before_start : local.week1_start
  before_end   = var.before_end != null ? var.before_end : local.week1_end
  after_start  = var.after_start != null ? var.after_start : local.week2_start
  after_end    = var.after_end != null ? var.after_end : local.week2_end

  tags = var.tags
}

