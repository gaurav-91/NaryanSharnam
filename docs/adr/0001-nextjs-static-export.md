# ADR-0001: React with Next.js static export

- **Status:** Accepted
- **Date:** 2026-12-02

## Context
The project is to learn React so sticking to it. The site is small and content-heavy, and visitors will
mostly arrive via search, so pre-rendered HTML matters. Hosting should be cheap and simple.

## Options considered
1. **Vite + React SPA:** simplest React learning path, but weaker SEO without extra work.
2. **Next.js static export (`output: 'export'`):** real React, pre-rendered pages, hostable on S3.
3. **Astro with React islands:** excellent for content sites, but less React depth.

## Decision
Next.js with static export and TypeScript.

## Consequences
- No server-side rendering at runtime; fits S3 + CloudFront.
- Features needing a server (e.g. API routes) live in Lambda instead.
- If SSR is needed later, revisit (e.g. Amplify or containers in Phase 4).
