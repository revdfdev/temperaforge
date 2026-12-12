---
name: retro
description: Load when the user asks for a retro or ends a session, after the handoff. Reviews what went wrong and right from live evidence, shows it to the user, then asks per lesson whether and where to save it. Nothing is saved without the user's yes.
---

# Retro

Write from live evidence, not memory of the chat. Only facts you checked this session; the rest is "not verified".
Interactive: the user sees everything before it is saved and decides each lesson. Nothing is written silently.

## 1. Check the state
**`git -C <repo> log --oneline` for the session's commits and `git status --short` in each repo touched; read the register's Defects and Next step.**

## 2. Draft it (under ~30 lines) and show it
- **Wrong:** each mistake as a fact and its cause (what was assumed, what was skipped). Include corrections the user made.
- **Asked:** decisions put to the user, and any chosen without asking.
- **Verified:** each claim with the command and result. Anything not run: "not verified".
- **Open:** what is left and who must act.

**Show the draft. Ask: save it to `<workspace>/.agents/retros/<yyyy-mm-dd>-<topic>.md`, change it, or skip?**
On yes: save in the workspace that owns the work (a later retro on the same topic and day replaces it). Commit only that file, on main; never push unless asked at that moment.

## 3. Propose each lesson
A lesson is something that should change how a future session works: a correction, a confirmed approach, a trap, a missing fact.
For each one, tell the user:
- **Lesson:** one line.
- **Why keep it:** what goes wrong next time without it. If it is a one-off or already recorded, say so and recommend dropping it.
- **Check similar cases:** before proposing a fix to one skill, template, or script, check sibling files for the same pattern so the fix is consistent.
- **Where (recommended):** one of the destinations below, with the exact file.

| Destination | Fits when |
|---|---|
| Repo or workspace `AGENTS.md` | A fact about that project every agent needs (commands, owners, contracts, domain rules) |
| Global `~/temperaforge/AGENTS.md` | True for every repo. Under 60 lines: name the line to remove, or log why in `DECISIONS.md` |
| A skill's `SKILL.md` | A step that skill got wrong or skipped |
| Register `## Risks` | A trap specific to that piece of work |
| Memory | A preference about how the user works that has no better home (Claude only; other agents never see it) |
| Drop | One-off, already in code/git/a register/a rule, or not proven |

Prefer the repo files over memory: they are shared with every agent and reviewed in git.

## 4. Ask, one lesson at a time
**Use the multiple-choice question tool when there is one (recommended destination first, marked "(Recommended)"; "Drop" always an option); otherwise a numbered list and wait for the reply.**
The user may pick another destination or reword the lesson. A bare "go" means the recommended destination for that lesson.

## 5. Write only what was approved
- Show the exact line(s) for any rule, skill or `AGENTS.md` change before writing it.
- Memory: follow the memory instructions; update an existing file rather than duplicate.
- Commit repo files on main, only the files you changed; never push unless asked at that moment.

## 6. Report
**One list: each lesson → where it was saved (file path, commit) or "dropped". Plus the retro file path, or "not saved".**

## Never
- Save anything the user did not approve. Secrets. Praise without evidence.
- Touch other agents' uncommitted files.
- Save to memory what the repo already records (code, git history, trackers).
