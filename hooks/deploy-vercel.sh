#!/usr/bin/env bash
# deploy-vercel.sh — Deploy a folder to Vercel via REST API using VERCEL_TOKEN from .env
# Usage: ./hooks/deploy-vercel.sh <project-name> <folder-path>
# Echoes the production URL on success.
set -euo pipefail

PROJECT_NAME="${1:?project name required}"
FOLDER="${2:?folder path required}"

# Load token
if [ -f .env ]; then
  # shellcheck disable=SC1091
  set -a; source .env; set +a
fi
: "${VERCEL_TOKEN:?VERCEL_TOKEN missing from .env}"

API="https://api.vercel.com"
AUTH=(-H "Authorization: Bearer ${VERCEL_TOKEN}")

# Collect files (skip internal .md that shouldn't be served)
mapfile -t FILES < <(cd "$FOLDER" && find . -type f \
  ! -name "TAGGED-URLS.md" ! -name "outreach-message.md" \
  | sed 's|^\./||')

# Upload each file, collect {file, sha, size}
FILES_JSON="["
first=1
for rel in "${FILES[@]}"; do
  abs="$FOLDER/$rel"
  sha=$(sha1sum "$abs" | awk '{print $1}')
  size=$(wc -c < "$abs" | tr -d ' ')
  curl -sS -X POST "$API/v2/files" "${AUTH[@]}" \
    -H "x-vercel-digest: $sha" \
    -H "Content-Type: application/octet-stream" \
    --data-binary "@$abs" >/dev/null
  [ $first -eq 0 ] && FILES_JSON+=","
  FILES_JSON+=$(printf '{"file":"%s","sha":"%s","size":%s}' "$rel" "$sha" "$size")
  first=0
done
FILES_JSON+="]"

# Create deployment
PAYLOAD=$(cat <<EOF
{
  "name": "$PROJECT_NAME",
  "files": $FILES_JSON,
  "target": "production",
  "projectSettings": { "framework": null }
}
EOF
)

RESP=$(curl -sS -X POST "$API/v13/deployments" "${AUTH[@]}" \
  -H "Content-Type: application/json" \
  --data "$PAYLOAD")

URL=$(echo "$RESP" | grep -o '"url":"[^"]*"' | head -1 | sed 's/"url":"//;s/"$//')
if [ -z "$URL" ]; then
  echo "DEPLOY FAILED:" >&2
  echo "$RESP" >&2
  exit 1
fi

# Disable Vercel SSO so the package is publicly accessible
curl -sS -X PATCH "$API/v9/projects/$PROJECT_NAME" "${AUTH[@]}" \
  -H "Content-Type: application/json" \
  -d '{"ssoProtection":null}' >/dev/null

# Resolve the stable production alias (auto-updates on every redeploy).
# The deployment response URL is the per-deployment hash URL (frozen to one build).
# The project domains list contains the stable alias (<project>.vercel.app, possibly truncated).
DOMAINS_RESP=$(curl -sS "$API/v9/projects/$PROJECT_NAME/domains" "${AUTH[@]}")
STABLE=$(echo "$DOMAINS_RESP" \
  | grep -o '"name":"[^"]*\.vercel\.app"' \
  | sed 's/"name":"//;s/"$//' \
  | grep -v '^vercel\.app$' \
  | head -1)

if [ -n "$STABLE" ]; then
  echo "https://$STABLE"
else
  # Fallback to hash URL if domain lookup fails for any reason
  echo "https://$URL"
fi
