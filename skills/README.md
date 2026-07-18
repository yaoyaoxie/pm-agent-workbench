# Skills

所有公开 skill 都使用 `pm-workbench-*` 命名。

## 调用顺序

| 顺序 | Skill | 作用 |
|---|---|---|
| 1 | `pm-workbench-requirement-intake` | 原始需求进入 |
| 2 | `pm-workbench-requirement-clarification` | 澄清问题 |
| 3 | `pm-workbench-user-story` | 用户故事 |
| 4 | `pm-workbench-evidence-pack` | 证据包 |
| 5 | `pm-workbench-problem-definition` | 问题定义 |
| 6 | `pm-workbench-solution-scope` | 方案与范围 |
| 7 | `pm-workbench-prototype-output` | 原型输出 |
| 8 | `pm-workbench-prd-writing` | PRD / Product Spec |
| 9 | `pm-workbench-prototype-prd-alignment` | 原型和 PRD 对齐 |
| 10 | `pm-workbench-prd-review` | PRD 评审 |
| 11 | `pm-workbench-acceptance-criteria` | 验收标准 |
| 12 | `pm-workbench-retrospective` | 复盘和 skill 升级 |

## 贡献新 Skill

参考 `CONTRIBUTING.md`。新增 skill 必须包含统一字段，并避免私有路径、私有 skill 名称和真实客户数据。

## 子目录说明

每个 skill 预留：

```text
templates/
examples/
checks/
```

首版模板集中放在根目录 `templates/`，完整案例集中放在 `examples/`。skill 内部子目录先作为扩展面保留，后续当某个 skill 需要独立模板、独立样例或独立检查项时，再把对应内容沉淀进去。

## 已有最小样例

以下核心 skill 已提供 `examples/minimal-example.md`：

```text
pm-workbench-requirement-intake
pm-workbench-requirement-clarification
pm-workbench-problem-definition
pm-workbench-prototype-output
pm-workbench-prd-writing
pm-workbench-acceptance-criteria
pm-workbench-retrospective
```

这些样例展示输入和输出大概长什么样，适合第一次运行工作台时复制参考。
