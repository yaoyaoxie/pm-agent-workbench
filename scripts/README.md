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
- 私有路径和私有 skill 名称。
- 12 个 `pm-workbench-*` skill 是否完整。
- 示例案例链路是否完整。
- 原型 HTML 本地链接是否断链。

## 依赖

- Bash
- Python 3
- 可选：ripgrep

如果没有安装 ripgrep，脚本会自动退回到 `grep`。

