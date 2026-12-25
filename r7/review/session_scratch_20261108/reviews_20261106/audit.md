# FusionDV R6 adversarial audit

**Result:** every released number recomputes from raw artifacts. One inherited credit fails semantically, and several doc statements are wrong or cannot be checked from the ZIP. I ran no simulator, Spike or LLM. The workspace is unmodified, and my recompute scripts are in `/tmp/claude-1000/-home-kiman-fusiondv-cva6-integration-v110/59b85b8f-bb45-4429-a3a0-710a9ed59f6c/scratchpad`.

## Verdicts

| # | Verdict | Recomputed value and source |
|---|---|---|
| 1 | CONFIRMED | 2219 native − 199 excluded = 2020. Policy keys equal native keys, and no excluded bin is hit in stage F (`evidence/wt_stage_f/*`, `cva6_campaign_wt.py:94-108`). All three SHAs match the pins. |
| 2 | CONFIRMED, caveat | 1664 scoped observed. See the caveat below. |
| 3 | CONFIRMED numerically | 1612 + 7 (R2 seed) + 2 (R3) = 1621. Replaying `r3/auto-final` gives exact deltas. 1623/2020 = 80.3465%. See F1 for the semantic problem. |
| 4 | CONFIRMED | In both arms, the deltas are exactly FCVT_D_S then FCVT_S_D. Stage-F observed counts are 126 and 105, validated 0. |
| 5 | CONFIRMED, one doc claim refuted | Metrics are 142.825 s and 157.793 s; tokens 1729/298 and 2212/297; wall 313.534 s; targets 148.272 s and 313.502 s. Only `decision_0_*` exists per round, so there were no retries (`cva6_agent.py:149-150`). See the note below. |
| 6 | CONFIRMED | 8.147 s; 5.231 s and 8.128 s; 2×3600/8.147 = 883.76; 2×3600/313.534 = 22.96. |
| 7 | CONFIRMED | Re-parsed for all 4 rounds: 17 = 17 commits, equal to `normalized.json`; tohost 1/1; no trap lines; `dut.log` cycles = 371. Coverage `.dat` hits equal `native_bins.json` (108 bins); validated delta equals the target. |
| 8 | CONFIRMED | Load SHAs: `8a51dd31…`, `10158ddb…`. Native SHAs: `a89e21e4…`, `d83f7512…`. RVFI and Spike logs are also identical. Full ELFs differ in only 6 bytes, the `cc*.o` symbol name (offset 8547). |
| 9 | Mixed | See below. |
| 10 | CONFIRMED, wording wrong | See below. |
| 11 | PARTLY REFUTED | See below. |
| 12 | RESOLVED | See below. |

**Claim 2 caveat.** `r3/tor-lr-r3/round1wt_1` raw-hit 3 further scoped bins: `LR_R_denied`, `LR_cause5_access_fault`, `LR_Ronly_allow`.
- That run is DUT_NOT_COMPLETED, so the code discards the hits (`:382-383`). `tor-lr-comparison.json` records credit 0 with DEV_060/071.
- A pure "raw ever hit" count would be 1667.
- E0 also hits `Debug_mode_debug_region_access_allowed` (14274 hits versus 0 in stage F). Whether E0 used the same configuration is unverified.

**Claim 5 note.** `comparison.json:57` says "Qwen includes provider startup", and `BAO_CAO_R6_VI.md:56` says the time includes model load.
- Raw `load_duration` is 0.091 s and 0.045 s, and prompt-cache counts are 241 and 308. The model was already warm.
- The startup statement therefore does not hold for this pair. The cold probe took 12.7 s to load.

**Claim 9.**
- 29/29: CONFIRMED from `regression.log` only. It is 4+8+7+10 tests.
- 82 SHAs: CONFIRMED by recount (19+19+22+22) with all hashes matching. No log states "82"; `reproducibility.log` says only "Both resumes verified".
- Tamper rejection and deterministic replay: UNVERIFIABLE from the ZIP, which holds one-line statements. Both are CONFIRMED from leftovers outside the release:
  - `/tmp/fusiondv-r6-fresh-GEbdDv/runs/tamper-hbS0l1/tamper.log` raises at line 505.
  - `.../repro-osO8BR/run` and `/tmp/fusiondv-r6-package-enI03K/verify/runs/package-check` match on load image, native coverage, RVFI and Spike SHAs.

