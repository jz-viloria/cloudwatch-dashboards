output "dashboard_url" {
  description = "URL to access the CloudWatch dashboard"
  value       = "https://${var.region}.console.aws.amazon.com/cloudwatch/home?region=${var.region}#dashboards:name=${aws_cloudwatch_dashboard.yjit_memory_monitoring.dashboard_name}"
}

output "dashboard_arn" {
  description = "ARN of the CloudWatch dashboard"
  value       = aws_cloudwatch_dashboard.yjit_memory_monitoring.dashboard_arn
}

output "dashboard_name" {
  description = "Name of the CloudWatch dashboard"
  value       = aws_cloudwatch_dashboard.yjit_memory_monitoring.dashboard_name
}

output "aws_account_id" {
  description = "AWS Account ID where the dashboard was deployed"
  value       = data.aws_caller_identity.current.account_id
}

output "aws_user_arn" {
  description = "ARN of the AWS user/role that created the dashboard"
  value       = data.aws_caller_identity.current.arn
}

