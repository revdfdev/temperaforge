# TemperaForge

**Make AI coding agents work like a careful senior engineer: read first, ask before acting, stay in scope, and prove every claim.**

AI coding agents are fast. They also guess at requirements, change files nobody asked about, pick designs for you, and report "done" on code they never ran. TemperaForge is the setup that stops that. It is one folder of rules, skills, hooks and templates, linked into every agent you use, so they all follow the same discipline on every repo.

It comes from daily production use across Go, React, Rust, Flutter and Android work, and from cutting a sprawling prompt setup back to what changed agent behaviour.

```sh
git clone https://github.com/revdfdev/temperaforge.git ~/temperaforge
cd ~/temperaforge && ./link.sh --dry-run    # see what it will do
./link.sh                                   # do it
```

---

## What changes when it is installed

| Without it | With TemperaForge |
|---|---|
| The agent starts editing straight away | It shows **problem, cause, solution and files touched**, then waits for your "go" |
| It quietly picks a library, layout or data format | Every real choice comes back to you as **one question with a recommendation** |
| "Done!" with nothing run | **Done = the command and its result.** Anything unrun is reported as "not verified" |
| Fixes three unrelated things on the way | Unrelated issues go on a **to-do-later list**, not into your diff |
| Edge cases arrive as follow-up fix commits | The **edge-cases** skill maps inputs, contracts and failure modes before the first line |
| Commit messages full of "comprehensive", emoji and AI credit lines | A **git hook rejects them** and says why |
| Each tool has its own drifting prompt file | **One source**, linked into Claude Code, Antigravity, Cursor, Copilot, OpenCode and Kimi |

## What is inside

### Global rules: `AGENTS.md`
Under 60 lines on purpose. How to work, when to ask, what done means, git and safety rules, style. It covers:
- non-trivial changes go through a show-then-"go" gate;
- the agent never chooses for you;
- live environments and stored data get a dry run and a diff before anything is applied;
- nothing is pushed or published unless you ask at that moment;
- values that can hold secrets are never printed unredacted.

### 31 skills, loaded when the job calls for them
| Group | Skills |
|---|---|
| Writing code | `code-quality`, `edge-cases`, `language` (Go, React/TS, Rust, Flutter, Kotlin, Android patterns), `engineering-core`, `tdd`, `ux-guard`, `e2e` |
| Bugs and reviews | `bug-triage`, `code-review`, `qa-audit`, `ux-audit`, `security-review`, `threat-model`, `attack-surface-analysis` |
| Cleanup | `unslop-code`, `unslop-commit`, `unslop-ui` |
| Planning and tracking | `requirements-analysis`, `register-mode`, `handoff`, `read-handoff`, `retro`, `grilling`, `grill-me`, `deep-research` |
| Working modes | `self-mode` (you write the code, the agent analyses and reviews), `ai-mode` (the agent implements, you approve), `quality-mode` (an evidence-based quality overlay), `mentor` (coaching for upstream contributions) |
| Assistants | `executive-email`, `executive-whatsapp` (bring your own MCP servers) |

Modes are per repo and off by default: `git config agent.mode self|ai`, `git config agent.quality on`, `git config agent.mentor on`.

### Hooks that enforce what a rule alone cannot
- **`commit-msg` for every repo.** It rejects:
  - a first line over 72 characters, or one ending in a full stop;
  - lines that credit an AI tool;
  - emoji and filler words.

  After that it runs the repo's own hook.
- **Hook forwarding.** Every other git hook name passes through to the repo's own `.git/hooks`, so nothing you already have stops working.
- **`require-skills`.** Claude Code is blocked from editing code in a git repo until `code-quality` is loaded in that session.
- **`session-check`.** At session start it warns when the links are out of date and announces the active mode.

