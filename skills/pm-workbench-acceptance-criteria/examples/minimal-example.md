# Minimal Example

## Input

```text
客户健康预警 V1 PRD：客户列表、筛选、详情、跟进记录、规则配置。
```

## Output Sketch

```markdown
# 验收标准

## P0 Must Pass
- Given 存在客户健康数据，When 打开客户列表，Then 展示客户名称、健康分、风险等级、风险原因和负责人。
- Given 选择高风险筛选，When 点击应用筛选，Then 只展示高风险客户。
- Given 筛选无结果，When 应用筛选，Then 展示空状态。

每条 P0 必须能由测试独立执行，不依赖 PM 口头解释。
```
