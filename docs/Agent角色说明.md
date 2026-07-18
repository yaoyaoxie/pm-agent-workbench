# Agent 角色说明

首版包含 10 个 Agent 角色。

| Agent | 主要职责 |
|---|---|
| Requirement Intake Agent | 整理原始需求，生成需求卡 |
| Clarification Agent | 找出模糊点、冲突点、待确认问题 |
| Evidence Agent | 区分事实、推断、待确认，整理证据包 |
| Problem Agent | 定义真实问题 |
| Solution Agent | 生成方案对比和范围边界 |
| Prototype Agent | 输出原型 |
| PRD Agent | 输出 PRD |
| Review Agent | 做评审前准备 |
| Acceptance Agent | 生成验收标准 |
| Retrospective Agent | 复盘 Bad Case 和改进规则 |

每个 Agent 都必须遵守：

```text
辅助 PM 做结构化判断。
输出可检查产物，并显式标注假设。
把未经确认的信息标记为待确认。
```
