# FusionDV v0.9.2 — Safe organization & SEQUENCE pipeline

## What this package does

- `tools/organize_fusiondv.py`: scans the Windows project root, then optionally moves only root-level docs and images into `docs/` / `assets/`, creating `PROJECT_INDEX.md` and an undo journal. Does **not** move active Python, YAML, `.venv`, or `benchmarks_v08` results.
- `tools/sequence_pipeline_v092.py`: invokes the **existing** `fusiondv_sequence_v091.py` adapter, which calls **original RISCV-DV PyFlow**, then calls official RISC-V GCC, Spike, and the existing `LW_ADD_ADJACENT_RAW` checker, saving diagnostic JSON. ISS-level only.
- `fusiondv_sequence_v091.py` must remain at project root for the default import path. Existing scripts are left unchanged.

## Install on Windows

Extract this ZIP **into** `C:\Users\kiman\FusionDV\` so that a `tools` directory appears, **without deleting any existing files**.

PowerShell:

```powershell
cd C:\Users\kiman\FusionDV
python .\tools\organize_fusiondv.py scan
python .\tools\organize_fusiondv.py apply
Get-Content .\PROJECT_INDEX.md
```

Undo: locate the journal inside `.fusiondv\organize_*.json`, then:

```powershell
python .\tools\organize_fusiondv.py undo --journal ".\.fusiondv\organize_YYYYMMDDTHHMMSSZ.json"
```

## Run SEQUENCE on WSL2

First reuse the already-successful seed 42 to test the new pipeline (ELF and trace will be reused if present):

```bash
python3 /mnt/c/Users/kiman/FusionDV/tools/sequence_pipeline_v092.py resume \
 --out "$HOME/fusiondv-iss-v09/sequence_smoke_v091_seed42"
```

Then run a new end-to-end PyFlow → GCC → Spike → checker sequence test:

```bash
python3 /mnt/c/Users/kiman/FusionDV/tools/sequence_pipeline_v092.py run \
 --seed 43 --profile hazard --instr-cnt 300 --hazard-ratio 4 \
 --out "$HOME/fusiondv-iss-v09/sequence_pipeline_v092_seed43"
```

Results are written into `feedback/sequence_feedback_v092.json` (new run) or `fusiondv_v092/sequence_feedback_v092.json` (resume). Status `MISS` is legitimate evidence, not software failure.

## What is NOT implemented

- Not original SimFuzz and not BMCFuzz.
- Does not yet connect a SEQUENCE backend to the Qwen router; we need the actual `fusiondv_agent_v07.py` and `fusiondv_drvfuzz_adapter.py` source to preserve existing APIs safely.
- Does not measure actual DUT/CVA6 functional coverage.

The organizer **deliberately leaves active scripts in the root** to avoid breaking existing relative imports and demo commands. After inspecting the project inventory, migrate active scripts with compatibility entry points as a separate reviewed step.
