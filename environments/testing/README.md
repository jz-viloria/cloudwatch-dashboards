# Example: ECS YJIT Memory Monitoring Dashboard

This is a minimal example configuration that uses the parent directory as a Terraform module. All the actual Terraform resources are defined in the parent directory (`..`).

## Quick Start

1. **Update the configuration** in `terraform.tfvars`:
   ```hcl
   cluster_name = "investapp-testing"
   service_name = "rails"
   region       = "us-west-1"
   
   # Use a different dashboard name to avoid conflicts with manually created dashboards
   dashboard_name = "ECS-YJIT-Memory-Monitoring-Terraform"
   
   # Update these dates to match your comparison period (optional - defaults to yesterday vs today)
   # before_start = "2025-11-19T00:00:00.000Z"
   # before_end   = "2025-11-19T23:59:59.000Z"
   # after_start  = "2025-11-20T00:00:00.000Z"
   # after_end    = "2025-11-20T23:59:59.000Z"
   ```

2. **Initialize Terraform**:
   ```bash
   terraform init
   ```

3. **Review the plan**:
   ```bash
   terraform plan
   ```

4. **Apply the configuration**:
   ```bash
   terraform apply
   ```

5. **Get the dashboard URL**:
   ```bash
   terraform output dashboard_url
   ```

## Files in This Example

- `main.tf` - Uses the parent directory as a module
- `variables.tf` - Variable definitions (passes through to module)
- `outputs.tf` - Re-exports module outputs
- `versions.tf` - Terraform and provider version requirements
- `provider.tf` - AWS provider configuration
- `terraform.tfvars` - Your configuration values (update this!)

The actual module code (main.tf, dashboard.tpl.json, etc.) is in the parent directory.

## Configuration

### Required Variables

- `cluster_name` - Your ECS cluster name
- `service_name` - Your ECS service name
- `task_definition_family` - Task definition family name

### Optional Date Variables

- `before_start` / `before_end` - Date range for BEFORE YJIT period (ISO 8601 format)
  - **Default**: Yesterday (00:00:00 to 23:59:59 UTC)
- `after_start` / `after_end` - Date range for AFTER YJIT period (ISO 8601 format)
  - **Default**: Today (00:00:00 to 23:59:59 UTC)
  
If not specified, the dashboard will automatically use yesterday vs today for comparison.

### Optional Variables

- `dashboard_name` - Custom dashboard name (default: "ECS-YJIT-Memory-Monitoring")
  - **Tip**: Use a unique name like "ECS-YJIT-Memory-Monitoring-Terraform" to avoid conflicts with manually created dashboards
- `environment` - Environment name (default: "testing")
- `region` - AWS region (default: "us-west-1")

## Date Format

Dates must be in ISO 8601 format:
```
YYYY-MM-DDTHH:mm:ss.sssZ
```

Example:
```
2025-11-19T00:00:00.000Z
```

## Prerequisites

- Terraform >= 1.0 installed
- AWS credentials configured (via AWS CLI, environment variables, or IAM role)
- Appropriate AWS permissions to create CloudWatch dashboards
- ECS cluster and service already deployed
- CloudWatch Container Insights enabled on your ECS cluster

## Troubleshooting

### No data showing in dashboard
- Verify the cluster and service names are correct
- Ensure Container Insights is enabled on your ECS cluster
- Check that the date ranges contain actual metric data
- Verify your AWS credentials have CloudWatch read permissions

### Template file not found
- Ensure `dashboard.tpl.json` is in the parent directory
- Check that you're running terraform commands from the `example/` directory

### Invalid date format
- Dates must be in ISO 8601 format: `YYYY-MM-DDTHH:mm:ss.sssZ`
- Use UTC timezone (Z suffix)
- Example: `2025-11-19T00:00:00.000Z`

## Next Steps

After successfully creating the dashboard:
1. View it in the AWS Console using the URL from `terraform output dashboard_url`
2. Compare memory metrics between before/after YJIT periods
3. Re-run `terraform apply` to refresh the comparison period with new dates (automatically uses yesterday vs today)

## Cleanup

To remove the dashboard:
```bash
terraform destroy
```

