#!/usr/bin/env bash
# Times transform-like vector ops injected into the Keccak tick body, in TSC ticks.
set -euo pipefail
mkdir -p out
gcc -O2 -o out/inj bench/probe/inj.c bench/probe/inj.s
{
  grep -m1 'model name' /proc/cpuinfo
  taskset -c 1 out/inj
} | tee out/probe.txt
