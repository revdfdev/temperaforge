---
name: threat-model
description: Create or update a repository threat model (assets, entry points, trust boundaries, attacker capabilities, key/session lifecycle) or evaluate security findings against deployment assumptions.
---

# Threat Model

Follow `engineering-core` and [security-review.md](../code-review/references/security-review.md). Base every claim on live code and configs, never guesses.

## 1. Map the System
1. **Assets:** Secrets, keys, tokens, user/tenant data, integrity-critical state (logs, ledgers, permissions).
2. **Actors & Capabilities:** Unauthenticated network peers, authenticated low-privilege users, compromised/revoked peers, local processes, malicious inputs.
3. **Entry Points & Trust Boundaries:** Network listeners, IPC/FFI/JNI, HTTP/API routes, file/storage parsers, CLI/config.
4. **Crypto & Lifecycle:** Key generation, identity binding, rotation, revocation, epoch/session expiry, backup/recovery, zeroization.

## 2. Hunt & Rank Threats
- Walk each trust boundary for spoofing, tampering, repudiation, info disclosure, DoS (pre-auth OOM/hangs), and privilege escalation.
- If evaluating an existing security report, map each finding against the real deployment boundary to confirm impact or mark mitigated (citing `file:line`).

## 3. Output
- Concise threat model (table of Boundary → Threat → Current Control → Gap/Severity **P0–P3**).
- Write to `.agents/architecture/` or `.agents/audits/` only after **"go"**.
