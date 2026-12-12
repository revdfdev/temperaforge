---
name: quality-mode
description: Load when `git config agent.quality` is `on` in the current repo, or when the user asks for a quality-focused change review. Independent quality policy overlay for Self Mode, AI Mode and ordinary work.
---

# Quality Mode

Quality Mode is an independent policy overlay. It does not change who implements the work: `agent.mode=self|ai` still controls that. It does not grant implementation permission, approve scope, or replace TDD, code review, QA, security review or project rules.

## Switch

- Enable per repository: `git config agent.quality on`
- Disable: `git config --unset agent.quality`
- Confirm: `git config --get agent.quality`
- Only the exact value `on` enables it. Unset means off; any other value is invalid and must be reported.
- Do not change the setting unless the user asks.

## Quality contract

For every approved non-trivial code change:

1. **Trace the requirement.** Give each acceptance criterion a stable ID. Link it to the affected responsibility and at least one test, review check or explicit verification method. Do not invent acceptance criteria to make coverage look complete.
2. **Protect behaviour.** State new, preserved, forbidden and intentionally changed behaviour using engineering-core. Include negative behaviour that must remain rejected.
3. **Assess risk.** Use engineering-core risk levels. High-risk changes require an impact map covering callers, contracts, data, security boundaries, lifecycle, concurrency, failure and recovery paths as applicable.
4. **Define verification before editing.** Name the exact formatter, compiler/type check, linter, boundary checks, tests and runtime checks that apply. Explain omitted checks.
5. **Collect evidence.** Run checks after the final edit. Record exact commands, exit results and relevant test names/counts. A command being present in a plan is not evidence it ran.
6. **Review the final diff.** Check scope, requirements, regressions, error paths, security, resource bounds, generated files, secrets and unnecessary complexity. Use specialist review skills when the risk requires them.
7. **Report gaps honestly.** Unrun, unavailable, flaky or inconclusive checks remain unverified. Never convert uncertainty into a pass.

## Evidence states

Use only these states; do not calculate a percentage or an aggregate quality score.

- **Verified:** direct evidence supports the stated criterion or check.
- **Partial:** evidence covers only part of the criterion.
- **Not verified:** no adequate evidence was collected.
- **Failed:** an expected condition did not hold.

Distinguish a test that passed from a requirement that is covered: a passing test proves only the behaviour asserted by that test. Compilation does not prove correctness. Static analysis does not prove runtime behaviour. A source inspection is not a runtime test.

## Quality report

For non-trivial changes, produce a machine-readable JSON report and validate it with `quality-check <report.json>`. Keep the report with the change's existing register or handoff; do not create a second tracking system. If the repository has no such location, put it in the scratchpad and include the result in the final response.

The report schema is documented by the validator's error messages and the example below. Use one entry per acceptance criterion and one per check. Commands must be exact and results must be observed, not predicted.

```json
{
  "schema_version": 1,
  "change": "short change identifier",
  "risk": "normal",
  "requirements": [
    {
      "id": "AC-1",
      "statement": "Observable acceptance criterion",
      "status": "verified",
      "evidence": [
        {
          "kind": "test",
          "reference": "package.TestName",
          "result": "go test ./package: PASS"
        }
      ]
    }
  ],
  "checks": [
    {
      "id": "CHK-1",
      "command": "go test ./package",
      "status": "pass",
      "result": "exit 0; 12 tests passed"
    }
  ],
  "findings": [],
  "outcome": "pass"
}
```

Evidence kinds: `test`, `command`, `source`, `review`, `runtime`, `other`. Requirement evidence needs a non-empty reference and observed result. A check marked `pass` or `fail` needs its exact command and observed result. A `not_run` check needs a reason in `result`.

Findings use `severity` (`blocker`, `high`, `medium`, `low`), `status` (`open`, `resolved`, `accepted`) and a description. Accepted findings require a rationale; resolved findings require a non-empty `evidence` reference to the test, command result or artifact that proves resolution. Do not close findings by assertion alone.

The report outcome is derived, not self-awarded:
- `pass`: every requirement is verified, every check passed, and no finding remains open or accepted.
- `conditional`: no failed check or open blocker exists, but evidence is partial/not verified, a check was not run, or a non-blocking finding remains open/accepted.
- `fail`: any check failed or a blocker finding remains open.
- `not_verified`: no meaningful verification was performed.

Run `quality-check` to validate structure and outcome consistency. It cannot prove that commands were genuinely run, that evidence is truthful, or that tests are adequate. The agent remains responsible for evidence integrity; independent CI and human review provide stronger assurance.

## Defect and outcome measurement

Do not claim that Quality Mode reduces defects based on one successful task. When outcome data is available, track separately:
- defects introduced and found before merge;
- escaped defects found after merge/release;
- regressions and rework attributable to the change;
- acceptance criteria missed;
- checks not run or blocked;
- agent deviations: unapproved scope, unsupported claims, skipped gates.

Use counts with a defined observation window and denominator. Separate discovered defects from escaped defects. Do not infer causation from correlation or compare projects with different risk and test coverage as if equivalent.

## Boundaries

- Project/workspace rules and user-approved scope take precedence.
- The user retains all approval and architecture authority defined by the active development mode.
- Quality Mode never authorizes broader scope, extra dependencies, production actions or weakened tests.
- If a gate cannot be met, stop at the relevant boundary, explain why, and ask only for the decision needed to proceed.
