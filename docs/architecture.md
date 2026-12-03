# Architecture

## Phase 1 overview

- **Hosting:** static files in a private S3 bucket, served via CloudFront (Origin Access Control).
- **HTTPS:** ACM certificate (must be created in `us-east-1` for CloudFront).
- **DNS:** Route 53 hosted zone for the custom domain.
- **Contact form:** browser posts to a Lambda Function URL. The function validates input,
  stores the enquiry in DynamoDB, and sends a notification email through SES.
- **Abuse protection:** honeypot field, Cloudflare Turnstile, Lambda reserved concurrency cap.
- **Observability:** CloudWatch logs, AWS Budgets alert.

## Data collected (Phase 1)

Name, contact details (email/phone), message. A privacy note is shown on the form.
Birth details are not collected until Phase 2, when a data-handling decision will be recorded as an ADR.

## Regions

Primary: `ap-south-1` (Mumbai). CloudFront certificate: `us-east-1`.

## Infrastructure as code

All AWS resources are defined in `infra/` with Terraform (see ADR-0002).
Remote state lives in an S3 bucket created by `infra/bootstrap/`.
