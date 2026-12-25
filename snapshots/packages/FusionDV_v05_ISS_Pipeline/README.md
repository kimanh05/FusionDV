# FusionDV v0.5 — RISCV-DV -> GCC -> Spike -> Trace Checker (fully automated execution)

**What is real:** Upstream RISCV-DV `pyflow` generated Assembly, genuine RISC-V GCC compilation, Spike execution with `--log-commits`, ISS trace-based goal matching, and a separate arithmetic ISA oracle. No mock HIT/MISS and no probabilistic sampling.

**What is NOT claimed:** DUT RTL execution, real DUT functional coverage, adaptive LLM handoff, upstream constraints targeting DIV_OVERFLOW/REM_OVERFLOW, or the full DRVFuzz/SimFuzz/BMCFuzz engines. A `HIT` here means a condition was found in the Spike trace, not a DUT functional-coverage bin hit. Result verification is independent and may be unavailable for writes to `x0`.

## Setup

1. Unzip the ZIP, copy **only the two new files** `fusiondv_pipeline_v05.py` and `fusiondv_pipeline_worker.py` into the existing Windows `C:\Users\kiman\FusionDV` folder.
2. Keep existing `fusiondv_trace_checker.py` and `fusiondv_riscvdv_pyflow.py` in that folder; do not overwrite working v0.3/v0.4 files.
3. Make sure `wsl -d Ubuntu` works and previously configured `/home/kiman/riscv-tools/dvvenv/bin/python`, RISCV-DV, GCC and Spike remain installed.

## First command: reuse already generated seed-42 Assembly

Run in **Windows PowerShell**:

```powershell
.\.venv\Scripts\python.exe fusiondv_pipeline_v05.py --reuse-run 20261009T023718_5352de3a
```

This does **not** invoke RISCV-DV again (saving about four minutes on the previously observed run). It automatically compiles the existing `.S` again, runs Spike, invokes the trace checker and records a fresh evidence directory under the old run.

## Optional: new RISCV-DV generated Assembly and full pipeline

```powershell
.\.venv\Scripts\python.exe fusiondv_pipeline_v05.py --fresh --seed 43
```

Fresh generation can take several minutes. The result will represent a different testcase seed; it will **not** intentionally target overflow corner operands unless future generator constraints are added.

## Output

- `run_history_pipeline_v05.jsonl` — Windows history
- Ubuntu `<RISCV-DV run>/fusiondv_pipeline_v05/<job-id>/program.elf`
- Ubuntu `<...>/spike_commit.trace`
- Ubuntu `<...>/trace_feedback_full.json`
- Ubuntu `<...>/pipeline_result.json`

If any stage fails, the command exits with `ERROR`, not a fake HIT. It never reuses an existing trace as evidence for a fresh run.

## Understanding `events` vs `oracle_verified`

The bundled `fusiondv_trace_checker.py` marks a goal condition `HIT` when a matching instruction with matching operands is observed in the Spike retire log. The separate result oracle only verifies instructions with an observable destination register. A write to `x0` cannot be used for a result comparison, since `x0` is architecturally constant zero. For that reason, `events` can be higher than `oracle_verified`. Zero mismatches applies to **checked** instructions only.
