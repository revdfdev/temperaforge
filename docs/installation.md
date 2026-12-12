# Installation

TemperaForge has one integration entry point. It links shared instructions, skills and CLI tools, and configures optional agent and Git integrations. It does not copy project workspaces or credentials.

## Install

```sh
git clone https://github.com/revdfdev/temperaforge.git
cd temperaforge
./link.sh --dry-run
./link.sh
```

The installer is safe to rerun. It creates missing symlinks, skips existing user files and links that point elsewhere, merges only TemperaForge Claude hooks, and preserves unrelated settings.

## What it configures

- Codex-compatible skills in `~/.agents/skills` and shared instructions in `~/.codex/AGENTS.md`.
- Claude Code skills, shared instructions and optional hooks in `~/.claude`.
- Antigravity skills and generated `~/.gemini/GEMINI.md` instructions.
- Skills for Cursor, Copilot, OpenCode and Kimi only when their configuration directories already exist.
- Skills for detected Claude Parallel Accounts folders with a `.credentials.json` marker. Credentials are never read or copied.
- Every command in `bin/` linked into `~/.local/bin`.
- Global Git hooks, only when `core.hooksPath` is unset or already points to this checkout. Shared hooks forward to repository-local hooks.

The installer does not install agent applications, change shell startup files, enable system services or clone project repositories.

## Check and uninstall

```sh
./link.sh --check
./link.sh --uninstall
```

`--check` exits nonzero when links or generated integrations are missing or a destination conflict needs attention. `--uninstall` removes only links pointing to this checkout, removes generated Antigravity instructions and TemperaForge Claude hook entries, and unsets the global Git hooks path only if it still points here. User-authored files and settings are preserved.

If you move this checkout, rerun `./link.sh`. Old links are reported as conflicts rather than silently replaced.

## Parallel Claude accounts

The installer links skills into detected parallel-account skill folders. To also link shared instructions, settings, commands and rules, run `scripts/link-parallel-claude.sh`. Account credentials remain separate.

## External repository workspaces

The generic `bin/workspace` command can clone, fast-forward and report on repositories listed in a manifest that you own outside TemperaForge. Each non-comment line is `directory clone-url [branch]`.

```text
service-a https://github.com/example/service-a.git main
shared-lib https://github.com/example/shared-lib.git
```

Run it with an explicit workspace root and manifest:

```sh
bin/workspace setup /path/to/workspace /path/to/repos.txt
bin/workspace status /path/to/workspace /path/to/repos.txt
bin/workspace pull /path/to/workspace /path/to/repos.txt
```

No repository list, organization URL or workspace content is included in TemperaForge.

## Project-scoped setup

```sh
bin/link-skills /path/to/project/.agents/skills
bin/workspace-link /path/to/external-workspace /path/to/project --dry-run
```

For Claude Code, use `.claude/skills` instead of `.agents/skills`.

See [workspace linking](workspaces.md), [MCP integration](mcp-integration.md) and the [template catalogue](../templates/README.md).

## Optional MCP registrations

MCP server commands and paths are machine-specific, so no private server configuration is included. Copy `mcp/servers.example.json` to the ignored `mcp/servers.local.json` and add servers you installed. Each entry maps a server name to a command array for Claude Code or Antigravity. Preview with `./link.sh --dry-run`, then run `./link.sh`. Existing server names are not overwritten. The installer does not remove MCP registrations during uninstall; remove them from the relevant agent settings yourself if desired. Do not put credentials in the local file.
