#!/usr/bin/env bash
# Run an lkjweb source example against its exact pinned lkjscript checkout.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
BIN="${LKJSCRIPT_BIN:-$ROOT/deps/lkjscript/target/debug/lkjscript}"
EXAMPLE="${1:-$ROOT/src/examples/hello/main.lkjscript}"
LKJSCRIPT_ROOT="$ROOT/deps/lkjscript" "$BIN" run --engine vm "$EXAMPLE"
