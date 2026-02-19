# Contributing

Thank you for contributing! Please follow these guidelines.

## Development Setup

```bash
# 1. Install pre-commit
pip install pre-commit
pre-commit install
pre-commit install --hook-type commit-msg

# 2. Install Terraform tools
brew install terraform tflint tfsec checkov terraform-docs

# 3. Install Go (for tests)
# https://go.dev/dl/
```

## Commit Convention

This repo uses [Conventional Commits](https://www.conventionalcommits.org/):

```
<type>(<scope>): <short summary>

Types: feat | fix | docs | style | refactor | test | chore | ci
```

Examples:
```
feat(s3): add lifecycle configuration variable
fix(outputs): correct log group output when monitoring disabled
docs: update complete example README
chore: bump tflint to v0.50.3
```

## Pull Request Process

1. Fork the repo and create a feature branch from `main`
2. Make your changes, ensuring all CI checks pass locally
3. Run `terraform fmt -recursive` before committing
4. Open a PR — the template will guide you through the checklist
5. At least one CODEOWNER approval is required to merge

## Running Tests Locally

```bash
export AWS_PROFILE=your-sandbox-profile
cd tests/
go mod download
go test -v -timeout 30m -run TestBasicExample ./...
```

## Releasing

Releases are automated via [Release Please](https://github.com/googleapis/release-please). Merging to `main` creates or updates a release PR automatically based on conventional commits. Merging that PR publishes a GitHub Release and tags the version.
