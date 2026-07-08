# Contributing

Contributions are welcome when they improve the loop design workflow, clarify boundaries, or add useful validation cases.

## Ground Rules

- Keep `loop-builder` focused on loop design, not unattended execution.
- Prefer small, inspectable changes.
- Keep high-risk actions behind human approval.
- Do not include private prompts, customer data, screenshots, credentials, or local-only secrets.
- Add or update validation notes when changing behavior.

## Validation

Before opening a pull request, run:

```bash
bash scripts/validate_skill.sh
git diff --check
```

If a change affects `ui-visual-match-replicator`, include the visual workflow behavior that changed and why.

## Skill Design Standard

A dedicated Skill should only be added when the task has:

- A stable professional workflow.
- A clear input contract.
- Observable feedback or acceptance criteria.
- Stop rules.
- Human confirmation points for risky actions.
- A reason to be reused across projects.

If those are missing, prefer improving a Prompt, Checklist, or reference template instead.
