/**
 * # Basic Example
 *
 * Minimal configuration using only required inputs.
 */

provider "aws" {
  region = "us-east-1"
}

module "example_basic" {
  source = "../../"

  name        = "my-app"
  environment = "dev"
}

output "bucket_id" {
  value = module.example_basic.resource_id
}
