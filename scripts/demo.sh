#!/usr/bin/env bash
# scripts/demo.sh - replayable Loom compiler demo.
#
# Designed for asciinema. The recording covers the canonical first-run flow:
#   template list -> init -> validate -> graph -> build
#
# Safety:
# - Everything happens inside a temp dir created by `mktemp -d`.
# - The temp dir is removed on EXIT.
#
# Recording it:
#   asciinema rec --overwrite -c "bash scripts/demo.sh" assets/demo.cast
#   make demo-gif    # converts to assets/demo.gif via `agg`

set -euo pipefail

PAUSE="${PAUSE:-0.4}"

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DEMO_TMP="$(mktemp -d -t loom-demo-XXXXXX)"

cleanup() {
  rm -rf "$DEMO_TMP"
}
trap cleanup EXIT INT TERM

if [ -n "${LOOM_BIN:-}" ]; then
  read -r -a LOOM_CMD <<<"$LOOM_BIN"
elif [ -x "$ROOT_DIR/target/debug/loom" ]; then
  LOOM_CMD=("$ROOT_DIR/target/debug/loom")
else
  command -v cargo >/dev/null 2>&1 || {
    echo "demo: requires cargo on PATH or LOOM_BIN set to a loom binary." >&2
    exit 1
  }
  LOOM_CMD=(cargo run -q --manifest-path "$ROOT_DIR/Cargo.toml" -p loom-cli --)
fi

say() {
  printf '\n$ %s\n' "$*"
  sleep "$PAUSE"
}

run_loom() {
  "${LOOM_CMD[@]}" "$@"
}

cd "$DEMO_TMP"

say "loom template list"
run_loom template list
sleep "$PAUSE"

say "loom init knots_sdlc"
run_loom init knots_sdlc
sleep "$PAUSE"

say "cd knots_sdlc"
cd knots_sdlc
sleep "$PAUSE"

say "loom validate"
run_loom validate
sleep "$PAUSE"

say "loom graph --profile semiauto --format ascii"
run_loom graph --profile semiauto --format ascii
sleep "$PAUSE"

say "loom build --lang rust | sed -n '1,44p'"
run_loom build --lang rust | sed -n '1,44p'
sleep "$PAUSE"

say "loom build --emit knots-bundle | sed -n '1,36p'"
run_loom build --emit knots-bundle | sed -n '1,36p'
sleep "$PAUSE"

printf '\n# done - temp workflow at %s removed on exit.\n' "$DEMO_TMP"
