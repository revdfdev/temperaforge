---
name: bug-triage
description: Load when the user reports a bug, regression, wrong value, failing request, error toast or unexpected behaviour, or a test or E2E run exposes an app defect. Finds where behaviour first goes wrong from observed values, proves it, fixes the cause after "go".
---

# Bug triage

Observe, don't infer. A cause is a value you saw go wrong, not code that looks wrong.

## 1. Reproduce the user's exact case
**Same user, data, inputs and environment; capture the actual request and response.**
- Report has two readings? Ask first.
- State env, database and commit before you start.
- Seen on staging or production: reproduce there first. Ask before any action that writes; use a test record.
- Then locally. Your checkout differs from the deployed commit? Say so; never check out over others' uncommitted work without asking.
- Fails there but not locally: the cause is data, config or deploy; diff them.
- Can't reproduce? Report what you ran and stop.

## 2. Ask what changed
**`git log` on the touched paths since it last worked; then deploys, imports, config.**
- Known good point: propose a bisect; it moves the checkout, so ask.

## 3. Trace values, not code
**At each hop (UI → request → handler → service → DB → response) record the actual value; the cause is the first hop where it goes wrong.**
- Code only picks where to look; a log, query or request shows the value. Remove temporary logs.
- Usual suspects: swallowed errors, defaults, empty vs missing, stale caches, old rows without new fields, timezones, JSON key names.

## 4. Try to break your hypothesis
**Rule out the two likeliest other explanations with evidence.**
- Proven = you saw the wrong value and can flip it; otherwise suspected.
- List other sites with the same pattern. Unrelated bugs: mention, don't fix.
- Saved copies that go stale: before the first fix, list every action that can make the value wrong (create, edit, remove, reopen, another service or level) and cover them all in one change.
- Same approach fails twice: stop and report.

## 5. Prove it, then stop
**Code cause: a lowest-layer behaviour test, seen failing for the expected reason. Data or config cause: the query or diff that shows it.**
- Show, then wait for "go": Problem / Cause (proven or suspected, evidence) / Solution (files or records touched, what stays the same, other sites) / Decision: X (or Y).
- Data fixes: dry-run and diff, then wait for "apply".

## 6. Fix and re-run the original case
**Smallest change at the divergence, in the repo's existing patterns; no downstream compensation.**
- Re-run the proof and step 1's case locally.
- Seen on staging or production: after the user deploys, ask, then re-run it there. Until then: "not verified" there.
- Report: Problem / Cause / Fix / Proof (command → result per env) / Not verified.

The test: you can name the hop where the observed value first went wrong, and the user's case now works where it was reported.
