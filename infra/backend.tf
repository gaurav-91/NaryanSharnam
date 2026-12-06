# Partial configuration: bucket, key and region come from backend.hcl
# so account-specific values stay out of the public repo.
terraform {
  backend "s3" {}
}
