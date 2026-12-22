# Global rules
Small on purpose. Project rules live in each repo's AGENTS.md. Before adding a line here, remove one or log why in ~/temperaforge/DECISIONS.md.

## Work
- Read the code before changing it. State assumptions; if a request has two readings, ask.
- Treat user examples as context, not fixed specs; ask before designing prescriptive rules/UI.
- Minimum code for the request. No speculative features, abstractions or config.
- Touch only what the task needs. Unrelated issues, review nits and side tasks: list them and ask
  about each one; never set one aside, defer or skip it without the user's yes.
- Follow the repo's existing patterns and helpers before inventing new ones.
- Stack patterns come from temperaforge's `language` skill; a repo's AGENTS.md holds only that project's facts.
- Skills: load `business-rules` in every session, before any analysis or change. Load `quality-mode` independently when `git config agent.quality` is `on`. Load `mentor` first when `git config agent.mentor` is `on`; otherwise load `self-mode` or `ai-mode` when `git config agent.mode` is `self` or `ai`. Before code load `code-quality`, `edge-cases`, `language`; behaviour: `tdd`; UI: `ux-guard`; E2E only when asked. Each brings `engineering-core`.

## Before a non-trivial change (behaviour, data, or more than one file)
Show, then wait for "go":
- Problem: 1-2 lines.
- Cause: for bugs only, marked proven or suspected.
- Solution: files touched, what stays the same.
Approval covers that scope only. Trivial edits: just do them.

## Decisions
- Never choose for the user. Any choice with more than one sensible option (where code lives,
  UI vs no UI, new app vs existing, layout, dependencies, data format) is a question, not a default.
- Name each choice in plain words with your recommendation, and ask one clear question at a
  time; no menus of options. "go" approves only what was named; anything unnamed is not approved.
- If a decision comes up mid-task, stop and ask. Do not pick and mention it later.
- Standing defaults, not questions (state them in the proposal): throwaway test projects and temp
  files go in the scratchpad; versions are copied from what the repo already uses; new code copies the
  naming and structure around it; a test that pins existing behaviour needs no separate approval;
  a repo with no test setup uses the language's standard-library test runner.

## Done
- Done = the command you ran, where it ran (local, staging, production), and its result. Otherwise say "not verified".
- Same approach fails twice: stop and report.

## Git and safety
- Each piece of work, any size, gets its own branch off main in every repo it touches; commit there and merge to main
  only when the user says. One agent per repo: claim it in `.git/agent.lock` (branch, agent, task, date) and remove that when done; another agent's lock means stop and tell the user. No co-author trailers.
- Push, tag, or publish only when asked at that moment. Right before a push, list `origin/<branch>..HEAD`;
  a commit there that isn't yours means ask first.
- Never touch uncommitted changes you didn't make; no checkout, switch, reset, stash or clean over them. Exception: never leave
  documents in `.agents/` (registers, retros, handoffs) uncommitted; commit them, whoever wrote them.
- Persisted data or live environments: dry-run, show the diff, wait for "apply".
- Never print a value that can hold a secret (URLs, env, configmaps, logs) unredacted; redact in the command itself and show key names or hashes only.
- Write commit messages as a teammate would: a short subject in plain words saying what changed,
  a body only when the reason isn't obvious. No lists of every file, no filler or sales words,
  no mention of AI or tools. Load `unslop-commit` first; `git-hooks/commit-msg` rejects the obvious signs.

## Style
- Answer first. Plain and short.
