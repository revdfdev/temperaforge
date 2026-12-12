# E2E coverage catalogue (high-risk workflows)

Pick by risk, user impact and the workflow's contract; never run every item mechanically.

- **Negative/boundary:** missing, malformed, invalid input; empty, min, max, just-outside limits; duplicate submits; invalid transitions; unavailable resources.
- **State:** valid and rejected transitions; pending/active/completed/cancelled/expired; refresh, navigate away and back; session change mid-operation; concurrent edits and stale data.
- **Adversarial:** direct URL access; API call without UI permission; cross-user ID substitution; cross-tenant access and tenant-ID tampering; conflicting concurrent updates; replayed requests.
- **Authorization:** authorized, unauthorized, unauthenticated, role changed mid-session, access revoked. Verify at the boundary the project's security model names (project rules win), not only by hidden controls.
- **Failure/recovery:** 400, 401, 403, 404, 409, 500; timeout and network loss (route interception simulates, it does not prove backend recovery); session expiry and token refresh mid-operation; duplicate request; partial failure across steps; retry, cancel, cleanup — recovery never duplicates work or leaves inconsistent state.
- **Data integrity:** right owner and tenant; valid relationships; no unintended duplicates or deletions; no partial data after failure; persists after refresh and re-login; visible to the right principals only.
