# bootstrap

Run once, with local state, to create the S3 bucket that holds the main stack's
Terraform state (versioned, encrypted, public access blocked).
Resources are added in milestone 1. The bucket name should be globally unique
and kept out of the public repo.
