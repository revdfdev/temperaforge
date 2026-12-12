---
name: unslop-commit
description: Load before writing or amending a commit message, and when the user asks to unslop, humanise or check one, or says a commit message looks AI-made. Matches the repo's own log style; plain subject saying what changed, body only for why; cuts narration, file lists, filler and markdown. Never generates messages for projects that ban AI-written ones (Kubernetes, Go and others): there it only checks the user's own draft. Not for code (unslop-code) or UI copy (unslop-ui).
---

# Unslop commit messages

A commit message should read as if a careful teammate on this project wrote it: the project's own log style, what changed and why, nothing else. Shorter is the default fix.

`git-hooks/commit-msg` rejects the mechanical signs (AI credit trailers, emoji, a few filler words, a long or full-stopped first line). This skill covers what a hook can't: shape and tone.

## First: whose rules
- Read `git log --format='%s%n%b' -20` and the repo's CONTRIBUTING or AGENTS.md before writing. The repo's convention beats every rule below: `pkg/path: lowercase summary` and `Fixes #123` in Go, Conventional Commits only where the log already uses them, a plain sentence elsewhere.
- Upstream projects that ban AI-written commit messages (Kubernetes and its sigs, and any project whose contributing guide says so): do not write the message. Check the user's own draft against these rules and the project's, and point out problems; the user rewrites it.

## Cut (cite as M-number)
- **M1** Narration: "This commit…", "This change…", "Updated X to…", "Fixed:", "Now we…", "As requested". Say what the code does after the change.
- **M2** Vague subjects: "various improvements", "minor fixes", "refactor code", "update files", "address review comments". Name the thing that changed.
- **M3** Lists of every file, function or step touched. The diff has them; keep only what a reviewer can't see from it.
- **M4** A body that restates the subject or the diff. Body only when the reason, a constraint or a trade-off isn't obvious; then say why.
- **M5** Markdown in the body: headings, bold, checklists, nested bullets. Plain text wrapped at 72; a short flat list only if the log already uses them.
- **M6** Selling: impact claims, "improves performance" without a number, "robust", "seamless", "comprehensive", "enhance", "leverage", "ensure".
- **M7** Writing tics from unslop-ui's Writing rules: em dashes, forced threes, "not just X but Y", adverbs, filler ("in order to").
- **M8** Subject form: imperative or the log's own form, 72 characters or fewer, no full stop, no emoji, no ticket number in front unless the log does that.
- **M9** Trailers: none credit a tool. Keep the ones the project requires (`Fixes #N`, a person's `Signed-off-by` for DCO, `Change-Id` on Gerrit).

## Guardrails
- Never add flaws to look human: no typos, fake history, invented reasons or uneven style. Consistency with the log is the goal.
- State only what the diff and the conversation show. Never invent a motive, a bug report or a measurement.
- One commit, one change: if the subject needs "and", say so to the user instead of hiding it.
- Never remove a required trailer or reference.

## Steps
1. Read the log and contributing rules; read the staged diff.
2. Upstream project with an AI ban: stop at checking the user's draft (M-number per problem).
3. Otherwise write subject, then a body only if M4 calls for one.
4. Check against M1–M9; the hook runs on commit.
