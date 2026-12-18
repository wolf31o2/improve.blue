#!/usr/bin/env bash
# Times scalar rounds woven into the Keccak tick body at several rates, in TSC ticks.
set -euo pipefail
mkdir -p out
gcc -O2 -o out/rl bench/probe/rl.c bench/probe/rl.s
{
  grep -m1 'model name' /proc/cpuinfo
  taskset -c 1 out/rl
} | tee out/probe.txt
