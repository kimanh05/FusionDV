# FusionDV R6 audit: execution backends and DUT/oracle

Read-only. Nothing was run except SHA recomputation, `strings`, and `tar -xO`.

Paths:
- `T=/home/kiman/fusiondv-r6-20261106/fusiondv-cva6-integration-v110/tools`
- `C=/home/kiman/fusiondv-r6-20261106/riscv-tools/cva6-pulp-v1.0.0`
- `E=/home/kiman/fusiondv-r6-20261106/evidence`

## 1. ACTION goal to backend

The real R6 driver is `T/cva6_campaign_wt.py`, which is not on your list. The orchestrator and adapter are the legacy 2275-bin path.

| Goal / action | Backend | What runs |
|---|---|---|
| DATA `EXPLORE_M_GENERATOR` | DRVFuzz | `DRVFuzz[-wt-fp] generate --config … --riscv-impl cva6 --isa rv64 --run-dir …` plus `--sdmodel` in WT mode (`cva6_generators_v116.py:58-61`) |
| SEQUENCE `EXPLORE_SEQUENCE_CASCADE` | Cascade | `cascade_cva6_handoff_v1.py`: 64 KiB, 8 BBs, `authorize_privileges=False` (`:275-281`). The final block is replaced and tohost=0x80004000 (`:105-166`). Then a Spike check (`cva6_cascade_release.py:36-39`) |
| STATE `EXPLORE_STATE_BMC` | Module BMC | yosys-slang, then `yosys-smtbmc -s z3 -c -t 2`, witness, ELF, replay (`cva6_state_proxy_v120.py:326-333`). 7 properties (`:137-145`); TOR-LR is diagnostic (`cva6_pmp_formal.py:163,171`). `full_core_bmc=false`; not BMCFuzz |
| `DIRECTED_WT_FP` (no goal) | DirectedFP | Fixed +1.5 FCVT.D.S / FCVT.S.D (`cva6_wt_directed_fp.py:7-10`). Only reachable through `--wt-evidence` |

**Operand control:**
- **DRVFuzz:** none. `command()` receives no target. Boundary values come from probabilistic SDModel (`main.rs:1424-1443`). No seed exists (`rand::rng()`), so replay needs the stored ELF. The WT TOML disables M/S CSRs. The profile states "no exact-bin guarantee".
- **Cascade:** seed only; no opcode, operand, privilege or MMIO control. `sequence_candidate` claims `cg_compressed.*` (`cva6_wt_capabilities.py:29-30`), while `cfg.json` has `-march=rv64g`. Whether the handoff emits RVC is unverified.
- **BMC:** operands are solver-chosen, but only for the 7 registered predicates in narrow search domains.
- **DirectedFP:** one constant operand, two bins.

## 2. Binaries, flags, coverage

**DUT.** `C/work-ver-wt/Variane_native_signature`, SHA `bd86…` (`campaign:32,42`), recomputed OK. Command (`:366-368`):
`--seed=20261028 --max-cycles=N +debug_disable=1 <elf> +tohost_addr=<hex> +time_out=N`, with cwd = the round directory.
- The legacy `C/work-ver-cov/Variane_testharness` is a different binary and universe.
- `E/cva6-historical-verilator-command.txt` describes `work-ver-cov` only (`--coverage-user`, `-DPRELOAD=1`, no sampler defines).
- The WT build command and `Variane_testharness__ALL.a` are not shipped. `pins.json` only pins them. The TB source hash `02fc4a…` matches.
- Verilator 5.052 appears only in text (bridge, command path). It was not confirmed from the WT binary.

**Spike.** `C/work-ver-wt/spike` 1.1.1-dev, SHA `0b70…`. Command (`:369-370`):
`-l --log-commits --isa=rv64gc_zba_zbb_zbs_zbc_zicsr_zifencei --pmpregions=8 <elf>`.
- No `-m` and no `--pc`, so memory is the default. The help string says 2048 MiB; the base is the Spike default and was not run.
- No DUT SoC map is configured.
- A second Spike, `riscv-tools/install/bin/spike` (SHA `6679…`), does the Cascade precheck with `--isa=rv64gc --pc=0x80000000` (`cascade_release:36`).
- Config has Zcb and Zicond enabled (`cv64a6_imafdc_sv39_config_pkg.sv:24,29`), and the WT Spike ISA omits them. Inferred, not run: those opcodes trap in Spike, so they can never pass the gate.

**GCC.**
- DirectedFP: `-march=rv64imafd_zicsr -mabi=lp64 -nostdlib -nostartfiles -Wl,--no-relax -Wl,--build-id=none -T` (`:72-73`). Taken from PATH, unpinned.
- STATE: `/usr/bin/riscv64-unknown-elf-gcc`, march `rv64im`, `rv64ima_zicsr` or `rv64imafd_zicsr`, plus `-Wl,--discard-all` (`proxy:306-307`). Pinned.
- DRVFuzz builds internally (`build_elf.rs`); its tools are only checked with `which` (`runner:48-49`).

