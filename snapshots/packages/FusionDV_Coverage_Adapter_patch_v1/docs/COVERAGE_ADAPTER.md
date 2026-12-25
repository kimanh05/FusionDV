# FusionDV normalized coverage adapter (prototype)

This folder is a **pre-CVA6** component. It accepts **already normalized** per-bin JSON reports; it does not read UCDB/VDB, Verilator native coverage.dat or parse an unspecified mentor SystemVerilog coverage log. A source-specific converter will be required when the actual report is available.

## One atomic bin, one ID

Schema v1 requires fields: `schema_version: 1`, `run_id`, `dut`, `dut_config`, `model_id`, `origin` (`synthetic` or `rtl`), `aggregation` (`cumulative` or `single_run`), `test_result` (`PASS`, `FAIL`, `UNKNOWN`), `bins` array of unique `{id, hits, enabled?}` and `evidence` object. A real RTL report needs `evidence.coverage_file` and `evidence.simulator` as nonblank strings. It is **not independently validated** that these strings reference authentic files; review evidence before any claim.

The 6-bin fixtures in `examples/coverage` are **invented demonstration data** and never measured on the user's CVA6. The example delta 2/6 to 3/6 (+16.67 percentage points) only demonstrates arithmetic and format checking, not FusionDV's experimental efficacy.

- `summary` computes covered bins / all enabled bins. Each `bins[].id` means one individual atomic bin, not a feature containing many bins. Excluded bins must be explicitly marked `enabled:false` and consistently excluded in both snapshots.
- `plan` routes missing bin names to DATA/SEQUENCE/STATE via a **simple string heuristic**; `execution:NOT_RUN` is always returned. No LLM and no verification strategy execution is implied.
- `compare` requires the same DUT, DUT configuration, coverage-model ID, source origin, and exactly the same enabled bin universe, and both reports must be cumulative snapshots with different run IDs. A separate single-run report cannot be directly compared as if it were cumulative; merge actual simulation coverage first with the simulator's supported merge mechanism.
- A regression (previously covered bin now missing) is flagged, as are failing tests. The `closure_claim` is always `NOT_ESTABLISHED` because full closure requires source verification, correctness checks and possible waivers.

## Offline demo commands (Windows PowerShell from FusionDV root)

```powershell
python -m unittest discover -s tests -p test_coverage_adapter.py -v
python tools/coverage_cli.py summary --input examples/coverage/synthetic_baseline.json
python tools/coverage_cli.py plan --input examples/coverage/synthetic_baseline.json
python tools/coverage_cli.py compare --before examples/coverage/synthetic_baseline.json --after examples/coverage/synthetic_after.json --output experiments/coverage_demo/comparison.json
```

The same commands work under Ubuntu WSL with `python3`. Do not confuse this with an actual CVA6 run. No existing FusionDV files are overwritten by this patch (all paths are new).

## Integration once mentor sends RTL coverage

1. Identify which simulator is used, what report format it emits, how the bin IDs match Coverage Matrix COV IDs, and how to merge reports from consecutive passing regressions.
2. Write a **source-specific** converter to emit this JSON contract with `origin: rtl` and matching DUT/config/model identity; do not synthesize events to fill holes.
3. Run `summary`/`plan` to supply missing bins to the Agent. Verify goal type matches backend capability and that generated tests execute on CVA6.
4. Compare two cumulative reports, attaching DUT testcase metadata, PASS/FAIL oracle, logs and time budget before making experimental claims.
5. For fair evaluation, run a fixed baseline vs Agent with the same coverage model, DUT, workload, time budget and independent trials.
