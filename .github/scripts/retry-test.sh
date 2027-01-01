#!/usr/bin/env bash
# Focused tests for retry.sh. Run: .github/scripts/retry-test.sh
set -eu

retry="$(dirname "$0")/retry.sh"
dir="$(mktemp -d)"
trap 'rm -rf "$dir"' EXIT
export RETRY_DELAY=0

flaky="$dir/flaky.sh"
cat > "$flaky" <<'SCRIPT'
#!/usr/bin/env bash
count=$(cat "$COUNTER" 2>/dev/null || echo 0)
echo $((count + 1)) > "$COUNTER"
[ "$((count + 1))" -ge "$SUCCEED_ON" ]
SCRIPT
chmod +x "$flaky"

COUNTER="$dir/c1" SUCCEED_ON=3 "$retry" "$flaky" 2>/dev/null
[ "$(cat "$dir/c1")" = 3 ] || { echo "FAIL: expected success on third attempt"; exit 1; }

set +e
COUNTER="$dir/c2" SUCCEED_ON=99 RETRY_ATTEMPTS=4 "$retry" "$flaky" 2>/dev/null
status=$?
set -e
[ "$status" -ne 0 ] || { echo "FAIL: expected failure after exhausting attempts"; exit 1; }
[ "$(cat "$dir/c2")" = 4 ] || { echo "FAIL: expected exactly 4 attempts"; exit 1; }

echo "retry.sh tests passed"
