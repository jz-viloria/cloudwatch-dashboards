# This example uses the parent directory as a module
# The parent directory contains all the actual Terraform resources

module "yjit_dashboard" {
  source = "../.."

  cluster_name            = var.cluster_name
  service_name            = var.service_name
  task_definition_family  = var.task_definition_family
  environment             = var.environment
  region                  = var.region
  dashboard_name          = var.dashboard_name

  # Date ranges - if not specified, defaults to yesterday vs today
  before_start = var.before_start
  before_end   = var.before_end
  after_start  = var.after_start
  after_end    = var.after_end

  tags = var.tags
}

