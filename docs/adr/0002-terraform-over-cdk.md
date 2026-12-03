# ADR-0002: Infrastructure as Code with Terraform (over AWS CDK)

- **Status:** Accepted
- **Date:** 2026-12-02

## Context
Infrastructure should be reproducible and reviewable in Git. As I am already
familiar with Terraform and want to learn AWS itself in depth, without also learning
a new IaC framework at the same time.

## Options considered
1. **AWS CDK (TypeScript):**
   - Pros: same language as the frontend, high-level constructs, auto-generated IAM
     permissions, no state file to manage (CloudFormation holds state).
   - Cons: AWS-only, constructs hide the underlying resources (less AWS learning),
     CloudFormation rollbacks and errors can be slow to debug, adds a new framework
     on top of a new platform.
2. **Terraform (or OpenTofu):**
   - Pros: existing familiarity, explicit resource definitions (better for learning
     AWS internals), cloud-agnostic and widely used, large module ecosystem.
   - Cons: a second language (HCL) in the repo, remote state must be managed.
3. **Console clicks:** fast, but not reproducible or reviewable.

## Decision
Terraform, with remote state in S3. Remote state locking will use the S3 backend's
native lockfile support if the installed Terraform version supports it (check current
docs), otherwise a DynamoDB lock table.

Backend settings (bucket name, region) are supplied through a git-ignored
`backend.hcl` file so account-specific values never enter the public repo.

## Consequences
- A one-time bootstrap is needed to create the state bucket.
- The CloudFront certificate requires a second AWS provider alias for `us-east-1`.
- CDK remains an option for a later comparison exercise: rebuild one stack in CDK and
  record the findings in a new ADR.
- OpenTofu can be substituted with minimal changes if licensing becomes a concern.
