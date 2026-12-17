#!/usr/bin/env bash
# 月次マイルストーンを ensure してから gh pr create する。
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

TITLE="${1:-}"
BODY_FILE="${2:-}"

if [[ -z "$TITLE" ]]; then
  echo "Usage: $0 \"PR title\" [body-file.md]" >&2
  exit 1
fi

if [[ -z "${BODY_FILE}" ]]; then
  if [[ -f .github/pull_request_template.md ]]; then
    BODY_FILE="$(mktemp)"
    cp .github/pull_request_template.md "$BODY_FILE"
    echo "(Edit body in PR on GitHub if this is only the template stub.)" >> "$BODY_FILE"
  else
    echo "Body file required when .github/pull_request_template.md is missing." >&2
    exit 1
  fi
fi

MILESTONE="$("${ROOT}/scripts/ensure-monthly-milestone.sh")"
echo "Milestone: ${MILESTONE}" >&2

gh pr create \
  --title "$TITLE" \
  --body-file "$BODY_FILE" \
  --milestone "$MILESTONE"