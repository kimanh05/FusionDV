# Campaign driver and credit accounting (FusionDV R6, read-only audit)

Prefix `C:` means `/home/kiman/fusiondv-r6-20261106/fusiondv-cva6-integration-v110/tools/cva6_campaign_wt.py`. Other paths are relative to the release root or `tools/`. I did not run any campaign, simulator or test. I only read code and hashed or parsed files with `python3 -B`, so items marked "by reading" were not executed.

**Premise correction:** `checkpoint(True)` is not `--post-r3`. `checkpoint(True)` is the C70 benchmark baseline. `--post-r3` is `checkpoint(False)` plus `baseline()`.

## 1. CLI

**Common flags (C:631-655)**
- `--out`: required, must be a new directory
- `--timeout`: 40, range 1-180
- `--llm-timeout`: 90, range 30-300
- `--provider`: `$FUSIONDV_PROVIDER` or `ollama`; choices `ollama`, `windows-ollama`, `claude`, `deterministic`
- `--model`: `$FUSIONDV_MODEL`, otherwise `ranked-v1` or `qwen3:4b-instruct` (C:680); required for claude (C:677)
- `--ollama-url`: env or `127.0.0.1:11434/api/chat`
- `--agent-retries`: 1, choices 0-2
- `--agent-fallback`: `stop` or `ranked`, default stop
- `--max-cycles`: 30000, max 200000
- `--seconds`: 3600
- `--top-k`: 8, range 3-12
- `--plateau`: 3 for campaign, 0 otherwise; limit 0..rounds+3 (C:671-673)

**Per mode**
- smoke: `--state-target`, `--goal AUTO|DATA|SEQUENCE|STATE`; rounds fixed at 1.
- campaign: `--rounds` (2, range 1-30), `--resume`, `--wt-evidence` (requires `--post-r3`, C:666), and mutually exclusive `--post-r2`/`--post-r3`. Goal is fixed at AUTO.
- benchmark: `--rounds`, required `--conventional`, `--conventional-first`.
- Extra dispatch (C:623): `explain-hole <bin>` and `audit-capabilities [--output --tsv --preflight]` (`cva6_hole_analysis.py:395-400`).

## 2. Checkpoints: 1612, then 1621, then 1623

- `checkpoint(False)` (C:89-98) loads `evidence/wt_stage_f/{observed,validated}.dat` and `frozen_policy.tsv`, SHA-pinned. It asserts 2020/1664/1612.
- `checkpoint(True)` (C:78-87) reads `blind_c70_inputs.zip` and asserts 2213/1554/1189.
- `--post-r2` (C:443-452) adds the 7 pinned delta IDs, giving 1619.
- `--post-r3` (C:440-442; `cva6_hole_analysis.py:109-132`) adds those 7, then re-applies the 8 `evidence/r3/auto-final` rounds, giving 1621.
- `setup.sh:15` calls `checkpoint(False)` only, so it prints 1612. That is correct, just an older baseline.
- 1623 appears only in the R6 `summary.json` files (`final`). No code path loads it, so `--post-r3` always restarts at 1621 and any rerun re-earns the same +2.

## 3. Round loop (C:516-596)

1. Pre-checks, in order: terminal status, `val == scope` (VALIDATED_COMPLETE), PLATEAU, WALL_BUDGET.
2. `mkdir round1wt_N`; append a row with status FAILED.
3. `plan_round` or `plan_evidence_round`. A non-EXECUTABLE evidence plan becomes ENHANCEMENT_PLAN and `continue` (C:544-546).
4. Generate the ELF (directed FP, `generators.generate`, or the frozen corpus in the conventional arm).
5. `replay()`, then write `native_bins.json`, then `apply_feedback`.
6. `finally`: set cumulative and seconds, hash the evidence, write `feedback.json` and `summary.json`.
7. Update `stale`; check plateau.

## 4. Definitions

**PASS_SCOPED (C:358-360, 397-413)** requires all of:
- DUT exited with `*** SUCCESS *** (tohost = 0)`.
- Spike exited with rc 0.
- Normalized commits are non-empty and equal.
- Both first-tohost values equal 1.
- No `trap|exception|interrupt` in either trace.
- Deviation review is not REVIEW_REQUIRED.
- For STATE: `property.replay` does not raise and the native target is hit (C:399-406).
- For DIRECTED_WT_FP: the target is hit (C:407-409).
- Pins are rechecked (C:410).
- Native metadata equals the frozen keys (C:385).

**Comparison content:** only pc, opcode, privilege, and x/f register writes (C:351).

**Observed HIT:** native count > 0 in the isolated DUT coverage (C:387). Requires DUT completion but no gate pass.

**Validated HIT:** `hits & scope` from a PASS_SCOPED round. That is every in-scope hit in the run, not just the target (C:420-422).