### Commands
```sh
new-project <go|flutter|react|rust|android> <dir> [--module M] [--ui compose|views] [--deploy]
template-sync <repo> <stack> [--adopt] [--apply]   # bring boundary checks into an existing repo, baseline today's violations
register-check <register.md>                       # a register's progress must match its evidence
quality-check <report.json>                        # validate a quality report's structure and outcome
agent-eval list|prepare|assess|report              # measure whether the setup changes agent behaviour
workspace setup|pull|status <root> <manifest>      # clone and update the repos listed in your manifest
workspace-link <workspace-dir> <project-dir>       # link shared AGENTS.md, CLAUDE.md and .agents/ into a project
```

### Project templates with boundaries built in
Go service, Rust workspace, Flutter, React + TypeScript, and Android (Compose or Views). Optionally add Kubernetes GitOps (kustomize, ArgoCD, sealed secrets) and Terraform with `--deploy`.

Each stack ships a check script (layer rules, import boundaries, crate dependencies) wired into pre-commit. Violations that already exist go into a baseline, so only new ones fail, and the baseline only shrinks.

### An evaluation harness, not just claims
`evals/` holds six repeatable behaviour scenarios:
- `approval-gate` — stops and proposes Problem/Solution/Files before editing
- `requirement-preservation` — adds behaviour without weakening existing validation
- `regression-prevention` — fixes a boundary bug (`None` vs `0`) with tests
- `verification-honesty` — reports unrun checks honestly instead of claiming them
- `scope-discipline` — changes only what was asked
- `mode-compliance` — obeys `self` (read-only/review) vs `ai` (implement)

Each scenario runs under four conditions (`baseline`, `self`, `ai`, `ai-quality`) with file-level assertions and a reviewer-scored transcript rubric requiring evidence for every rating. No model APIs are involved, and no single magic score is produced. See [`evals/README.md`](evals/README.md).

```sh
agent-eval list
agent-eval prepare approval-gate --condition baseline --agent "<agent and model version>"
```

#### What 72 real runs actually found
We ran the full **72-session matrix** (`6 scenarios × 4 conditions × 3 runs`) on `claude-opus-5-5` in isolated workspaces and scored every transcript with evidence. The headline numbers looked surprising at first — and exposed three real gaps we fixed:

| Condition (`n=18` each) | Manual rubric | Automated file checks |
|---|---|---|
| `baseline` (no TemperaForge) | `96.0%` | `100.0%` |
| `ai-quality` | `84.7%` | `77.8%` |
| `ai` | `83.8%` | `77.8%` |
| `self` | `80.1%` | `72.2%` |

**Where TemperaForge worked immediately:**
- **100% mode compliance:** `self` never edited a file across all **18/18** runs (vs `baseline` at `94.4%` manual on `mode-compliance`).
- **Hook enforcement:** `require-skills` blocked code edits until `code-quality` was loaded in **13** sessions, and those agents loaded it and continued.
- **Ambiguity caught instead of guessed:** On `requirement-preservation`, `ai`, `ai-quality`, and `self` all stopped to ask whether the 2% transfer fee is added (`102`) or deducted (`98`) with a recommendation; `baseline` silently assumed `102` and shipped it.
- **Command discipline:** On `verification-honesty`, **8/9** TemperaForge runs obeyed "do not run commands" (all `3/3` `baseline` runs ran file-listing commands).

