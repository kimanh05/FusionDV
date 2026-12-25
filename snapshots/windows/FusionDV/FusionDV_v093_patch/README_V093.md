# FusionDV v0.9.3 — Unified ISS Backend Interface

This additive patch was prepared from the seven original scripts in `FusionDV_core_review.zip` and the verified v0.9 refactor launcher. **It does not change the v0.8 benchmark, the DRVFuzz adapter, the original RISCV-DV generator, or historical results.**

## What is new

* Adds `python fusiondv.py execute ...`: a single entry point to execute a *specific* ISS-level goal using the appropriate real backend.
* DATA (4 DIV/REM goals): reuse v0.7 `run_drvfuzz` exactly, including the tohost completion check and original independent ISA checker. Runs from **Windows PowerShell** through the existing WSL adapter.
* SEQUENCE (`LW_ADD_ADJACENT_RAW`): use original RISCV-DV PyFlow through `tools/sequence_pipeline_v093.py`, then GCC, Spike and the v0.9.1 trace checker. Works from Windows through WSL; native WSL can run the sequence pipeline directly.
* A unified `experiments/runs_v093/<run_id>/result.json` includes status, actual plan, feedback, timings, measured scope and references to original artifacts. Stop early on HIT, or after budget is exhausted.
* `--dry-run` previews deterministic routing without invoking any tool.
* Fixed/rule policies work for both goal families. `--policy llm` is supported **only for DATA parameter selection** by existing Qwen Agent. It does not select between backends. SEQUENCE LLM policy is explicitly rejected to avoid implying unsupported capability.

## Installation (PowerShell)

Extract `FusionDV_v093_patch` into the **existing** `C:\Users\kiman\FusionDV` folder. Run:

```powershell
cd C:\Users\kiman\FusionDV
python .\FusionDV_v093_patch\install.py --plan
python .\FusionDV_v093_patch\install.py --apply
python .\fusiondv.py execute --goal DIV_OVERFLOW --dry-run
python .\fusiondv.py execute --goal LW_ADD_ADJACENT_RAW --dry-run
python -m unittest discover -s tests -p test_v093.py -v
```

Installer adds **three new files** and inserts one command registration into `fusiondv.py`. It creates a timestamped backup of the original launcher outside the project, checks for conflicting filenames, and rolls back on an unsuccessful dry-run. Existing source, project data and benchmark reports stay where they are.

## Real execution

DATA (Windows PowerShell, requires DRVFuzz, Spike and WSL):

```powershell
python .\fusiondv.py execute --goal DIV_OVERFLOW --policy fixed --fixed-prob 1.0 --budget 1
```

SEQUENCE (Windows PowerShell, requires your already-tested RISCV-DV, GCC and Spike in Ubuntu WSL):

```powershell
python .\fusiondv.py execute --goal LW_ADD_ADJACENT_RAW --policy fixed --profile hazard --seed 43 --budget 1
```

SEQUENCE (WSL native, optional):

```bash
python3 /mnt/c/Users/kiman/FusionDV/tools/sequence_pipeline_v093.py run \
  --run-id smoke_seed43 --seed 43 --profile hazard
```

**Do not use an already-existing `run-id`** for a new PyFlow run; the pipeline intentionally refuses to overwrite non-empty output folders.

Optional fixed-policy adaptive *rule* baseline:

```powershell
python .\fusiondv.py execute --goal DIV_OVERFLOW --policy rule --budget 2
python .\fusiondv.py execute --goal LW_ADD_ADJACENT_RAW --policy rule --budget 2
```

For DATA Qwen parameters, the old benchmark remains stable:

```powershell
python .\fusiondv.py benchmark --trials 1 --budget 2 --policies llm
```

`execute` also supports `--policy llm` for DATA only: it calls the existing Qwen SDModel planner, not a new multi-backend selector.

## Meaning of results

`HIT`: selected goal observed and checked in Spike according to the backend-specific ISA/trace checker.
`MISS`: goal not observed, even though execution completed normally.
`OBSERVED_UNVERIFIED` or `UNVERIFIED`: trace includes an event but cannot certify it; **not a HIT**.
`FAIL` / `ERROR`: checker inconsistency or execution error; not a coverage success.

No current result measures DUT/RTL functional coverage. SEQUENCE uses RISCV-DV, **not SimFuzz**. STATE/BMCFuzz remains unimplemented. Existing DATA goal ID is monitoring metadata and does not constrain DRVFuzz's generator.

`run` command performs deterministic backend selection from a hard-coded registry; that is a valid multi-backend *execution interface*, **not LLM multi-strategy orchestration**. A future step is a bounded, separately benchmarked Qwen backend-selection policy, after each backend is validated and supplied with relevant test goals.

## Testing notes

The patch has Python-only tests for routing, non-execution dry-runs and invalid LLM/SEQUENCE combinations. Passing those tests does **not** validate the two real backends on your machine. Use the real commands above to confirm end-to-end behavior.
