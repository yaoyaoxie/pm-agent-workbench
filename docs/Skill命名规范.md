# Skill 命名规范

公开 skill 统一使用：

```text
pm-workbench-*
```

命名规则：

- 小写英文。
- 用短横线分隔。
- 名字表达工作流节点，不表达内部实现。
- 不使用本地私有 skill 名称。

示例：

```text
pm-workbench-prototype-output
pm-workbench-prd-writing
pm-workbench-acceptance-criteria
```

## Skill 文件结构

```text
skills/pm-workbench-xxx/
  SKILL.md
  templates/
  examples/
  checks/
```

## SKILL.md 必备字段

```text
name
description
when_to_use
inputs
outputs
workflow
human_confirmation_points
quality_bar
failure_modes
example_prompt
```

