#!/bin/sh
# Build the hand-written library (Basic, Index, Constitution), then
# kernel-check every generated shard, one file at a time so memory
# stays bounded. A shard passes when `lake env lean` exits 0:
# every `by decide` theorem in it has been checked by the Lean kernel.
set -e
cd "$(dirname "$0")/.."
lake build CaLaw
count=0
for f in Gen/*.lean; do
  echo "== checking $f"
  lake env lean "$f"
  count=$((count + 1))
done
echo "ALL $count SHARDS CHECKED"
