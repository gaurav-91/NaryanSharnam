# infra

Terraform for the AWS infrastructure: static hosting (S3, CloudFront, ACM, Route 53)
and the contact backend (Lambda, DynamoDB, SES).

See [ADR-0002](../docs/adr/0002-terraform-over-cdk.md) for why Terraform.

## Layout

```
infra/
├── bootstrap/            one-time: creates the S3 bucket for Terraform state
├── versions.tf           Terraform and provider version constraints
├── providers.tf          AWS providers (ap-south-1 default, us-east-1 alias)
├── backend.tf            S3 remote state (values supplied via backend.hcl)
├── variables.tf          input variables
├── main.tf               resources (added milestone by milestone)
├── outputs.tf
├── backend.hcl.example   copy to backend.hcl (git-ignored) and fill in
└── terraform.tfvars.example
```

## Usage

```bash
cd infra
cp backend.hcl.example backend.hcl            # edit values
cp terraform.tfvars.example terraform.tfvars  # edit values
terraform init -backend-config=backend.hcl
terraform fmt -check
terraform validate
terraform plan
```

Never commit `backend.hcl`, `terraform.tfvars`, or any `*.tfstate` file.
