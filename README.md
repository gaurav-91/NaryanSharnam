# Astrology Consultation Site

A simple, free-to-use website where people can reach out for astrological guidance
(predictions, muhurta, etc.). It is also a deliberate learning project: React,
full-stack development, and AWS, built in public with documented decisions.

> **Status:** Phase 1 in progress. See the [roadmap](#roadmap).

## Architecture (Phase 1)

```mermaid
flowchart LR
  U[Visitor] --> CF[CloudFront]
  CF --> S3[(S3: static site)]
  U -- contact form --> FU[Lambda Function URL]
  FU --> L[Lambda]
  L --> DDB[(DynamoDB)]
  L --> SES[SES email]
  R53[Route 53] -.DNS.-> CF
```

More detail: [docs/architecture.md](docs/architecture.md)

## Tech stack

| Layer | Choice | Why |
|---|---|---|
| Frontend | React + Next.js (static export), TypeScript | [ADR-0001](docs/adr/0001-nextjs-static-export.md) |
| Infrastructure | Terraform | [ADR-0002](docs/adr/0002-terraform-over-cdk.md) |
| Backend | Lambda Function URL, DynamoDB, SES | [ADR-0003](docs/adr/0003-lambda-function-url.md) |
| CI/CD | GitHub Actions + OIDC to AWS | [ADR-0004](docs/adr/0004-github-actions-oidc.md) |
| Repo layout | Monorepo | [ADR-0005](docs/adr/0005-monorepo.md) |

## Repository layout

```
web/       React frontend
infra/     Terraform (AWS infrastructure)
backend/   Lambda functions
docs/      Architecture, cost notes, ADRs
.github/   CI/CD workflows and templates
```

## Roadmap

- [ ] **Phase 1:** static site, contact form, own domain, CI/CD
- [ ] **Phase 2:** booking requests, admin view, authentication (Cognito)
- [ ] **Phase 3:** astrology features (panchang, muhurta finder, daily horoscope)
- [ ] **Phase 4:** containerization / Fargate + RDS as a learning exercise

## Cost

Designed to run near-zero on AWS Always Free services. See [docs/cost.md](docs/cost.md).

## Local development

Coming soon (added when `web/` is scaffolded).

## License

MIT (see `LICENSE`, to be added).
