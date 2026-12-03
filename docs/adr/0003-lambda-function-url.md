# ADR-0003: Lambda Function URL for the contact endpoint

- **Status:** Accepted
- **Date:** 2026-12-02

## Context
Phase 1 needs one public endpoint for the contact form.

## Options considered
1. **API Gateway HTTP API + Lambda:** more features (auth, throttling, stages), small per-request cost.
2. **Lambda Function URL:** no extra service charge, minimal setup.

## Decision
Lambda Function URL, with input validation, CORS restricted to the site domain,
Turnstile verification, and a reserved concurrency cap.

## Consequences
- Fewer built-in controls than API Gateway.
- Revisit in Phase 2 when auth and multiple routes arrive.
