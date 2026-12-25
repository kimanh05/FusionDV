# CSR pilot after scope review

Executable allowlist: mtvec0x305 only for M-mode trap-to-fail setup; mscratch0x340 storage self-check. This is deliberately a small tested subset, not the complete CVA6 CSR inventory. All custom CSRs including0x7C3/0x7C4 rejected. Historical prepared/ and live01/ are immutable records of the previous custom test, not current executable targets.

No live run currently recommended for closure: mscratch is a control test, with no promised new coverage. Sidecar cannot yet prove per-target sampling admission and always withholds admission; execution exits2 even if architectural checks pass. No boolean waiver. Compile/runtime errors also produce nonzero. Scope conflicts need an explicit decision before adding custom CSR contracts.

Backups: r7/review/csr_pilot_fix_20261111/backup/. Restore pilot.py, test_pilot.py and README.md from there to roll back source only. Never restore over historical result directories.

Optional control-test command for a separately approved diagnostic run (not closure):
```
timeout --signal=TERM --kill-after=5s 100s python3 r7/closure/csr_pilot/pilot.py --live --out r7/closure/csr_pilot/mscratch_control01
```
One testcase, sequential DUT/Spike, zero Agent calls. Compile15s, replay30s each, max200000cycles,2GiB address-space per process. Runtime preflight requires2.5GB available RAM and1GB free swap; ensure no other heavy job. Expected exit2 while admission remains unresolved; inspect summary, never label exit2 PASS.
