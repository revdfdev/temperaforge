---
name: register-mode
description: Load before creating, updating or resuming any tracker or register, and for multi-slice, cross-service or multi-session work. One page where progress = acceptance criteria proven with evidence, stage by stage; everything else serves that.
---

# Register mode

The register measures completion, not process. Writing in it is never progress; evidence that turns an AC's stage green is.

## 1. Place it
**One register per piece of work, at the path the repo's AGENTS.md names, else `.agents/trackers/<slug>.md` in the owning repo.**
- Spans repos and AGENTS.md doesn't say where? Ask.
- Never anywhere else. Done: move it to `.agents/trackers/completed/`; no closing report.

## 2. Start it, then stop
**Copy `~/temperaforge/templates/common/.agents/trackers/TEMPLATE.md`; keep its sections only.**
- Fill Goal (the user's words), Boundary, Traceability (one testable AC per row) and Slices.
- Show them and wait for "go"; the approved Boundary changes only with a new "go".

## 3. Work it
**Read it in full before acting; live code and git beat it. Disagree? Fix the register first and say so.**
- New scope → Proposed scope; it waits for "go".
- A defect → Defects, then fixed through `bug-triage` or parked by the user; never dropped.
- A design change makes some requirements stale: rewrite or remove them before the next report; never report a stale requirement as a gap.
- Decisions holds decisions only (decision, why, rejected option); never commit logs or status notes.

## 4. Prove it
**After each slice reaches staging, do one real save there and read it back before starting the next slice.** Unit tests cannot see two services sharing a collection.

**A stage cell (Tests, Review, E2E, Staging) counts only with `command → result` run after the last code change, plus the commit.**
- Review: a code-review run (e.g. `/code-review`) on the commit → result. E2E: `command → result` + commit when E2E is in scope and requested by the user; otherwise `N/A (<reason>)` (e.g. `N/A (not requested)` or `N/A (backend only)`), honoring `e2e`'s rule against running E2E unasked. Staging: the pre-production environment the project deploys to (often called development or staging) → result.
- Progress is computed, never claimed. An AC is done when all four stages are proven.
- Update when a stage is proven, not during work. Each session ends on evidence or one named blocker in Next step.
- Run `register-check <file>` after every edit and before committing it; it must pass.

## Never
- Other documents beside the register: no analysis, readiness, summary or handoff files. (A qa-audit file in `.agents/audits/` is its own work, not part of a register.)

The test: Progress moved only because evidence cells filled, and `register-check` passes.
