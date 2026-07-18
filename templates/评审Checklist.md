# 评审 Checklist

## 调用 Skill

`pm-workbench-prd-review`

## 评审前置门槛

- [ ] 已完成 `templates/原型-PRD映射检查表.md`。
- [ ] P0 功能、状态和异常都能在原型中找到对应表达。
- [ ] 未对齐项已有 Owner、处理结论和是否阻塞评审的判断。

## 业务

- [ ] 目标是否清楚。
- [ ] 成功标准是否可判断。
- [ ] 非目标是否明确。
- [ ] Problem Statement 是否不是简单复述方案。
- [ ] Leading Indicator 和 Lagging Outcome 是否分开。

## 设计

- [ ] 原型是否覆盖主流程。
- [ ] 页面信息层级是否清楚。
- [ ] 异常状态是否可理解。
- [ ] PRD 中的 P0 状态是否都在原型中可见。

## 研发

- [ ] 状态流转是否完整。
- [ ] 权限规则是否明确。
- [ ] 数据字段是否清楚。
- [ ] P0 / P1 / P2 是否能支持估时和分期。
- [ ] Open Questions 是否有 Owner 和 Blocking 状态。
- [ ] 是否存在未声明的 Scope Creep。

## 测试

- [ ] 验收标准是否可测试。
- [ ] 分支和异常是否覆盖。
- [ ] P0 Must Pass 是否可以独立执行，不依赖 PM 口头解释。
- [ ] Given / When / Then 是否具体。

## Scope Control

- [ ] V1 / V2 / Parking Lot 是否清楚。
- [ ] 新增 scope 是否说明移出项、延期或风险。
- [ ] 被拒绝的范围是否不会在评审中反复回来。
