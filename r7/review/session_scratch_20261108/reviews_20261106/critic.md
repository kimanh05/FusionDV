# FusionDV R6 senior DV review

- `C:` = `fusiondv-cva6-integration-v110/tools/cva6_campaign_wt.py`. Other tool paths are under `tools/`.
- I ran no simulator, Spike, generator or LLM.
- Two checks ran from `/tmp/claude-1000/-home-kiman-fusiondv-cva6-integration-v110/59b85b8f-bb45-4429-a3a0-710a9ed59f6c/scratchpad/final`: the real argparse with `trial()` stubbed, and the real `plan_evidence_round` with the deterministic agent writing only to scratch.
- No workspace file is newer than the start of my checks.

## A. Wrong or contradictory claims

1. **Execution §5/§6, "10 pins MISSING" and "blocked until OSS": stale for this tree.**
   - `riscv-tools/oss-cad-suite` is a symlink dated 04:09 to `/home/kiman/riscv-tools/oss-cad-suite`, and it is not in `SHA256SUMS` (0 entries).
   - `state.preflight(wt=True, target=preclear_bit0_1)` passed. Other targets were not tested.
   - The tree is therefore not strictly "freshly extracted". The audit's list of 195 non-manifest files also omits this symlink.
2. **Execution §6, DirectedFP "now exhausted": wrong for any fresh run.**
   - Bindings come from `TARGETS & (scope - val)` (C:294), and `val` restarts at 1621.
   - The planner run gave round 1 `FCVT_D_S` EXECUTABLE and round 2 `FCVT_S_D` EXECUTABLE. Rounds 3 and 4 were blocked.
   - Coverage §3.6 and Campaign §2 are correct. "No new bin" still holds, because these two are not new.
3. **Execution "BMC: 6 auto-eligible" versus Agent and Coverage "0": 0 is correct.**
   - All six auto-eligible properties are already validated at 1621.
   - `LR_Ronly_allow` is open but has `auto_eligible=False`.
   - STATE routes among the 399 holes: 0. So OSS presence changes nothing in evidence mode.
   - It matters only on the legacy stage-F path, where `FCVT_D_W_x_min_in_range` is the single STATE example.
4. **Coverage §3.1 "No historical wrong credit found" is contradicted by Audit F1, which I confirmed** (see B1). The reader looked only at R4 to R6; the bad credit is inherited from R2.
5. **Campaign "a completed PLATEAU run resumes as ROUND_BUDGET": too broad.**
   - It is true only if the plateau landed on the last round.
   - Otherwise C:523-525 re-detects PLATEAU, unless an ENHANCEMENT row breaks the rebuilt `stale` (see B10).
6. **Coverage scenario (`mhpmcounter` write validates `machine_write`): unverified.** The defect class is real, but nothing shows Spike accepts that program.
7. **Line citations.** `setup.sh` calls `checkpoint(False)` at line 15, not 14 (Audit). `LIMITATIONS` starts at `cva6_hole_analysis.py:63` (Execution says 62).
8. **Campaign finding 5, left open: resolved.** All 238 files under `evidence/r3/auto-final` are in `SHA256SUMS`.

**Confirmed unchanged:**
- 1612 → 1619 → 1621 chain
- `verify_r5.sh` must fail: 3 of 3 sources differ from both R5 configs, and C:471 raises
- `feedback.json` is unhashed
- Stores and CSRs are not compared
- `source_sha256` omissions
- R6 archived resume is path-bound (the `/tmp/...` value of `wt_evidence` is part of the config)
- No test covers `run_trial`, `read_commits` or `packet`. `gate()` is tested only in `test_cva6_campaign_wt.py:27-30`.

## B. Latent bugs, by severity

1. **Run-level validation through a blind gate. Already realized in the checkpoint.**
   - `apply_feedback` credits all `hits & scope` (C:420-422). No hole status or oracle queue is consulted. This contradicts `README.md:43`.
   - Comparison covers only pc, opcode, privilege and x/f writes (C:351).
   - Failing case: `evidence/r2/auto-r2/round1wt_1`, PC `0x8000acec`, `fcvt.w.s zero, ft1`.
     - `ft1 = 0x40b0000000000000` (`spike.log:687`), which is not NaN-boxed.
     - Spike logs `c1_fflags 0x10` (`spike.log:767`), so NV is set.
     - `f_ext_cov.sv:162-163` tests only `src[31:0]`, so the zero bin fires.
     - With rd=x0, no compared field carries the result.
     - It is the only `fcvt.w.s` in that log.
   - Strict counts would be 1620 and 1622 (80.30%), not 1621 and 1623. DUT fflags are unverified.