**.dat to bins.** The TB writes `logs/round1b/coverage_smoke.dat` (`ariane_tb_native_signature.cpp:403`). `native()` keeps `t==covergroup` and uses field `h` as the bin id (`campaign:55-68`). Exact metadata keys must equal the checkpoint (`:385`). Hits are `count>0` (`:387`), filtered by scope. Scope is 2219 native bins minus 199 excluded = 2020. The legacy path uses `read_covergroups` and `fingerprint`, and is stricter (it raises on non-covergroup records).

## 3. RTL vs Spike: the "strict gate"

The active gate is `gate()` (`campaign:358-360`), not `cva6_differential_gate.py`. No production code imports that module.

`read_commits` (`:334-355`):
- Normalises to one row per commit: `{pc, opcode (masked to 16 bits if compressed), privilege, writes}`.
- `writes` holds GPR/FPR values, excluding x0.
- Starts at the first pc 0x80000000.
- Stops at the first `mem <tohost> <data>` store, inclusive, and returns that data.

PASS requires all of:
- DUT `*** SUCCESS ***`
- Spike rc 0
- Non-empty `rtl == ref` (exact ordered equality)
- `first_tohost == [1,1]`
- No `\b(trap|exception|interrupt)\b` in the whole trace or `spike.log` (`:395`)
- `deviation_review != REVIEW_REQUIRED`
- For STATE: RVFI replay works and the target is hit
- For DirectedFP: the target is hit (`:399-409`)

The commit count is only recorded as `commits=[n,m]`. It is enforced implicitly by list equality. R6 shows `[17,17]`, first tohost `[1,1]`.

**Not compared:** CSR values, fflags, store address/data, load address, trap cause/tval, any internal state. They matter only if a later read reaches a GPR. `cva6_campaign_wt.py:335` cites `mentor_fp_check_20261104.py`, which is not in the release.

## 4. Samplers

`C/src/cov/*`:
- `cva6_cov_bind.sv` binds `cva6_cov_top` into `cva6`.
- `cva6_cov_top.sv` is the tap, with `cva6_cov_if`/`pkg`.
- There are 26 `*_cov.sv` files and 38 covergroups (README), compiled through `cva6_cov.f`.

The bind is passive and README says no RTL is edited. The default "scenario" mode hits the bin when the scenario occurs, even when behaviour deviates, and raises `dev_note` (`cva6_cov_pkg.sv:295-303`). R6 logs confirm `scenario mode`.

Gaps:
- Nothing binds SV hashes to the compiled binary. README:74 says rebuild is unverified, and proxy pins only check source files.
- `strings` found no `wt_dcache` in the binary, so its WT status rests on the source config (`DcacheType=WT`, 8 PMP; `:70,74`) plus the bug-ledger claim. I found no shipped dependency file.
- `src/cov/README` targets a 16-PMP config, which conflicts with 8 PMP.
- The default sampler memory map is VtCPU: UART 0x1002_0000, RAM 256 MiB (`cov_pkg:154-180`). `ariane_soc_pkg` has UART 0x1000_0000. Whether the WT build set `CVA6_COV_ARIANE_SOC_MAP` is unverified, and the legacy command does not. This directly affects `memory_map_cov` semantics.

## 5. STATE preflight

Your error comes from `cva6_state_proxy_v120.py:199-204`. `TOOLS=ROOT.parent/riscv-tools` (`fusiondv_release_paths.py:5`), and `cva6_state_proxy_v120.json` has 53 pins. In R6, 43 are OK and these 10 are MISSING under `riscv-tools/oss-cad-suite/`:
- `bin/yosys`, `bin/yosys-smtbmc`, `bin/z3`
- `share/yosys/plugins/slang.so`
- `libexec/yosys`, `libexec/yosys-smtbmc`, `libexec/yosys-witness`, `libexec/yosys-filterlib`, `libexec/yosys-abc`, `libexec/z3`

Only the first failure is reported.

- All 10 match byte-for-byte at `/home/kiman/riscv-tools/oss-cad-suite` (recomputed). `oss-cad-suite-linux-x64-20261013.tgz` also sits there; it was not hash-compared to the official release.
- Other checked pins pass: `/usr/bin` gcc/as/ld/readelf/nm, 31+ sampler files, `branch_unit`, `ariane_pkg`, `PMP_PINS` and `FP_CAST_PINS` (13/13 OK).
- `wt=True` skips `Variane_testharness` and the bridge (`:200`), and the WT sim is pinned only at replay.
- Symlinks are not rejected here (`:202`, unlike v118). Do not point `FUSIONDV_TOOLS_ROOT` at the host root, because that moves `CVA6`.
- Library directories under oss-cad-suite are not pinned.

## 6. What can execute

| Backend | Default `campaign` | `--post-r3 --wt-evidence` (R6) |
|---|---|---|
| DRVFuzz | Pins OK (both profiles), executable | Not executable: route only, no binding (`campaign:288-309`, `planner:227-230`) |
| Cascade | 116/116 pins OK, registry SHA OK, executable | Not executable: same |
| DirectedFP | Not offered | Executable, 2 targets. R6 ran both: 1664/1621 to 1664/1623 in both arms. Now exhausted |
| BMC | Blocked until OSS is present | Property-gated: 6 auto-eligible (`auto_eligible`), hole must list STATE. Not exercised in R6 evidence |

