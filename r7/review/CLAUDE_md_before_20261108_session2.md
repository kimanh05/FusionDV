# CLAUDE.md — FusionDV R7 research workspace

This file is the entry point for every Claude session on this project. Read it fully before acting.
Workspace root: `/home/kiman/fusiondv-r7-wip` (Ubuntu WSL, distro `Ubuntu`, user `kiman`). Not a git repository.
Start sessions from this directory (`cd ~/fusiondv-r7-wip && claude`) so this file loads and relative paths work.
Open in VS Code: from a WSL shell `code /home/kiman/fusiondv-r7-wip`; from Windows `code --remote wsl+Ubuntu /home/kiman/fusiondv-r7-wip`
(or VS Code → "WSL: Open Folder in WSL…" → `/home/kiman/fusiondv-r7-wip`).
The user writes in Vietnamese; reports for the user are written in Vietnamese and saved in this workspace.

## 1. Research goal and questions

FusionDV = **AI-agent-based adaptive verification** for the CVA6 RISC-V core. After traditional verification
(arch tests, directed tests, constrained random) saturates, FusionDV analyses the remaining coverage holes, Known Issues
and run history, and **orchestrates three existing techniques with their own algorithms**:
DRVFuzz (DATA), Cascade (SEQUENCE), BMC (STATE). This is "Direction A — AI-based backend orchestration" (confirmed by
the user on 2026-11-08). Questions:
1. Does AI orchestration give measurable benefit over single backends and over non-AI schedulers (round-robin, UCB)
   in validated coverage, bug finding, time and resources?
2. How to keep the agent's better per-testcase choices while cutting its decision overhead (Hybrid UCB + Claude)?
3. How to use each backend's native workflow best (Mode A generator-only vs Mode B native end-to-end)?
FusionDV must show the value of AI orchestration of verification techniques, not that Claude can write tests.

## 2. Architecture (current code)

```
checkpoint (validated/observed sets) → hole routing (registry capabilities, oracle classes, Known Issues)
  → planner: Claude | UCB | round-robin | fixed | (Hybrid)  — chooses backend + supported knobs + attempts
  → adapter → backend's own generator (DRVFuzz generate / Cascade descriptor / BMC proxy witness)
  → common validator: CVA6 WT Verilator DUT + Spike + per-bin oracle → credit_bins → feedback → planner
```
- Planners never write instructions or operands. Seeds come from an explicit schedule `seed_for(campaign_seed, backend, k)`
  (common random numbers), never from LLM text.
- Main code (`fusiondv-cva6-integration-v110/tools/`):
  - `fusiondv_orchestrate.py` — campaign loop, planners, routing, wall budget (includes agent time), events.
  - `fusiondv_backends.py` — adapters, knob validation (`KnobError`), seed schedule, `bmc_available`.
  - `fusiondv_checkpoints.py` — R7 and E0 checkpoints (pins; E0 re-derived and compared on every load).
  - `cascade_cva6_handoff_v2.py` — upstream Cascade generation with descriptor from env.
  - `test_fusiondv_orchestrate.py` — 13 tests proving decisions reach the tools.
  - Reused pinned R7 code: `cva6_campaign_wt.py` (`replay`, `evaluate_round`, `credit_bins`), `cva6_oracle.py`,
    `cva6_state_proxy_v120.py`, `cva6_generators_v116.py`, `cva6_agent.py` (`claude_code_choose`).
- Capability registry: `fusiondv-cva6-integration-v110/configs/backend_capabilities.json` (knobs, ranges, defaults,
  upstream file:line evidence, unsupported controls, routing). Keep it truthful; add evidence for every change.

## 3. Roles

