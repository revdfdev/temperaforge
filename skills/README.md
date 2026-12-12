# Skills

TemperaForge includes the complete set of 31 reusable workflows extracted from the original private skills collection. Load a skill when its description matches the task; do not load every skill for every request.

## Modes and operating roles
- [Self Mode](self-mode/SKILL.md): agent analyses and reviews; developer implements.
- [AI Mode](ai-mode/SKILL.md): agent implements approved work and verifies it.
- [Quality Mode](quality-mode/SKILL.md): independent evidence and requirements overlay.
- [Mentor](mentor/SKILL.md): coach upstream contributions without editing the repository.
- [Grilling](grilling/SKILL.md): stress-test plans and decisions through structured questions.
- [Grill Me](grill-me/SKILL.md): explicit-invocation shortcut for Grilling.

## Engineering and delivery
- [Engineering Core](engineering-core/SKILL.md): risk, behaviour contract and evidence.
- [Language](language/SKILL.md): inspect the project toolchain; includes Go, Rust, React, Flutter, Kotlin and Android references.
- [Code Quality](code-quality/SKILL.md): minimal, maintainable implementation.
- [Edge Cases](edge-cases/SKILL.md): inputs, failure modes, lifecycle and partial failure.
- [TDD](tdd/SKILL.md): scenarios, red/green and regression proof.
- [Requirements Analysis](requirements-analysis/SKILL.md): turn broad or unclear requests into a testable brief.
- [UX Guard](ux-guard/SKILL.md): protect user workflows while building UI.
- [E2E](e2e/SKILL.md): explicit-request Playwright and end-to-end workflow testing.

## Bugs, audits and security
- [Bug Triage](bug-triage/SKILL.md): reproduce and trace a defect to its first divergence.
- [Code Review](code-review/SKILL.md): independent, read-only review.
- [QA Audit](qa-audit/SKILL.md): evidence-backed module and workflow audit.
- [UX Audit](ux-audit/SKILL.md): screen-by-screen UX audit.
- [Security Review](security-review/SKILL.md): adversarial security review and finding verification.
- [Threat Model](threat-model/SKILL.md): assets, actors, trust boundaries and threat mapping.
- [Attack Surface Analysis](attack-surface-analysis/SKILL.md): default exposure, pre-auth reachability and configuration interactions.

## Cleanup and writing
- [Unslop Code](unslop-code/SKILL.md): remove unnecessary code and comments without changing behaviour.
- [Unslop Commit](unslop-commit/SKILL.md): concise, project-consistent commit messages.
- [Unslop UI](unslop-ui/SKILL.md): remove decorative UI clutter and generic copy.
- [Executive Email](executive-email/SKILL.md): draft and send email with explicit confirmation. Requires an external email adapter.
- [Executive WhatsApp](executive-whatsapp/SKILL.md): draft and send WhatsApp messages with explicit confirmation. Requires an external WhatsApp adapter.

## Research and continuity
- [Deep Research](deep-research/SKILL.md): coordinate multi-source research when the agent supports subagents.
- [Handoff](handoff/SKILL.md): save verified session state for continuation.
- [Read Handoff](read-handoff/SKILL.md): find and validate the latest handoff.
- [Register Mode](register-mode/SKILL.md): evidence-based progress tracking.
- [Retro](retro/SKILL.md): review a session and propose lessons for user approval.

## Notes
- The email and WhatsApp skills describe workflows, not transport services. No credentials, SMTP configuration, WhatsApp API implementation or message history are included.
- Deep Research and E2E depend on capabilities and environment access provided by the selected agent and project.
- Project-specific facts, stack constraints, accounts, credentials and infrastructure belong in the consuming project's own instructions, never in these shared skills.
