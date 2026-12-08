#!/bin/sh
# Check the next N unchecked shards, sequentially, appending PASS or
# FAIL lines to results/build-log.txt. Used because very long build
# sessions get killed in this environment; small batches resume from
# the log. Usage: sh tools/build-batch.sh [N]   (default 12)
cd "$(dirname "$0")/.."
export PATH="$HOME/.elan/bin:$PATH"
N="${1:-12}"
grep '^PASS ' results/build-log.txt | sed 's/^PASS //' | sort > /tmp/passed.txt
ls Gen/*.lean | sort > /tmp/allshards.txt
comm -13 /tmp/passed.txt /tmp/allshards.txt | head -n "$N" > /tmp/batch.txt
echo "batch: $(wc -l < /tmp/batch.txt) shards"
while IFS= read -r f; do
  lake env lean "$f" && echo "PASS $f" >> results/build-log.txt || echo "FAIL $f" >> results/build-log.txt
  echo "done $f"
done < /tmp/batch.txt
echo "BATCH DONE"
grep -c '^PASS' results/build-log.txt
