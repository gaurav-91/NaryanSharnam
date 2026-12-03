# ADR-0005: Single monorepo

- **Status:** Accepted
- **Date:** 2026-12-02

## Context
Frontend, infrastructure, and backend change together and are maintained by one person.

## Decision
One public repo with `web/`, `infra/`, `backend/`, and `docs/`.

## Consequences
- Atomic changes across layers and a single place for documentation.
- CI should run only relevant jobs per folder as the project grows.
