# CVA6 STATE feasibility v118 — 2026-10-25

Implemented directly in `/home/kiman/fusiondv-cva6-integration-v110`.
Backup: `backups/before_state_v118_20261025T163707Z.tar.gz` (src, tools, configs, tests, fusiondv.py).

## Completed and measured

- Inspected upstream BMCFuzz Scheduler/Executor and existing native adapter. BMCFuzz commit `c648a7912863400f4d96f2873b08446249626ffe`; CVA6 commit `9338c2ca7cf1a47aef54322f89ce867825c3c8d5`. File hashes, rather than commit alone, pin the actual RTL used.
- Added `src/backends/state/cva6_serdiv_v118.sv`, `configs/cva6_state_bmc_v118.json`, `tools/cva6_state_bmc_v118.py`, `tools/cva6_state_replay_v118.py`, and `tools/test_cva6_state_v118.py`.
- Yosys/Slang reads the unchanged serdiv, lzc, and cf_math_pkg. The harness supplies minimal package shims: an unused CVA6Cfg type and 3-bit transaction ID. This is a unit specialization, not full CVA6 elaboration or a native BMCFuzz port.
- Width=64, STABLE_HANDSHAKE=0, no flush, output ready continuously, one input pulse after reset. Operands are stable symbolic inputs constrained to a=16..255 and b=2..15, opcode=UDIV. This environment excludes full-core arbitration, flush, privilege, memory and concurrent instructions.
- Bounded cover reached at step 5 within a 20-step bound: serdiv FINISH with nonzero quotient after DIVIDE. Witness VCD/Yosys witness, SMT model, build script and logs retained.
- Reconstructed witness operands a=16, b=9. Compiled RV64IM ELF at 0x80000000, tohost=0x80001000; DIVU result self-check expects 1 and signals failure otherwise.
- Ran the existing CVA6 RTL simulator under the cooperating DUT lock from a fresh output directory. RTL reported SUCCESS; RVFI and instruction traces retained. Coverage universe fingerprint verified, 83/2275 isolated hits, **0 newly hit bins relative to official Round1G**.
- Replay manifest hashes ELF, simulator, baseline, source adapter, coverage and traces. No entry was appended to the cumulative agent ledger.
- 24 tests passed across STATE contract, existing orchestrator and compact retrieval tests. Covers pin drift rejection, unavailable state despite valid pins, unstable witness rejection, reconstruction and existing generator allowlist rejection. Mock campaign and real formal/replay artifacts are separate.

## Fail-closed boundary and remaining work

`EXPLORE_STATE_BMC` remains unavailable. Preflight returns `execution_ready=false`, `witness_to_dut=NOT_PROVEN`, `coverage_merge=NOT_RUN`, no candidate bins and exit code 2. Existing agent/generator/orchestrator/campaign allowlists were not widened.

This is a CVA6-specific standalone BMC feasibility implementation using Yosys/Z3, not execution of the upstream BMCFuzz scheduler. Upstream snapshot initialization and memory-signal witness reconstruction are CPU-specific (Rocket/BOOM/NutShell); they have no CVA6 mapping. They must not be reused by renaming a CPU.

The ELF completed on full-core RTL, but the current simulator does not provide a pinned internal serdiv state trace proving that the same formal state sequence occurred. There is also no verified mapping from this FSM goal to a currently missing functional bin. Therefore successful ELF execution is not claimed as full STATE integration, ISA equivalence or coverage gain.

Next engineering step: select a missing integer/control bin, add isolated full-core serdiv state observation with build provenance, then verify request operands/opcode/flush/result and state trajectory against the witness. Only after that should a pinned generator profile and explicit allowlists be added, together with replay-bound feedback validation. No FP debugging was undertaken.

Official Round1G stays 506/2275, SHA256 `7ac44081d707dfe8f76c2efb15c2640f9cd68124120fdc5a2e1ebb34507eccba`. Previous cumulative candidate figure 682/2275 is not changed by this audit; it was supplied as context, not recounted here. No merge or promotion occurred.

## Artifacts

Successful formal run: `experiments/cva6_closure/state_bmc_v118/20261025T163913Z-79a21238/result.json`.

RTL/ELF/coverage evidence: same directory, `replay/result.json`, `replay/program.elf`, `replay/program.S`, `replay/dut.log`, `replay/logs/round1b/coverage_smoke.dat` and traces.

Earlier failed elaboration/cover attempts are retained in adjacent directories and are not counted as successful evidence. Slang did not recognize --formal and optimized undriven anyconst variables to zero; the final harness uses explicit input ports constrained stable with $past.

## Commands inside Ubuntu WSL

```bash
cd /home/kiman/fusiondv-cva6-integration-v110
PYTHONPATH=tools python3 -m unittest tools/test_cva6_state_v118.py
python3 tools/cva6_state_bmc_v118.py --formal
```

Formal prints a fresh output directory. To replay that new run:

```bash
python3 tools/cva6_state_replay_v118.py --formal-result <fresh-output-directory>/result.json --execute
```

Each replay directory is single-use. Preflight only: `python3 tools/cva6_state_bmc_v118.py` (expected exit 2 while unavailable).
