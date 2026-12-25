# E1 Python Directed Coverage Generator — CVA6 (local, no simulator license)

A reproducible **non-Agent baseline**, independent from FusionDV. Python constructs self-checking
RISC-V assembly (`.S`) from parameterized scenarios; GCC builds ELF, Spike and the
CVA6 Verilator binary execute it, then Python reads the RTL functional coverage.

**No PyFlow, SystemVerilog/UVM, Questa, or Xcelium is required.**

## 1. Install into the WSL project

Download the ZIP from ChatGPT into Windows Downloads. Run in WSL:

```bash
mkdir -p "$HOME/fusiondv-cva6-integration-v110/tools"
unzip -o "/mnt/c/Users/kiman/Downloads/E1_Python_Directed_Generator_v2.zip" \
  -d "$HOME/fusiondv-cva6-integration-v110/tools"
```

If your Windows username/download folder is different, adjust that path.

## 2. Generate first without running hardware

```bash
source "$HOME/riscv-tools/dvvenv/bin/activate"
python3 "$HOME/fusiondv-cva6-integration-v110/tools/e1_directed_starter/run_e1.py" \
  --families csr,memory --count 4 --seed 20261029
```

## 3. Build ELF, run Spike and RTL, collect coverage

```bash
source "$HOME/riscv-tools/dvvenv/bin/activate"
python3 "$HOME/fusiondv-cva6-integration-v110/tools/e1_directed_starter/run_e1.py" \
  --families csr,memory --count 4 --seed 20261029 --execute
```

For optional trap generation using deliberately invalid opcodes:

```bash
python3 "$HOME/fusiondv-cva6-integration-v110/tools/e1_directed_starter/run_e1.py" \
  --families illegal --count 2 --seed 20261030 --execute
```

The output is in:
`~/fusiondv-cva6-integration-v110/experiments/e1_python_directed/E1_<timestamp>_seed<seed>/`.
Each case preserves `.S`, `.elf`, `compile.log`, `spike.log`, `rtl.log`, and
available RTL coverage `.dat`. Every run also has `manifest.json`,
`inventory.csv`, and `summary.json`.

## What the results mean

- `rtl_self_check=PASS`: CVA6 reached `tohost=1` and the harness reported
  `*** SUCCESS *** (tohost = 0)` with process return code 0.
- `spike_self_check=PASS_EXIT0`: Spike exited successfully for the **same ELF**.
  This independently checks the directed program, but is **not** a per-instruction
  RVFI-vs-Spike trace diff.
- `DEVIATION_REVIEW_REQUIRED`: RTL signaled a known or new deviation;
  review it rather than counting the test as clean.
- `unique_candidate_new_bins_dual_selfcheck_no_deviation`: only RTL-observed new
  bins from tests that passed both self-checks and showed no deviation.
  These are *candidates*, not fully trace-validated, and they are **not merged**.
- E0 stays **unchanged**; its historical 856/2275 bin baseline is not claimed
  to have uniform Spike verification.

## Research fairness / evaluation

Keep `E0` frozen, use E1 as a **manual-rule-based Python generator** baseline;
compare FusionDV against an agent-free version of **the same available backends**
under equal time/compute/test budgets. Do not train or tune FusionDV using E1
results if they are meant to be held-out evaluation results.

The five families (`csr`, `memory`, `illegal`, `atomic`, `branch`) are a **starter**. They
cannot cover all CVA6 privilege, PMP, VM, interrupt, WFI, performance, and debug bins.
The generator intentionally does not claim to implement those without the needed
trap/page-table/interrupt harness mechanisms.

## Generator families

- `csr`: safe writable `mscratch` operations and readonly probes of M-mode CSRs.
- `memory`: aligned signed/unsigned byte, halfword, word, doubleword access.
- `illegal`: deliberate illegal instruction, trap handler validates `mcause/mepc`.
- `atomic`: RV64 A-extension AMO arithmetic/logic/min/max and LR/SC, 32/64 bit.
- `branch`: signed/unsigned conditional branches with deterministic outcome checks.

Use `--count 10` to exercise every Atomic operation at least once; `--count 20`
includes 32-bit and 64-bit variants. Not every run will increase RTL coverage.
Do not count failing/deviating tests as accepted evidence. Baseline E0 is hashed
before/after an E1 execution and the hash check is saved in `summary.json`.

## Test/validate locally

```bash
python3 -m unittest discover -s \
  "$HOME/fusiondv-cva6-integration-v110/tools/e1_directed_starter/tests" -v
```
