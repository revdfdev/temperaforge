# Kotlin language pattern

Applies to files matching ["**/*.kt", "**/*.kts"].

Rules for every Kotlin codebase. There is no Kotlin backend pattern or template; Android apps also
follow `android.md`. A repo's `AGENTS.md` holds that project's facts, never a different pattern.

## Patterns
- Null safety is the type system's job: no `!!` outside tests unless a comment says why the value can't be null;
  prefer `?.`, `?:` with a real fallback or a clear error, `requireNotNull`/`checkNotNull` with a message.
- `val` over `var`; immutable collections in public APIs; data classes for values.
- Sealed classes or interfaces for states, results and events; `when` over them is exhaustive (no `else`).
- Coroutines belong to a scope that ends with their owner. No `GlobalScope`, no `runBlocking` outside `main` and tests.
- Blocking IO runs on `Dispatchers.IO`; suspending functions are main-safe for their callers.
- `use {}` closes every `Closeable`; streams, cursors and connections never leak on the error path.
- Gradle: Kotlin DSL (`*.gradle.kts`), dependency versions in one place (`gradle/libs.versions.toml` or the root build file).

## Review
- No swallowed errors: `catch` handles, rethrows or reports with context. `CancellationException` is never swallowed
  (watch `runCatching` and `catch (e: Exception)` inside coroutines).
- Unchecked Java/Android exceptions: Kotlin has no checked exceptions — check what JDK, Android and third-party calls can throw (`SecurityException`, `UnsupportedOperationException`, `IllegalArgumentException`, `FileNotFoundException`, `RuntimeException`) and handle them at the boundary on the first pass.
- Every network, IO and process wait has a timeout; loops and queues are bounded.
- `lateinit` only where a framework sets it before use; `by lazy` holds nothing that must be recreated.
- Shared mutable state is confined to one thread or guarded (`Mutex`, `@Synchronized`, atomics); no check-then-act races.
- Extension functions and top-level helpers live next to their only use until a second use exists.
- Public API minimal: `internal` or `private` by default.

## Done
- The repo's Gradle lint and unit-test tasks pass (`./gradlew lint test`, or the module's variants);
  the build has no new warnings.
