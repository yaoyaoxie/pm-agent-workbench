# Architecture

产品经理 Agent 工作台由六层组成。

## 1. Workflow

```text
原始需求
-> 澄清
-> 问题定义
-> 方案范围
-> 原型
-> PRD / Product Spec
-> 评审
-> 验收
-> 复盘
```

## 2. Workspace

`workspace/` 是用户实际运行需求的地方。每条需求应该有自己的工作台，避免不同需求混在一起。

## 3. Skills

`skills/` 是可复用能力层。每个 skill 负责一个清晰节点，例如需求进入、澄清、证据包、原型输出、PRD 写作、评审和复盘。

## 4. Agents

`agents/` 是角色说明层，用来解释不同 Agent 在工作台中的职责边界。

## 5. Templates

`templates/` 是产物格式层，确保不同用户产出的需求卡、PRD、验收标准和复盘记录可以被团队读懂。

## 6. Examples

`examples/` 是可学习样例层。用户可以先看完整案例，再复制结构到自己的需求。

## Design Principle

工作台的目标不是生成更多文档，而是减少 PM 在澄清、范围、原型、PRD、评审、验收和复盘中的反复返工。

