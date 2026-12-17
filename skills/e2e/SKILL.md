---
name: e2e
description: Load only when the user asks for E2E or Playwright work (writing, running or debugging tests). Never load it or run E2E on your own initiative, even after a UI change; say E2E was not run instead.
---

# E2E

Follow `engineering-core` (load it if not loaded). E2E proves a real user completes a real task and the saved business state is correct; most coverage stays at unit/API level.

## 1. Environment safety
- Before any run state base URL, API, environment and commit. Creating or configuring Playwright: read `references/playwright-policy.md` first.
- Local: only services the user started; never restart, stop or replace them. Confirm each by port or health check, not a trimmed process list. Never silently change environment config.
- Local proof needed but a service is down or predates the change: ask the user to run or restart it, naming each service and port, and wait; do not settle for "not verified" without asking.
- Staging/production: ask before every run, writes or not. Approved test accounts and data only; never destructive operations on real user data.

## 2. Design journeys — stop
- Per journey: actor and role, preconditions, user actions, expected result, backend effects, saved outcome; plus the behaviour contract.
- Cover relevant negatives, boundaries, state transitions, authorization, adversarial access and recovery. High-risk workflows: read `references/coverage.md` and pick what applies.
- Show journeys, scenarios, environment and plan; wait for "go" unless this scope is already approved (still show the list).

## 3. Write and run
- Drive the real UI and services. API/DB calls only for setup and independent checks, never to skip the step under test.
- Each test creates unique, identifiable data, never depends on order or another test's data, and cleans up only what it owns.
- Before asserting on an API response's shape (field names, empty vs absent, number vs string, time offsets), fetch one real response and read it; never assert a guessed shape. Likewise read the page's aria snapshot before writing a locator, and the live records before asserting on data.
- Assert the exact entity, fields, test ids, API response and persisted values. No loose page text, element-exists-only checks, fixed waits or brittle/positional selectors. A success toast is not proof of saving: verify after refresh (a settings form: reopen it and assert every saved field), and re-login where relevant, in a fresh browser context when the app caches the value locally. Start from a saved value different from the one under test, so a revert cannot pass unseen. Failures leave no partial or duplicate data.
- Narrowest test first, then the feature suite, then related regression.

## 4. Maintain coverage
UI or workflow changed: update its tests in the same change. Never remove regression coverage or loosen an assertion to get green; change an assertion only after its assumption is disproven. Retiring a workflow's coverage needs explicit approval. Fix the smallest affected test surface.

## 5. Debug failures
Start at the failing user-visible step; keep trace, screenshot, console, failed requests/responses, test data, environment and commit. Check console and network errors before blaming browser or config. Classify: app, API, data, test isolation/fixture, environment, browser, synchronization, or wrong test assumption. Intermittent is not proof of flakiness — find the race, state leak or sync issue; never retry until green. App defect: hand to `bug-triage` and add it under Defects in the register if one exists. Same approach fails twice: stop and report.

## 6. Report
Proof: `npx playwright test <spec> --project=<p> → result` with folder, environment and commit (without them the evidence is incomplete). Journeys run, passes, failures with classification, defects found, evidence locations, scenarios not verified.
