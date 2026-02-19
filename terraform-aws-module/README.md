# terraform-aws-module

[![Terraform](https://img.shields.io/badge/terraform-%3E%3D1.5-blue)](https://www.terraform.io/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![CI](https://github.com/your-org/terraform-aws-module/actions/workflows/ci.yml/badge.svg)](https://github.com/your-org/terraform-aws-module/actions/workflows/ci.yml)

A production-ready Terraform module for provisioning AWS resources following best practices. This module is designed to be reusable, composable, and well-tested.

---

## Table of Contents

- [Features](#features)
- [Requirements](#requirements)
- [Usage](#usage)
- [Examples](#examples)
- [Inputs](#inputs)
- [Outputs](#outputs)
- [Testing](#testing)
- [Contributing](#contributing)
- [License](#license)

---

## Features

- ✅ Follows HashiCorp Terraform module best practices
- ✅ GitHub Actions CI/CD pipeline (lint, validate, security scan, tests)
- ✅ Pre-commit hooks for local enforcement
- ✅ Automated documentation via `terraform-docs`
- ✅ Security scanning via `tfsec` and `checkov`
- ✅ Integration tests with Terratest (Go)
- ✅ Semantic versioning and release automation

---

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.5.0 |
| aws | >= 5.0 |

---

## Usage

```hcl
module "example" {
  source  = "your-org/module/aws"
  version = "~> 1.0"

  name        = "my-resource"
  environment = "production"
  tags = {
    Team    = "platform"
    Project = "infra"
  }
}
```

---

## Examples

| Example | Description |
|---------|-------------|
| [basic](./examples/basic) | Minimal configuration with required inputs only |
| [complete](./examples/complete) | Full configuration with all optional inputs |

---

## Inputs

<!-- BEGIN_TF_DOCS -->
| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| name | Name of the resource. Used as a prefix for all created resources. | `string` | n/a | yes |
| environment | Deployment environment (e.g. dev, staging, production). | `string` | n/a | yes |
| tags | Map of tags to apply to all resources. | `map(string)` | `{}` | no |
| enable_monitoring | Enable enhanced monitoring and alerting. | `bool` | `true` | no |
| retention_days | Log retention period in days. | `number` | `30` | no |
<!-- END_TF_DOCS -->

---

## Outputs

<!-- BEGIN_TF_DOCS -->
| Name | Description |
|------|-------------|
| resource_id | The ID of the primary resource. |
| resource_arn | The ARN of the primary resource. |
| resource_name | The name of the primary resource. |
<!-- END_TF_DOCS -->

---

## Testing

Tests are written using [Terratest](https://terratest.gruntwork.io/) (Go).

```bash
cd tests/
go mod download
go test -v -timeout 30m ./...
```

See [docs/testing.md](docs/testing.md) for full testing guide.

---

## Contributing

Please read [CONTRIBUTING.md](CONTRIBUTING.md) before submitting pull requests.

---

## License

MIT — see [LICENSE](LICENSE).
