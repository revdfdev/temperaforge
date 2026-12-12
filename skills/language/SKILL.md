---
name: language
disable-model-invocation: false
description: Load before writing, changing, reviewing or scaffolding code in Go, React/TypeScript, Rust, Flutter/Dart, Kotlin or Android. Holds each language's project layout, patterns, review checks and Done commands; read the reference for every language the work touches.
---

# Language

Every project in these languages follows one pattern per language. A repo's `AGENTS.md` holds that project's facts, never a different pattern; where a project rule is stricter or differs, the project rule wins.

## 1. Find the languages
List the languages the work touches, from the files to be changed or the diff:

| Files | Read |
|---|---|
| `*.go`, `go.mod` | `references/go.md` |
| `*.ts`, `*.tsx` | `references/react.md` |
| `*.rs`, `Cargo.toml` | `references/rust.md` |
| `*.dart`, `pubspec.yaml` | `references/flutter.md` |
| `*.kt`, `*.kts` | `references/kotlin.md` |
| Android module (`AndroidManifest.xml`, `res/`, `com.android.*` plugin) | `references/kotlin.md` and `references/android.md` |

Read each matching reference in full before the first edit or review finding. Read none that do not match.

## 2. Apply it
- Layout and Patterns: where new code goes and how it is shaped. Follow them when writing; a deviation is a finding when reviewing.
- Review: the language's checks for resources, concurrency, boundaries and safety. Treat the reference's named checks as a floor, not an exhaustive list: analyze every stdlib, SDK, and external call you use for its full failure and edge-case model on the first pass, never deferred to a follow-up fix.
- Done: the commands that prove the change. Run them after the last edit and report `command → result`; a command not run is "not verified".

## 3. Not covered
A language with no reference here: follow the repo's own conventions and its `AGENTS.md`, and say that no language reference applied.
