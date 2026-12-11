# loop-builder

> 想使用当前公开版 Loop Builder？请从 [My Open Skills 英文正式包](https://github.com/yangchao228/my_open_skills/tree/main/skills/engineering/loop-builder) 开始。本仓库保留原始实现及 UI 视觉复刻案例；新用户推荐从已发布的 1.0.1 版本开始。

![loop-builder 项目信息图](assets/loop-builder-infographic-zh.png)

`loop-builder` 是一个开源 Codex Skill，用来把一句模糊任务转成可控制、可验证、可停止、可交接的 Agent Loop。

它不追求把所有任务都自动化，而是先判断任务到底适合什么产物：一次性 Prompt、Checklist、Human-in-the-Loop 流程、完整 Loop 脚手架、专用 Agent 包，还是值得长期复用的专用 Skill。

本仓库同时放入 `ui-visual-match-replicator`，作为 `loop-builder` 生成专用 Skill 的代表案例。它把“按截图复刻 UI”这个高频任务，沉淀成了一个可安装、可复用的视觉复刻闭环。

## 能解决什么

- 从自然语言任务中抽取目标、输入、成功标准、允许动作、禁止动作和人工确认节点。
- 判断当前信息是否足够支撑 Loop 设计，缺关键证据时先停下来补问。
- 自动选择最小可用产物，避免把简单任务过度包装成复杂系统。
- 把发布、提交、生产配置、权限、数据删除等高风险动作保留给人确认。
- 帮助把一次性经验沉淀成可复用的数字生产资料。

## 仓库结构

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
│   ├── ui-visual-match-replicator.md
│   └── ui-visual-match-replicator.zh-CN.md
├── scripts/
│   └── validate_skill.sh
├── README.md
├── CONTRIBUTING.zh-CN.md
├── CONTRIBUTING.md
├── DISCLAIMER.zh-CN.md
├── DISCLAIMER.md
└── LICENSE
```

## 中文文档

- [贡献指南](CONTRIBUTING.zh-CN.md)
- [免责声明](DISCLAIMER.zh-CN.md)
- [UI Visual Match Replicator 案例说明](case-studies/ui-visual-match-replicator.zh-CN.md)

英文版入口：

- [Contributing](CONTRIBUTING.md)
- [Disclaimer](DISCLAIMER.md)
- [UI Visual Match Replicator case study](case-studies/ui-visual-match-replicator.md)

## 安装

新用户请优先使用 [当前公开英文正式包](https://github.com/yangchao228/my_open_skills/tree/main/skills/engineering/loop-builder)，并参考 [安装与试用说明](https://github.com/yangchao228/my_open_skills/blob/main/docs/install-and-trial.md)。

以下命令仅用于保留的历史实现，并非当前公开版推荐安装方式。克隆本仓库后，把仓库根目录复制或软链接到 Codex skills 目录：

```bash
ln -s "$(pwd)" ~/.codex/skills/loop-builder
```

如果要直接使用代表案例 Skill，再单独安装：

```bash
ln -s "$(pwd)/skills/ui-visual-match-replicator" ~/.codex/skills/ui-visual-match-replicator
```

不想用软链接时，也可以直接复制对应目录。

## 快速开始

当前公开版的英文工作流说明和项目周报示例见 [Loop Builder 指南](https://github.com/yangchao228/my_open_skills/blob/main/skills/engineering/README.md#loop-builder)。安装后，可使用自然语言设计可控 Loop：

```text
请使用 $loop-builder，把这个反复出现的任务做成一个可控 Codex Loop。
```

复刻 UI 视觉稿：

```text
请使用 $ui-visual-match-replicator，按这张 UI 截图做静态 demo，并用截图对比继续修正。
```

更多示例见 [quick-start.md](quick-start.md)。

## 代表案例

`ui-visual-match-replicator` 展示了一个典型路径：

```text
反复出问题的真实任务
-> loop-builder intake
-> Loop 适配判断
-> 工作流协议
-> 专用 Skill
-> 可安装的视觉验收闭环
```

中文说明见 [case-studies/ui-visual-match-replicator.zh-CN.md](case-studies/ui-visual-match-replicator.zh-CN.md)，英文说明见 [case-studies/ui-visual-match-replicator.md](case-studies/ui-visual-match-replicator.md)。

## 验证

```bash
bash scripts/validate_skill.sh
git diff --check
```

## 许可证

MIT。见 [LICENSE](LICENSE)。
