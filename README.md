# TemperaForge

**Engineering discipline for AI-assisted software development.**

TemperaForge is a model-agnostic framework for giving coding agents a consistent engineering process: understand the requirement, respect the project's boundaries, preserve existing behaviour, test changes, review the result and report evidence honestly.

It is not another coding agent, prompt pack or autonomous software factory. It is the engineering system around the agent.

> **Forge better habits. Build more reliable software.**

## Why TemperaForge

AI coding tools can produce code quickly. Reliable software still depends on the work around that code:

- Requirements must be understood before implementation.
- Existing behaviour and contracts must survive a change.
- Risk determines how much analysis and verification a change needs.
- Tests should prove observable behaviour, including rejection paths.
- Reviews must be evidence-based and separate defects from preferences.
- Agents must say what they did not verify.

TemperaForge makes those expectations explicit and reusable across repositories and compatible coding agents.

## What is included

| Capability | What it does |
|---|---|
| **Shared operating rules** | Human approval, scope discipline, behaviour preservation, risk-based engineering and evidence-based verification in [AGENTS.md](AGENTS.md). |
| **Self Mode** | The agent analyses, investigates and reviews; the developer writes the code. |
| **AI Mode** | The agent designs and implements approved work, then verifies and reports it. |
| **Quality Mode** | An independent quality overlay for requirements traceability, behaviour preservation and evidence. |
| **31 reusable skills** | The complete reusable skill set from the source collection, including engineering, security, UX, QA, research, planning, continuity, cleanup, mentoring and communication. See the [full skills catalogue](skills/README.md). |
| **Language references** | Go, Rust, React, Flutter, Kotlin and Android guidance under [skills/language/references](skills/language/references/). |
| **Project templates** | Common, Go, Rust, React, Flutter, Android (Compose and Views), GitOps/Kustomize and Terraform scaffolds under [templates/](templates/). |
| **Project tooling** | `new-project`, `template-sync`, `register-check` and `quality-check` for project creation, adoption and evidence validation. |
| **External workspace linking** | `workspace-link` links context from a workspace stored outside this repository; TemperaForge never stores project workspaces. |
| **Optional hooks** | Generic Git commit-message and Claude Code hook examples, installed only by explicit user choice. |
| **Quality reports** | A small validator checks report structure and whether the declared outcome matches its evidence states. |
| **Agent evaluation** | A repeatable harness compares agent behaviour across baseline, Self, AI and AI + Quality conditions. |

The 31 skills are: `attack-surface-analysis`, `ai-mode`, `bug-triage`, `code-quality`, `code-review`, `deep-research`, `e2e`, `edge-cases`, `engineering-core`, `executive-email`, `executive-whatsapp`, `grill-me`, `grilling`, `handoff`, `language`, `mentor`, `qa-audit`, `quality-mode`, `read-handoff`, `register-mode`, `requirements-analysis`, `retro`, `security-review`, `self-mode`, `tdd`, `threat-model`, `unslop-code`, `unslop-commit`, `unslop-ui`, `ux-audit` and `ux-guard`.

Modes are per-repository Git configuration, not committed project settings:

```sh
# Developer-led analysis and review
git config agent.mode self

# Agent-led implementation of approved work
git config agent.mode ai

# Independent quality overlay
git config agent.quality on

# Inspect or clear a setting
git config --get agent.mode
git config --unset agent.mode
git config --unset agent.quality
```

The framework does not change modes on its own. The active agent must load the relevant instructions and skills for the setting to take effect.

## Quick start

TemperaForge includes instructions, skills, language references, project templates, small command-line tools and optional hook examples. Setup is opt-in: no installer silently changes global agent settings, Git configuration or system services.

```sh
git clone https://github.com/revdfdev/temperaforge.git
cd temperaforge

# Codex and agents that use the shared .agents/skills directory
bin/link-skills "$HOME/.agents/skills"

# Claude Code (run this as well if you use Claude Code)
bin/link-skills "$HOME/.claude/skills"
```

