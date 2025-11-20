# CloudWatch Dashboard for ECS YJIT Memory Monitoring

This Terraform module creates a comprehensive CloudWatch dashboard to monitor ECS memory consumption for Rails applications with YJIT enabled. It uses a templated JSON dashboard configuration to compare memory usage before and after enabling YJIT, helping assess the impact on memory consumption.

## Features

- **Before/After Comparison**: Side-by-side comparison of memory metrics before and after YJIT
- **Container Insights Metrics**: Uses ECS/ContainerInsights for detailed memory tracking
- **Memory Utilized (MB)**: Tracks actual memory usage in megabytes
- **Memory Reserved (MB)**: Tracks memory reservation in megabytes
- **Memory Utilization %**: Calculated percentage of memory utilization
- **Average Statistics**: Single-value widgets showing average metrics for quick comparison
- **Templated Configuration**: Uses Terraform template files for easy customization
- **Date Range Support**: Configurable date ranges for before/after periods (defaults to yesterday vs today)

## Prerequisites

- Terraform >= 1.0
- AWS Provider >= 5.0
- Appropriate AWS credentials configured
- ECS cluster and service already deployed
- CloudWatch Container Insights enabled (required for metrics)

## Quick Start

### Using the Example

1. Navigate to the example directory:
   ```bash
   cd example
   ```

2. Copy and update `terraform.tfvars` with your values (already pre-filled with example values)

3. Initialize and apply:
   ```bash
   terraform init
   terraform plan
   terraform apply
   ```

4. Get the dashboard URL:
   ```bash
   terraform output dashboard_url
   ```

### Using as a Module

```hcl
module "yjit_dashboard" {
  source = "./cloudwatch-dashboards"

  cluster_name            = "investapp-testing"
  service_name            = "rails"
  task_definition_family  = "rails"
  environment             = "testing"
  region                  = "us-west-1"
  
  # Dates are optional - defaults to yesterday (before) vs today (after)
  # Omit these to use automatic date calculation
}
```

## Variables

| Variable | Description | Type | Default | Required |
|----------|-------------|------|---------|----------|
| `dashboard_name` | Name of the CloudWatch dashboard | `string` | `"ECS-YJIT-Memory-Monitoring"` | No |
| `cluster_name` | Name of the ECS cluster | `string` | - | Yes |
| `service_name` | Name of the ECS service | `string` | - | Yes |
| `task_definition_family` | Family name of the ECS task definition | `string` | - | Yes |
| `environment` | Environment name (testing, staging, production) | `string` | `"testing"` | No |
| `region` | AWS region | `string` | `"us-west-1"` | No |
| `before_start` | Start date/time for BEFORE YJIT period (ISO 8601). Defaults to yesterday 00:00:00 UTC | `string` | `null` (yesterday) | No |
| `before_end` | End date/time for BEFORE YJIT period (ISO 8601). Defaults to yesterday 23:59:59 UTC | `string` | `null` (yesterday) | No |
| `after_start` | Start date/time for AFTER YJIT period (ISO 8601). Defaults to today 00:00:00 UTC | `string` | `null` (today) | No |
| `after_end` | End date/time for AFTER YJIT period (ISO 8601). Defaults to today 23:59:59 UTC | `string` | `null` (today) | No |
| `yjit_enabled_tag` | Tag value for YJIT enabled | `string` | `"yjit-enabled"` | No |
| `yjit_disabled_tag` | Tag value for YJIT disabled | `string` | `"yjit-disabled"` | No |
| `tags` | Additional tags for resources | `map(string)` | `{}` | No |

## Outputs

| Output | Description |
|--------|-------------|
| `dashboard_url` | Direct URL to access the CloudWatch dashboard |
| `dashboard_arn` | ARN of the CloudWatch dashboard |
| `dashboard_name` | Name of the created dashboard |
| `aws_account_id` | AWS Account ID where the dashboard was deployed |
| `aws_user_arn` | ARN of the AWS user/role that created the dashboard |

## Dashboard Structure

The dashboard uses a side-by-side comparison layout:

### Left Side (BEFORE YJIT)
- Memory Utilized (MB) - Time series graph
- Memory Reserved (MB) - Time series graph
- Memory Utilization % - Calculated percentage
- Average statistics for each metric

### Right Side (AFTER YJIT)
- Memory Utilized (MB) - Time series graph
- Memory Reserved (MB) - Time series graph
- Memory Utilization % - Calculated percentage
- Average statistics for each metric

