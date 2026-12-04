output "state_bucket_name" {
  description = "Use this value in infra/backend.hcl"
  value       = aws_s3_bucket.state.id
}
