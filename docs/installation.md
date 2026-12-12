# Installation

TemperaForge is deliberately opt-in. Cloning it does not modify global agent settings, shell paths, Git configuration, MCP registrations or system services.

## Clone

```sh
git clone https://github.com/revdfdev/temperaforge.git
cd temperaforge
```

## Instructions and skills

Read [AGENTS.md](../AGENTS.md), then merge its rules into the instruction file your coding agent actually loads. Do not overwrite existing project-specific instructions.

### Install skills for Codex

Codex discovers personal skills from `~/.agents/skills` and supports symlinked skill folders. From the cloned TemperaForge directory:

```sh
bin/link-skills "$HOME/.agents/skills" --dry-run
bin/link-skills "$HOME/.agents/skills"
```

### Install skills for Claude Code

Claude Code uses `~/.claude/skills` for personal skills:

```sh
bin/link-skills "$HOME/.claude/skills" --dry-run
bin/link-skills "$HOME/.claude/skills"
```

If you use both agents, run both sets of commands. For project-scoped installation, replace the home-directory destination with `.agents/skills` (Codex-compatible agents) or `.claude/skills` (Claude Code) inside the target project.

The linker creates missing symlinks only; it skips existing files and links. It does not discover or modify global agent directories or agent configuration automatically. Keep the TemperaForge checkout at its current path while using these links, because they point back to this checkout.

## Create a project

```sh
bin/new-project go ./my-service
bin/new-project rust ./my-core
bin/new-project flutter ./my-mobile-app
bin/new-project react ./my-web-app
bin/new-project android ./my-android-app --ui compose
bin/new-project go ./my-service --deploy
```

The Go, Rust, Flutter, React and Android generators require their respective SDKs/toolchains. React additionally requires Node.js/npm. The deployment option adds GitOps and Terraform starter directories. Review every generated file and replace placeholder values before use.

## Adopt checks in an existing project

Preview changes first:

```sh
bin/template-sync /path/to/repo go --adopt
```

Apply only after reviewing the proposed changes:

```sh
bin/template-sync /path/to/repo go --adopt --apply
```

Supported checks: Go, Rust, Flutter and React. For React, import `./eslint.boundaries.js` from the project's ESLint configuration.

## External workspaces

TemperaForge does not contain project workspaces. Store your workspace wherever you choose, then link its shared context into a project:

```sh
bin/workspace-link /path/to/external-workspace /path/to/project --dry-run
bin/workspace-link /path/to/external-workspace /path/to/project
```

The utility links only missing `AGENTS.md`, `CLAUDE.md` and `.agents/` entries. It never replaces existing project files.

## Optional hooks

Generic Git and Claude Code hook examples are provided under `git-hooks/` and `claude-hooks/`. Read and install them explicitly. Do not set global `core.hooksPath` to this repository unless you intend the hook to affect every repository on that machine. Claude Code hook paths must be made absolute for your checkout before adding them to your Claude settings.

## Register and quality checks

```sh
bin/register-check path/to/register.md
bin/quality-check path/to/report.json
python3 -m unittest discover -s tests -v
```

## Boundaries

No personal workspaces, real credentials, private certificates, backups, account folders, private MCP registrations or project-specific timers are shipped. Use placeholders and your own secrets manager for environment-specific configuration.


## License

TemperaForge is distributed under the [MIT License](../LICENSE).
