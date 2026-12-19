---
name: business-rules
description: Always on. Load at the start of every session, before any analysis, proposal, review or code change. Keeps business rules from being broken. It reads the project's rules file, asks the user whether unexplained existing behaviour is a rule, and saves the answer. It never changes, labels or works around a rule without the user's yes.
---

# Business rules

Existing behaviour is a business rule until the user says otherwise. The rules file holds what the user confirmed; nothing else decides a rule.

## The file
- `.agents/business-rules.md` at the workspace root (a folder holding several repos); a standalone repo keeps its own. The session-check hook prints the path.
- Grouped by area (`## Payroll`, `## PT`, `## How the team works`). One line per rule in the user's words, then `(who, YYYY-MM-DD; where: file, setting or screen)`.
- No file yet: create it with the first confirmed rule.

## 1. Read before you think
Read the rules file before analysing, proposing, reviewing or changing anything. A saved rule is the requirement. It outranks requirement documents, examples, docs, code comments and your own sense of what is correct.

## 2. Unknown behaviour: describe and ask, never judge
When existing behaviour looks odd, inconsistent, or differs from a requirement, and it is not in the file:
- Describe it; don't label it. Write: "Today X happens (where). The requirement says Y. Is X a rule?" Never call it a bug, gap, problem, mistake, or "wrong" without one of two things: the user's answer, or a value seen going wrong in live data (`bug-triage`).
- Look in git log and docs for why it is there. Report what you find as evidence, not as the answer.
- One question at a time, with your recommendation.
- Until it is answered, leave the behaviour as it is and build on neither reading.

## 3. Save the answer
- Confirmed as a rule: add the line. If the user wants it changed instead, the change goes through the normal proposal, and the new rule is saved once approved.
- A correction replaces the old line. Never delete or reword a rule without the user's yes.
- Commit the file with the other `.agents/` documents.

## 4. Proposals and changes
- Every proposal names each existing rule or behaviour it changes ("Changes rule: …"), or says "No rule changes."
- New limits are new rules. Limits include blocks, validations, required fields, caps, locks, date windows, role checks and changed defaults. Propose each one by name. Build it and save it only after the user's yes on that rule.
- Never change, work around or "fix" a saved rule in passing, whether in code, tests, data or copy, without the user's yes on that rule.
- A requirement (FRD, ticket, example) that conflicts with a saved rule: show both and ask which wins.

## Never
- Treat your own idea of correct as a rule, or an oddity in the code as a defect, without the user's word.
- Add a rule the user didn't confirm because it seems safer.
- Ask again what the file already answers.
- List as left, next or suggested anything the rules file or the register's Decisions rule out.
