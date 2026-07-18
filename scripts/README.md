# Scripts

这里放本地检查脚本。

## check-public-ready.sh

运行：

```bash
bash scripts/check-public-ready.sh
```

它会检查：

- 根目录必要文件。
- `.DS_Store` 是否存在。
- 私有路径和私有 skill 名称，包括隐藏本地工具目录中的内容。
- 12 个 `pm-workbench-*` skill 是否完整。
- 示例案例链路是否完整。
- 示例原型是否通过 smoke test。

## prototype-smoke-test.py

运行：

```bash
python3 scripts/prototype-smoke-test.py
```

它不启动浏览器、不依赖 Playwright，会检查：

- 每个示例原型是否包含 `index.html`、`pages/` 和 `assets/`。
- 是否至少有 4 个 HTML 页面。
- 本地 HTML / CSS / JS 引用是否存在。
- 是否具备导航链接、列表、筛选、表单、详情/配置、弹窗、空状态、异常状态和成功反馈信号。

## create-workspace.sh

运行：

```bash
bash scripts/create-workspace.sh 客户健康预警V2
```

它会在 `workspace/02_单需求工作台/` 下创建一个新的单需求工作区，并复制 `单需求运行台.md` 作为起点。

## 依赖

- Bash
- Python 3
- 可选：ripgrep

如果没有安装 ripgrep，脚本会自动退回到 `grep`。
