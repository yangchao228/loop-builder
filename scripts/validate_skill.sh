#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

check_file() {
  local path="$1"
  if [[ ! -f "$path" ]]; then
    echo "missing file: $path" >&2
    exit 1
  fi
}

check_dir() {
  local path="$1"
  if [[ ! -d "$path" ]]; then
    echo "missing directory: $path" >&2
    exit 1
  fi
}

check_skill_frontmatter() {
  local path="$1"
  if ! grep -q '^name:' "$path"; then
    echo "missing name frontmatter: $path" >&2
    exit 1
  fi
  if ! grep -q '^description:' "$path"; then
    echo "missing description frontmatter: $path" >&2
    exit 1
  fi
}

check_file "SKILL.md"
check_file "skill.json"
check_file "quick-start.md"
check_dir "references"
check_dir "templates"
check_dir "examples"
check_dir "validation"

check_file "skills/ui-visual-match-replicator/SKILL.md"
check_file "skills/ui-visual-match-replicator/skill.json"
check_file "skills/ui-visual-match-replicator/references/visual-match-loop.md"
check_file "skills/ui-visual-match-replicator/agents/openai.yaml"

check_file "README.md"
check_file "README.zh-CN.md"
check_file "case-studies/ui-visual-match-replicator.md"
check_file "case-studies/ui-visual-match-replicator.zh-CN.md"
check_file "CONTRIBUTING.md"
check_file "CONTRIBUTING.zh-CN.md"
check_file "DISCLAIMER.md"
check_file "DISCLAIMER.zh-CN.md"
check_file "LICENSE"

check_skill_frontmatter "SKILL.md"
check_skill_frontmatter "skills/ui-visual-match-replicator/SKILL.md"

python3 -m json.tool "skill.json" >/dev/null
python3 -m json.tool "skills/ui-visual-match-replicator/skill.json" >/dev/null

python3 - <<'PY'
import json
from pathlib import Path

root = json.loads(Path("skill.json").read_text())
case = json.loads(Path("skills/ui-visual-match-replicator/skill.json").read_text())

assert root["source_dir"] == ".", "root skill.json source_dir must be ."
assert root["entry"] == "SKILL.md", "root skill.json entry must be SKILL.md"
assert case["source_dir"] == "skills/ui-visual-match-replicator", "case skill source_dir mismatch"
assert case["entry"] == "SKILL.md", "case skill entry must be SKILL.md"
PY

echo "validation ok"
