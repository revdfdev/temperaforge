## Quick start

TemperaForge has a single integration entry point. Preview its changes, then install:

```sh
git clone https://github.com/revdfdev/temperaforge.git
cd temperaforge
./link.sh --dry-run
./link.sh
```

The installer links shared instructions, skills and all CLI tools; configures Claude Code hooks; generates Antigravity instructions; and installs global Git hooks when no other hooks path is configured. It skips user-authored files and preserves unrelated settings. Use `./link.sh --check` to detect drift and `./link.sh --uninstall` to remove TemperaForge-owned integrations.

For parallel Claude accounts, run `scripts/link-parallel-claude.sh`. Read the [installation guide](docs/installation.md) for supported agents, behavior and safety boundaries.

Start with Self Mode or AI Mode, then enable Quality Mode independently when useful. Keep project facts, commands, architecture and domain rules in each project's own instruction files, not in the shared framework.
