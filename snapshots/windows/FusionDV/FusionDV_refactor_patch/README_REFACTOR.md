# FusionDV refactor patch — v0.9.x structure cleanup

This bundle is based on the **seven actual Python files** in `FusionDV_core_review.zip`.

## What changes

- Main entrypoint becomes **`fusiondv.py`**, with `benchmark`, `agent`, `sequence`, `trace`, `route`, `doctor` commands.
- Source code is moved to `src/agent`, `src/backends/data`, `src/backends/sequence`, `src/oracles`, `benchmarks`, and one historical `benchmark.py` to `archive/legacy`.
- The `ROOT` path in the active Agent and Benchmark modules is adjusted to point to the project root, keeping existing `run_history_pipeline_v05.jsonl`, `run_history_fusiondv_v07.jsonl`, `runs_v07/`, `benchmarks_v08/` where they are.
- Agent WSL commands point to the relocated adapter, checker, and legacy worker.
- The DRVFuzz adapter's default checker path is no longer hard-coded to a specific Windows account; it resolves from its own file location.
- **No generator algorithm, oracle condition, or benchmark calculation is changed.**

## Safe installation (Windows PowerShell)

1. Extract this archive **into the existing** `C:\Users\kiman\FusionDV` folder. This should create `FusionDV_refactor_patch/`, not replace your existing files.
2. From PowerShell:

```powershell
cd C:\Users\kiman\FusionDV
python .\FusionDV_refactor_patch\install.py --plan
```

3. Read the output; if no `BLOCKED` entries, apply:

```powershell
python .\FusionDV_refactor_patch\install.py --apply
python .\fusiondv.py doctor
python .\fusiondv.py benchmark --trials 1 --budget 2 --policies fixed_on --fixed-prob 1.0
```

4. Optional Qwen smoke test (Ollama running with the configured model):

```powershell
python .\fusiondv.py benchmark --trials 1 --budget 2 --policies llm
```

## Sequence on WSL

The original 0.9.1 sequence generator is unchanged except relocated:

```bash
python3 /mnt/c/Users/kiman/FusionDV/fusiondv.py sequence --help
python3 /mnt/c/Users/kiman/FusionDV/fusiondv.py sequence check-trace \
  --trace "$HOME/fusiondv-iss-v09/sequence_smoke_v091_seed42/asm_test/fusiondv_sequence_hazard_test_0.spike.trace"
```

These commands can be run in a WSL Python environment with standard library dependencies. Goal `LW_ADD_ADJACENT_RAW` previously remained MISS; this patch does not force it to HIT.

## How to demonstrate backend routing (selection only)

```powershell
python .\fusiondv.py route --goal DIV_OVERFLOW
python .\fusiondv.py route --goal LW_ADD_ADJACENT_RAW
```

**`route` is deterministic classification. It does not call Qwen or execute the SEQUENCE backend.** Qwen v0.7's actual tool offers remain DRVFuzz and optional legacy directed DIV/REM, not SimFuzz. Multi-backend tool-calling by an LLM is the next development step.

## Important caveats

- This patch does not change the source files in your old folders by merely extracting the ZIP. Nothing changes until `--apply`.
- `--apply` blocks if source file checksums differ from your uploaded copies; this protects newer local edits.
- It makes a timestamped backup **outside** the project root containing existing root files and any previous `src/` copies it replaces. It writes a migration manifest.
- Your historical `benchmark.py` is a v0.1 prototype; its old CSV output paths are not migrated. Existing CSV files remain where they are.
- Legacy tests from earlier versions may import modules by old root paths and should be reviewed before moving/activating them.
- `doctor` verifies the file layout only, not full execution.
- Benchmark remains stochastic and ISS-only. DUT functional coverage is not measured.
- Source code from the **full machine** (other than the seven files in ZIP) has not been inspected. Auxiliary files and tool locations must be validated in your environment.