| Component | Role | Status |
|---|---|---|
| Claude agent | Planner: backend, knobs, attempts (1–10) or STOP `NO_BACKEND_SUPPORTS_TARGET` | `claude -p` (claude-opus-5-5, effort high by default), no fallback; one retry on invalid knobs |
| DRVFuzz | DATA: random straight-line programs + SDModel boundary operands | Mode A via `generate` |
| Cascade | SEQUENCE: seeded programs with entangled control/data flow | Mode A via handoff v2 |
| BMC proxy | STATE: SMT witness for 7 registered module-level covers (`yosys-smtbmc -t 2`) | **Not BMCFuzz**; E0 has 3 open targets, R7 has 0 |
| DirectedFP | LLM-authored FCVT template tests (`cva6_wt_directed_fp.py`) | Reference only, label `LLM_DIRECTED`; never a main backend |
| UCB / round-robin | Non-AI baselines (discounted UCB γ=0.9 on reward per second) | in `fusiondv_orchestrate.py` |
| riscv-dv PyFlow | Constrained-random reference arm | 3/5 tests fail generation here; not a VCS regression |

## 4. Backend knobs and limits (verified in code; see registry)

- **DRVFuzz**: `profile` GENERAL | FP_CONVERSIONS (FusionDV patch `fp_conversions_only`, 16 fcvt int↔FP),
  `sdmodel`, `sdmodel_probability`, `insts_per_extension` (≤36 for GENERAL: CVA6 port keeps .text below tohost
  0x80001000, data from 0x80002000 — `impls/cva6/config.rs:95-115`), `csr_groups` (GENERAL only).
  No seed (`rand::rng()`), no opcode weights/operands/coverage target, no branches/system instructions, no A, M-mode only.
  ~2 s per testcase.
- **Cascade**: `nmax_bbs` 1–99, `memsize` 32768–1048575, `max_num_instructions` (binds only if nmax_bbs omitted),
  `no_dependency_bias`. `authorize_privileges` UNSUPPORTED here (needs Cascade's own design profiling,
  `common/profiledesign.py`). No RVC (cfg `rv64g`), no AMO, fsqrt/fdiv/fcvt.d.s/fcvt.s.d/fcvt.wu.d weight 0 on cva6.
  ~4–6 s per testcase.
- **BMC proxy**: knob `target` only (registered, auto-eligible, open, preflight OK). Depth/solver fixed.
- Mode B (native end-to-end) audit: see `r7/bench/modeb/` and the latest report; do not claim a native mode works
  unless it ran end to end.

## 5. Environment

- DUT: CVA6 PULP v1.0.0 `cv64a6_imafdc_sv39`, write-through dcache, 8 PMP, single issue.
  Binary `riscv-tools/cva6-pulp-v1.0.0/work-ver-wt-r7/Variane_native_signature` sha `62842db5…` (also
  `r7/build/out-r7/`). Verilator 5.053 in `riscv-tools/oss-cad-suite/bin` (not on PATH; DUT is prebuilt).
- Reference: Spike 1.1.1-dev `riscv-tools/cva6-pulp-v1.0.0/work-ver-wt/spike` sha `0b7024c8…`,
  `--isa=rv64gc_zba_zbb_zbs_zbc_zicsr_zifencei --pmpregions=8`.
- GCC: `/usr/bin/riscv64-unknown-elf-gcc` 13.2.0. Python 3.12 (system and `.venv/`). Cascade: `riscv-tools/cascade-venv`.
  riscv-dv: `~/riscv-tools/riscv-dv` + `~/riscv-tools/dvvenv`. Plots: `r7/bench/.venv-plot` (matplotlib).
- Machine: 16 logical CPUs, 7 GB RAM. Run benchmarks with pinned cores (`taskset`, 2 cores/arm) and ≤6 concurrent arms.
- No VCS: UVM/VCS testlists cannot run. Baselines rely on arch tests + directed tests; R7 is not a VCS constrained-random result.

## 6. Where things are

