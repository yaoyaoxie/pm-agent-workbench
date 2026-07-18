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
test -f docs/QUICK_DEMO.md || fail "docs/QUICK_DEMO.md is missing"
test -f docs/BEFORE_AFTER.md || fail "docs/BEFORE_AFTER.md is missing"
test -f examples/SCENARIO_CATALOG.md || fail "examples/SCENARIO_CATALOG.md is missing"
test -f scripts/create-workspace.sh || fail "scripts/create-workspace.sh is missing"

if find . -name '.DS_Store' -print -quit | grep -q .; then
  fail ".DS_Store exists"
fi

if command -v rg >/dev/null 2>&1; then
  private_matches="$(rg --hidden --no-ignore -n --glob '!.git/**' --glob '!scripts/check-public-ready.sh' '/Users/xieyaoyao|/var/folders|\.codex|\.agents|产品技能包|xy-产品系列|backend-admin-prototype|product-design-pipeline|story-new|story-prd|ui-web' . || true)"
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

for skill_example in \
  skills/pm-workbench-requirement-intake/examples/minimal-example.md \
  skills/pm-workbench-requirement-clarification/examples/minimal-example.md \
  skills/pm-workbench-problem-definition/examples/minimal-example.md \
  skills/pm-workbench-prototype-output/examples/minimal-example.md \
  skills/pm-workbench-prd-writing/examples/minimal-example.md \
  skills/pm-workbench-acceptance-criteria/examples/minimal-example.md \
  skills/pm-workbench-retrospective/examples/minimal-example.md; do
  test -f "$skill_example" || fail "missing core skill example: $skill_example"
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

command -v python3 >/dev/null 2>&1 || fail "python3 is required for prototype smoke checks"
python3 scripts/prototype-smoke-test.py

echo "PASS: public release readiness checks passed"
