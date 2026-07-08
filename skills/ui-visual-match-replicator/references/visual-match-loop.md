# Visual Match Loop Reference

## Intake Template

Use this compact prompt shape when the user needs to run the workflow in a project:

```text
你现在是高级前端还原工程师，任务是高保真复刻目标 UI。

输入：
- 目标视觉稿：<image path / screenshot / Figma export / accepted demo>
- 工作目录：<repo path>
- 交付形式：<static demo / existing page / component>
- 主验收 viewport：<width>x<height> CSS px
- 补看 viewport：<width>x<height> CSS px
- 允许修改：<scope>
- 禁止动作：<scope>

工作流：
1. 先不要写代码，先读取目标图并做视觉拆解。
2. 只读检查当前仓库结构和相关入口。
3. 实现或迁移 UI。
4. 启动预览并截图。
5. 对比目标图和当前截图，列 Top 5 差异。
6. 每轮只修 Top 3 差异。
7. 至少跑 5 轮视觉检查；复杂页面可 6-8 轮。
8. 输出截图路径、验证结果、剩余差异和人工精修建议。
```

## Round Policy

Do not use a fixed 3-round cap for high-fidelity work.

- Minimum: 5 rounds.
- Normal complex page: 6-8 rounds.
- Every round must have screenshot evidence or a stated blocker.
- A round can be a check-only round when no safe edit is needed.
- Stop early only for hard blockers or explicit user acceptance.

Round emphasis:

1. Canvas, safe area, global layout, major sections.
2. Header, navigation, primary controls, major card/list structure.
3. Color tokens, assets, icon size, spacing rhythm.
4. Typography: font size, weight, line height, color depth, truncation.
5. Final polish: shadows, radius, borders, translucency, overlap, mobile edge cases.
6-8. Use only when meaningful differences remain.

## Visual Breakdown Checklist

Record these before implementation:

- Structure: page bands, fixed elements, scroll areas.
- Components: header, hero, cards, lists, forms, navigation, modals.
- Tokens: brand colors, semantic colors, text colors, surfaces, lines.
- Typography: family, size, weight, line height, tracking.
- Layout: margins, padding, gaps, grid columns, alignment.
- Effects: radius, shadows, blur, opacity, gradients.
- Assets: real image use, icon source, SVG/CSS/PNG strategy.
- Responsive: primary viewport, secondary viewport, safe area behavior.

## Difference Ranking

Rank differences by user-visible impact:

1. Broken layout, missing section, wrong viewport fit.
2. Missing or wrong asset/icon.
3. Large spacing/position mismatch.
4. Color and typography mismatch.
5. Radius, shadow, border, opacity, and micro-polish.

Fix only Top 3 per round. If a lower-ranked issue is trivial but touches the same file as a Top issue, it can be included only when it does not widen the diff.

## Static Demo Defaults

When creating a static demo:

- Prefer `demo/<name>-static/` unless the repo has an established demo directory.
- Create `index.html`, `styles.css`, and `script.js`.
- Keep JS minimal: only interactions needed to prove visible states.
- Prefer local assets copied into the demo directory so the preview works from a local static server.
- Do not overwrite an existing same-name directory; report and ask.

## Existing App Defaults

When applying an accepted demo to a real project:

- First identify the real entry page and current data flow.
- Reuse existing services and state where possible.
- Treat static demo content as visual scaffolding, not business truth.
- Avoid replacing real data with hardcoded demo data unless the user asks for a static page.
- Keep business logic changes out of scope unless unavoidable and confirmed.

## Screenshot QA

Capture:

- Primary viewport screenshot.
- Secondary viewport screenshot.
- Interaction screenshot if the UI has a selected, active, toast, modal, or tab state.

Check:

- Page identity and nonblank rendering.
- Console error/warn health.
- Asset load count.
- Horizontal overflow.
- Fixed nav overlap.
- Long text clipping.
- Target state visibility.

## Final Report Template

```text
新增/修改文件：
- ...

预览：
- ...

截图：
- Round 1: /tmp/...
- Round 2: /tmp/...
- Round 3: /tmp/...
- Round 4: /tmp/...
- Round 5: /tmp/...

验证：
- ...

最终差异：
1. ...
2. ...
3. ...

人工精修建议：
- ...
```
