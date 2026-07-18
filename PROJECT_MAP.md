# PROJECT MAP

## Top Level

| Path | Role |
|---|---|
| `README.md` | 项目入口和使用说明 |
| `PROJECT_MAP.md` | 仓库结构地图 |
| `LICENSE` | MIT License |
| `CONTRIBUTING.md` | 贡献说明 |
| `CHANGELOG.md` | 版本变更记录 |
| `docs/` | 产品定位、工作流、质量标准 |
| `workspace/` | 用户实际运行需求的工作空间 |
| `agents/` | Agent 角色说明 |
| `skills/` | 对外公开的 `pm-workbench-*` skill |
| `templates/` | 需求、原型、PRD、评审、验收、复盘模板 |
| `examples/` | 虚构 B 端 SaaS 示例 |
| `sources/` | 方法来源和参考说明 |
| `scripts/` | 工作区辅助脚本 |
| `.github/` | Issue template、PR template |

## High-Value Entry Points

| Path | Role |
|---|---|
| `docs/QUICK_DEMO.md` | 3 分钟 demo |
| `docs/BEFORE_AFTER.md` | 使用前后价值对比 |
| `examples/SCENARIO_CATALOG.md` | 可扩展 PM 场景目录 |
| `scripts/create-workspace.sh` | 创建单需求工作区 |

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
