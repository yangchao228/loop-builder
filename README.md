# loop-builder

<p align="right">
  <a href="README.zh-CN.md">中文 README</a>
</p>

![loop-builder project infographic](assets/loop-builder-infographic-en.png)

`loop-builder` is an open-source Codex Skill for turning a loose task into a controllable Agent Loop.

It helps decide whether a task should stay as a one-shot prompt, become a checklist, become a Human-in-the-Loop workflow, become a full loop package, or graduate into a dedicated reusable Skill.

The repository also includes `ui-visual-match-replicator` as a representative generated Skill: a focused frontend visual replication loop produced from the `loop-builder` workflow and later refined into a standalone installable Skill.

## What It Does

- Extracts goal, inputs, success criteria, allowed actions, forbidden actions, and human approval points.
- Checks whether the task has enough evidence to support loop design.
- Selects the smallest useful deliverable: Prompt, Checklist, Human-in-the-Loop flow, Loop scaffold, Agent package, or Skill protocol.
- Keeps high-risk actions behind explicit human approval.
- Encourages reusable workflow assets instead of one-off prompt fragments.

## Repository Map

```text
.
├── SKILL.md
├── skill.json
├── quick-start.md
├── references/
├── templates/
├── examples/
├── validation/
├── skills/
│   └── ui-visual-match-replicator/
├── case-studies/
│   └── ui-visual-match-replicator.md
├── scripts/
│   └── validate_skill.sh
├── README.zh-CN.md
├── CONTRIBUTING.md
├── DISCLAIMER.md
└── LICENSE
```

## Install

Clone this repository, then install the main Skill by copying or symlinking the repository root into your Codex skills directory:

```bash
ln -s "$(pwd)" ~/.codex/skills/loop-builder
```

Install the representative generated Skill separately when you want to use it directly:

```bash
ln -s "$(pwd)/skills/ui-visual-match-replicator" ~/.codex/skills/ui-visual-match-replicator
```

You can also copy the directories instead of using symlinks.

## Quick Start

Ask for a loop design in natural language:

```text
Use $loop-builder to turn this recurring task into a controllable Codex Loop.
```

For UI visual replication:

```text
Use $ui-visual-match-replicator to replicate this UI screenshot into a static demo and run screenshot comparison.
```

See [quick-start.md](quick-start.md) for more examples.

## Representative Case

`ui-visual-match-replicator` demonstrates the intended path:

```text
recurring painful task
-> loop-builder intake
-> loop suitability check
-> workflow protocol
-> dedicated Skill
-> installable visual QA loop
```

Read [case-studies/ui-visual-match-replicator.md](case-studies/ui-visual-match-replicator.md) for the generated Skill story and boundary decisions.

## Verify

```bash
bash scripts/validate_skill.sh
git diff --check
```

## License

MIT. See [LICENSE](LICENSE).