**Claim 10.** COV 89, FL 82, TP 47 records (46 + TP-GLOBAL). Re-parsing `evidence/r6/inputs` and rebuilding the crosswalk reproduces it byte-equal.
- 40 partial + 49 unmapped: CONFIRMED, but 49 rows do not map to anything. 399 is the R3-final hole set, which is 397 after R6.
- 396 of 399 holes link to a COV row (1036 links); 3 link to none. 21 of the 49 unmapped rows have a covergroup present among the holes but no point-name overlap.
- History is 68 records, 130 sources, 62 duplicates: CONFIRMED.
- Only 62 are rebuildable from the ZIP. The other 6 come from `evidence/r5-development/*`, which is not shipped. Both Qwen decisions cite one of them, `RUN-c177c405285037e5`.

**Claim 11.** R5 manifest: 4045 entries, 0 missing, 3 FAILED: `cva6_agent.py`, `cva6_campaign_wt.py`, `cva6_qwen_compact_v116.py`.
- All R3-R5 evidence matches. The claim "Gói nguồn R5 ... giữ nguyên" (`BAO_CAO_R6_VI.md:7`) is false for those three tools in this tree.
- E0 `0689c9d2…`, blind C70 `f3d74db4…` and C70 traditional `424154ea…` all match their pins. C70 recomputes to 2213/1554/1189.
- `R5_SHA256SUMS` equals `/tmp/fusiondv-r6-fresh-GEbdDv/SHA256SUMS`. The R5 ZIP itself was not found, so the external anchor is UNVERIFIABLE.
- Root `SHA256SUMS`: 4158/4158 OK.
- Not pristine: the workspace holds 195 non-manifest files (130 `__pycache__`, 65 `runs/takeover-20261106`).

**Claim 12.** `setup.sh:14` calls `checkpoint(False)`, which returns frozen stage F with hardcoded 1612 (`cva6_campaign_wt.py:98`). It never calls `baseline()` (`cva6_hole_analysis.py:109-132`), which `--post-r3` uses (`cva6_campaign_wt.py:440-442`).
- 1612 is correct as stage F, 1619 as post-R2, and 1621 as the R6 baseline. Both setup and `package_verify_r6_final.log` print 1612.
- The R6 report and README do not mention this difference.

The 9-bin difference, re-verified from raw traces and coverage (`evidence/r2/auto-r2`, `evidence/r3/auto-final`):

| Run | Bins credited |
|---|---|
| R2 r1 | `FCVT_W_D_x_zero`, `FCVT_S_W_x_zero`, `FCVT_W_S_x_zero` (see F1) |
| R2 r3 | `cp_f_conv_opcode.FCVT_S_WU` |
| R2 r4 | `FCVT_D_WU_x_zero`, `FCVT_D_WU_x_min_in_range` (same src=0 commit; the sampler aliases them) |
| R2 r8 | `FCVT_D_W_x_zero` |
| R3 r1 (BMC) | `FCVT_D_W_x_min_in_range` |
| R3 r8 (DRVFuzz) | `FCVT_WU_D_x_min_in_range` |

## Referenced scripts

`run_fresh_r6.sh`, `verify_replay_r6.sh`, `package_r6.sh`, `compile_index_r6.sh` and `check_r6_offline.py` are absent everywhere I searched:
- the 4159 ZIP entries
- the workspace
- `/home/kiman`
- Downloads, Documents and Desktop
- the `/tmp` run directories, at their top two levels

Only `evidence/r6/r6_replay_identity.py` ships. They are referenced at `README_R6_VI.md:39` and `BAO_CAO_R6_VI.md:69`. `wt_evidence.json` is therefore not rebuildable from the release.

`/mnt/c/Users/kiman/Downloads/FusionDV_R6`:
- The Mentor ZIP SHA `68d5396b…` matches its sidecar.
- `FusionDV_R6.zip` (`c9a3d700…`) is a 5-entry wrapper. Its inner ZIP has the same SHA.
- The report and README are identical to the workspace copies.
- Only the HTML summary is extra. It holds the same totals, and the 5 covergroup rows I recomputed match.

## Findings: what the code does

**F1. One inherited bin is credited without architectural support.**
- `cg_f_ext_conv.cross_conv_opcode_boundary.FCVT_W_S_x_zero` comes from R2 r1, PC `0x8000acec`, `fcvt.w.s zero, ft1`.
- `ft1 = 0x40b0000000000000`, written at `0x8000ac4c`. That is not NaN-boxed.
- Spike sets NV (`spike.log:767`, `c1_fflags 0x10`), consistent with a NaN operand rather than zero.
- `f_ext_cov.sv:162-163` tests only `src[31:0]`, so the zero bin fires.
- rd = x0, so no register write exists. `read_commits` ignores CSRs (`cva6_campaign_wt.py:348-351`), so the gate compared nothing about the result or flags. The DUT's fflags are unverified.
- It is the only run in the evidence with this bin that also has a stored commit trace.
- Strict counts would be 1620 baseline and 1622 final, or 80.30%. Claim 3 stays numerically true under the code's definition.

