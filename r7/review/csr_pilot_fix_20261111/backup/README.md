# R7 CSR pilot — pending live approval

Separate directed closure experiment, not an Agent backend. No model calls.
Existing checkpoint and historical files are inputs only. Rollback: remove only this new directory if desired after archiving its outputs.

Contract: M-mode writes/reads 0, 1, 2, 0x80000000, 0xffffffff to CSR 0x7c3; exact 64-bit readback comparison. Read CSR 0x7c4 and check bits63:33 zero. Any unexpected trap jumps to fail; tohost=3 on fail, 1 on success. This does not establish flush/timing correctness. RTL source: csr_regfile.sv:801,802,1588,1589. Existing FP generator's linker/tohost convention reused; FP stimuli are not reused.

Expected candidate IDs: pad pattern zero, one, all-ones; walking bits0,1,31; ceil high-zero (7 distinct candidate IDs). Coverage evidence must verify actual membership and samples, not infer hits from assembly. No gain promised.

Admission sidecar is conservative and provisional: raw IDs, PASS_SCOPED IDs, and plan-admitted IDs are separate. Live runner never automatically sets review flags. Plan admission remains empty until sampling, self-check execution and mismatches have been reviewed against traces. In particular Spike may reject custom CSRs. This is expected as a possibility, not automatically waived. Historical baseline qualification remains UNKNOWN; never add qualified pilot hits to 1664 and call that a qualified baseline.

Proposed command, only after approval and confirming no other heavy job:

```bash
timeout --signal=TERM --kill-after=5s 100s python3 r7/closure/csr_pilot/pilot.py --live --out r7/closure/csr_pilot/live01
```

One testcase, one DUT execution, one sequential Spike execution if DUT completes; zero GPT calls. Compile timeout15s; each replay30s, max200000 cycles; outer100s. Per-process virtual-address limit2GiB; available RAM>=2500000KiB and swap free>=1000000KiB required. Lock prevents two copies of this pilot; it does not lock external campaigns. No simulator rebuild. Output directory must be new. Interrupted output is retained, not silently resumed or counted.

Evidence: program/link/ELF, hashes and commands in replay_inputs.json, DUT/Spike logs and native coverage, oracle status, sidecar and exact delta/union IDs, elapsed seconds and child maxRSS. If failure occurs before summary, retained logs are evidence of an incomplete attempt, not zero-cost success. Review raw native DB separately if DUT fails because common replay intentionally returns no credited counts then. Self-check negative execution and live correctness remain unverified until an approved follow-up.

Offline checks: 5 sidecar/source tests and 12 historical accounting regression tests. These do not demonstrate the simulator runs this new test successfully.
