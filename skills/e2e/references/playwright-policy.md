# Playwright policy

## Environment layout — ask first
- Before creating or configuring E2E, ask whether the project has a separate Playwright repo, and which layout it uses:
  - **Three separate repos**, one per environment: localhost, staging, production.
  - **One repo with three environments**: localhost, staging, production, chosen by config (env file or Playwright project), never by editing a spec.
- Never pick the layout yourself. Follow the existing one; a new project asks.
- Each environment has its own base URL, API, accounts and test data; a run states which one it targets. Never point one environment's suite at another.

## General

- Projects group tests by configuration, not as a substitute for test folders.
- Keep smoke journeys small and retry-free; use bounded retries for broader CI
  suites only to identify flaky tests.
- Keep tests isolated. A failure must not leak state into another test.
- Capture traces on first retry or retain them on failure; do not record every
  test by default.
- Use CI workers and sharding according to repository capacity; prefer stable,
  reproducible runs over maximum parallelism.

Sources: Playwright projects, isolation, retries, configuration, and CI docs.
