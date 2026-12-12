---
name: handoff
description: Load when the user asks for a handoff, ends a session, or the thread is long, looping or cut off. Writes a short, verified handoff so a new thread or another agent (Claude, Codex, Antigravity) can continue without the old chat.
---

# Handoff

Write from live evidence, not memory of the chat. Only facts you checked this session; the rest is "not verified".

## 1. Check the state
**`git -C <repo> status --short` and `git log --oneline -5` in each repo touched; read the register in full.**

## 2. Save it
**Register exists: update it. No register: write a handoff file. Commit only that file, on main; never push.**
- Register: fill evidence cells proven this session, replace `## Next step`, add traps the next agent would hit under Risks (one line each), run `register-check`. No separate file.
- No register: `.agents/handoffs/<yyyy-mm-dd>-<topic>.md` in the repo that owns the work; a later one on the same topic replaces it. Spans repos? Ask where.

## 3. Show the block
**One block the user can paste into the next thread, under ~25 lines:**

```
Handoff — <date>
Goal: <one line: what the user wants>
State: <done / in progress / blocked, one line each>
Facts: <verified facts: commits, environments, test data, commands that prove things; mark unverified>
Next step: <the single next action, and whether it needs approval>
Files: <register or handoff file, key source files, uncommitted changes>
Don't: <traps already hit, e.g. wrong BASE_URL, others' uncommitted files>
```

## Never
- Secrets. Progress in the register without evidence.
- Touch other agents' uncommitted files; list them as "not ours, leave alone".

The test: a new agent with only the saved file and this block can take the next step without asking what happened.
