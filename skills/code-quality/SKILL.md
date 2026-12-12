---
name: code-quality
description: Load before writing, modifying or refactoring application code. Minimal, idiomatic, maintainable code in the project's own patterns; no AI boilerplate, no patchwork fixes. Not for explanations or docs-only work.
---

# Code Quality

Follow `engineering-core` (load it if not loaded) and `edge-cases`. Before editing, inspect the repository's language, framework and toolchain conventions; project documentation and existing code are the source of truth.

## 1. Before writing
Know the requirement, where the responsibility belongs, the language/framework versions, and the project's existing architecture, helpers and conventions. Reuse before adding; extend an existing abstraction before inventing one. Check version compatibility before newer APIs. Prefer the standard library and existing dependencies; a new dependency needs a reason (maintenance, compatibility, security, cost). Before writing, do a complete edge-case analysis: map all inputs, null/empty/stale/boundary values, lifecycle/concurrency states, partial failures, and every failure mode or exception each language, SDK, or external call can produce, and handle them on the first pass — never leave edge cases for a follow-up fix commit.

## 2. Write it simply
- Language-native code; never another stack's patterns translated. Clear names, cohesive functions, shallow nesting, explicit side effects.
- Fowler refactoring: small, behaviour-preserving steps; never mixed with a feature; never refactor working code for style.
- DRY means one source of truth for a rule, not merging similar-looking lines; duplication beats the wrong abstraction. SOLID only where it helps the real design.
- No AI slop: no wrappers that add nothing, interfaces for imagined futures, one-off utility packages, config layers, extra DTOs without a real boundary, comments that repeat code, defensive code for impossible states.
- No `any`, unsafe casts or escape hatches; never disable lint or compiler checks to get clean. No TODOs, placeholders or fake implementations without explicit approval. Remove debug code.

## 3. No patchwork (thuk patti)
- Fix the cause, not the symptom; never a workaround that hides a failure.
- No silent fallbacks or magic defaults (a bad value quietly becoming a zero key, a default port, an empty list); fail with a clear error.
- Never swallow errors or replace them with generic ones; no catch-all handler that routes every error down one recovery path — never a destructive one (moving or deleting user data).
- One path per job: never a second implementation that drifts from the first; never skip established steps (migrations, validation, startup checks).
- Leave no dead code, legacy fields, placeholder dependencies or copy-pasted helpers.
- Every loop, queue, map, spawned task, read and network wait is bounded and has a timeout. Library and FFI code never panics on bad input.

## 4. Frontend
Follow the design system and existing components; no generic AI dashboards, gradients, card clutter, decorative icons or needless animation. Every control has a real, working purpose; never fabricate data or interactions. Loading, empty, error, success, disabled and validation states; semantic HTML, keyboard and focus, responsive. Keep state close to its use; no duplicated or derived-and-synced state, needless global state or re-renders.

## 5. Backend
Respect module and service boundaries; business logic out of handlers and persistence. Validate input at trust boundaries; enforce authorization and tenant isolation where the project's security model puts them. Preserve contracts and error context; handle timeouts, cancellation, cleanup, idempotency, transactions and partial failure. No unbounded queries or N+1. Never log or return secrets or sensitive data.

## 6. Verify
Run the repo's formatter, linter, type check/compiler and relevant tests (the project's documented verification commands). Inspect the final diff for unrelated changes, debug code, duplication and accidental behaviour change. Report command → result; unrun checks are "not verified".