**F2. Gate blind spots affect profile credit.** `apply_feedback` credits every applicable hit on a PASS_SCOPED run, not just the target (`:419-425`).
- The gate compares only PC, opcode, privilege and x/f writes from 0x80000000 to first tohost. It does not compare stores or CSRs.
- The R6 bins are unaffected. rd is written, moved to x6, compared in assembly, and fflags are read into x28.
- The hole inventory still lists both R6 bins as `NEEDS_ORACLE` and `EXPERIMENTAL`.

**F3. Resume and baseline integrity are self-referential.** Latent; no forgery found.
- `feedback.json` is excluded from its own `evidence_sha256`, because hashes run before it is saved (`:588-590`).
- Resume trusts its `gate` field and hash table (`:501-510`). The test tampered with a byte in `native_bins.json` only.
- Editing `feedback.json` consistently (hash, gate, deltas, cumulative) passes resume without any trace recheck.
- `baseline()` compares only against that row and summary, and hardcodes the counts (`:123-131`). `SHA256SUMS` is the only guard, and it is unsigned.

**F4. Validated evidence sits outside the chain (undercount).**
- `r3/data-fp-smoke/round1wt_1` was PASS_SCOPED (251 = 251 commits, recomputed) and validated `FCVT_S_WU_x_zero` and `FCVT_S_WU_x_min_in_range`. Neither is in 1623. The zero operand is legitimate: the low 32 bits are zero.
- The index records a third bin, `FCVT_S_WU_x_max_in_range`, from `RUN-dba1994ea0410e6d` at baseline 1621. Its raw artifacts are not shipped, so it is UNVERIFIABLE.
- That third bin was still offered as an open target in round 2. The R6 documents do not state why these are excluded.

**F5. The LLM controls only the target choice.**
- `directed_fp.generate` takes only `target_id` (`:552-555`; `cva6_wt_directed_fp.py:7-10`).
- All operands, CSRs and sequence are fixed. Text fields never reach execution.
- `validate` forces EXECUTABLE for bound targets (`cva6_wt_planner.py:225-226`).
- Round 1 offered 3 targets, 2 bound; round 2 offered 3, 1 bound. The packets are identical across arms.
- Qwen's round-2 `expected_hit` says "from S to D" for FCVT_S_D, which is inverted, and it was accepted.
- "Tìm cùng hai bin" (`BAO_CAO_R6_VI.md:56`) and "đề xuất stimulus" (`README_R6_VI.md:37`, `BAO_CAO_R6_VI.md:17`) overstate this. The bins are hardcoded bindings.

**F6. `verify_r5.sh` should fail on this tree (code reading only, not run).**
- Resume compares config including `source_sha256` (`:470-472`), and three recorded sources differ from `evidence/r5/*`.
- Expected failure: "Resume requires the original campaign options".

**F7. The 29 tests do not cover the core credit path.**
- None of them exercises `run_trial` resume, `read_commits`, `gate()` or directed FP. Only `apply_feedback` is touched.
- `test_cva6_campaign_wt` (with a gate test) is outside the set.
- `runs/takeover-20261106/regression` logs are not release artifacts. They show 1 failure and 9 errors in 132 tests, plus 3 failures and 3 errors in 54. I did not determine the causes.

**F8. Smaller points.**
- Resume rewrites `summary.json`. The `/tmp` copies show 8.164 s / 881.92 and 313.51 s / 22.97. The ZIP holds the pre-resume values, which match `comparison.json`.
- Wall time starts after checkpoint reconstruction (`:439-478`), and that exclusion applies to both arms.
- `evidence/r3/audit-final/summary.json` reports 1619, not 1621, despite the "final" name.

## What the docs say but cannot be checked from the ZIP

- Historical deterministic run 8.170 s / 881.27 (`BAO_CAO_R6_VI.md:27`): UNVERIFIABLE. I found no artifact in `evidence/r6`, and the `/tmp` copies were not inspected for it.
- First Qwen attempt 208.863 s / 150.454 s (`BAO_CAO_R6_VI.md:41`): not in `evidence/r6`. Only `/tmp/fusiondv-r6-fresh-Bd2CAX` holds the 208.863 s metric; 150.454 s was not checked. The released Qwen pair is a post-schema-fix rerun, which the report discloses.
- "27 regression" (`BAO_CAO_R6_VI.md:62`) is older text alongside the 29/29 claim at the end of that section.
- `/tmp` evidence is transient. Tamper and replay proof should be archived in the release.