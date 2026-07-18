# PROJECT MAP

## Top Level

| Path | Role |
|---|---|
| `README.md` | 项目入口和使用说明 |
| `PROJECT_MAP.md` | 仓库结构地图 |
| `OPEN_SOURCE_NOTES.md` | 当前公开边界和协议说明 |
| `LICENSE` | MIT License |
| `CONTRIBUTING.md` | 贡献说明 |
| `CHANGELOG.md` | 版本变更记录 |
| `RELEASE_CHECKLIST.md` | 发布前检查清单 |
| `docs/` | 产品定位、工作流、质量标准 |
| `workspace/` | 用户实际运行需求的工作空间 |
| `agents/` | Agent 角色说明 |
| `skills/` | 对外公开的 `pm-workbench-*` skill |
| `templates/` | 需求、原型、PRD、评审、验收、复盘模板 |
| `examples/` | 虚构 B 端 SaaS 示例 |
| `sources/` | 来源吸收说明，不包含原始私有材料 |
| `scripts/` | 发布前检查脚本 |
| `.github/` | GitHub Actions、Issue template、PR template |

## High-Value Entry Points

| Path | Role |
|---|---|
| `docs/QUICK_DEMO.md` | 3 分钟 demo |
| `docs/BEFORE_AFTER.md` | 使用前后价值对比 |
| `examples/SCENARIO_CATALOG.md` | 可扩展 PM 场景目录 |
| `scripts/create-workspace.sh` | 创建单需求工作区 |
| `scripts/prototype-smoke-test.py` | 静态原型 smoke test |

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

## Public Package Boundary

GitHub ZIP 包不包含本地构建记录、私有路径、私有 skill 名称、`.DS_Store` 或原型 smoke check 截图。

本地维护者可以保留自己的 `runs/` 记录，但它不属于公开工作台的使用入口。
