# TDD scenario catalogue (high-risk changes)

Pick only what the requirement and impact map make relevant; never invent product behaviour.

- **Behaviour:** invalid, missing, malformed, unexpected input; empty, min, max, just-outside limits; omitted optional fields and defaults; repeats and idempotency; ordering, precedence, conflicting inputs; valid, invalid and terminal state transitions; backward compatibility with existing consumers; failure, retry, recovery, cleanup.
- **Data invariants:** right user, tenant and owner; references stay valid; uniqueness holds under concurrency; failed operations leave no partial state; rollback/compensation keeps invariants; updates don't overwrite unrelated fields or concurrent changes; deletion and retention follow the lifecycle; results survive reload.
- **Security:** authenticated, unauthenticated, expired sessions; authorized and unauthorized actors; cross-user and cross-tenant attempts; role change, revocation, changed ownership; direct access bypassing the UI; tampering, replay, duplicates; privilege escalation and confused deputy.
- **Crypto negatives:** tampered ciphertext, header, length or metadata; replayed message or challenge; revoked or expired key still used; malformed or non-canonical signature; truncated or spliced frame; wrong key or nonce reuse rejected; secrets absent from logs and errors.
- **Concurrency/distributed:** simultaneous creates/updates; stale versions; duplicate and out-of-order delivery; retry after timeout or unknown outcome; partial dependency failure; locks, cancellation, cleanup; restart and recovery.
- **Time and nondeterminism:** time zones and DST; expiry and deadline edges; generated IDs; network loss and slow responses; filesystem permissions, missing files, partial writes.
- **Invariants:** write the domain's explicitly, e.g. no cross-tenant read; a finalized record is never silently recalculated; a failure never reports success; a retry never duplicates an idempotent operation; a revoked principal loses access; a contract change never silently breaks consumers.
