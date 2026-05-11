#!/usr/bin/env bash
# Blocks any Bash command that writes to Close CRM or fires Meta CAPI events.
# Reads (GET requests) are allowed — both accounts can be inspected freely.
#
# To override for a single command (only after the user has explicitly approved
# AND given a second confirmation), prefix the command with:
#   ALLOW_ACCOUNT_WRITES=1 <your command>

set -euo pipefail

# Read the entire stdin into a variable
INPUT=$(cat)

# Use python to parse JSON (jq isn't reliably installed)
PYBIN=$(command -v py 2>/dev/null || command -v python3 2>/dev/null || command -v python 2>/dev/null || true)
if [ -z "$PYBIN" ]; then exit 0; fi  # if no python, can't inspect; let it through

# Extract tool_name and command
PARSE=$(echo "$INPUT" | "$PYBIN" -c '
import sys, json
try:
    d = json.loads(sys.stdin.read())
    tool = d.get("tool_name", "")
    cmd = (d.get("tool_input") or {}).get("command", "") or ""
    print(f"TOOL={tool}")
    print(f"CMD<<__END__")
    print(cmd)
    print("__END__")
except Exception:
    print("TOOL=")
    print("CMD<<__END__")
    print("__END__")
')

TOOL=$(echo "$PARSE" | grep -E "^TOOL=" | head -1 | sed 's/^TOOL=//')
CMD=$(echo "$PARSE" | sed -n '/^CMD<<__END__$/,/^__END__$/p' | sed '1d;$d')

[ "$TOOL" = "Bash" ] || exit 0
[ -n "$CMD" ] || exit 0

# Manual override (must be set explicitly by including the prefix in the command)
if echo "$CMD" | grep -qE "ALLOW_ACCOUNT_WRITES=1[[:space:]]"; then
  exit 0
fi

# Detect write verbs in curl/HTTP commands
HAS_WRITE_VERB=0
if echo "$CMD" | grep -qE -- "(-X[[:space:]]*(POST|PUT|PATCH|DELETE)|--data[[:alnum:]_-]*[[:space:]]|[[:space:]]-d[[:space:]]|[[:space:]]-d\"|[[:space:]]-d')"; then
  HAS_WRITE_VERB=1
fi

# Detect target accounts
HAS_CLOSE=0
if echo "$CMD" | grep -q "api\.close\.com"; then HAS_CLOSE=1; fi

HAS_META_EVENTS=0
if echo "$CMD" | grep -qE "graph\.facebook\.com/[^[:space:]'\"]*/events"; then HAS_META_EVENTS=1; fi

HAS_META_GRAPH=0
if echo "$CMD" | grep -q "graph\.facebook\.com"; then HAS_META_GRAPH=1; fi

# Block rules
if [ "$HAS_CLOSE" = "1" ] && [ "$HAS_WRITE_VERB" = "1" ]; then
  cat >&2 <<'EOF'
BLOCKED — write to Close CRM detected (api.close.com with write verb).

Per user rule: ALL writes to Close require:
  1. Explicit per-action instruction from the user
  2. A second confirmation prompt ("are you sure?") before executing
  3. The command prefixed with: ALLOW_ACCOUNT_WRITES=1

If you (Claude) think the user has approved: stop and ASK AGAIN before
adding the override. Do not bypass without explicit, confirmed go-ahead.
EOF
  exit 2
fi

if [ "$HAS_META_EVENTS" = "1" ]; then
  cat >&2 <<'EOF'
BLOCKED — Meta CAPI event firing detected (graph.facebook.com/.../events).

Per user rule: NO Meta events may be fired without:
  1. Explicit per-action instruction from the user
  2. A second confirmation prompt ("are you sure?")
  3. The command prefixed with: ALLOW_ACCOUNT_WRITES=1

This applies even to test events, fake-data events, or "just verifying auth".
EOF
  exit 2
fi

if [ "$HAS_META_GRAPH" = "1" ] && [ "$HAS_WRITE_VERB" = "1" ]; then
  cat >&2 <<'EOF'
BLOCKED — Meta Graph API write detected (non-GET to graph.facebook.com).

All Meta writes require explicit instruction + double-confirmation +
ALLOW_ACCOUNT_WRITES=1 prefix. Reads (GET) are allowed without this.
EOF
  exit 2
fi

exit 0