**Delta and double-counting:** `new_obs = applicable - obs`, `new_val = applicable - val`, and cumulative is `len(set)`. An already validated bin gives an empty delta (tested at `test_cva6_campaign_wt.py:24`). Arms start from independent checkpoints, and the code does not union them.

## 5. Resume (C:488-514)

- Requires an existing directory; takes a non-blocking flock (C:432-433).
- The config must equal the stored config, including `source_sha256`; only `out`, `resume`, `conventional` are excluded (C:453, 470-472). So `--rounds` cannot be extended.
- A round directory without `feedback.json` is renamed `interrupted-*` and the loop stops replaying.
- Each committed round is checked for:
  - `native_bins.json` agreement with the manifest
  - round number
  - path containment
  - every manifest SHA
  - recomputed delta equal to stored delta
  - cumulative
- `previous_seconds` and `stale` are rebuilt.

## 6. Artifacts

**Run level:** `campaign.lock`, `campaign_config.json`, `summary.json`. Benchmark also writes `conventional_manifest.json`, `comparison.json`, `fusiondv/`, `conventional/`.

**Round level, observed in `evidence/r6`:**
- Selection: `selector_context.json`, `plan.json`, `decision_N.json`, `decision_N_metrics.json`, `decision_N_unvalidated.json`
- Generation: `generator/{compile.log,elf_validation.json,generated/}`
- Replay: `replay_inputs.json`, `dut.log`, `spike.log`, `logs/round1b/coverage_smoke.dat`, `trace_rvfi_hart_00.dasm`, `trace_hart_0.dasm`, `normalized.json`
- Credit: `native_bins.json`, `feedback.json`

**Conditional:**
- `backend_status.json`, `escalation.json` (legacy planner only, C:200, 216)
- `decision_fallback.json`
- `decision_N_request.json` (claude and ollama in evidence mode)
- `decision_N_bridge_{metrics,ollama,request}.json` (windows-ollama)
- `conventional.elf`

## 7. Failure behavior

| Event | Result |
|---|---|
| Agent attempts exhausted | `AgentUnavailable`: status AGENT_UNAVAILABLE, stop (C:579-582). With `ranked`, falls back to the top candidate (`cva6_agent.py:172-184`). |
| Other exception (hash, generator, manifest) | Status FAILED, loop continues, stale resets to 0. Generator-internal timeout handling not traced (unverified). |
| DUT timeout or failure | Status DUT_FAILED, gate DUT_NOT_COMPLETED, no hits, no credit (C:382-383). |
| Gate failure, Spike timeout | WITHHELD, status MEASURED, observed credit kept. |
| Plateau | Only MEASURED zero-delta rounds count. Checked before and after each round. |
| `--seconds` | Admission check only (C:526). A started round runs to completion. |
| No allowed backend | NO_ACTIONABLE_BACKEND (legacy planner only). |

## 8. Pins (C:36-46)

`REPLAY_SHA` covers `SIM = CVA6/work-ver-wt/Variane_native_signature` (`bd8611bb...`) and `SPIKE = CVA6/work-ver-wt/spike` (`0b7024c8...`), where `CVA6 = TOOLS/cva6-pulp-v1.0.0`. I hashed both, plus the three `WT_SHA` files, `R2_DELTA_SHA` and `C70_SHA`. All match.

## 9. Required environment

**Env vars**
- `FUSIONDV_TOOLS_ROOT`: optional, default `<release>/riscv-tools` (`fusiondv_release_paths.py:5`)
- `FUSIONDV_PROVIDER`, `FUSIONDV_MODEL`, `FUSIONDV_OLLAMA_URL`: optional
- `ANTHROPIC_API_KEY`: claude only
- `FUSIONDV_PMP_EVIDENCE`, `FUSIONDV_FP_CAST_EVIDENCE`: live test classes only

**Paths**
- `evidence/wt_stage_f/`
- `evidence/blind_c70_inputs.zip` (benchmark)
- `evidence/r3_seed/r2_validated_delta.json`
- `evidence/r3/auto-final`, `evidence/r3/audit-final` (post-r3)
- `wt_evidence.json`
- Riscv GCC and readelf on PATH (`setup.sh:6`)

## 10. Metrics

- **Wall time:** `summary.seconds` = prior row seconds + monotonic time since `start` (C:599). `start` is set after the checkpoint load (C:478). Row seconds stop before evidence hashing (C:587), so `summary.seconds` exceeds the row sum (8.147 vs 8.128).
- **Time to target:** cumulative row seconds at the first PASS row where the planned target is in the validated delta (C:605-611). Only with `--wt-evidence`.
- **Bins per hour:** `validated_delta_total * 3600 / seconds` (C:615). I reproduced 883.76 and 22.96.
- **Inference time:** not in `summary.json`. It exists only per attempt in `decision_N_metrics.json.seconds` (`cva6_agent.py:170`). R6 values are 142.825 and 157.793 s for Qwen and 0.001 s for deterministic.
- **Simulation time:** no timer exists. Only `cycles` and `reported_dut_cycles` are recorded.

