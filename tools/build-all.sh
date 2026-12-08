#!/bin/sh
# Build the hand-written library (Basic, Index, Constitution), then
# kernel-check every generated shard. A shard passes when
# `lake env lean <shard>` exits 0: every `by decide` theorem in it
# has been checked by the Lean kernel.
# Usage: sh tools/build-all.sh [jobs]   (default 1, sequential;
# the verification run recorded in results/build-log.txt used 2)
set -e
cd "$(dirname "$0")/.."
JOBS="${1:-1}"
lake build CaLaw
if [ "$JOBS" -gt 1 ]; then
  ls Gen/*.lean | xargs -P "$JOBS" -I{} sh -c 'lake env lean "{}" && echo "PASS {}" || echo "FAIL {}"'
else
  for f in Gen/*.lean; do
    lake env lean "$f" && echo "PASS $f" || echo "FAIL $f"
  done
fi
echo "BUILD-ALL DONE"
