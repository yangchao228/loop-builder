# Case Study: UI Visual Match Replicator

## Original Pain

Frontend visual replication often fails when the agent only receives a one-shot instruction such as "make this page look like the screenshot."

The repeated failure pattern is predictable:

- The target image is missing, unreadable, or not treated as the primary source of truth.
- The implementation is changed in broad batches.
- The rendered page is not captured and compared after each round.
- User feedback becomes vague: "still not close enough."
- Business logic and unrelated files can be touched while trying to fix visual details.

This is a good Loop candidate because it has a target, a visible output, repeatable feedback, and clear stop rules.

## loop-builder Decision

`loop-builder` classifies this task as a dedicated visual replication loop:

- Main pattern: Plan-Execute-Verify.
- Supporting pattern: Retry Loop.
- Human gate: final acceptance and any high-risk action.
- Feedback signal: target image versus rendered screenshot.
- Stop rules: target missing, preview blocked, repeated no-improvement, out-of-scope change, max rounds, or user acceptance.

The task is not treated as a generic UI design prompt. The role is a frontend visual replication engineer, not a free-form designer.

## Protocol Before Skill

Before generating the dedicated Skill, the workflow protocol needs to be explicit:

- First step is read-only visual and repository analysis.
- Visual breakdown must include layout, component tree, color tokens, typography, spacing, radius, shadows, assets, and responsive behavior.
- Implementation happens in controlled rounds.
- Each round captures a screenshot or reports a blocker.
- Each round ranks the Top 5 visual differences.
- Each edit round fixes only the Top 3 highest-impact differences.
- At least five visual rounds are required for high-fidelity work unless a hard blocker or user acceptance stops the loop.
- Business logic, dependencies, production configuration, publishing, and commits stay behind confirmation.

## Generated Skill

The representative Skill in this repository is:

```text
skills/ui-visual-match-replicator/
├── SKILL.md
├── skill.json
├── agents/
│   └── openai.yaml
└── references/
    └── visual-match-loop.md
```

It can be installed independently from `loop-builder` when the user already knows the task is UI visual replication.

## Why Keep It In This Repository

Keeping this Skill in the same repository makes the generation path inspectable:

- `loop-builder` shows the general method.
- `ui-visual-match-replicator` shows what a generated specialized Skill looks like after refinement.
- The case study gives future contributors a concrete standard for when a task deserves a dedicated Skill.

## Boundary Decisions

The generated Skill deliberately does not:

- Infer a UI from text when the target visual is missing.
- Promise pixel-perfect output without matching assets, fonts, viewport, and project constraints.
- Introduce a new UI framework without confirmation.
- Hide remaining mismatches.
- Modify business logic unless explicitly authorized and necessary.
- Commit, publish, deploy, or change secrets.

The practical goal is controlled visual convergence with evidence, not uncontrolled automation.
