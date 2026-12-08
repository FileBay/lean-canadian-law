#!/bin/sh
# Recovery run after the first parallel build died mid-shard-27 and
# two heavy shards (en-acts-17, en-acts-18) failed under parallelism.
# 1. Re-check the two failed shards sequentially.
# 2. Check every shard with no PASS in results/build-log.txt, two at
#    a time. Output goes to results/build-log-2.txt.
cd "$(dirname "$0")/.."
export PATH="$HOME/.elan/bin:$PATH"
for f in Gen/en-acts-17.lean Gen/en-acts-18.lean; do
  echo "== sequential recheck $f"
  lake env lean "$f" && echo "PASS $f" || echo "FAIL $f"
done
grep '^PASS ' results/build-log.txt | sed 's/^PASS //' | sort > /tmp/passed.txt
ls Gen/*.lean | sort > /tmp/allshards.txt
comm -13 /tmp/passed.txt /tmp/allshards.txt | grep -v -E 'en-acts-1[78]\.lean' > /tmp/remaining.txt
echo "remaining shards: $(wc -l < /tmp/remaining.txt)"
cat /tmp/remaining.txt | xargs -P 2 -I{} sh -c 'echo "== checking {}"; lake env lean "{}" && echo "PASS {}" || echo "FAIL {}"'
echo "RECOVERY BUILD DONE"
