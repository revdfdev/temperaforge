---
name: ux-audit
disable-model-invocation: true
description: Deep UX, UI and design audit of a whole web frontend (every route and screen) or one module. Finds what blocks, confuses or slows users, proves each finding with code and screenshots, and ranks fixes. Use when the user asks for a UX/UI/design audit or review of the app. Audits only; fixes come after "go".
---

# UX audit

A screen is judged by whether a person can finish their task on it, first time, without help. Look at it running, not only at its code.

## 1. Open the audit file
**`.agents/audits/<yyyy-mm-dd>-ux.md` in the frontend repo; resume it if it exists. Commit only that file, on main.**
- Sections: Scope, Environment, Screens, Patterns, Findings, Not verified, Summary.
- Update it as screens finish, so the audit survives across sessions.

## 2. Inventory, then stop
**Every route and screen from the router and menu, grouped by module, with `file:line`: its main task, roles, and the shared components it uses (layout, grid, form, dialog, sidebar, toast).**
- Rules: the repo's and workspace's AGENTS.md (page standards, forms, dialogs, number and date formats) are the bar; this skill adds no project rules.
- Ask which environment and login to use; read only, never save, submit or delete. Screenshots at desktop (1440) and mobile (390) widths.
- Show the inventory, the module order and the environment question; wait for "go".

## 3. Audit each screen
Walk the main task as its user would, then check every area in [references/checklist.md](references/checklist.md). Per screen, record: screenshots, task walked (steps and clicks), and each finding.
- A finding names what the user hits, where (`file:line` + screenshot), and the rule or heuristic it breaks.
- Copy and decoration: apply `unslop-ui` rules (cite U-numbers); don't restate them.
- Can't render or reach the screen (no data, no role, crash)? Record it under Not verified with the reason; never judge from code alone without saying so.

## 4. Find the patterns
**The same problem on three or more screens is one Pattern: fix the shared component or rule once.**
- List each Pattern with the screens it hits and the component that owns it.
- Also note good screens worth copying, so fixes follow the best existing pattern instead of a new one.

## 5. Rank and report
**Severity by what it costs the user:**
- **P1** blocks or breaks a task: dead end, data lost or entered wrong, action with no feedback, wrong number shown, inaccessible control.
- **P2** confuses or slows: unclear next step, inconsistent pattern, missing state, extra steps, hard-to-scan table.
- **P3** polish: wording, spacing, alignment, visual noise.
- Summary last: counts per severity and module, top Patterns, then a fix order (Patterns before single screens, P1 first) in batches the user can approve.

## Never
- Fix during the audit; fixes go through the normal change flow after "go", one batch at a time.
- Redesign from taste: every finding names the user's cost and the rule or heuristic.
- Invent data or click anything that writes.

The test: every screen in the inventory ends with screenshots and findings, "clean", or "not verified (reason)", and the Summary counts only what was seen.
