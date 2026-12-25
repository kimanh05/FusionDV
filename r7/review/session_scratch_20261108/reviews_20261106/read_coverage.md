# Coverage-hole audit: FusionDV R6, CVA6 PULP v1.0.0 WT

Read-only. No files were created and no simulators were run.

Path shorthand:
- `R/` = `/home/kiman/fusiondv-r6-20261106/`
- `T/` = `R/fusiondv-cva6-integration-v110/tools/`
- `CAP` = `T/cva6_wt_capabilities.py`
- `HA` = `T/cva6_hole_analysis.py`
- `CW` = `T/cva6_campaign_wt.py`
- `SV` = `R/riscv-tools/cva6-pulp-v1.0.0/src/cov/`

## Headline

- No new bin has an executable registered exact binding.
- The 15 "EXPERIMENTAL" FCVT crosses are overstated. Six of them are arithmetically impossible.
- `apply_feedback` does not enforce the separate oracle queue the docs describe.

## 1. Definitions (recomputed)

| Term | What the code or artifacts do |
|---|---|
| Native universe | 2,219 covergroup keys (`CW:75-103`). |
| Excluded | 199 `exclude` rows in `frozen_policy.tsv` (recounted). Docs split this as 193 N/A + 6 ignore (`CAMPAIGN_RELEASE.md:18`). I confirmed only that the 6 are a subset. |
| Applicable | `scope = observed − excluded` (`CW:103`). WT = 2,020. Unreachable IDs stay in scope. |
| E0 | Frozen `E0_frozen.dat`, 2,275 keys, 856 hit, a different model. Used only for exact-key provenance (`T/cva6_audit_wt_r3.py:92-93`). SHA matches. |
| C70 | 2,219 native, 2,213 applicable (−6 `native_ignore`), 1,554 observed / 1,189 validated (`CW:87`). Recount matches; the `.dat` files in the ZIP equal the blind bundle. Two distinct SHAs apply: traditional ZIP `4241…` and blind `f3d7…` (`CW:46`). |
| Baseline | Three meanings exist. Round1G is 506/2,275, hardcoded (`T/cva6_pending_coverage_v116.py:49-50`), and the WT campaign does not import that module. `summary["baseline"]` is the campaign start. Stage F is 1,664/1,612 (`CW:98`). |
| R2 / R3 | R2 adds 7 credits, reaching 1,619. R3 final is 1,664/1,621/2,020 (`HA:109-132`), rebuilt with SHA checks. |
| R4 | Static inventory plus `--post-r3`. No coverage change. |
| R5 | `review_open_bin` reclassification (`HA:318-324`). No coverage change. |

Must be preserved:
- 2,219 / 199 / 2,020.
- E0 and C70 SHAs, and `WT_SHA` / `REPLAY_SHA`.
- Separation of WT, C70 and HPDcache accounting.
- Separation of raw hit from validated. "Unreachable" IDs stay in the denominator (`README_R5_VI.md:5`, `:13`).

## 2. Holes: 399 = 356 unobserved + 43 observed-not-validated

Computed from `wt_evidence.json`, whose `holes` are identical to `evidence/r5/hole_inventory.json` (0 field differences).

| Status | Unobserved | Observed |
|---|---:|---:|
| NEEDS_HARNESS | 97 | 0 |
| UNKNOWN | 89 | 0 |
| UNREACHABLE_PROVEN | 70 | 0 |
| NEEDS_GENERATOR | 69 | 0 |
| NEEDS_ORACLE | 0 | 36 |
| SAMPLER_NATIVE_MISMATCH | 18 | 0 |
| EXPERIMENTAL | 10 | 7 |
| BLOCKED_KNOWN_BUG | 3 | 0 |

U = unobserved, O = observed-not-validated.

| Covergroup | U/O | Breakdown | Why hard |
|---|---:|---|---|
| memory_map (136) | 134/2 | 93 harness, 41 UNKNOWN, 2 oracle | Harness-map limits; AMO/LRSC need memory-effect oracle |
| fence_t (68) | 68/0 | 68 generator | Needs PULP generator and PULP-aware oracle (`CAP:151-152`), so status understates it |
| compressed (31) | 31/0 | 28 unreachable, 2 mismatch, 1 generator | c_ebreak needs a trap sample |
| d_ext_conv (26) | 24/2 | 20 unreachable, 4+2 experimental | `bnd_mask` default arm |
| f_ext_conv (23) | 18/5 | 12 unreachable, 6+5 experimental | No operand steering |
| atomic (24) + permission (1) | 25/0 | 12 mismatch, 13 UNKNOWN | ROM/MMIO; ignore-clause conflict |
| interrupt (18) | 12/6 | 6 unreachable, 6 UNKNOWN, 6 oracle | IRQ harness; trap gate; `DEV_074_IRQ_TVAL` |
| exception (14) | 10/4 | 2 unreachable, 8 UNKNOWN, 4 oracle | Trap oracle; DEV_071/074 |
| csr (10) | 7/3 | 4 mismatch, 3 UNKNOWN, 3 oracle | Cache CSR reset read needs PULP oracle |
| fp_ctrl (10) | 0/10 | 10 oracle | ftran 0x800 needs PULP oracle |
| trap_vector (9) | 9/0 | 8 UNKNOWN, 1 unreachable | Trap gate |
| pmp (8) | 8/0 | 4 harness, 3 UNKNOWN, 1 bug | Fault hook; DEV_060 |
| perf (6) | 0/6 | 6 oracle | Counter-aware oracle; WT Spike ISA string omits Zicntr (`CW:369`) |
| privilege (6) | 6/0 | 5 UNKNOWN, 1 unreachable | See finding 3 |
| sv39 (5) | 1/4 | 4 oracle, 1 UNKNOWN | Scoped translation effects |
| extra_isa (2) | 2/0 | 2 bug | ZEXT.H |
| trap_context (2) | 1/1 | 1 UNKNOWN, 1 oracle | Trap gate |

