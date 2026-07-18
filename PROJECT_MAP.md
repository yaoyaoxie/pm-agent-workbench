# PROJECT MAP

## Top Level

| Path | Role |
|---|---|
| `README.md` | 项目入口和使用说明 |
| `OPEN_SOURCE_NOTES.md` | 当前公开边界和协议说明 |
| `docs/` | 产品定位、工作流、质量标准 |
| `workspace/` | 用户实际运行需求的工作空间 |
| `agents/` | Agent 角色说明 |
| `skills/` | 对外公开的 `pm-workbench-*` skill |
| `templates/` | 需求、原型、PRD、评审、验收、复盘模板 |
| `examples/` | 虚构 B 端 SaaS 示例 |
| `sources/` | 来源吸收说明，不包含原始私有材料 |
| `scripts/` | 发布前检查脚本 |

## Workflow

```text
01_需求池
-> 02_单需求工作台
-> 03_原型输出
-> 04_PRD输出
-> 05_评审与验收
-> 06_复盘与Skill升级
```

## Public Skill Prefix

所有公开 skill 使用：

```text
pm-workbench-*
```

## Local Only

`runs/` 是本地构建和验证记录，不建议作为首版 GitHub 公开内容提交。
