# Cost notes

Goal: keep the monthly bill close to zero.

| Item | Expected cost | Notes |
|---|---|---|
| S3, CloudFront, Lambda, DynamoDB | Within Always Free limits | Verify limits on the AWS Free Tier page |
| Domain | ~INR 800-1,500 / year | Registrar-dependent |
| Route 53 hosted zone | ~USD 0.50 / month | Optional; could use registrar DNS |
| SES | ~USD 0.10 per 1,000 emails | Negligible |
| ACM certificate | Free | |

## Guardrails

- AWS Budgets alert (target: INR 200 / month).
- Lambda reserved concurrency cap on the contact function.
- Periodic review of the Billing > Free Tier usage page.

## Account note

AWS account created in 2020, so it is on the legacy Free Tier: 12-month offers have
expired, Always Free offers remain. Prices above are approximate; re-verify before relying on them.
