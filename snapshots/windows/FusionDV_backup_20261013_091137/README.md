# FusionDV v0.3 — real Spike ISS multi-goal experiment

**Scope:** Windows Python/Ollama Qwen3 strategy selection -> WSL2 Python worker -> GNU cross-compiler -> **real Spike ISS** -> commit trace -> condition check and independent ISA expected-result check -> JSONL history. This project **does not** execute Viettel DUT RTL, read its coverage databases, run a UVM simulator, or invoke `riscv-dv`. It uses public, deliberately defined directed ISS goals.

## Included

- `fusiondv_iss_harness.py` — Windows, requires `requests` and running Ollama with `qwen3:4b-instruct`
- `fusiondv_iss_worker.py` — Ubuntu WSL2, Python standard library + pre-installed `riscv64-unknown-elf-gcc` + Spike
- `fusiondv_iss_goals.json` — 8 reproducible goals (6 DATA, 2 SEQUENCE)
- `tests/test_worker.py` — code-level unit tests for RISC-V reference arithmetic, template generation and commit-trace parsing

Nothing changes the previously working `fusiondv_spike_v01.py` or `spike_adapter.py`.

## Installation

Extract **all 3 project files together** into `C:\Users\kiman\FusionDV` (or another Windows directory on a drive WSL mounts at `/mnt/<drive>/`). Windows-to-WSL script path is computed automatically.

The worker expects Spike at `~/riscv-tools/install/bin/spike` in Ubuntu, as in your tested setup. The cross-compiler must be on Ubuntu's `$PATH`.

Run in **PowerShell Windows**, not inside Ubuntu:

```powershell
cd C:\Users\kiman\FusionDV
.\.venv\Scripts\python.exe fusiondv_iss_harness.py --goal G001
.\.venv\Scripts\python.exe fusiondv_iss_harness.py --goal all
```

To exercise a genuine **MISS -> HIT loop**, run this optional **negative-control demonstration**:

```powershell
.\.venv\Scripts\python.exe fusiondv_iss_harness.py --goal G001 --probe-first
```

**Important:** `--probe-first` deliberately forces a non-targeted initial stimulus. That initial MISS is **an intentionally controlled probe**, not proof of Agent learning, nor evidence that data-sensitive strategy performs poorly. In a later attempt the Agent is asked to choose targeted stimulus in response to actual trace feedback. It might choose incorrectly; this will be visible in the log. Do not use this mode to claim performance gain.

If Qwen/Ollama unavailable, use a deterministic **rule baseline**:

```powershell
.\.venv\Scripts\python.exe fusiondv_iss_harness.py --goal all --router rule
```

Or exercise negative-control without an LLM:

```powershell
.\.venv\Scripts\python.exe fusiondv_iss_harness.py --goal G007 --router rule --probe-first
```

## Status labels

- `HIT` — RISC-V ISS trace contained the *user-defined* goal condition **and** local ISA-oriented register checks passed.
- `MISS` — relevant condition not found in ISS trace; does not mean DUT failed.
- `FAIL` — observed commit data contradicted the local reference check; requires inspection. This is NOT automatically a DUT bug.
- `ERROR` — compilation, simulation, bridge, or parsing failed; never count as MISS/HIT.

## Key artifacts

- Windows `run_history_iss_v03.jsonl` — includes timestamps, tool/mode decision and full trace feedback.
- Ubuntu `/home/kiman/fusiondv-iss-v03/runs/<run-id>/<goal-id>/attempt_01/program.S`
- Same directory: `program.elf`, `linker.ld`, `commits.trace`

## Constraints and integrity

- `--seed` varies harmless instruction padding only, **not fake probability of HIT**. Repeating targeted smoke tests with many seeds cannot show coverage closure improvements.
- `--probe-first` creates a deliberate negative control. The Harness records both Agent-selected mode and actually executed mode; it never misattributes that override to the LLM.
- There is NO actual UVM functional covergroup, UVM scoreboard, DUT vs Spike co-simulation, CSR/hart trap initialization, multi-tool handoff, or ISA-spec completeness guarantee.
- `reference_strategy` is excluded from the LLM prompt; however the goal descriptions are transparent and the dataset is small/easy. Do not interpret high accuracy as generalization.
- `oracle_pass` checks a limited set of expected ISA outcomes on Spike itself. It tests the test/checker path, NOT RTL correctness.
- Do not transfer confidential server files, DUT RTL or internal coverage data to the personal machine without authorization.

## Optional sanity unit tests

In Ubuntu WSL, `cd /mnt/c/Users/kiman/FusionDV` then:

```bash
python3 -m unittest discover -s tests -p test_worker.py -v
```
