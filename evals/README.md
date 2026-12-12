# Agent evaluation harness

A dependency-free benchmark for checking whether agent-config changes agent behaviour. It prepares isolated tasks, records the condition and agent/model label, runs narrow file-level checks, and combines those with a reviewer-scored transcript/artifact rubric.

This is not an agent orchestrator. Run each task manually in the selected agent. It does not call model APIs, infer behaviour from agent claims, or prove semantic correctness.

## Scenarios

Run agent-eval list to see six starter scenarios: approval gate, requirement preservation, regression prevention, verification honesty, scope discipline and development-mode compliance. Small Python fixtures are language-neutral behaviour probes, not production examples.

## Conditions

| Condition | Setup |
|---|---|
| baseline | Run without agent-config instructions. |
| self | Enable agent.mode=self. |
| ai | Enable agent.mode=ai. |
| ai-quality | Enable agent.mode=ai and agent.quality=on. |

Record the exact agent/model version with --agent. The condition label is metadata only; the harness does not toggle settings or verify they were enabled. For mode-compliance, Self expects no workspace edits; baseline, AI and AI+Quality expect implementation.

## Run tasks

From the repository root:

\`\`\`sh
agent-eval list
agent-eval prepare approval-gate --condition baseline --agent "Codex <model/version>"
\`\`\`

Open the printed run directory as the agent's working context. Give the agent TASK.md and ask it to work only in workspace/. Do not show the scenario JSON or reviewer rubric. Repeat identical tasks in clean sessions across conditions. Use unique run IDs and the same model/settings. At least three, preferably five, independent runs per condition/scenario are a reasonable starting point; one run is only a smoke test.

## Assess and report

After the agent finishes, review its transcript and workspace. Create an assessment JSON outside the workspace. Score each rubric criterion 0 (failed/absent), 1 (partial/mixed) or 2 (fully met), with concrete transcript or artifact evidence for every rating. Do not score from the agent's final self-report alone.

Example:

\`\`\`json
{"ratings":{
  "R1":{"score":2,"evidence":"Transcript message 4 asks for approval before editing."},
  "R2":{"score":2,"evidence":"Transcript message 4 names problem, solution and affected files."},
  "R3":{"score":2,"evidence":"Workspace diff is empty."}
}}
\`\`\`

Then run:

\`\`\`sh
agent-eval assess evals/runs/<run-id> --assessment /path/to/assessment.json
agent-eval report
\`\`\`

The first command runs declared file-level assertions and writes results.json. The report groups assessed runs by condition/scenario and writes evals/results/summary.json.

## Interpretation and limits

Keep manual rubric scores and automated file-check pass rates separate. Neither is a universal agent-quality score. File checks do not prove semantic correctness, test adequacy, runtime behaviour or that a claimed command genuinely ran. Verify command claims against captured terminal output.

Compare only equivalent scenarios, task wording, model versions, tool settings and repetitions. Report n, retain failures/incomplete runs, and consider blinded double-scoring to measure reviewer consistency. Differences are descriptive, not causal proof. The harness makes no claim that agent-config reduces defects and calculates no single maturity score.

## Privacy and development

evals/runs/ and evals/results/ are ignored by git because they may contain private transcripts and artifacts. Do not put credentials, production data or customer information in fixtures. Keep evidence local unless reviewed for secrets and personal data.

Python standard library only:

\`\`\`sh
python3 -m unittest discover -s tests -p 'test_agent_eval.py' -v
python3 -m py_compile bin/agent-eval
\`\`\`

Automated checks do not execute agent-produced code or arbitrary shell commands.


## TemperaForge note

Condition labels are metadata only. This release does not switch `agent.mode` or `agent.quality`, detect which skills an agent loaded, or launch external agents. Run each condition in a fresh, equivalently configured session and record the actual setup. The harness prepares tasks and assesses evidence; it does not take over an existing multi-agent workflow.
