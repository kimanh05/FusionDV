# FP min live01 debug

Trace proves failure cause, not just tohost: PC0x80000030 builds x17=0xc1e0000000080000; PC0x80000034 encoding0xf20887d3 copies it to f15. PC0x80000038 encoding0xc2079553 decodes opcode0x53/funct7=0x61/rs2=0/rm=1/rs1=15/rd=10 => FCVT.W.D a0,fa5,RTZ. RVFI writes a0=0xffffffff80000000. PC0x8000003c CSRRS fflags writes x28=0x10. Result BNE0x80000044 falls through; flags BNE0x8000004c jumps0x80000058, stores raw tohost3. No unexpected trap is needed to explain this execution. Three traces agree; dut.log exit_o3,402cycles. summary DUT_NOT_COMPLETED; no Spike invocation because common replay stops after DUT failure.

Exact FP64 bit pattern decodes -2147483648.25. RTZ rounds to -2147483648, representable W, RV64 signextends. Expected NV=0,NX=1 (0x01), unchanged. ISA states rounded result representability determines invalid, inexact when rounded result differs and invalid not set: https://github.com/riscv/riscv-isa-manual/blob/main/src/unpriv/f-st-ext.adoc and d-st-ext.adoc. Existing independent ref agrees. DUT actual NV=1,NX=0. This is a concrete flags deviation consistent with KI-FCVT-NV, extended to nonintegral source; not a separately confirmed root bug. Exact RTL path/waveform not established here.

Frozen d_ext_cov.sv:140–150 checks nonNaN/nonzero source then ff[4]; if NV returns only out-of-range mask. Otherwise min bit uses post-conversion result==signextended INT_MIN. No input-before-rounding min threshold. Current input correctly aims at min assuming ISA flags, but actual NV prevents min HIT. Sidecar raw=[] because common replay returns empty counts on DUT fail, not proof native sampler saw no events. No credits or checkpoint edits.

Changes: pilot.py generates three distinct fail branches and signature actual_result/actual_fflags/mcause/mepc/mtval/branch code. Codes0 checks pass,1 result mismatch,2 flags mismatch,3 unexpected trap. Signature stores appear in archived commit/RVFI. Trap CSRs outside trap path are historical state, not automatically a new exception. diagnostics.json archives hashed trace records and labels DUT_FAIL independently of process exit. Admission remains unchanged, exit2 pending; no weakening expected value or gate.

Backup: r7/closure/fp_min_pilot/backup_before_diagnostic/{pilot.py,test_pilot.py}. Rollback source only; live01 immutable.7 offline unit/negative/trace regression tests PASS, diagnostic_tests.log. No compile/replay/model run.

Optional diagnostic retry after approval:
```
timeout --signal=TERM --kill-after=5s 100s python3 r7/closure/fp_min_pilot/pilot.py --live --out r7/closure/fp_min_pilot/live02_diag
```
One case, zero Agent, sequential pinned DUT/Spike (Spike skipped if DUT fails),2GiB address-space/process, RAMavailable2.5GB/swapfree1GB, compile15s/replay30s each/200000cycles. New directory; do not expect coverage progress from retry. Primary failure already identified; retry only improves diagnostic signature evidence.