- With R6 evidence mode and no OSS, nothing remains executable once DirectedFP is spent. Rounds become `ENHANCEMENT_PLAN`.
- Profile-only or dead in R6:
  - v118 serdiv: `execution_ready=False`, `serdiv.sv` missing.
  - pyflow: 5038 pins missing.
  - v119 and v118 replay.
  - `cva6_dut_worker_v115.py` is used only as a library. Its CLI needs a plan file absent from the release.
- The legacy orchestrator needs a live Qwen plan. `C/logs/round1b` is absent and the adapter does not create it (`adapter:213`). Runtime outcome unverified.

## 7. Deviations

There is no unified ledger. The layers are:

1. **Sampler.** `dev_note` for 11 IDs, 3 printed per ID, summary at `final`.
2. **`cva6_deviation.parse`** (`:5-35`). Any event, nonzero summary, conflict, or diagnostic regex hit gives `REVIEW_REQUIRED`. Campaign withholds validation, but observed is still credited.
3. **`known_issues_v1.json`.** `REPORT_ONLY_NO_AUTOMATIC_COVERAGE_EXCLUSION`, empty `mapped_bin_ids`. Read only by experience memory. The WT gate ignores it.
4. **`LIMITATIONS`** in `cva6_hole_analysis.py:62-69`. `KNOWN_DEV_060` / `KNOWN_ZEXT_H…` become `BLOCKED_KNOWN_BUG`, which removes routes.
5. **`E/WT_BUG_LEDGER_VI.md`.** A manual narrative, including a tval-deviation allowance outside this gate.

`has_differential_failure` is used only by legacy feedback.

## Coverage-credit risks, most severe first

1. **Run-wide validation** (`campaign:421-424`). A PASS validates every hit bin in the run, not the target. That includes bins depending on CSR, flags, stores or microarchitecture that the gate does not check. The code's own text says "commit equality alone does not validate trap or internal state" (`cva6_wt_capabilities.py:163`). Cascade has no `capture_fflags`, so FP-boundary bins can validate with unchecked flags (inferred from the code).
2. **Coverage window exceeds the comparison window.** Hits include boot ROM commits at 0x10000 and anything after first tohost, which the gate never compares.
3. **Observed credit ignores the gate** (`:421`). Any DUT-completed run credits observed, including WITHHELD runs with traps or deviations. Check this is the intended meaning of "observed".
4. **Checkpoint includes manual credit.** The ledger states 14 bins came from an RTL-trace oracle, and +3 were allowed under `DEV_074_ECALL_TVAL`. So `validated` is not uniformly strict-gate. `checkpoint()` hash-checks but does not re-derive these.
5. **Missing monitor equals clean.** No summary line gives `NO_MATCH…`, because `parse` does not require one (`:31`). Not reachable on the pinned binary, since the TB always calls `final`.
6. **RTL-only trap detection is weak.** The tracer logs a trap only when `valid=0` (`rvfi_tracer.sv:93-106`). Spike's log covers most cases, and commit divergence catches others.

## Latent bugs and discrepancies

- **Docs vs code on BMC targets.** `REPORT_STATE_V120_VI.md:4`, guide:639 and profile `targets` say one target. Code has 7. Non-JALR properties live in unpinned Python, recorded only in `campaign_config.source_sha256`. `candidate()` says `execution_ready=False` for an executable action (`:211`). `README_cva6_state_v118:20` says STATE is unavailable.
- **`execution_runner.main:82-83`.** It maps a copy of the profile, then executes the unmapped `/home/kiman/...` path.
- **`cva6_state_bmc_v118.preflight` and `cva6_state_replay_v118:61`.** They use host paths without `runtime_path`, so they can pass against the host rather than the release.
- **`cva6_cascade_backend_v117.py`.** It lacks `runtime_profile` but is still imported by the benchmarks. Guide:567 names it, while the generators use `cva6_cascade_release`.
- **`deviation.py:12`.** The regex accepts `strict`, but the sampler prints `SPEC_STRICT` (`cov_pkg:345-346`). A strict build would always be reviewed. Fails closed.
- **Diagnostic regex** (`:21`) also scans the TB success line containing the ELF path. An out directory with `error` or `dev1` would WITHHOLD spuriously. By code reading, not run.
- **`read_commits`** misses tohost writes with `rd≠0` such as AMO (`rvfi_tracer:77-84`). Fails closed.
- **`validate_dut`** hard-codes the JALR target (`proxy:398-402`); legacy only.
- **Runner profiles** declare `dut_execution: UNSUPPORTED`, yet the campaign replays their ELFs.
- **`cva6_differential_gate.py`** differs from `gate()`: no privilege, no compressed mask, trap fields. Its "never authorizes coverage" docstring does not describe the code that actually grants credit.