#!/usr/bin/env bash
# Cross-platform smoke test for ZipMyMess.

set -e
script_path="$(cd "$(dirname "$0")/.." && pwd)/zipmymess"
test_root=$(mktemp -d)

cleanup() { rm -rf "$test_root"; }
trap cleanup EXIT INT TERM

project="$test_root/project"
mkdir -p "$project/R" "$project/scripts" "$project/styles"
mkdir -p "$project/node_modules/pkg" "$project/.git" "$project/build"

printf 'print("hello")\n' > "$project/R/analysis.R"
printf 'print("hello")\n' > "$project/scripts/task.py"
printf 'print("hello")\n' > "$project/scripts/filter.lua"
printf 'body {}\n' > "$project/styles/site.css"
printf 'SECRET=do-not-package\n' > "$project/.env"
printf 'ignored\n' > "$project/node_modules/pkg/index.js"
printf 'ignored\n' > "$project/build/generated.js"
printf 'data\n' > "$project/data.csv"

(
  cd "$project"
  bash "$script_path"
)

archive="$project/zipmymess.zip"
[ -f "$archive" ] || { echo "FAIL: archive was not created" >&2; exit 1; }

if command -v python3 >/dev/null 2>&1; then
  python_cmd="python3"
elif command -v python >/dev/null 2>&1; then
  python_cmd="python"
else
  echo "FAIL: Python is required by the test harness" >&2
  exit 1
fi

"$python_cmd" - "$archive" <<'PY'
import sys, zipfile
archive = sys.argv[1]
with zipfile.ZipFile(archive) as zf:
    names = set(zf.namelist())

required = {
    "zipmymess/ZIPMYMESS_FILE_MAP.txt",
    "zipmymess/ZIPMYMESS_README.txt",
    "zipmymess/R/analysis.R",
    "zipmymess/scripts/task.py",
    "zipmymess/scripts/filter.lua",
    "zipmymess/styles/site.css",
}
forbidden = {
    "zipmymess/.env",
    "zipmymess/node_modules/pkg/index.js",
    "zipmymess/build/generated.js",
    "zipmymess/data.csv",
}
missing = sorted(required - names)
unexpected = sorted(forbidden & names)
if missing:
    raise SystemExit(f"FAIL: missing expected files: {missing}")
if unexpected:
    raise SystemExit(f"FAIL: included excluded files: {unexpected}")
print("PASS: archive contents are correct")
PY

echo "PASS: ZipMyMess test suite completed"