BMC: 0 holes are eligible (`evidence/r5/audit_summary.json` preflight). There are 7 registered properties (`T/cva6_state_proxy_v120.py:137-145`). The FP one is already credited and the TOR/LR one is diagnostic-only (`T/cva6_pmp_formal.py:171`).

Structural block: `CW:395` withholds credit on any trap, exception or interrupt text. Every trap and IRQ bin therefore cannot earn credit through the campaign path.

## 3. Findings that could grant or misstate credit

1. **Over-credit (code contradicts docs).**
   - `apply_feedback` validates every scoped hit in a PASS_SCOPED run, not just the target and not filtered by the oracle queue (`CW:419-424`).
   - The gate compares only PC, opcode, privilege and x/f writes (`CW:334-360`).
   - `README.md:43` and `README_R5_VI.md:15` say the queue withholds credit.
   - `T/test_cva6_hole_analysis.py:66-69` pins the over-crediting behavior.
   - Scenario: a trap-free program writes `mhpmcounter`. Then `cp_hpm_access.machine_write` is validated with no legality check.
   - Hits are also not limited to the compared commit window (`CW:343`, `:354`).
   - No historical wrong credit found: R4 and R5 deltas were 0, and each R6 run's hole hit was its own target.

2. **`fp_mask` over-approximates (`HA:158-159`).** The first arm of `bnd_mask` is treated as `can_emit` for any edge.
   - `SV/d_ext_cov.sv:145-153` and the matching f_ext code send NV to `m[3]`, and `max_in_range` needs exact all-ones with no NV.
   - 2³¹−1 and 2³²−1 are not representable in S; 2⁶³−1 and 2⁶⁴−1 are not representable in S or D (checked numerically).
   - Impossible: `FCVT_{W,WU,L,LU}_S_x_max_in_range`, `FCVT_{L,LU}_D_x_max_in_range`.
   - Assumes FPU NV is correct; not run.
   - True exploration set is 9, not 15. All 6 impossible bins are unobserved, which is consistent.

3. **BLOCKED_KNOWN_BUG (3) is undercounted.** Only `KNOWN_DEV_060` and ZEXT.H map to it (`HA:63-70`).
   - Still UNKNOWN despite ledger failures: `LR_cause4_misaligned`, `LR_cause5_access_fault`, `LR_R_denied`, `unmapped_data_access_fault`.
   - `ECALL_0`, `software_EBREAK_PC` and `interrupt_0` are hit in non-strict mode even with wrong xtval (`SV/exception_cov.sv:133-137,149-160`), so a raw hit does not prove the bin's label. The pinned build's strict state is unverified.
   - The 5 MPRV bins are UNKNOWN. MRET clears MPRV only under `RVH` (`csr_regfile.sv:2035-2040`), and DEV_042 would force WITHHELD (`SV/privilege_cov.sv:93-97`).

4. **SAMPLER_NATIVE_MISMATCH (18) is undercounted.**
   - 26 UNREACHABLE entries also carry that requirement status (25 `cross_c_alu_reg`, 1 ECALL).
   - 3 `cross_atomic_kind_region` entries remain UNKNOWN though their rationale cites the ignore clause (`CAP:101-109`).
   - A likely cause is already in the package: Verilator reports "Unsupported: 'intersect'" (`scope/coverign_review.json` in the C70 ZIP). Not verified per bin.

5. **"PROVEN" is mostly inherited.** 36 labels come from prior TSV dispositions (`HA:282`), and the R5 proofs are token matches (`CAP:129-141`). I hand-checked the source for MRET→M and the `trap_cov.sv:126-133` path. I did not read `cp_vector_mode`. In addition, the 6 FP bins from finding 2 are misclassified in the opposite direction.

6. **R6's +2 is not a checkpoint.**
   - `HA:130` and `T/cva6_wt_planner.py:35` hardcode 1,621.
   - The two bindings stay offered on every campaign, because each campaign restarts at 1,621 (`CW:296-301`).
   - So 1,623 lives only in the R6 run summaries. Any report must avoid double-counting.

7. **`explain` route labels.** R3 DATA rounds record `scope="WT_STAGE_F"` with baseline 1,619 (`CW:479`), so the planner filter drops them from history (`T/cva6_wt_planner.py:115`).

