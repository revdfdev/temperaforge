---
name: requirements-analysis
description: Load when a feature request or change is new, cross-service, or unclear on scope or ownership, before any design or code. Turns it into a written brief in one pass. Not for bug fixes (bug-triage) or work already tracked (register-mode).
---

# Requirements analysis

One read, one round of questions, one brief, then stop. Every fact has a source.

## 1. Read first, no questions yet
**The request, any linked register (in full), the workspace's and repo's AGENTS.md rules, and the code it touches.**
- Answer what the code can answer yourself; cite it as `file:line`.
- Never describe code you did not open this session.
- Search the history of every repo the request touches for an earlier attempt (`git log --all -S'<setting or field name>'`), and say what it left behind before proposing a design.
- For each required field, find what the existing logic already works out before proposing a value; never offer a constant or placeholder.

## 2. One round of decisions (max 5)
**Ask only what changes the brief and the code cannot answer, as "Decision: X (or Y)" with your recommendation and why.**
- "defaults" accepts the recommendations shown in this round, nothing else.
- Still unclear after the round: it becomes an Open decision. Later decisions mid-task are still asked when they come up.

## 3. Write the brief once
**Sections: Goal, Boundary, Rules that apply, Data and contracts, Acceptance criteria, Open decisions, Risks.**
- Goal: the user's words, 1–2 lines. Boundary: Changes / Reaches / Stays the same.
- Rules that apply: each workspace or repo AGENTS.md rule this touches (ownership, scale, permissions, errors), quoted, with how the design meets it.
- Data and contracts: collections, fields, events, payloads, each with `file:line` or "new".
- Acceptance criteria: one testable statement each, with how Tests, Review, E2E and Staging will prove it.
- Every fact cites `file:line`, the user's message, or is an Open decision. Risks: max 3.

## 4. Stop
**End with: `Reply "go" to turn this into a register, or send edits.`**
- "go" → load register-mode now; the brief becomes the register (Goal, Boundary, ACs as Traceability rows, Open decisions under Decisions marked open). No second document.
- Open decisions stay open: ask before the slice that needs one.
- Edits → apply once and stop again. Same point raised twice: make it an Open decision.

## Never
- Start design or code from this skill. Self-review loops or unasked rewrites.

The test: every line in the brief traces to code you read, a rule you quoted, or the user's words; nothing else is decided.