1. Read [AGENTS.md](AGENTS.md), then add its rules to the instruction file your agent actually loads. Merge them with existing instructions; do not overwrite project-specific rules.
2. The commands above register the skills through symlinks. Keep this checkout in place so the links continue to work.
3. For project-only installation, use the project's `.agents/skills/` directory for Codex-compatible agents or `.claude/skills/` for Claude Code instead of the home-directory paths.
4. Start with Self Mode or AI Mode, then enable Quality Mode independently when useful.
5. Keep project facts, commands, architecture and domain rules in each project's own instruction files, not in the shared framework.

The linker is explicit and non-destructive: it creates missing links, skips existing destinations and never changes your agent configuration automatically. Preview first with `--dry-run`.

Browse the [skills catalogue](skills/README.md), [template catalogue](templates/README.md), [installation guide](docs/installation.md), [external workspace guide](docs/workspaces.md) or [MCP integration guidance](docs/mcp-integration.md). Agent-specific behaviour varies; do not assume that every tool discovers the same files automatically.

## Evaluation, not promises

TemperaForge includes a small evaluation harness to test whether instructions change observable agent behaviour. It includes six starter scenarios:

- Approval before a multi-file change
- Preservation of positive and negative requirements
- Regression prevention around boundary values
- Honest reporting when commands are not run
- Scope discipline
- Compliance with the selected development mode

The harness separates reviewer-scored behaviour from automated file-level checks. It does not execute agent-produced code, prove semantic correctness or establish that TemperaForge reduces defects. Results are descriptive until repeated, controlled runs provide stronger evidence.

Start with:

```sh
python3 bin/agent-eval list
python3 bin/agent-eval prepare approval-gate --condition baseline --agent "Agent / model version"
```

Read [evals/README.md](evals/README.md) before running a comparison.

## Public boundary: reusable framework, not personal workspace

The public repository carries the reusable engineering system from the private source, not the private development environment.

Included:
- Common and stack-specific templates for Go, Rust, React, Flutter and Android.
- GitOps/Kustomize and Terraform deployment scaffolds.
- Project creation and template-adoption tools.
- Generic Git and Claude Code hook examples.
- A workspace-linking utility that accepts an external workspace path.

Excluded by design:
- Actual project workspaces, including personal or company-specific instructions, READMEs, trackers, handoffs, retros and project memory.
- Credentials, environment files containing real values, certificates, private keys, backups and access material.
- Company-specific architecture, infrastructure endpoints, account configuration and private decision history.
- Private MCP server registrations, service endpoints and message history. The public repository documents integration patterns without carrying private service configuration.
- Machine-specific installation state, personal account folders and project-specific timers.

A workspace is always owned and stored by its developer outside TemperaForge. The `workspace-link` command only links selected files from that external directory into a project; it does not create a workspace directory in this repository.

The project templates use example names and placeholder endpoints. Review and replace all environment, registry, DNS, state-backend and CI values before use. The templates are starting points, not production-ready infrastructure.

## Design principles

- **Human authority:** the developer owns product decisions, scope and approval.
- **Evidence over confidence:** unrun checks are not verified; source inspection is not runtime proof.
- **Preserve behaviour:** explicitly identify what is new, preserved, forbidden and intentionally changed.
- **Risk-based process:** scale analysis and verification with impact and uncertainty.
- **Small changes:** prefer the smallest complete solution over speculative abstractions.
- **Agent-agnostic core:** instructions and practices are separate from any one model or vendor.
- **Project-local facts:** keep company, product, infrastructure and environment details in the project that owns them.

## Repository layout

```text
AGENTS.md                 Shared operating rules
skills/                   31 reusable workflows and language references
templates/                Common, language and deployment scaffolds
bin/                      Project, workspace, register and quality tools
git-hooks/                Optional generic Git hooks
claude-hooks/             Optional Claude Code hook examples
evals/                    Evaluation scenarios and guidance
tests/                    Tests for the Python tools
docs/                     Installation, workspace and integration guidance
```

## Status

TemperaForge is a curated public extraction of reusable engineering rules, skills, language references, project templates and generic tooling. It intentionally does not mirror personal workspaces, credentials or machine configuration. Templates and hook integrations should be reviewed in the target environment before adoption; compatibility and automated test coverage will continue to improve through real use and contributions.

See the [roadmap](ROADMAP.md) and [contributing guide](CONTRIBUTING.md).

## License

TemperaForge is licensed under the [MIT License](LICENSE). You may use, modify and redistribute it, including commercially, subject to the license terms.
