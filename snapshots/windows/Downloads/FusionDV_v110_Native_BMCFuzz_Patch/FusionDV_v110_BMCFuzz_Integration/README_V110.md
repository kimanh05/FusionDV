# FusionDV v1.1 — Native BMCFuzz STATE integration (research prototype)

## Critical distinction

| FusionDV branch | Actual external tool | Current evidence scope |
|---|---|---|
| DATA | **Original DRVFuzz** + own adapter | Spike ISS goals; not DUT functional coverage |
| SEQUENCE | **Original RISCV-DV PyFlow** + own assembly/trace pipeline | Spike ISS trace; **NOT original SimFuzz** |
| STATE | **Original ISCAS BMCFuzz**, cloned separately and executed only if environment is ready | RTL/DUT formal + fuzz infrastructure; **NOT demonstrated on user's machine yet** |

Original BMCFuzz: https://github.com/iscas-versys/BMCFuzz . Original project explicitly evaluated `rocket`, `boom`, `nutshell` and uses `BMCFuzz.py --fuzz --cpu <cpu> --cover-type toggle|line`. Native execution **requires its own DUT RTL, NOOP_HOME emulator and formal dependencies**. CVA6 **not supported out of the box**. The tool modifies BMCFuzz and NOOP working trees; run in an isolated working copy. This adapter does not install or build that enormous hardware environment.

Original SimFuzz: https://github.com/has2lab/SimFuzz still states source code is coming soon (checked 2026-10-13). We have NOT integrated original SimFuzz.

## One-time installation — Windows PowerShell

Unzip the `FusionDV_v110_BMCFuzz_Integration` **folder** into `C:\Users\kiman\FusionDV`. Use:

```powershell
cd C:\Users\kiman\FusionDV
.\.venv\Scripts\Activate.ps1
python .\FusionDV_v110_BMCFuzz_Integration\install.py --plan
python .\FusionDV_v110_BMCFuzz_Integration\install.py --apply
python -m unittest discover -s tests -p test_v110.py -v
python fusiondv.py verify-v11
```

Installer is additive; does not edit pre-existing v1.0 source, v0.8 benchmarks, or result files. It updates the `fusiondv.py` command registry after backing it up to an external timestamped folder. `--plan` is non-destructive, `--apply` blocks collisions if contents differ.

## One-command integrated test

`verify-v11` checks the unit tests, all 3 registry routes, and BMC readiness without launching native formal. For real Qwen routing and ISS backend execution in the same run:

```powershell
python fusiondv.py verify-v11 --with-llm --with-iss
```

This records `experiments/integration_v110/.../integration_report.json` plus logs. BMC doctor can legitimately return `NOT_CONFIGURED`; **no BMC native execution or RTL coverage is claimed**. Run native separately only after RTL/formal setup.

## Three-strategy planning smoke (NO backend executed)

```powershell
python fusiondv.py agent-v11 --goal DIV_OVERFLOW --policy registry --plan-only
python fusiondv.py agent-v11 --goal LW_ADD_ADJACENT_RAW --policy registry --plan-only
python fusiondv.py agent-v11 --goal RTL_TOGGLE_COVERAGE --policy registry --plan-only

# Qwen local via Ollama (real planner call, no BMC hardware required)
python fusiondv.py agent-v11 --goal RTL_TOGGLE_COVERAGE --policy llm --plan-only
```

`RTL_TOGGLE_COVERAGE` is a **generic goal FAMILY for routing**. It is NOT a concrete mapped CSR/netlist toggle bin and is NOT accepted as a coverage hit without RTL signal evidence.

## Verify the native BMCFuzz dependency

From **Ubuntu WSL**, independently install **original BMCFuzz**:

```bash
cd ~/riscv-tools
git clone --recurse-submodules https://github.com/iscas-versys/BMCFuzz.git
```

