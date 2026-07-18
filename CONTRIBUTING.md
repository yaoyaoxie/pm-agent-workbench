# Contributing

感谢你愿意改进产品经理 Agent 工作台。

## 可以贡献什么

- 新的 `pm-workbench-*` skill。
- 更好的需求、PRD、原型、评审、验收、复盘模板。
- B 端 SaaS 示例案例。
- 原型交互问题修复。
- 文档、FAQ、Roadmap、使用说明。

## 贡献原则

1. 保持公开命名：新增 skill 必须使用 `pm-workbench-*`。
2. 不提交真实客户、真实公司、真实业务数据或隐私材料。
3. 不提交本机绝对路径、本地私有 skill 名称或内部工具依赖。
4. 不复制未确认许可证允许的外部原文。
5. 示例案例默认使用虚构公司和虚构数据。
6. 改动 PRD / 原型 / skill 时，同步更新相关模板或文档。

## Skill 要求

每个 `SKILL.md` 必须包含：

- `# name`
- `# description`
- `# when_to_use`
- `# inputs`
- `# outputs`
- `# workflow`
- `# human_confirmation_points`
- `# quality_bar`
- `# failure_modes`
- `# example_prompt`

## 提交前检查

运行：

```bash
bash scripts/check-public-ready.sh
```

检查通过后再提交。

