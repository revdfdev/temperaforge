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
| **Self Mode** | The agent analyses, investigates and reviews; the developer writes the code. |
| **AI Mode** | The agent designs and implements approved work, then verifies and reports it. |
| **Quality Mode** | An independent quality overlay for requirements traceability, behaviour preservation and evidence. |
| **31 reusable skills** | Engineering, security, UX, QA, research, planning, continuity, cleanup and communication workflows. |
| **Quality reports** | A small validator checks report structure and whether the declared outcome matches its evidence states. |
| **Agent evaluation** | A repeatable harness compares agent behaviour across baseline, Self, AI and AI + Quality conditions. |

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

TemperaForge is currently distributed as instruction and skill files. Integration and installation are intentionally explicit; no installer silently changes an agent's global configuration.

```sh
git clone https://github.com/revdfdev/temperaforge.git
cd temperaforge
```

1. Read [AGENTS.md](AGENTS.md).
2. Add its rules to the global or repository instruction entry point supported by your coding agent.
3. Make the `skills/` directory available through that agent's native skills mechanism.
4. Start with Self Mode or AI Mode, then enable Quality Mode independently when useful.
5. Keep project facts, commands, architecture and domain rules in each project's own `AGENTS.md`, not in the shared framework.

Browse the complete [skills catalogue](skills/README.md) or see [the installation guide](docs/installation.md) for integration notes. Agent-specific behaviour varies; do not assume that every tool discovers the same files automatically.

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
skills/                   Reusable engineering workflows
bin/                      Quality report and evaluation tools
evals/                    Evaluation scenarios and guidance
tests/                    Tests for the Python tools
docs/                     Installation and contribution guidance
```

## Status

TemperaForge is an early, practical extraction from a working private engineering setup. The core practices have been used with more than one coding agent, but this public distribution is being separated and validated independently. Compatibility, installation ergonomics and evaluation coverage will improve through real use and contributions.

See [the roadmap](ROADMAP.md) and [contributing guide](CONTRIBUTING.md).

## License

No license has been selected yet. Until one is added, standard copyright applies and reuse is not granted.
