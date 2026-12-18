#!/usr/bin/env bash
# Times the full verify of each tree under bench/probe/trees, in TSC ticks.
set -euo pipefail
S=work/mldsa44-verify/src
I="-I$S -I$S/x86_64 -I$S/mldsa_native -Ichallenges/mldsa44-verify/baseline/include"
mkdir -p out
trees=$(ls bench/probe/trees)
for v in $trees; do
  cb work mldsa44-verify --from record --force >/dev/null
  cp -r "bench/probe/trees/$v/." "$S/"
  rm -f "$S/.keep"
  # shellcheck disable=SC2086
  gcc -O2 -mavx2 -mbmi -mbmi2 -madx -mpopcnt $I -o "out/t8-$v" bench/probe/t8.c $S/x86_64/*.S $S/pqverify.c
done
{
  grep -m1 'model name' /proc/cpuinfo
  for rep in 1 2 3 4 5; do
    for v in $trees; do
      echo "$v $(taskset -c 1 "out/t8-$v")"
    done
  done
} | tee out/probe.txt
