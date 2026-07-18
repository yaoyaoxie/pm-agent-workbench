#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

fail() {
  echo "FAIL: $1" >&2
  exit 1
}

echo "Checking public release readiness..."

search_has_match() {
  pattern="$1"
  shift
  if command -v rg >/dev/null 2>&1; then
    rg -n "$pattern" "$@"
  else
    grep -RInE "$pattern" "$@"
  fi
}

file_has_line() {
  pattern="$1"
  file="$2"
  if command -v rg >/dev/null 2>&1; then
    rg -q "$pattern" "$file"
  else
    grep -qE "$pattern" "$file"
  fi
}

test -f README.md || fail "README.md is missing"
test -f LICENSE || fail "LICENSE is missing"
test -f CONTRIBUTING.md || fail "CONTRIBUTING.md is missing"
test -f CHANGELOG.md || fail "CHANGELOG.md is missing"
test -f RELEASE_CHECKLIST.md || fail "RELEASE_CHECKLIST.md is missing"
test -f .gitignore || fail ".gitignore is missing"

if find . -name '.DS_Store' -print -quit | grep -q .; then
  fail ".DS_Store exists"
fi

if command -v rg >/dev/null 2>&1; then
  private_matches="$(rg -n --glob '!scripts/check-public-ready.sh' '/Users/xieyaoyao|/var/folders|\.codex|\.agents|产品技能包|xy-产品系列|backend-admin-prototype|product-design-pipeline|story-new|story-prd|ui-web' . || true)"
else
  private_matches="$(grep -RInE '/Users/xieyaoyao|/var/folders|\.codex|\.agents|产品技能包|xy-产品系列|backend-admin-prototype|product-design-pipeline|story-new|story-prd|ui-web' . --exclude='check-public-ready.sh' --exclude-dir='.git' || true)"
fi

if [ -n "$private_matches" ]; then
  echo "$private_matches"
  fail "private path or private skill name found"
fi

skill_count="$(find skills -mindepth 2 -maxdepth 2 -name SKILL.md | wc -l | tr -d ' ')"
test "$skill_count" = "12" || fail "expected 12 SKILL.md files, got $skill_count"

for dir in skills/*; do
  test -d "$dir" || continue
  base="$(basename "$dir")"
  [[ "$base" == pm-workbench-* ]] || fail "skill directory must use pm-workbench-* prefix: $base"
  file="$dir/SKILL.md"
  test -f "$file" || fail "missing SKILL.md in $dir"
  for section in name description when_to_use inputs outputs workflow human_confirmation_points quality_bar failure_modes example_prompt; do
    file_has_line "^# $section$" "$file" || fail "missing # $section in $file"
  done
done

for example in examples/*; do
  test -d "$example" || continue
  test -f "$example/00_原始需求.md" || fail "missing 00_原始需求.md in $example"
  test -f "$example/01_需求卡.md" || fail "missing 01_需求卡.md in $example"
  test -f "$example/02_用户故事与澄清问题.md" || fail "missing 02_用户故事与澄清问题.md in $example"
  test -f "$example/03_证据包.md" || fail "missing 03_证据包.md in $example"
  test -f "$example/04_问题定义.md" || fail "missing 04_问题定义.md in $example"
  test -f "$example/05_方案与范围.md" || fail "missing 05_方案与范围.md in $example"
  test -f "$example/06_原型输出/原型说明.md" || fail "missing 原型说明.md in $example"
  test -f "$example/06_原型输出/原型/index.html" || fail "missing prototype index.html in $example"
  test -f "$example/07_PRD.md" || fail "missing 07_PRD.md in $example"
  test -f "$example/08_评审与验收.md" || fail "missing 08_评审与验收.md in $example"
  test -f "$example/09_复盘.md" || fail "missing 09_复盘.md in $example"
done

python3 - <<'PY'
from html.parser import HTMLParser
from pathlib import Path

class Parser(HTMLParser):
    def __init__(self):
        super().__init__()
        self.refs = []

    def handle_starttag(self, tag, attrs):
        attrs = dict(attrs)
        for key in ("href", "src"):
            value = attrs.get(key)
            if value and not value.startswith(("#", "http://", "https://", "mailto:")):
                self.refs.append(value)

broken = []
for html in Path("examples").rglob("*.html"):
    parser = Parser()
    parser.feed(html.read_text(encoding="utf-8"))
    for ref in parser.refs:
        target = (html.parent / ref).resolve()
        if not target.exists():
            broken.append(f"{html}: {ref}")

if broken:
    raise SystemExit("Broken local HTML refs:\n" + "\n".join(broken))
PY

echo "PASS: public release readiness checks passed"
