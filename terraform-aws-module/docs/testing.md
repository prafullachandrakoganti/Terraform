# Testing Guide

This module uses [Terratest](https://terratest.gruntwork.io/) for integration tests written in Go.

## Prerequisites

- Go >= 1.21
- Terraform >= 1.5
- AWS credentials with permissions to create S3 buckets and CloudWatch log groups

## Running Tests

### All tests
```bash
cd tests/
go mod download
go test -v -timeout 30m ./...
```

### Specific test
```bash
go test -v -timeout 30m -run TestBasicExample ./...
go test -v -timeout 30m -run TestCompleteExample ./...
```

## Test Structure

| Test | File | What it validates |
|------|------|-------------------|
| `TestBasicExample` | `main_test.go` | Basic example deploys, bucket exists, versioning enabled |
| `TestCompleteExample` | `main_test.go` | Complete example deploys, all outputs present |

## AWS Permissions Required

The test runner IAM role needs at minimum:

```json
{
  "Effect": "Allow",
  "Action": [
    "s3:CreateBucket",
    "s3:DeleteBucket",
    "s3:PutBucketVersioning",
    "s3:PutEncryptionConfiguration",
    "s3:PutBucketPublicAccessBlock",
    "s3:PutLifecycleConfiguration",
    "s3:GetBucketVersioning",
    "logs:CreateLogGroup",
    "logs:DeleteLogGroup",
    "logs:DescribeLogGroups"
  ],
  "Resource": "*"
}
```

## CI Integration

Integration tests run automatically on pushes to `main` via GitHub Actions using OIDC for AWS authentication. See `.github/workflows/ci.yml`.
