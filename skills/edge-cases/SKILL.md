---
name: edge-cases
disable-model-invocation: false
description: Load before writing or modifying any code. First-pass boundary and failure-mode check so edge cases are handled in the initial implementation, never patched in follow-up commits.
---

# Edge Cases

Handle edge cases in the initial implementation, not in follow-up fix commits. When invoked as a review/audit, support **`scan-changes`** (default diff/commit), **`scan-codebase`** (scoped/full repo), **`triage-findings`** (verify existing findings against live code), and **`suggest-patches`** (propose targeted fixes, wait for `"go"` before editing). Verify every candidate against live callers and upstream guards to avoid false positives.

Before writing or signing off on code, check all six for every function, boundary, and external call you touch:

1. **Inputs:** null/missing, empty, whitespace, zero/negative/overflow, max size, encoding/special characters, malformed/untrusted input, stale cached IDs.
2. **Contracts:** what callers expect on "not found" (`null` vs empty vs error), idempotency, duplicates, ordering, EOF, read-only vs writable.
3. **Failure model:** every error or exception each stdlib, SDK, IPC, DB, network, or filesystem call can produce (see `language` reference for stack-specific traps).
4. **Resources & lifecycle:** close handles in `use`/`finally`/`defer`; bound caches, maps, and queues; set timeouts; handle rotation, backgrounding, and disconnects.
5. **Partial failure:** atomic/temp-file writes, cleanup on error or cancellation, no half-written state or leaked locks.
6. **Existing actions on the parent:** new data hung on an existing record (a payment on a bill) needs a test for each action that record already has: edit, delete, change of type, status set by hand.
