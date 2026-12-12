# Rust workspace pattern

Applies to files matching ["**/*.rs", "**/Cargo.toml"].

Every Rust project follows this pattern. New projects start in it (`new-project rust`);
existing repos converge on it through the stack's check, whose baseline only shrinks.
A repo's `AGENTS.md` holds that project's facts, never a different pattern.

## Layout
- One Cargo workspace. Every crate lives in `crates/<name>/`; shared dependency versions and lints
  live once in the root `Cargo.toml` (`[workspace.dependencies]`, `[workspace.lints]`).
- `<project>-core`: domain types and logic. Pure: no I/O, no async runtime, no network, no database.
- Adapter crates (`-storage`, `-net`, ...) implement traits that core defines. They depend on core,
  never the other way round, and never on each other unless a trait in core says so.
- `-ffi` (when there is a UI in another language): only converts types and calls into the other
  crates. No logic. The only crate allowed `unsafe`.
- Binaries (`-app`, `-cli`, daemons) wire crates together; they hold no domain logic.

## Patterns
- Libraries return typed errors (`thiserror`); binaries may use `anyhow`.
- No `unwrap`/`expect` outside tests and startup wiring.
- Add a dependency to `[workspace.dependencies]` first, then use `dep.workspace = true` in the crate.
- `scripts/check-deps.sh` enforces that core has no dependency on another workspace crate.

## Review
- Ownership and borrowing correct; no needless `clone()`.
- Raw pointers in `-ffi`: validity, lengths and ownership across the boundary checked.
- `unwrap`/`expect` judged in context; no uncontrolled panic in library, daemon or service paths.
- Fallible & FFI boundaries: handle `ErrorKind::NotFound`, `PoisonError`, integer/slice bounds (`checked_*`/`.get()`), and non-UTF-8 paths with typed errors on the first pass; never paper over them with `unwrap_or_default()`.
- Async: no blocking calls inside async code; task cancellation and lock contention considered.
- Crate public APIs stay minimal; traits are used where core defines them.

## Delivery
- `Dockerfile` builds the release binary into a distroless non-root image; image tagged with
  the commit SHA, deployed through `k8s/` and ArgoCD.

## Done
- `cargo fmt --check`, `cargo clippy --workspace --all-targets -- -D warnings`,
  `scripts/check-deps.sh` and `cargo test --workspace` pass.
