---
name: read-handoff
description: Load when the user asks to read, load or continue from the last handoff, or starts a session with "where were we" / "pick up where we left off". Finds the newest handoff or register, checks it against live git state, and summarises it. Does not start the work.
---

# Read handoff

Read, check, summarise, then wait. Do not take the next step until the user says so.

## 1. Find the latest
**Look in the current folder and its repos one level down:**
- `.agents/handoffs/*.md` and `*/.agents/handoffs/*.md`
- `.agents/trackers/*.md` and `*/.agents/trackers/*.md` (a handoff updates the register instead of writing a file when one exists)

```sh
find -L . -maxdepth 4 -path '*/.agents/*' \( -path '*/handoffs/*' -o -path '*/trackers/*' \) -name '*.md' ! -name TEMPLATE.md -printf '%TY-%Tm-%Td %p\n' 2>/dev/null | sort -r | head -5
```
Newest wins: by the date in a handoff's filename; for a register, by its last commit (`git log -1 --format=%cs -- <file>`) or the date in its `## Next step`. Same date on two candidates, or the user named a topic that matches another file: show the top 3 and ask which.
Nothing found: say so and stop. Do not search elsewhere without asking.

## 2. Read it in full
**The whole file, plus any register or file it points to for the next step.**

## 3. Check it against live state
**`git -C <repo> status --short` and `git log --oneline -5` in each repo it names.**
Note drift: commits after the handoff, uncommitted changes it does not mention (not ours, leave alone), files it names that no longer exist.

## 4. Show the summary (under ~15 lines)
```
Handoff — <file path> (<date>)
Goal: <one line>
State: <done / in progress / blocked>
Next step: <the single next action, and whether it needs approval>
Don't: <traps listed in the handoff>
Drift since: <commits, uncommitted changes, missing files; or "none">
```
**Then ask: take the next step, or something else?**

## Never
- Start the next step, edit files or run anything beyond read-only commands before the user answers.
- Trust the handoff over live state; when they differ, say so.
