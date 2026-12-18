#!/usr/bin/env bash
# Scores each overlay in bench/variants/ against the record on this runner.
# An overlay holds files copied over the record's editable tree; an empty
# one is an A/A control.
set -euo pipefail
. scripts/ci/lib.sh
runner_hygiene
model=$(grep -m1 'model name' /proc/cpuinfo | cut -d: -f2 | sed 's/^ *//')
mkdir -p out
variants=$(ls bench/variants 2>/dev/null | shuf || true)
[ -n "$variants" ] || exit 0
for v in $variants; do
  cb work mldsa44-verify --from record --force >/dev/null
  cp -r "bench/variants/$v/." work/mldsa44-verify/src/
  rm -f work/mldsa44-verify/src/.keep
  cb score mldsa44-verify --against-record --sandbox --out "out/$v.json" || true
  jq -c --arg v "$v" --arg m "$model" --arg s "$SHARD" \
    '{shard:$s, cpu:$m, variant:$v, status, value, ratio:.paired.ratio}' "out/$v.json" | tee -a out/summary.jsonl
done
