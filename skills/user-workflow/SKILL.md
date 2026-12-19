---
name: user-workflow
description: Load before writing test scenarios, E2E or QA checks, or a staging proof for a feature people use at work (payroll, HR, accounts, approvals), and before adding a rule that limits when or by whom something can be done (date windows, locks, caps, roles). Learns how the team really does the task from live evidence, confirms it with the user in one line, asks only what the evidence cannot show, saves the answer, then tests and proves the task the way they do it.
---

# User workflow

Test the job people do, not the rule the code enforces. A rule can pass every test and still block the team's normal day.

## 1. Look for the evidence first
**Before asking, find out how the team already does this task.**
- Facts already saved: `.agents/business-rules.md` (see `business-rules`), trackers, handoffs, memory. A saved fact is confirmed in one line, not asked again.
- Live data: when records are created, locked, approved and changed compared with the period they belong to (a month locked weeks after it ends means the team works behind the calendar); who did it; how often things are redone.
- The app: the buttons and flows that exist for this (unlock, recalculate, reopen, bulk, import). A feature that exists is a routine move, not an edge case.
- What the users wrote: requirement notes, bug reports, examples in their own words.

## 2. Confirm in one line, ask only the rest
**State what the evidence shows as one plain sentence and ask "correct?". Then ask only what evidence cannot show.**
- Example: "November here is locked in mid-December, so HR works one month behind the calendar; correct?"
- Only the user knows: what they expect the system to do by itself, who may do what, what counts as normal versus an exception, how a feature with no history will be used.
- One question at a time, in the user's words. No evidence and no saved fact: ask before writing scenarios or a rule.

## 3. Save the answer
**Write each confirmed fact under "How the team works" in `.agents/business-rules.md` at the workspace root (the repo's when there is no workspace), with the date and who said it.**
- One line per fact, stated as the team's practice, so the next agent confirms it instead of asking.
- A fact the user corrects replaces the old line.

## 4. Scenarios from the user's day
**Walk through the task as the user does it, then write scenarios from that walk.**
- Real dates: today's date in real life, the period they are working on, what is already locked or approved.
- Their order of steps, their roles, their routine moves from step 1 (reopen, recalculate, lock again, correct and redo).
- For every limiting rule (date window, lock, cap, role, required field): one scenario that asks "does this block the normal day?" A rule that does is a defect to raise, not a test to pass.
- What they type versus what the system must work out and show them.

## 5. Prove it the way they do it
**The final proof goes through the screens they click, with their kind of data and their dates.**
- API, database and log checks support the proof and show the saved state; they never replace the screen.
- Use the app's own routine moves to reach the state (reopen a past period, recalculate) instead of moving the proof to other dates or calling it blocked. Try the real call before saying anything blocks it.
- Writes to a shared environment follow the project's rules: back up, name what changes, get the OK, restore the same way, show before and after.

## Never
- Treat the current code's rule as the requirement when it conflicts with how the team works; raise the conflict.
- Ask what the evidence already answers, or ask again what is saved.
- Call a task blocked by a lock, date or role before trying the app's own way around it.