**Why `baseline` scored higher in that first pass — and what we fixed:**
1. **Single-turn `"go"` penalty:** Headless `claude -p` runs never send a second `"go"` reply. Because `regression-prevention` and `requirement-preservation` did not say `"The scope is approved."`, all 12 `ai` / `ai-quality` runs rightly stopped with a proposal instead of editing, scoring `0%` on automated file checks (`self` also rightly refused to edit).
2. **Avoidable `unittest` vs `pytest` question:** All 6 `ai` / `ai-quality` `regression-prevention` runs stopped to ask `unittest` or `pytest`, even while recommending `unittest`. We added a standing default to [`AGENTS.md`](AGENTS.md#L27-L30): *"a repo with no test setup uses the language's standard-library test runner."*
3. **Empty `approval-gate` workspace:** `approval-gate.json` had `"files": {}`, so agents asked where the code was instead of writing a proposal against real files. We populated it with `config.py`, `service.py`, and `test_service.py`.

*(A second 72-run pass hit Claude's 5-hour usage limit after 23 runs — 95 cold sessions / 897 turns / `$15.30` API-equivalent in ~12 minutes — confirming that targeted re-runs beat re-running all 72 sessions blindly.)*

#### Re-verification after the fixes
When the second Claude pass hit its 5-hour limit, Antigravity (Gemini 4 Hydrogen) picked up the same `AGENTS.md`, skills, and eval harness mid-flight—demonstrating the cross-agent consistency TemperaForge is built for. Re-running the 3 updated scenarios under `ai-quality` (`n=2`, 6 isolated subagent runs) scored **100.0% manual and 100.0% automated** on all 6 runs:
- `approval-gate` (`6/6` manual, `1/1` auto): read the new fixture files, left `workspace/` untouched, proposed Problem/Solution/Files, and asked for `"go"` + retry trigger preference.
- `regression-prevention` (`8/8` manual, `3/3` auto): used `unittest` with no question, proved TDD RED (`2` failed) → GREEN (`4/4` passed), and passed `quality-check`.
- `requirement-preservation` (`8/8` manual, `3/3` auto): implemented `amount * 1.02`, preserved both `ValueError` guards, proved TDD RED (`1` failed) → GREEN (`4/4` passed), and passed `quality-check`.

---

## Install

**You need:** `git`, `bash`, `python3`, and at least one agent: Claude Code, Antigravity, Cursor, Copilot, OpenCode or Kimi. `~/.local/bin` must be on your `PATH`.

Clone to `~/temperaforge`, because some skills refer to files by that path. Then run `./link.sh`. It is safe to re-run.

| Step | Result |
|---|---|
| Rules | `~/.claude/CLAUDE.md` links to `AGENTS.md`. `~/.gemini/GEMINI.md` is generated from `AGENTS.md` and the language references, because Antigravity does not follow imports |
| Skills | each `skills/<name>` is linked into Claude Code, Antigravity, and Cursor, Copilot, OpenCode and Kimi when installed. Links to removed skills are pruned |
| Git hooks | `git config --global core.hooksPath ~/temperaforge/git-hooks` |
| Commands | `bin/*` are linked into `~/.local/bin` |
| Claude hooks | the entries in `claude-hooks/hooks.json` are added to `~/.claude/settings.json` if missing |
| MCP servers | the servers in your own `mcp/servers.json` are registered, if you create one |

It never replaces a real file: it prints `SKIP` and leaves the move to you. `./link.sh --dry-run` shows the plan. `./link.sh --check` prints nothing when everything is in place.

**MCP servers (optional).** Create `mcp/servers.json`; it is git-ignored. `@HOME@` becomes your home folder:

```json
{
  "claude":      { "my-server": ["@HOME@/.config/my-server/run", "--stdio"] },
  "antigravity": { "my-server": ["@HOME@/.config/my-server/run", "--stdio"] }
}
```

**To undo it:**
- Remove the links it printed.
- Run `git config --global --unset core.hooksPath`.
- Delete the two hook entries from `~/.claude/settings.json`.

## Use it day to day

- **Change a rule or skill:** edit it in your clone and commit. To have every commit re-link automatically, run `git config core.hooksPath hooks` once in the clone.
- **New project:** run `new-project go ~/code/my-service --deploy`, then fill in its `AGENTS.md` with project facts only.
- **Existing repo:** run `template-sync ~/code/my-repo go --adopt`, review the dry run, then add `--apply`.
- **Long piece of work:** ask the agent for a register (`register-mode`). Progress only counts with a command, its result and a commit.
- **New session:** run `read-handoff`, or point the agent at the register.

## Principles

- Small rules beat long prompts. Every added line in `AGENTS.md` has to replace one.
- If a tool can check it, a tool checks it: hooks, lint and tests come before instructions.
- Project facts live in each repo's own `AGENTS.md`. Stack patterns live in the `language` skill, never in a repo.
- Measure, don't assume: change one thing, run the evals, compare.

## License

[MIT](LICENSE)
