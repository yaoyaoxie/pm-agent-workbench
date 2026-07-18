# 3 分钟 Quick Demo

这个 demo 用来快速理解工作台如何把一个模糊需求推进到可评审产物。

## 1. 打开示例原型

```text
examples/B端SaaS-客户健康预警需求/06_原型输出/原型/index.html
```

你会看到客户健康预警工作台，包括总览、客户列表、客户详情和规则配置。

## 2. 看需求如何被结构化

按顺序打开：

```text
examples/B端SaaS-客户健康预警需求/00_原始需求.md
examples/B端SaaS-客户健康预警需求/01_需求卡.md
examples/B端SaaS-客户健康预警需求/02_用户故事与澄清问题.md
examples/B端SaaS-客户健康预警需求/03_证据包.md
examples/B端SaaS-客户健康预警需求/04_问题定义.md
examples/B端SaaS-客户健康预警需求/05_方案与范围.md
```

重点看两件事：

- 需求卡会前置记录已知数据和待补充数据。
- 问题定义会把“想做健康分”还原成“客户风险发现太晚”。

## 3. 看原型和 PRD 如何对齐

```text
examples/B端SaaS-客户健康预警需求/06_原型输出/原型说明.md
examples/B端SaaS-客户健康预警需求/07_PRD.md
examples/B端SaaS-客户健康预警需求/08_评审与验收.md
```

原型说明会标注自动 / 手动边界，PRD 会映射原型页面，评审前需要完成原型-PRD 对齐检查。

## 4. 创建自己的需求工作区

```bash
bash scripts/create-workspace.sh 客户健康预警V2
```

脚本会在 `workspace/02_单需求工作台/` 下创建一个新的单需求工作区。

## 5. 最小运行顺序

```text
pm-workbench-requirement-intake
pm-workbench-requirement-clarification
pm-workbench-problem-definition
pm-workbench-prototype-output
pm-workbench-prd-writing
```

完整闭环见 `skills/README.md`。