### Metrics Used
- **ECS/ContainerInsights/MemoryUtilized**: Actual memory used in MB
- **ECS/ContainerInsights/MemoryReserved**: Memory reserved in MB
- **Memory Utilization %**: Calculated as (Utilized/Reserved) * 100

## Template Configuration

The dashboard uses a templated JSON file (`dashboard.tpl.json`) that supports variable substitution:
- `${cluster_name}` - ECS cluster name
- `${service_name}` - ECS service name
- `${region}` - AWS region
- `${before_start}` / `${before_end}` - Date range for BEFORE period
- `${after_start}` / `${after_end}` - Date range for AFTER period

You can customize the template file directly if you need to modify the dashboard layout or add additional widgets.

## Date Range Configuration

The dashboard automatically uses **yesterday** (BEFORE) and **today** (AFTER) for comparison by default. Dates are calculated at Terraform apply time.

### Automatic Date Calculation (Default)

If you don't specify date ranges, the dashboard will automatically use:
- **BEFORE YJIT**: Yesterday from 00:00:00 to 23:59:59 UTC
- **AFTER YJIT**: Today from 00:00:00 to 23:59:59 UTC

No configuration needed! Just run `terraform apply` and it will use the current dates.

### Custom Date Ranges

To use specific dates, set them in your `terraform.tfvars`:
```hcl
before_start = "2025-11-19T00:00:00.000Z"
before_end   = "2025-11-19T23:59:59.000Z"
after_start  = "2025-11-20T00:00:00.000Z"
after_end    = "2025-11-20T23:59:59.000Z"
```

Date format: `YYYY-MM-DDTHH:mm:ss.sssZ` (ISO 8601)

### Updating Dates

To refresh the dashboard with new dates:
1. **Automatic**: Just re-run `terraform apply` - it will recalculate yesterday/today
2. **Custom**: Update the date variables in `terraform.tfvars` and re-apply

## Best Practices for YJIT Memory Monitoring

### 1. Baseline Measurement
- **Before enabling YJIT**: Deploy the dashboard and collect baseline metrics for at least 24-48 hours
- Document average, peak, and minimum memory usage
- Note any patterns (peak hours, traffic spikes, etc.)
- Set the `before_start` and `before_end` dates to capture this baseline period

### 2. Enable YJIT Gradually
- Start with a small percentage of traffic (canary deployment)
- Monitor memory consumption closely using the dashboard
- Gradually increase the percentage if memory usage is acceptable

### 3. Increase ECS Task Memory
If memory consumption increases significantly with YJIT:

1. **Update Task Definition**:
```hcl
resource "aws_ecs_task_definition" "app" {
  family = var.task_definition_family
  
  container_definitions = jsonencode([{
    name  = "rails-app"
    memory = 2048  # Increase from previous value (e.g., 1024)
    # ... other container config
  }])
}
```

2. **Update Service**:
```hcl
resource "aws_ecs_service" "app" {
  name            = var.service_name
  cluster         = var.cluster_name
  task_definition = aws_ecs_task_definition.app.arn
  # ... other service config
}
```

### 4. Compare Before/After
- Use CloudWatch Insights queries to compare metrics:
  - Average memory before YJIT vs after
  - Peak memory usage comparison
  - Memory growth rate analysis

### 5. Cost-Benefit Analysis
- Track performance improvements (response times, throughput)
- Compare against memory cost increase
- Document findings for decision-making

## Troubleshooting

### No Data Showing
- Verify the cluster and service names are correct
- Ensure the ECS service has been running for at least a few minutes
- Check that CloudWatch metrics are enabled for your ECS cluster
- Verify AWS permissions for CloudWatch access

### Container Insights Metrics Not Showing
- Container Insights must be enabled on the ECS cluster
- Enable it via AWS Console or Terraform:
```hcl
resource "aws_ecs_cluster" "main" {
  name = var.cluster_name
  
  setting {
    name  = "containerInsights"
    value = "enabled"
  }
}
```

### High Memory Usage
- Review application logs for memory leaks
- Check Ruby garbage collection settings
- Consider adjusting YJIT memory limits
- Review other processes running in the container

## Additional Resources

- [AWS ECS CloudWatch Metrics](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/cloudwatch-metrics.html)
- [YJIT Documentation](https://github.com/ruby/ruby/blob/master/doc/yjit/yjit.md)
- [CloudWatch Container Insights](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/ContainerInsights.html)

## License

This module is provided as-is for internal use.
