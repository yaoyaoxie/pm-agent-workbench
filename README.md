# PM Agent Workbench / 产品经理 Agent 工作台

面向个人产品经理的 B 端 SaaS Agent 工作台，用来把一条模糊需求推进到原型、PRD / Product Spec、评审、验收和复盘。

它不是 PRD 模板，也不是单纯的原型生成器。它是一套 workflow-first 的产品交付工作空间：

```text
原始需求 -> 需求澄清 -> 问题定义 -> 方案范围 -> 原型 -> PRD / Product Spec -> 评审 -> 验收 -> 复盘
```

```mermaid
flowchart LR
  A[模糊需求] --> B[需求卡]
  B --> C[澄清问题]
  C --> D[问题定义]
  D --> E[方案范围]
  E --> F[原型]
  F --> G[PRD / Product Spec]
  G --> H[评审与验收]
  H --> I[复盘与 Skill 升级]
```

最快体验：

```text
1. 打开 docs/QUICK_DEMO.md
2. 打开 examples/B端SaaS-客户健康预警需求/06_原型输出/原型/index.html
3. 对照 docs/BEFORE_AFTER.md 看工作台减少哪些返工
```

## Repository

Recommended repository name:

```text
pm-agent-workbench
```

Short description:

```text
A workflow-first Agent workbench for product managers: turn fuzzy B2B SaaS requirements into prototypes, PRDs, reviews, acceptance criteria, and retrospectives.
```

Topics:

```text
product-management, agent-workbench, prd, product-spec, prototype, b2b-saas, ai-agent, workflow
```

## 适合谁

- 中初级产品经理
- B 端 SaaS 产品经理
- 创业团队产品负责人
- 需要把业务需求讲清楚、评审清楚、验收清楚的人

## 解决什么

| PM 痛点 | 工作台做什么 |
|---|---|
| 需求混乱 | 用需求卡、用户故事、澄清问题结构化输入 |
| 反复确认 | 用问题定义和 Scope / Non-goals 提前锁边界 |
| 原型和 PRD 脱节 | 先产出原型，再让 PRD 映射页面和交互 |
| 评审返工多 | 用多角色评审清单提前暴露问题 |
| 验收标准模糊 | 把功能说明转成可测试条目 |
| 经验无法复用 | 用复盘和 Bad Case 沉淀下一次改进 |

## 怎么用

1. 把原始需求放入 `workspace/01_需求池/`。
2. 复制 `workspace/02_单需求工作台/单需求运行台.md`。
3. 按流程依次调用 `skills/` 中的 `pm-workbench-*`。
4. 在 `workspace/03_原型输出/` 形成原型。
5. 在 `workspace/04_PRD输出/` 形成 PRD。
6. 在 `workspace/05_评审与验收/` 完成评审清单和验收标准。
7. 在 `workspace/06_复盘与Skill升级/` 记录复盘和下一次改进。

## Quick Start

### 方式一：下载 ZIP 后直接用

1. 在 GitHub 页面点击 `Code -> Download ZIP`。
2. 解压后打开文件夹。
3. 双击打开：

```text
examples/B端SaaS-客户健康预警需求/06_原型输出/原型/index.html
```

4. 阅读：

```text
examples/README.md
skills/README.md
templates/README.md
workspace/README.md
```

5. 复制 `workspace/02_单需求工作台/单需求运行台.md`，开始跑自己的第一个需求。

也可以用脚本创建一个新需求工作区：

```bash
bash scripts/create-workspace.sh 客户健康预警V2
```

### 方式二：Git Clone

```bash
git clone https://github.com/<your-name>/pm-agent-workbench.git
cd pm-agent-workbench
bash scripts/check-public-ready.sh
```

发布自检脚本会检查公开文件、skill 结构、私有路径泄漏和示例原型 smoke test。运行脚本需要 Bash 和 Python 3；Windows 用户可以在 Git Bash 或 WSL 中运行。仅阅读文档和打开原型不需要运行脚本。

然后按这个顺序开始：

1. 先读 `docs/QUICK_DEMO.md`。
2. 打开 `examples/B端SaaS-客户健康预警需求/06_原型输出/原型/index.html` 体验原型。
3. 复制 `workspace/02_单需求工作台/单需求运行台.md`，为自己的需求建立工作台。
4. 参考 `skills/README.md` 按顺序调用 `pm-workbench-*` skills。
5. 用 `templates/` 生成需求卡、证据包、PRD、评审清单、验收标准和复盘。

## 首版产物

```text
需求卡
用户故事与澄清问题
证据包
问题定义
方案与范围
原型
PRD / Product Spec
评审与验收
复盘
```

完整示例见 `examples/B端SaaS-权限审批需求/` 和 `examples/B端SaaS-客户健康预警需求/`。

更多可扩展场景见 `examples/SCENARIO_CATALOG.md`。

## 项目结构

| 路径 | 作用 |
|---|---|
| `README.md` | 项目入口、Quick Start 和定位 |
| `PROJECT_MAP.md` | 仓库结构地图 |
| `OPEN_SOURCE_NOTES.md` | 公开边界说明 |
| `LICENSE` | MIT License |
| `CONTRIBUTING.md` | 贡献说明 |
| `CHANGELOG.md` | 版本变更记录 |
| `RELEASE_CHECKLIST.md` | 发布前检查清单 |
| `workspace/` | 运行自己需求的工作空间 |
| `agents/` | 10 个产品交付 Agent 角色定义 |
| `skills/` | 12 个公开 `pm-workbench-*` skill |
| `templates/` | 需求、PRD、原型、评审、验收、复盘模板 |
| `examples/` | 完整虚构案例 |
| `docs/` | 产品定位、架构、路线图、FAQ |
| `sources/` | 来源吸收和公开边界 |
| `scripts/` | 发布前自检脚本 |
| `.github/` | GitHub Actions、issue templates、PR template |

## 关键文档

| 文档 | 作用 |
|---|---|
| `docs/QUICK_DEMO.md` | 3 分钟理解完整链路 |
| `docs/BEFORE_AFTER.md` | 对比不用/使用工作台的效率差异 |
| `examples/SCENARIO_CATALOG.md` | 更多 PM 场景选题 |
| `skills/README.md` | Skill 调用顺序、子目录说明和最小样例 |
| `scripts/README.md` | 自检和工作区创建脚本 |

## 自检脚本

```bash
bash scripts/check-public-ready.sh
python3 scripts/prototype-smoke-test.py
bash scripts/create-workspace.sh 我的第一个需求
```

`prototype-smoke-test.py` 不启动浏览器，不依赖 Playwright。它检查两个示例原型的入口页面、页面数量、本地 HTML / CSS / JS 引用、导航链接，以及列表、筛选、表单、详情/配置、弹窗、空状态、异常状态和成功反馈等关键原型信号。

## 开源协议

本项目使用 MIT License。详见 `LICENSE`。

## 边界

- 不替 PM 做业务优先级决策。
- 不替设计师做最终视觉稿。
- 不替研发做技术方案。
- 不承诺自动生成完美 PRD。
- 不包含真实接口、登录、鉴权或生产级前端代码。
