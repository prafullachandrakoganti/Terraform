output "resource_id" {
  description = "The ID of the primary S3 bucket resource."
  value       = aws_s3_bucket.main.id
}

output "resource_arn" {
  description = "The ARN of the primary S3 bucket resource."
  value       = aws_s3_bucket.main.arn
}

output "resource_name" {
  description = "The name of the primary S3 bucket resource."
  value       = aws_s3_bucket.main.bucket
}

output "log_group_name" {
  description = "The name of the CloudWatch log group (if monitoring is enabled)."
  value       = var.enable_monitoring ? aws_cloudwatch_log_group.main[0].name : null
}
