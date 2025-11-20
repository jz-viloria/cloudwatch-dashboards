# Re-export the module outputs

output "dashboard_url" {
  description = "URL to access the CloudWatch dashboard"
  value       = module.yjit_dashboard.dashboard_url
}

output "dashboard_arn" {
  description = "ARN of the CloudWatch dashboard"
  value       = module.yjit_dashboard.dashboard_arn
}

output "dashboard_name" {
  description = "Name of the CloudWatch dashboard"
  value       = module.yjit_dashboard.dashboard_name
}

output "aws_account_id" {
  description = "AWS Account ID where the dashboard was deployed"
  value       = module.yjit_dashboard.aws_account_id
}

output "aws_user_arn" {
  description = "ARN of the AWS user/role that created the dashboard"
  value       = module.yjit_dashboard.aws_user_arn
}

