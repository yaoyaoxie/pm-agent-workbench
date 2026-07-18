#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

name="${1:-}"

if [ -z "$name" ]; then
  echo "Usage: bash scripts/create-workspace.sh <requirement-name>" >&2
  echo "Example: bash scripts/create-workspace.sh 客户健康预警V2" >&2
  exit 1
fi

safe_name="$(printf '%s' "$name" | tr ' /:' '___')"
target="workspace/02_单需求工作台/${safe_name}"

if [ -e "$target" ]; then
  echo "Workspace already exists: $target" >&2
  exit 1
fi

mkdir -p "$target"
cp "workspace/02_单需求工作台/单需求运行台.md" "$target/单需求运行台.md"

cat > "$target/README.md" <<EOF
# ${name}

从这里开始运行单个需求。

## 建议顺序

1. 填写 \`单需求运行台.md\`。
2. 把原始材料放到 \`workspace/01_需求池/\`。
3. 按 \`skills/README.md\` 的顺序运行 skill。
4. 把原型、PRD、评审、验收和复盘写回对应工作区。
EOF

echo "Created workspace: $target"
