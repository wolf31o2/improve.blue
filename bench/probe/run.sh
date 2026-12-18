#!/usr/bin/env bash
# Times experimental kernels against the record's on this runner, in TSC ticks.
set -euo pipefail
cb work mldsa44-verify --from record --force >/dev/null
S=work/mldsa44-verify/src
cp bench/probe/*.S "$S/x86_64/"
I="-I$S -I$S/x86_64 -I$S/mldsa_native -Ichallenges/mldsa44-verify/baseline/include"
mkdir -p out
# shellcheck disable=SC2086
gcc -O2 -mavx2 -mbmi -mbmi2 -madx -mpopcnt $I -o out/tw2 bench/probe/tw2.c $S/x86_64/*.S $S/pqverify.c
{
  grep -m1 'model name' /proc/cpuinfo
  taskset -c 1 out/tw2
} | tee out/probe.txt