| What | Path |
|---|---|
| FusionDV source (R7 copy) | `fusiondv-cva6-integration-v110/` (tools/, configs/, src/, tests/, docs/) |
| Original pre-R6 repo (do not edit) | `/home/kiman/fusiondv-cva6-integration-v110` |
| R6 takeover copy (do not edit) | `/home/kiman/fusiondv-r6-20261106` |
| Checkpoints | `fusiondv-cva6-integration-v110/configs/wt_r7_checkpoint.json`, `wt_scope_r7.json`; `r7/bench/checkpoint_e0.json` |
| R7 audit (replays, ledger, provenance) | `r7/audit/`, `r7/audit_result/credit_ledger.json`, `r7/provenance/credit_provenance.json` |
| Knowledge / Known Issues | `r7/knowledge/known_issues.json`, `dut_profile.json`; agent file `configs/wt_dut_knowledge.json` |
| Benchmarks | `r7/bench/` (run_bench.py, triage_bench.py, analyze_bench.py, build_checkpoint_e0.py) |
| Benchmark runs | `r7/bench/runs/<phase>/<checkpoint>/<arm>/seed<k>/` (main1 = 6.9 GB) |
| Analysis + plots | `r7/bench/analysis/<phase>/` (tables.md, metrics.json, *.png) |
| FPU triage | `r7/triage/fpu/` |
| Reviews / session artifacts | `r7/review/` |
| Reports (Vietnamese) | `BAO_CAO_*.md` at root (latest: `BAO_CAO_FUSIONDV_ORCHESTRATION_VI.md`, `BAO_CAO_DINH_HUONG_FUSIONDV_VI.md`) |
| Older evidence | `evidence/` (R2–R6 runs, Stage F, C70), `runs/` |

## 7. Commands

```bash
cd ~/fusiondv-r7-wip
python3 check_r7_offline.py                                   # R6 2020/1664/1623, R7 1539, DUT/Spike pins
cd fusiondv-cva6-integration-v110/tools && python3 -m unittest test_fusiondv_orchestrate      # 13 tests, ~30 s
cd fusiondv-cva6-integration-v110/tools && ../../.venv/bin/python -m unittest discover -p 'test_*.py'   # full tools suite (350)
cd fusiondv-cva6-integration-v110 && PYTHONPATH=src/oracles:src/core:. python3 -m unittest discover -s tests  # 77
python3 r7/bench/build_checkpoint_e0.py                       # E0 = 1935/812/621
python3 fusiondv-cva6-integration-v110/tools/fusiondv_orchestrate.py --arm ucb --checkpoint E0 --seed 1 --seconds 60 --out <new dir>
python3 r7/bench/run_bench.py --phase <name> --checkpoints E0 R7 --seeds 2 3 4 --seconds 600 --arms claude drvfuzz cascade bmc round_robin ucb
python3 r7/bench/triage_bench.py <phase>
r7/bench/.venv-plot/bin/python r7/bench/analyze_bench.py <phase>
```
Note: some legacy tests write `result.json` into the original repo's `experiments/cva6_closure/round1h/` (hard-coded path).

## 8. Known Issues and Viettel vs open-source

- Mentor Known Issues (from the user, 2026-11-08): COV-042 (MRET/SRET keep MPRV, RVH=0), COV-017/071 (LR faults use store
  causes 6/7/15), COV-060 (LR checked as write by PMP), COV-074 (xtval = instruction on ECALL/EBREAK), COV-082/083/084
  (debug; no native bins), COV-044 (stvec vectored not 256B-aligned; bins validated with aligned base),
  COV-065 (non-canonical VA → access fault on fetch AND load/store per RTL; the mentor text says fetch only).
  15 bins in the 1935 denominator are blocked by them and stay in the denominator (KNOWN_RTL_ISSUE).
