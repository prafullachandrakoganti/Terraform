# Architecture

## Overview

This module follows a single-responsibility design: it provisions a secure, well-configured S3 bucket and optional CloudWatch log group, serving as a reference implementation of Terraform module best practices.

## Resource Graph

```
module "example"
├── aws_s3_bucket.main
├── aws_s3_bucket_versioning.main
├── aws_s3_bucket_server_side_encryption_configuration.main
├── aws_s3_bucket_public_access_block.main
├── aws_s3_bucket_lifecycle_configuration.main
└── aws_cloudwatch_log_group.main  (count = var.enable_monitoring ? 1 : 0)
```

## Security Controls

| Control | Implementation |
|---------|---------------|
| Encryption at rest | KMS SSE with bucket key enabled |
| Public access | All public access blocked |
| Versioning | Enabled by default |
| Object lifecycle | Configurable expiry via `retention_days` |
| Monitoring | Optional CloudWatch log group |

## Tagging Strategy

All resources receive a standard set of tags merged with any user-supplied `tags`:

| Tag | Value |
|-----|-------|
| `Name` | `{environment}-{name}` |
| `Environment` | Value of `var.environment` |
| `ManagedBy` | `terraform` |
| `Module` | `terraform-aws-module` |

## Design Decisions

**Why KMS SSE instead of AES256?** KMS provides audit trails via CloudTrail and supports key rotation. The cost overhead is minimal for most workloads.

**Why block all public access?** This module is a general-purpose building block. Public access should be a deliberate opt-in handled in consuming code, not something that can be accidentally enabled.

**Why validate environment values?** Typos in environment names cause hard-to-debug cross-environment issues. A small validation list enforces consistency.
