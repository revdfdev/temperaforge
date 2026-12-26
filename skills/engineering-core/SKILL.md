---
name: engineering-core
description: Shared rules for every code change, test or review — risk levels, the behaviour contract and the review boundary. Load together with tdd, e2e, code-quality or code-review; not for questions or docs.
---

# Engineering Core

Project rules (repo and workspace `AGENTS.md`) win where they differ from any skill, e.g. where tenant identity comes from or where authorization is enforced.

## Risk levels
Classify each change before choosing verification depth. Scale with impact and uncertainty, not line count; never downgrade risk to save work.
- **Trivial:** isolated, reversible, no behaviour or contract impact (formatting, comments, copy). Check the diff and run the relevant checks; no scenario process.
- **Normal:** ordinary feature, bug fix, refactor or integration change. Relevant scenarios and regression tests.
- **High-risk:** authentication, authorization, tenant isolation, cryptography, payments/payroll/tax, migrations, data deletion, concurrency, distributed messaging, shared contracts, architecture. Full impact map, the skill's reference catalogue, wider regression.
- Login or permission change: before any deploy, run every role against every route on the old and new code and compare. Each difference must be one the user approved.

## Behaviour contract
For every non-trivial change identify:
- **New** behaviour introduced. **Preserved** behaviour that must keep working (positive and negative: what was rejected stays rejected).
- **Forbidden** behaviour that must never occur. **Intentionally changed** behaviour the user explicitly approved.
Never weaken tests, validation, permissions or contracts to make a change pass. Never read an ambiguous requirement as permission to remove existing behaviour.

## Review boundary and evidence
Code review is read-only. Report exact commands and results; mark anything not run "not verified"; state gaps, assumptions and untested areas.
Never call code, config or a service unused, dead, safe to remove, or the cause (or not the cause) of a problem until live evidence shows it: callers, the deployments and configs that point at it, logs, metrics, a real request. A repo search alone is not proof. When the user's setup is unknown, ask instead of assuming.
Before saying a person can do something in the app, run that exact action on staging or a local copy and read the saved result back; code that looks right is not proof. Not run: say "not verified".
Before running any mutating command (scripts, migrations, deploys, or linkers), verify the actual target environment and state (host, DB, cluster, file/symlink state) rather than assuming it from memory or docs.
