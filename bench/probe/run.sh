#!/usr/bin/env bash
# Times the record's verify and its pq_run segments on this runner, in TSC ticks.
set -euo pipefail
cb work mldsa44-verify --from record --force >/dev/null
S=work/mldsa44-verify/src
I="-I$S -I$S/x86_64 -I$S/mldsa_native -Ichallenges/mldsa44-verify/baseline/include"
mkdir -p out
for t in t7 tr; do
  # shellcheck disable=SC2086
  gcc -O2 -mavx2 -mbmi -mbmi2 -madx -mpopcnt $I -o "out/$t" "bench/probe/$t.c" $S/x86_64/*.S $S/pqverify.c
done
gcc -O2 -o out/mb bench/probe/mb.c bench/probe/mb.S
{
  grep -m1 'model name' /proc/cpuinfo
  for i in 1 2 3; do taskset -c 1 out/t7; done
  taskset -c 1 out/tr
  taskset -c 1 out/mb
} | tee out/probe.txt
