---
name: tdd
description: Load before any code change that alters behaviour — features, bug fixes, behaviour-affecting refactors, contract changes. Scenarios first, each test seen failing, smallest change, regression proof. Not for trivial edits (see engineering-core).
---

# TDD

Follow `engineering-core` (load it if not loaded). A test proves behaviour: input/state → operation → observable result.

## 1. Understand, then scenarios — stop
- Read the implementation, its tests, callers and contracts. Build an impact map: changed code, dependencies, consumers, observable effects. For shared contracts (API, event, DTO, DB field) find the real consumers.
- Write the behaviour contract (new / preserved / forbidden / intentionally changed). Don't infer the requirement from the current code alone; a conflict with existing behaviour is a question.
- List scenarios like a tester: happy path, negatives, boundaries, empty/missing data, each role, state changes, double submit, saved record read back. High-risk: use the repository's risk-specific scenario catalogue where one exists; otherwise derive scenarios from the impact map.
- Show the scenarios and plan; wait for "go". Already approved in the same scope (e.g. by bug-triage): show the list and continue.

## 2. RED — one scenario at a time
Write one test, run it, show test name, command and failing assertion, and why that failure shows the missing behaviour. Compile, fixture or setup errors are not RED. Passes at once: the behaviour exists, the test is wrong, or it misses the contract — investigate. Never manufacture RED by breaking other code. Control time, randomness, network and filesystem. "Mock A called mock B" proves nothing unless that call is the contract.

## 3. GREEN
Smallest production change that passes; never edit the test to pass. Re-run and show the result. Same approach fails twice: stop and report. Refactor only when green, then re-run.

## 4. Regression, in proportion to risk
Run the focused test, the whole package/module suite, dependent packages, and real consumers of changed contracts; persistence changes also check old records and migrations. A focused pass never proves regression safety on its own.
- Pre-existing failure: prove it at HEAD in a clean `git worktree`; never stash, reset or overwrite the user's changes.
- Never change an expected value unless the requirement changed and the user said so; never delete regression tests or weaken assertions. A disagreeing test is a finding.

## 5. Report
Scenarios covered, each command → result, regression scope run, failures, gaps marked "not verified".
