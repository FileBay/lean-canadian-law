#!/bin/sh
# Parallel variant of build-all.sh, used for the verification run
# recorded in results/build-log.txt. Same check per shard
# (`lake env lean <shard>`), two shards at a time to bound memory.
# build-all.sh remains the canonical sequential version.
set -e
cd "$(dirname "$0")/.."
lake build CaLaw
ls Gen/*.lean | xargs -P 2 -I{} sh -c 'echo "== checking {}"; lake env lean "{}" && echo "PASS {}" || echo "FAIL {}"'
echo "PARALLEL BUILD DONE"
