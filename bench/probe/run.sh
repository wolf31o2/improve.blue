#!/usr/bin/env bash
# Times experimental kernels on this runner, in TSC ticks.
set -euo pipefail
mkdir -p out
gcc -O2 -o out/rk bench/probe/rk.c bench/probe/rk.s
{
  grep -m1 'model name' /proc/cpuinfo
  taskset -c 1 out/rk
} | tee out/probe.txt