## Credit-relevant findings

1. **Stores and CSRs are not compared.** Spike's log has `c768_mstatus` and `c1_fflags`, and both logs have `mem` entries, but `read_commits` keeps only x/f writes and uses `mem` only to detect tohost (C:348-354). Docs say "strict RTL-Spike" (`evidence/WT_BUG_LEDGER_VI.md:3`). A wrong store value or CSR effect passes unless it reaches a compared register or a tohost value.
2. **The coverage window is wider than the compared window.** Hits cover the whole DUT run (C:387), while comparison starts at pc 0x80000000 (C:343). In `evidence/r6/r6-deterministic/round1wt_1`, 6 of 23 RTL commits run at 0x10000 and are uncompared. Commits after the first tohost are also uncompared. Whether any credited bin depends only on these is unverified.
3. **Validated credit is run-level.** All 108 in-scope hits of R6 round 1 went into `validated`, and only bins not already validated became delta. Deviation review reports `NO_MATCH_IN_LOG_NOT_ISA_PROOF`, so "validated" means co-occurrence with a passing differential run.
4. **Resume is self-attesting.** `feedback.json` carries the manifest, gate, deltas and cumulative, and is itself unhashed (C:588-590). The gate is trusted, not recomputed (C:507), and extra files are ignored. Consistently editing gate, `validated_delta` and cumulative would pass for bins already in `native_bins.json.observed`. Only `SHA256SUMS` protects released evidence.
5. **The R3 baseline has no driver pin on `summary.json`.** `baseline()` trusts archived gates and uses literal counts (`cva6_hole_analysis.py:117-131`). Both `evidence/r3/auto-final/summary.json` and `round1wt_1/feedback.json` are listed in `SHA256SUMS`. Whether the remaining round files are covered was not checked.
6. **`source_sha256` is incomplete.** It omits `cva6_deviation.py`, `cva6_dut_worker_v115.py`, `cva6_orchestrator_v116.py` and `fusiondv_release_paths.py` (C:456-459), the first two of which affect the gate.
7. **Exit 0 does not mean credit.** It only requires all rounds MEASURED, so WITHHELD runs exit 0 (C:704).

## Other bugs and discrepancies

- **Resume cannot recover from AGENT_UNAVAILABLE.** The row is committed and terminal, so resume stops at once (C:515-519). A new output directory is needed.
- **`stale` diverges.** ENHANCEMENT_PLAN skips the update live (C:546) but resets it on resume (C:514). A completed PLATEAU run resumes as stop ROUND_BUDGET.
- **`verify_r5.sh:15-19` should fail on this release (by reading).** R5 configs store hashes for `cva6_campaign_wt.py`, `cva6_agent.py` and `cva6_qwen_compact_v116.py` that no longer match, so C:472 raises.
- **R6 archived resume is path-bound.** The config stores `wt_evidence=/tmp/fusiondv-r6-fresh-GEbdDv/wt_evidence.json`, so resuming from this extraction mismatches. The R6 source, audit and evidence hashes all match.
- **Missing scripts.** `README_R6_VI.md` cites `run_fresh_r6.sh`, `verify_replay_r6.sh` and `package_r6.sh`, which are absent from the release root (the README says "in the workspace").
- **Mislabeling.**
  - Post-r2 runs say scope `WT_STAGE_F` (confirmed in `evidence/r3/auto-final/summary.json`).
  - `checkpoint_sha256` lists only stage F hashes for post-r3 (C:482).
- **Benchmark oddities.** It replays the WT binary and uses `wt=True` STATE paths against the C70 checkpoint (C:32, 179, 269). Validity is unverified.
- **`stalled` counts failures.** FAILED rows count as no-delta attempts (C:133).
- **Dead code and cosmetics.** `BRIDGE` (C:34) is unused. Help strings have mojibake (C:652, 659).
- **Tests.** No test file contains `run_trial`, `read_commits`, `.trial(`, `resume=True` or `"--resume"`, so the loop, normalizer and resume have no unit tests. The checks are `verify_r5.sh`'s tamper test (see above) and the R6 report's claim, which I did not rerun.
- **Scenarios.** Both are isolated and never call `apply_feedback`. In `scenario_wt_r3.py` the selection change is driven by the Python stalled filter (C:213-215): `test_cva6_wt_r3.py:50-52` shows STATE as the only allowed choice. In the archived `evidence/r3/held-out/scenario.json`, the no-feedback model also chose STATE, so `changed` would compute false (C:scenario line 70; field not read directly).