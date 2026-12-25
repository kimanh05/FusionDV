#!/usr/bin/env bash
cd ~/fusiondv-r7-wip
export PYTHONDONTWRITEBYTECODE=1 OMP_NUM_THREADS=1
rm -rf r7/audit
time python3 -B r7/tools/audit_run.py --out $PWD/r7/audit --jobs 12