- Verified on the open-source DUT during R7/benchmarks: KI-074, KI-DIVSQRT-RM (div/sqrt RDN/RUP/RMM swapped, RMM truncates),
  KI-DIVSQRT-BOX (FSQRT.S ignores NaN-boxing), KI-FCVT-NV (NV on exact INT_MIN), KI-MPP2 (mstatus.MPP=2 kept; triggered by
  the DRVFuzz port prologue → TEMPLATE), KI-ZEXTH, KI-PMP-TOR. Suspected: SI-DIVSQRT-FLAGS. Full list: `r7/knowledge/known_issues.json`.
- Viettel CVA6 vs this open-source DUT (`dut_profile.json`): different core config identity, PMP 16 vs 8, issue 2 vs 1,
  WB vs WT cache, memory map/UART, `apb_timer` external IRQ only, ZEXT.H behaviour, custom CSR 0x7C2 only on DUT,
  HPM event encodings; Spike lacks Zicond/Zcb. Do not present UNVERIFIED rows as facts.

## 9. Evidence rules

- **Validated bin**: hit in a run whose gate is PASS_SCOPED (DUT completed, Spike completed, COMMIT_FLOW pass, no non-TVAL
  deviation) AND every oracle class the bin needs (`wt_oracle_classes.json`) is PASS/VACUOUS (`cva6_oracle.unmet` empty).
  Observed-only hits never count as validated. MICROARCH/SAMPLER_ONLY bins cannot be validated (no reference).
- **Benchmark bins are measurements, not credit.** Nothing from `r7/bench` is merged into the R7 ledger without the user.
- **Bug counting** (`r7/bench/triage_bench.py`): first divergence per run only; monitor DEV_* ids separate; attribution needs
  explicit evidence (rm, boxing, operand value, cause pair, CSR field, encoding); wrapper code → TEMPLATE; report three numbers
  separately (verified KI, suspected KI, RTL candidates). `NEW_BUG_CONFIRMED` only with independent evidence (exact IEEE
  reference or spec rule + RTL root cause) and no overlap with a known issue root cause.
- Every claim in a report needs a file/run path. Mark INFERRED vs VERIFIED. Report failures and skipped steps.

## 10. Do not change without explicit user approval

RTL; the R7 denominator (1935), checkpoint (1664/1539), 85 pending bins, scope/exclusions (`wt_scope_r7.json`);
oracle tables and boot baseline; DUT/Spike binaries and pins; R6 copy and original repo; upstream tool sources
(`riscv-tools/*`); `evidence/`. Do not merge DirectedFP +4 or benchmark bins into credit. Never delete benchmark data
(`r7/bench/runs`) — propose archiving instead. Status-only requests mean read-only. Do not tune experiments toward Claude;
fix thresholds/configs on development data before final runs.

## 11. State (2026-11-08) and next steps

Done: R7 audit (1539 proven, 85 pending), scope 1935, direction audit (`BAO_CAO_DINH_HUONG_FUSIONDV_VI.md`), Direction A
orchestration + 13 tests, E0 checkpoint, pilot1 (seed 1, dev only), main1 (E0/R7 × seeds 2–4 × 6 arms × 600 s):
multi-backend ≈ +15% over best single backend at E0; Claude ≈ UCB/RR on wall time (agent 36–42% of budget) but best
per testcase (1.75 vs 0.88–1.0); at R7 ≤5 bins (incl. all 4 former DirectedFP bins, reached by backends); no new bug
confirmed; FPU candidates under triage (`r7/triage/fpu/`). Claude cost $8.02 for main1.
Next (2026-11-08 request): Mode B native audit/implementation, Hybrid UCB+Claude, FPU triage reproducers, pilot,
extended benchmark (5 seeds × 30 min), later long-term (10 seeds × 60 min). E0 is a reconstructed checkpoint — always say so.

## 12. DirectedFP rule

DirectedFP stays a separate `LLM_DIRECTED` reference. Never route main experiments through it, never use it as a fallback,
never let Claude author operands/instructions for the main arms, and never replace DRVFuzz/Cascade/BMC algorithms with
FusionDV-written generators without telling the user that this changes the research direction.