This only fetches sources. Building BMCFuzz is much more work and needs an integrated processor emulator, formal engines, the supported DUT's generated RTL, the upstream `SetInitValues` preparatory files, and corresponding corpus, tools and environment. **Do not presume a clone equals an executable verification setup**. Follow BMCFuzz source scripts and mentor-provided toolchain to set up a compatible Rocket/BOOM/NutShell environment.

Once you have a real NOOP_HOME directory (e.g., `/home/kiman/NOOP` only if that is its actual path), check:

```powershell
python fusiondv.py bmc plan --cpu rocket --cover-type toggle
python fusiondv.py bmc doctor --repo /home/kiman/riscv-tools/BMCFuzz --noop-home /home/kiman/ACTUAL_NOOP_PATH --cpu rocket --cover-type toggle
```

`doctor` checks required file presence, not whether formal/RTL simulation actually works. If NOOP_HOME has not yet been built, omit `--noop-home` to get an explicit `NOT_CONFIGURED` diagnosis without side effects:

```powershell
python fusiondv.py bmc doctor
```

Native **real** BMCFuzz run **only after full setup** (can modify its own repository and NOOP workspace; timeout is a hard upper limit, not an expected completion time):

```powershell
python fusiondv.py bmc run --enable-native --repo /home/kiman/riscv-tools/BMCFuzz --noop-home /home/kiman/ACTUAL_NOOP_PATH --cpu rocket --cover-type toggle --timeout 600
```

Same native execution routed through Qwen (strict validation; if LLM chooses wrong tool, `ROUTE_REJECTED`):

```powershell
python fusiondv.py agent-v11 --goal RTL_TOGGLE_COVERAGE --policy llm --enable-native --bmc-repo /home/kiman/riscv-tools/BMCFuzz --noop-home /home/kiman/ACTUAL_NOOP_PATH --cpu rocket --cover-type toggle --native-timeout 600
```

**Do NOT execute --enable-native before installing and verifying all BMCFuzz formal/RTL dependencies.** Running without `--enable-native` must return `NOT_RUN` and NEVER launch upstream.

A native return code 0 is recorded `COMPLETED_UNVERIFIED`: it is not interpreted as an RTL toggle coverage HIT, proof of property or evidence of a CVA6 test. For such claims, integrate evidence parsing: design/version, signal/bin IDs, executed DUT, formal depth, before/after coverage, trace/counterexample hashes. This is required for meaningful evaluation.

## Qwen three-branch routing comparison

```powershell
python fusiondv.py bench-router-v11 --repeats 2 --policies always_data registry llm
```

Creates `experiments/router_v110/.../report.md`, `summary.json`, `decisions.csv`. No real backends execute in this benchmark. Six goal IDs: 4 DATA, 1 SEQUENCE, 1 STATE. `always_data` expected baseline 4/6 (66.7%). `registry` is an oracle lookup so trivially reaches 6/6. Repeating six labels is NOT independent novel examples. Do not mix scores with v1.0 five-goal router experiment.

## What the current user's 10-seed logs actually reveal

- SEQUENCE RAW checker observed 0 RAW pairs across all profiles.
- `retired_lw` was almost always 0; some runs retire `lw` once, but no adjacent dependent ADD.
- One RISCV-DV generated `c.swsp a7,5(sp)` (illegal compressed store offset); other failures were generator exit=1 and Spike timeout 30s.
- These issues should be fixed separately by changing sequence generation/checker, NOT by claiming that BMCFuzz makes them pass.

## Mentor report: four distinct proof levels

1. Software unit tests pass (does NOT prove backend works).
2. Three-backend router real Qwen decisions and measured decision latency (does NOT prove coverage).
3. DATA + SEQUENCE true ISS execution and trace evidence (not RTL/DUT functional coverage).
4. STATE native BMCFuzz **only after** hardware dependencies are ready, with independently verified RTL coverage and/or counterexample (not yet established).

Keep v0.8 and v1.0 historical reports unchanged. For scientific comparisons, use matched workload, matched budget, stable DUT/ISA/tool versions, report ERROR/TIMEOUT, and include LLM latency. Do not mark BMC 'HIT' based on successful process exit.
