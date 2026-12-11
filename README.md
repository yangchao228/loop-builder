# loop-builder

<p align="right">
  <a href="README.zh-CN.md">中文 README</a>
</p>

> Looking for the current public Loop Builder? Use the English public package maintained in [My Open Skills](https://github.com/yangchao228/my_open_skills/tree/main/skills/engineering/loop-builder). This repository documents the original implementation and its UI visual replication case study. The published v1.0.1 package is the recommended starting point for new users.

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

For new installations, start with the [current public English Loop Builder package](https://github.com/yangchao228/my_open_skills/tree/main/skills/engineering/loop-builder) and its [installation and trial guide](https://github.com/yangchao228/my_open_skills/blob/main/docs/install-and-trial.md).

The following command is for the original historical implementation in this repository, not the recommended current public package. Clone this repository, then copy or symlink its root:

```bash
ln -s "$(pwd)" ~/.codex/skills/loop-builder
```

Install the representative generated Skill separately when you want to use it directly:

```bash
ln -s "$(pwd)/skills/ui-visual-match-replicator" ~/.codex/skills/ui-visual-match-replicator
```

You can also copy the directories instead of using symlinks.

## Quick Start

For the current public package, see the [English workflow guide and weekly project review example](https://github.com/yangchao228/my_open_skills/blob/main/skills/engineering/README.md#loop-builder). Once installed, ask for a loop design in natural language:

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
