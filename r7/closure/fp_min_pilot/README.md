# Conditional FP minimum probe — pending approval

Four PMP targets blocked by frozen pmp_cov.sv:195–217: selected_fault iff fc!=NONE, acc/page/pmp/map combinations depend on tb_fault_setup_mask with no producer (TL-HOOKS). No stimulus-only route without sampler/TB modification; no PMP backend capability added.

Fallback target: cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_W_D_x_min_in_range. d_ext_cov.sv:140–150 requires nonzero/nonNaN source, NV=0 and result signextended INT_MIN. Use FP64 -2147483648.25 with RTZ, expected INT_MIN and NX=1. Existing cva6_fp_ref independent reference confirms this. KI-FCVT-NV exact INT_MIN avoided at stimulus level; DUT may still reject/range-check the nonintegral source, so this is a bounded hypothesis test, not proven DUT reachability. No waiver for NV or mismatch.

Reuse DirectedFP assembler/linker/reference and common pinned replay. M-mode, F/D config enabled via mstatus FS, only standard mtvec/mstatus/fcsr/fflags CSRs. Unexpected trap routes fail, result and flags selfchecks branch fail; tohost1/3. RAM-only program/data, no peripheral. Target registry stale hashes checked; known-issue hold retained with explicit conditional probe annotation, never changed to EXECUTABLE. No Agent integration.

Proposed command (workspace root), not executed:
```
timeout --signal=TERM --kill-after=5s 100s python3 r7/closure/fp_min_pilot/pilot.py --live --out r7/closure/fp_min_pilot/live01
```
One testcase, DUT+Spike sequential, zero model calls. Compile15s, replay30s each,200000cycles,2GiB address-space per process, RAMavailable>=2.5GB/swapfree>=1GB preflight, exclusive pilot lock. Confirm no other heavy job before run (lock is pilot-local). New output required. Evidence includes assembly/ELF, pins/commands, oracle/classes, native IDs/deltas/unions, selfcheck tohost, elapsed/maxRSS. All raw IDs diagnostic; run-gate observed separate; plan-admitted remains empty until sampling review. Exit2 intentionally while admission pending, even if target_checks_pass=true. No checkpoint update.

Only new directory created; rollback by archiving/removing this new directory. Existing CSR runner retained untouched. Offline4 tests pass; registry3 tests pass. No compile, DUT, Spike or formal execution. A live miss/NV/mismatch means stop this probe and triage, not retry indefinitely. Next closure expansion depends on actual trace, not theoretical FP result.