2. **Credit deltas are relative to each run's start, and nothing persists them.**
   - `validated_delta_total` is measured from the run's own baseline (C:600-603 region), with no union across runs.
   - Failing case 1: every `--post-r3` rerun reports +2 again.
   - Failing case 2: a smoke run is measured from 1612. `evidence/r3/data-fp-smoke` shows 1612→1615. One of its bins is already in 1621, and two (`FCVT_S_WU_x_zero`, `FCVT_S_WU_x_min_in_range`) are in no chain at all.
   - Anyone adding these to 1621 or 1623 corrupts the total.
3. **Coverage window is wider than the compared window.**
   - Hits come from the whole run (C:387). Comparison starts at 0x80000000 and stops at first tohost (C:343, :354).
   - R6 trace: 23 commits, 6 at 0x10000 and uncompared. The 17 compared match the reported `[17,17]`.
   - Any bin sampled only in those regions gets "validated" without comparison. No specific credited bin is confirmed to depend on this.
4. **Resume is self-attesting.**
   - Hashes run before `feedback.json` is saved (C:588-590), and the gate is trusted (C:507).
   - Failing case: change a WITHHELD round to PASS_SCOPED and edit `validated_delta`, `cumulative` and the later rows to match. Resume accepts it for any bin in `native_bins.observed`.
   - `baseline()` has the same trust (`cva6_hole_analysis.py:121-128`). Only the unsigned `SHA256SUMS` guards it.
5. **`--agent-fallback ranked` hides the arm's identity.**
   - `summary.provider` stays `args.provider` (C:483), while the real selector is `ranked-fallback` (`cva6_agent.py:178`).
   - Failing case: Ollama is down, Python picks every target, and `summary`/`performance` still attribute the result to Qwen.
   - Keep `stop`.
6. **Exit code does not mean credit (C:704).** WITHHELD runs exit 0 because status is MEASURED. A `--rounds 3` evidence run earns +2 and exits 2, because round 3 is ENHANCEMENT_PLAN.
7. **`--out` path can poison the gate.**
   - `dut.log:6` prints the ELF path, and `cva6_deviation.py:21` scans it.
   - Tested on the real log: paths containing `r6-dev-1`, `dev1`, `r6-error-check` or `run-assert` give REVIEW_REQUIRED. `r6-small` is clean.
   - Effect: WITHHELD on a clean run, while observed credit is still granted.
8. **Missing monitor equals clean.** `parse("nothing here")` returns `NO_MATCH_IN_LOG_NOT_ISA_PROOF`, because no summary line is required (`:31`). Whether the TB can ever skip `final` is unverified.
9. **Provenance gaps.** `source_sha256` omits `cva6_deviation.py` and `cva6_dut_worker_v115.py` (C:456-459), so resume accepts a changed gate. `checkpoint_sha256` lists stage F even for post-r3 (C:482).
10. **`stale` divergence.**
    - ENHANCEMENT skips the live update (C:545-546), but resume resets it (C:514).
    - Failing case, by code reading (`--plateau 2`, not run): M0, E, M0 stops live. Resume rebuilds `stale=1` and runs another round in a finished directory.
    - Blocked rounds also never trip plateau, so an LLM run burns calls until `--rounds` or the wall budget ends it.
11. **Non-dict provider JSON.** It raises AttributeError (`cva6_agent.py:109,136`), which is not caught at `:163`. The round becomes FAILED instead of retrying. No credit impact.

## C. Commands

These were validated against argparse with `trial()` stubbed, except that the exact block below (which adds `--llm-timeout`, `--max-cycles`, `--agent-retries`, `--agent-fallback`) was not parsed as one string; those flags exist in argparse and values are within bounds. Rejected by argparse:
- `smoke --post-r3`
- `smoke --wt-evidence`
- `smoke --rounds`
- `campaign --wt-evidence` without `--post-r3`
- `--llm-timeout 301`
- `--provider claude` without a model

