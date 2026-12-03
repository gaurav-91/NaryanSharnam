# ADR-0004: GitHub Actions deploying via OIDC

- **Status:** Accepted
- **Date:** 2026-12-02

## Context
The repo is public and deployments should be automated without leaking credentials.

## Options considered
1. **Long-lived IAM access keys in GitHub secrets:** simple, but a standing credential risk.
2. **GitHub OIDC with an IAM role:** short-lived credentials, scoped to this repo and branch.

## Decision
OIDC with a least-privilege deploy role trusted only for this repository's `main` branch.

## Consequences
- One-time setup of the OIDC identity provider and role.
- No AWS secrets stored in GitHub.
