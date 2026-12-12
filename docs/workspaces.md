# External workspaces

TemperaForge provides a generic linking utility; it does not host, own, back up or track your project workspaces.

Keep a workspace directory wherever you choose. It may contain shared project context such as:

- `AGENTS.md`: project-wide facts and boundaries.
- `CLAUDE.md`: an agent-specific entry point (for example, `@AGENTS.md`).
- `.agents/`: optional trackers, handoffs, architecture notes and project memory.

Link that context into a repository:

```sh
bin/workspace-link /path/to/your/workspace /path/to/your/project --dry-run
bin/workspace-link /path/to/your/workspace /path/to/your/project
```

The tool only creates missing symlinks. It never replaces existing files or directories. TemperaForge itself must not contain personal or company project workspaces.
