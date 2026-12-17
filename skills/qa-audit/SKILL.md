---
name: qa-audit
disable-model-invocation: true
description: Deep, adversarial QA audit of a module or PR. Runs the checks, contracts, state transitions, roles and boundaries, and proves every finding. Use when auditing a module, judging PR readiness, or hunting integration defects.
---

# QA audit

An audit is what you ran, not what you read. Reading finds suspects; a command, request or E2E run proves them.

## 1. Open the audit file
**`.agents/audits/<yyyy-mm-dd>-<module>.md` in the owning repo; resume it if it exists. Commit only that file, on main.**
- Sections: Scope, Commands run, Coverage, Defects, Suspected, Summary.
- Update it as rows finish, so the audit survives across sessions.

## 2. Inventory, then stop
**List every screen, endpoint, role, state transition and rule that touches the module, with `file:line`.**
- Rules: every rule in the repo's and workspace's AGENTS.md that applies.
- Ask which environment, and confirm services are up. Live env: ask before any write; use test records.
- Each item becomes a Coverage row: Area | Item | Role | How exercised | Result.
- Show the inventory and the environment question; wait for "go" before running anything.

## 3. Run what exists
**The test, type-check and E2E commands the repo's AGENTS.md names, each role's journeys; record command → result.**
- Blocked (services down, no data, no login)? Stop, name it, ask. Never continue on reading alone.

## 4. Attack each row
**Prove or disprove with a request, test or E2E run:**
- Rules: each applicable AGENTS.md rule holds in the code and at runtime.
- Contracts: every route the client calls exists; field names, types and units match on both sides; no client-side fallbacks for server data.
- States: invalid transitions rejected; concurrent edits conflict instead of overwriting; bulk changes atomic.
- Roles: each role sees and does only its own; a viewer never gets their own data instead of the subject's; identity and tenant come from verified credentials.
- Boundaries: zero records, production-scale volumes, time boundaries (month end, timezone, deadlines), downloads.
- Tests: no loose text assertions, fixed waits or static test data.

## 5. Report from the file
**Summary last, only from proven rows, with counts of ok / defect / not verified.**
- Before writing a defect, check the repo and workspace AGENTS.md for a rule that makes the behaviour by design (e.g. authorization is frontend-only); if one does, the row is ok (by design) with that line cited.
- Defect: severity (P0 data loss, wrong result, leak or privilege · P1 broken workflow or contract · P2 scale or UX), proof (command → output), cause `file:line`. With a register, add it under Defects.
- Suspected: read-only findings, each with the run that would prove it.

## Never
- Fix during the audit; fixes go through `bug-triage` after "go".
- Write "works" or "passes" for anything not run this session.

The test: every Coverage row ends in ok (with evidence), a defect ID, or "not verified (reason)", and the Summary counts only proven rows.
