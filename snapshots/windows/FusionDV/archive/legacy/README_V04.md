# FusionDV v0.4 — real RISCV-DV `pyflow` backend (experimental)

## What is actually implemented?

- **Backend 1 — Directed Spike ISS** (`--backend directed`): calls the existing tested FusionDV v0.3 Python harness and Spike worker. Real Spike trace-based user-defined goals, not DUT coverage.
- **Backend 2 — RISCV-DV upstream `pyflow`** (`--backend riscv-dv`): calls RISCV-DV's **own `run.py`** from WSL2, not a Python mock or custom Assembly template. This upstream generator backend requires the official RISCV-DV git checkout and Python dependencies.
- `--check`: no installation changes; checks repository and Python modules.
- `--generate`: runs upstream RISCV-DV to produce actual `.S`. Reports `GENERATED` **only if an isolated new output folder contains nonempty `.S` files**.
- `--run-iss`: attempts upstream generator + GCC + Spike (`--steps gen,gcc_compile,iss_sim`); explicitly reports whether real Spike logs were located. **Neither output claims a coverage bin HIT.**
- `--agent-route`: Qwen3 or keyword rule chooses DATA/SEQUENCE, then selects a **generic upstream test name**, not necessarily targeting the exact requested corner case. This is integration wiring, not goal closure.
- **STATE / BMC is NOT integrated.** DRVFuzz/SimFuzz/BMCFuzz research engines are not included. A real RISCV-DV generator is different from those engines.

This code has unit/synthetic-stub tests in this delivery, but **has not been run on your WSL2 installation of RISCV-DV**. Upstream `pyflow` may have compatibility problems (including Python 3.12), which we will diagnose from its own logs.

## Files to copy to Windows

Add these files beside your existing `fusiondv_iss_harness.py`, `fusiondv_iss_worker.py`, and `fusiondv_iss_goals.json` in `C:\Users\kiman\FusionDV`:

- `fusiondv_v04.py`: Windows CLI / WSL bridge / backend router
- `fusiondv_riscvdv_pyflow.py`: WSL upstream RISCV-DV runner

The old v0.3 files are not overwritten. The zip contains only the new v0.4 files plus README and unit tests.

## Step 1 — Check current Ubuntu dependencies

From Windows PowerShell:

```powershell
.\.venv\Scripts\python.exe fusiondv_v04.py --check
```

If the repository or `pyvsc` is missing, it will list `false` prerequisites; this is normal before setup. It does not download packages or invent files.

## Step 2 — Set up PUBLIC upstream RISCV-DV in Ubuntu WSL2

Open Ubuntu (`wsl -d Ubuntu`) and enter:

```bash
mkdir -p ~/riscv-tools
# If already cloned, do NOT clone again:
[ -f ~/riscv-tools/riscv-dv/run.py ] || git clone https://github.com/chipsalliance/riscv-dv.git ~/riscv-tools/riscv-dv
sudo apt install -y python3-venv
python3 -m venv ~/riscv-tools/dvvenv
source ~/riscv-tools/dvvenv/bin/activate
python -m pip install --upgrade pip
python -m pip install -r ~/riscv-tools/riscv-dv/requirements.txt
python -m pip install pyvsc
```

If any `pip` error occurs, stop and share that message. Avoid installing Python dependencies into system Python with `--break-system-packages`.

## Step 3 — Check RISCV-DV using the virtual environment

Return to Windows PowerShell (`exit` in Ubuntu). Run:

```powershell
.\.venv\Scripts\python.exe fusiondv_v04.py --check --wsl-python /home/kiman/riscv-tools/dvvenv/bin/python
```

Expected when complete: `status: READY_FOR_GENERATION`. This does **not** mean generation has succeeded yet.

## Step 4 — Actually invoke the RISCV-DV generator

```powershell
.\.venv\Scripts\python.exe fusiondv_v04.py --generate --wsl-python /home/kiman/riscv-tools/dvvenv/bin/python --seed 42
```

The tool calls upstream equivalent of:

```
python run.py --target rv64imc --simulator pyflow --test riscv_arithmetic_basic_test --iterations 1 --seed 42 --steps gen --output <new_work_folder>
```

A successful result reports `status: GENERATED`, `assembly_count >= 1`, full paths and SHA256 hashes. A failed one reports `ERROR` and the `driver_log` path; **do not mark generation successful**.

Optional step after generation works:

```powershell
.\.venv\Scripts\python.exe fusiondv_v04.py --run-iss --wsl-python /home/kiman/riscv-tools/dvvenv/bin/python --seed 43
```

This tries the upstream RISCV-DV GCC + Spike path. It is separate from the tested v0.3 custom Spike flow. Logs should be checked before drawing conclusions.

Optional experimental Agent route (after dependencies work):

```powershell
.\.venv\Scripts\python.exe fusiondv_v04.py --generate --agent-route --goal G007 --wsl-python /home/kiman/riscv-tools/dvvenv/bin/python
```

`--agent-route` only chooses between generic RISCV-DV test lists. It does not imply the specific RAW bin was reached.

## Evidence / saved outputs

- Windows `run_history_v04.jsonl`
- Ubuntu `~/fusiondv-iss-v04/riscvdv-runs/<timestamp_run-id>/`
- `fusiondv_driver.log`, `fusiondv_result.json` (on upstream invocation)
- `asm_test/*.S` if the genuine upstream generator created such files

## Known limitations and dependencies

- Standard RISCV-DV SystemVerilog/UVM generator generally requires a compatible simulator (e.g. Questa), **but RISCV-DV has a separate `pyflow` backend in `run.py`**. It is worth testing; upstream Python flow may be incompatible with current Python versions and need fixes or a supported environment. Do not assume it works before the real `.S` is generated.
- `GENERATED` != ISS execution != DUT functional coverage. Even successful Spike logs do not establish RTL coverage closure.
- Generic arithmetic/ISA random tests will not reliably hit exact 64-bit corner operand combinations. The next iteration must supply targeted constraints or directed streams and verify trace hits.
- Do not move company/internal RTL, coverage DB, or simulator licenses to a personal machine without explicit authorization.

## Sources

- https://github.com/chipsalliance/riscv-dv
- https://github.com/chipsalliance/riscv-dv/blob/master/run.py
- https://github.com/chipsalliance/riscv-dv/blob/master/yaml/simulator.yaml

## Unit tests (no WSL required)

```powershell
.\.venv\Scripts\python.exe -m unittest discover -s tests_v04 -v
```
