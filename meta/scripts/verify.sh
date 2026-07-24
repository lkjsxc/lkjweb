#!/usr/bin/env bash
# Verify the pinned runtime, source limits, and one real buffered HTTP exchange.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
cd "$ROOT"
test -f deps/lkjscript/Cargo.toml
test -L src/std
test "$(readlink src/std)" = "../deps/lkjscript/src/std"
find README.md AGENTS.md docs src meta -type f \( -name '*.md' -o -name '*.lkjscript' \) \
  -print0 | xargs -0 wc -l | awk '$2 != "total" && $1 > 200 { exit 1 }'
git diff --check
meta/scripts/run-example.sh > /tmp/lkjweb-verify.out 2> /tmp/lkjweb-verify.err &
pid=$!
cleanup() {
  kill "$pid" 2>/dev/null || true
}
trap cleanup EXIT
for _ in $(seq 1 30); do
  if body="$(curl -fsS --max-time 1 http://127.0.0.1:18080/ 2>/dev/null)"; then
    test "$body" = "lkjweb"
    wait "$pid"
    trap - EXIT
    printf 'lkjweb verify ok\n'
    exit 0
  fi
  kill -0 "$pid" 2>/dev/null || wait "$pid"
  sleep 0.1
done
wait "$pid"
