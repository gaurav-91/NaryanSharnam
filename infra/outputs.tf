output "account_id" {
  description = "AWS account this stack is running against"
  value       = data.aws_caller_identity.current.account_id
}