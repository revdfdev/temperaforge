# Security review reference

Apply by the actual threat model; project rules win (e.g. where tenant identity comes from, where authorization is enforced).

## Authentication and authorization
Identity verified before trusted; object- and function-level permissions; role change, revocation, session expiry, privilege escalation; tenant identity and ownership verified independently of untrusted input; direct API access cannot bypass the project's enforced boundary; service-to-service identity and trust.

## Injection and unsafe input
SQL, NoSQL, command, path traversal, XSS, SSRF, unsafe deserialization, header and template injection, open redirects, file upload names/content/paths. Parameterize, encode by context, validate at the boundary.

## Data exposure
Secrets, tokens and keys in source, config or logs; PII in logs, traces, errors, responses; temp files, caches, backups, debug output; internal detail in errors; access control on exported or generated files.

## Web and API controls (only where the security model needs them)
CSRF, CORS, cookie flags and scope, session lifecycle, rate and request-size limits, upload restrictions, CSP, security headers, TLS and certificate/hostname verification.

## Crypto: reject
MD5/SHA-1 for passwords or signatures; ECB; reused nonces/IVs; non-cryptographic randomness for security values; custom crypto or protocols; hardcoded secrets; TLS verification bypass; short keys; non-constant-time comparison of MACs, tokens, checksums or secrets.

## Crypto: prefer
AES-256-GCM or ChaCha20-Poly1305; Argon2id or bcrypt for passwords; a CSPRNG; established KDFs, signature and key-exchange schemes. Never recommend replacing a construction only because it uses a different primitive — prove the vulnerability and the migration path first.

## Crypto implementation
- Strict verification APIs everywhere a signature is checked (e.g. Ed25519 `verify_strict`), consistently across the codebase.
- Everything security-relevant — framing, lengths, headers, metadata, versions — is inside the AEAD or MAC, never plaintext beside it.
- Nonces and challenges are fresh per use, never static, cached or falling back to a constant (e.g. zeros) on bad input.
- Secrets are zeroized after use; no plaintext copies of keys or seeds in strings, JSON or logs.
- Secret files are written atomically: unique temp file, permissions set before writing, file and directory synced, then renamed.
- Revocation is enforced on every path that hands out keys, data or sessions, not just one.
- An unauthenticated peer gets no work beyond the handshake; pre-auth input sizes are bounded; self-asserted identity is never trusted without proof.
- Error paths never fall back to weaker modes, skip verification, or destroy data.

## Crypto lifecycle
Generation, derivation and domain separation, storage and access, rotation and revocation, key separation by purpose, nonce uniqueness, integrity, replay protection, forward secrecy where required, migration and versioning, secret lifetime and destruction, compromise handling, backup and recovery paths. A strong primitive never compensates for unsafe key management or protocol design.
