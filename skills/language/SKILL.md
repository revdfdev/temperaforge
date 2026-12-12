---
name: language
description: Load before writing or reviewing code. Establish the language, framework, version, repository conventions and verification commands from the project itself.
---

# Language and toolchain

The repository is the source of truth for its stack. Do not impose a generic architecture or copy patterns from an unrelated project.

## Before editing
1. Identify languages and frameworks from manifests, source files and build configuration.
2. Read the repository's `AGENTS.md`, contribution guide, architecture notes and nearby implementations.
3. Check pinned versions and the APIs actually available in those versions.
4. Find existing format, lint, type-check, build and test commands in project scripts and CI.
5. If conventions conflict or the intended pattern is unclear, show the evidence and ask before introducing a new one.

## While working
- Use language-native idioms and the repository's established patterns.
- Prefer the standard library and existing dependencies. Explain any proposed new dependency.
- Check ownership, resource lifecycle, cancellation, concurrency and error semantics using the language's actual guarantees.
- Do not translate patterns mechanically between languages.
- Keep project-specific stack rules in the project's own instructions, not in this shared skill.

## Done
Run the checks relevant to the changed code after the final edit. Report each exact command and result. Unrun checks are `not verified`.
