# Installation and integration

TemperaForge is currently a collection of shared instructions, skills and small Python tools. It does not install agent plugins, register MCP servers or change global settings automatically.

## 1. Clone

```sh
git clone https://github.com/revdfdev/temperaforge.git
cd temperaforge
```

Keep this checkout in a stable location. If you use symlinks, point them at this checkout rather than copying files that can drift.

## 2. Connect the shared rules

Place or link `AGENTS.md` into the instruction entry point your coding agent actually reads. Some tools discover repository-level `AGENTS.md`; others use a vendor-specific global file such as `CLAUDE.md` or `GEMINI.md`.

Do not assume that a tool expands imports, reads symlinks, or reloads changed instructions in an already-running session. Verify its behaviour with a small test and start a fresh session after changing global instructions when necessary.

## 3. Connect skills

Expose the directories under `skills/` through the agent's supported skills mechanism. Preserve each skill directory and its `SKILL.md` filename. Do not flatten the files: skill names and relative references depend on the directory structure.

Claude Code and Antigravity have both been used with the originating private setup. This public extraction has not yet been independently validated across every supported version or installation layout. Check the current documentation for your agent before wiring global paths.

## 4. Configure a repository

Keep TemperaForge's reusable rules separate from project facts. Each project should maintain its own `AGENTS.md` describing ownership, architecture, contracts, domain rules, commands and constraints.

Set modes locally in the target repository:

```sh
git config agent.mode self
git config agent.mode ai
git config agent.quality on
```

Only one `agent.mode` value should be active: `self` or `ai`. Quality Mode is independent and can be enabled with either. These settings live in that clone's `.git/config`; they are not committed or automatically propagated to other clones.

## 5. Validate the tools

Python 3.10 or newer is recommended. The tools use only the Python standard library.

```sh
python3 -m unittest discover -s tests -v
python3 -m py_compile bin/quality-check bin/agent-eval
python3 bin/agent-eval list
```

## Current limitations

- No automatic installer or updater yet.
- Agent-specific skill discovery and instruction reload behaviour must be checked for the exact tool/version.
- The evaluation harness prepares tasks and scores evidence; it does not launch or orchestrate agents.
- The evaluation condition is metadata. The harness does not inspect or switch Git configuration.
