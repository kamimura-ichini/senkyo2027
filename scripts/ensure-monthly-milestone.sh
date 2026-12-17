#!/usr/bin/env bash
# 月次マイルストーン（YYYYMM-ichini）が無ければ GitHub 上に作成し、タイトルを stdout に出す。
set -euo pipefail

REPO="${GH_REPO:-}"
if [[ -z "$REPO" ]]; then
  REPO="$(gh repo view --json nameWithOwner -q .nameWithOwner)"
fi

SUFFIX="${MILESTONE_SUFFIX:-ichini}"
MILESTONE="$(TZ=Asia/Tokyo date +%Y%m)-${SUFFIX}"
OWNER="${REPO%%/*}"
NAME="${REPO##*/}"

NUMBER="$(gh api "repos/${OWNER}/${NAME}/milestones?state=all&per_page=100" --paginate \
  --jq ".[] | select(.title==\"${MILESTONE}\") | .number" | head -1)"

if [[ -z "$NUMBER" ]]; then
  gh api "repos/${OWNER}/${NAME}/milestones" -X POST \
    -f title="$MILESTONE" \
    -f state=open \
    -f description="月次マイルストーン（自動作成・JSTの年月）"
  echo "Created milestone: ${MILESTONE}" >&2
else
  STATE="$(gh api "repos/${OWNER}/${NAME}/milestones/${NUMBER}" --jq .state)"
  if [[ "$STATE" == "closed" ]]; then
    gh api "repos/${OWNER}/${NAME}/milestones/${NUMBER}" -X PATCH -f state=open >&2
    echo "Reopened milestone: ${MILESTONE}" >&2
  fi
fi

echo "$MILESTONE"