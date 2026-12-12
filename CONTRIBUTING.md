# Contributing

Thanks for considering a contribution.

TemperaForge is focused on practical engineering workflows for coding agents. Prefer a small, evidence-backed improvement over adding more rules.

## Before opening a change
- Explain the problem the change solves and who benefits.
- Keep the framework model-agnostic unless an integration-specific change is clearly separated.
- Avoid adding project, employer, customer, machine, account or infrastructure details.
- Do not add credentials, real logs, private transcripts or customer data.
- Check that skill names, descriptions and relative references remain valid.

## Changes to skills
- Keep each skill focused on one workflow.
- State when the skill should and should not load.
- Distinguish required evidence from recommendations.
- Avoid duplicating rules already owned by another skill.
- Do not claim an outcome is proven without evaluation data.

## Changes to evaluation
- Keep tasks equivalent across conditions.
- Do not expose reviewer rubrics in the task prompt given to the agent.
- Keep manual reviewer scores separate from automated checks.
- Document what automated checks cannot establish.
- Never claim causal improvement from a small or uncontrolled sample.

## Verification
For Python changes:

```sh
python3 -m unittest discover -s tests -v
python3 -m py_compile bin/quality-check bin/agent-eval
```

Include the exact commands and results in the pull request. Mark anything not run as not verified.
