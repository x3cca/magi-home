#!/bin/bash
# run something politely: one job, memory capped, low priority
export JAVA_TOOL_OPTIONS="-Xmx400m" OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1
exec systemd-run --user --scope -q -p MemoryMax=${CAP:-700M} -p MemorySwapMax=100M nice -n 15 ionice -c3 "$@"