8. **Doc discrepancies.**
   - `README.md:110` says three STATE properties; code has 7.
   - `RUN_HISTORY.md` and `CAMPAIGN_RELEASE.md` stop at stage F.
   - Evidence labels preflight EXPERIMENTAL in R4 and READY in R5.
   - Inventory says c_ebreak is NEEDS_GENERATOR, but `c_ebreak` ran MATCH_SCOPED and the ledger blames the missing raw trap sample (`evidence/WT_BUG_LEDGER_VI.md:75`).
   - The raw hit on `LR_Ronly_allow` (`evidence/r3/tor-lr-comparison.json`, count 1) is still listed as UNOBSERVED because it was not merged.

## 4. R4 and R5 conclusions

**R4:**
- 382 of the 399 were route-less under the old heuristic: 213 UNKNOWN, 97 harness, 68 limit, 3 bug, 1 generator.
- 17 were explorable.
- 2 deterministic rounds gave 0/0 (`evidence/r4/wt_run`).

**R5:**
- UNKNOWN fell from 213 to 89 (+68 generator, +36 oracle, +18 mismatch, +2 unreachable).
- Both arms ran 4 rounds, all PASS_SCOPED, and ended at 1,664/1,621 (`evidence/r5/KET_QUA_WT_R5_VI.md`).
- My recount: all 8 rounds hit 0 of the 399 holes.
- Conclusion: profile exploration is not steering. Classification changed no coverage.

## 5. Next campaign

**No new bin is executable today.**
- DirectedFP binds only `FCVT_D_S` and `FCVT_S_D` (`T/cva6_wt_directed_fp.py:7-10`), both already credited in R6.
- BMC has no eligible target.
- DRVFuzz and Cascade run, but with no steering and 0 hole hits in R5's 8 rounds.
- Under `--wt-evidence` they are not bindings, so EXECUTABLE is refused (`T/cva6_wt_planner.py:227-230`).

Smallest extensions, each requiring new registered code:

1. **Nine reachable FCVT bins via DirectedFP.**
   - Observed: `FCVT_S_WU` zero/min (rs1=0), max (0xFFFFFFFF); `FCVT_S_W` max (0x7FFFFFFF); `FCVT_WU_S` min (+0.25).
   - Unobserved: `FCVT_W_D`, `FCVT_W_S`, `FCVT_L_D`, `FCVT_L_S` min (−2³¹ / −2⁶³).
   - Trap-free, and fflags can be read back. Operands follow from `bnd_mask`; unverified by running.
2. **`cp_access_type.AMO` and `LRSC` at a RAM boundary.** Requires a readback oracle. `ram_amoadd` missed AMO (`evidence/WT_BUG_LEDGER_VI.md:29`).

Fix finding 1 first, or a successful run may mint unintended credits.

## 6. Open ledger items

| Item | History | Current state |
|---|---|---|
| `lr_misaligned`, `lr_pmp_denied`, `lr_pmp_readonly` | Re-audit replay tohost 3/1, DEV_071 (+DEV_060). R3 TOR/LR replay: 20/23 commits, raw count 1, 0 credit (`evidence/r3/tor-lr-comparison.json`). | Open; only LR_Ronly is marked BLOCKED |
| `unmapped_read`, `unmapped_write` | Replay 3/1, no DEV ID; RTL retires despite AXI error | Open; bin UNKNOWN |
| `zext_h`, `compressed_zext_h` | `directed_standard_remaining` 3/1, re-audit same. ZEXTH only appears at `decoder.sv:754`; the `OpcodeOp32` lines I searched showed none. I did not fully confirm the enclosing decode context. | Open; BLOCKED |
| PMP TOR lower-bound lock | Self-check: previous-entry-TOR variant passed, OFF variant failed. Stage B setup failed. Stage C edges passed. Stage D 3/1. `csr_regfile.sv:1642` tests entry `index`'s mode (verified). | Reproduced; no DEV ID |
| `DEV_074_ECALL_TVAL` | Stages C and D rejected. Stage E credited cause/source/target only, with tval excluded. | tval bins unvalidated |
| MPP reserved WARL | Stage D probe; `csr_regfile.sv:1339` whole-value write, no MPP legalization through :1353 (verified). MRET path untested. | Open; bin is mismatch class |
| `DEV_074_EBREAK_TVAL`, C.EBREAK raw sample | `c_ebreak` and `compressed_breakpoint` MATCH_SCOPED with deviation | Not rerun; c_ebreak unobserved |
| FSQRT/FDIV | Only mentioned at `evidence/WT_BUG_LEDGER_VI.md:75`. No test found in the replay summary or `r3_audit_reports`. `evidence_wsl.tar.gz` not opened. | Unverified |

Grep of `BAO_CAO_R6_VI.md` and `README_R6_VI.md` finds no deviation IDs, and no later round re-ran these items (except the R3 replay above).

Missing from the ledger:
- `DEV_074_IRQ_TVAL`, seen across the `directed_standard_irq*` results.
- DEV_042: code-derived only; no run found in `r3_audit_reports`.

Not verified: per-bin Verilator cause, full reasons within each UNKNOWN group, Spike's ftran behavior.