```bash
cd /home/kiman/fusiondv-r6-20261106; R=$PWD; export PYTHONDONTWRITEBYTECODE=1
F="--post-r3 --wt-evidence $R/wt_evidence.json --rounds 2 --plateau 0 --timeout 90 --llm-timeout 240 --seconds 900 --max-cycles 30000 --agent-retries 1 --agent-fallback stop"
# Smoke: legacy path, stage F 1664/1612, no LLM, no DirectedFP
bash run.sh smoke --provider deterministic --goal DATA --timeout 90 --out $R/runs/review-r6/smoke
# Deterministic campaign: no LLM
bash run.sh campaign $F --provider deterministic --out $R/runs/review-r6/det
# Agent campaign: needs an LLM
bash run.sh campaign $F --provider windows-ollama --model qwen3:4b-instruct --out $R/runs/review-r6/qwen
```

- **LLM need.**
  - Deterministic returns before any network code (`cva6_agent.py:84-85`, `:92-95`).
  - The default `--provider` is `ollama` (C:634-635), so always pass `--provider`.
  - `ollama` is not on the WSL PATH; `powershell.exe` and `wslpath` are.
  - Claude variant: `--provider claude --model <id>` plus `ANTHROPIC_API_KEY`. Neither is set in the environment.
- **`--llm-timeout 240` is required in practice.** The default of 90 is below R6's 142.8 s and 157.8 s decisions. The likely result is AGENT_UNAVAILABLE.
- **Avoid in the output path:** `error`, `fatal`, `assert`, `mismatch`, `deviation`, `dev<digits>`.
- **Do not copy `README.md:22` for R6.** Without `--wt-evidence` it takes the legacy planner, which cannot reach DirectedFP (C:276 region; `plan_round` dispatch, and `rank` covers only ACTIONS).
- **Smoke.** Equivalent AUTO choice: DATA ties SEQUENCE at 10 unobserved and wins on id. Earlier `runs/takeover-20261106/smoke/{DATA,SEQUENCE}` runs show PASS_SCOPED with delta 0.

**Which checkpoint.** The release starts from **1621**. `--post-r3` calls `baseline()`, which asserts `[1664,1621]` (`cva6_hole_analysis.py:130`). `planner.CHECKPOINT` is the same (`cva6_wt_planner.py:35`). No tool file contains 1623; only the R6 summaries and reports do. `wt_evidence.json` has 0 R6 sources, so a rerun has no memory of R6.

**Deterministic behaviour:**

| Start | Round 1 | Round 2 | Rounds 3+ | Result |
|---|---|---|---|---|
| 1621 (real) | FCVT_D_S EXECUTABLE | FCVT_S_D EXECUTABLE | store_cause6_misaligned, then ECALL_0: NEEDS_ORACLE, no replay | Expected 1621→1623, rc 0 at `--rounds 2`, if the gate passes as in R6 |
| 1623 (hypothetical, `val` injected) | store_cause6_misaligned blocked | ECALL_0 blocked | not simulated | Zero bindings, no replay, delta 0, rc 2, plateau never fires |

- Reaching a true 1623 start needs a code change: `baseline()` literals, `CHECKPOINT`, the `inventory()` anchor, and index parity (C:284-288). `compile_index_r6.sh` is not shipped.
- Other starts: plain `campaign` is 1612, and `--post-r2` is 1619 with `--wt-evidence` forbidden. Both are legacy-only.

**Re-claim and double count.** Yes, a rerun re-claims both bins: `validated_delta` lists them and `validated_delta_total=2`. It is not a double count in code: `val` is a set, each run is independent, and the final is 1623 again. It becomes a double count only if a report adds that +2 to R6's 1623 or sums arms. Treat it as a reproduction. Its bins-per-hour is a replay rate, not new-coverage yield.

## D. Still unclear

- Whether the Windows Ollama bridge and model are live now (not probed).
- Whether `anthropic-version 2026-10-21` and `output_config` work against the real API. The adapter is mock-tested only.
- DUT fflags in the R2 r1 case, and whether other inherited credits depend on the same unboxed or rd=x0 pattern. I traced only the R2 r1 bins.
- Whether any credited bin depends only on boot-ROM or post-tohost commits.
- Whether the binary was built with `CVA6_COV_ARIANE_SOC_MAP`, and how `src/cov` ties to it. Logs show only scenario mode.
- Why `FCVT_S_WU_x_zero`, `_min_in_range` and `_max_in_range` are outside the chain. The last rests on unshipped `evidence/r5-development`.
- Who added the OSS symlink, and whether non-JALR STATE targets pass preflight.
- Whether DRVFuzz or Cascade write outside `--out`.
- Policy question: whether 1623 should become the formal checkpoint, and whether F1 should be retracted first.