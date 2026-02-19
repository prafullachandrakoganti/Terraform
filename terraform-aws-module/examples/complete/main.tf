/**
 * # Complete Example
 *
 * Full configuration with all available inputs set explicitly.
 */

provider "aws" {
  region = "us-east-1"
}

module "example_complete" {
  source = "../../"

  name        = "my-app"
  environment = "production"

  enable_monitoring = true
  retention_days    = 90

  tags = {
    Team       = "platform"
    Project    = "infra"
    CostCenter = "engineering"
  }
}

output "bucket_id" {
  value = module.example_complete.resource_id
}

output "bucket_arn" {
  value = module.example_complete.resource_arn
}

output "log_group" {
  value = module.example_complete.log_group_name
}
