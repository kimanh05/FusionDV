# FusionDV Coverage Closure Agent v2 — local planner and feedback loop

This is an additive patch for the **Coverage Adapter v1**. It uses the normalized v1 JSON schema, not a simulator-specific parser.

**Scope:** It reads cumulative coverage snapshots, prioritizes supported uncovered goals, proposes one next action per round, ingests a new external snapshot, calculates deltas, and replans. It **does not execute** Arch Test, RISCV-DV, DRVFuzz, CVA6, Verilator or BMCFuzz. Calling it an end-to-end *RTL* demonstration would be incorrect.

## Install (Windows PowerShell)

Extract ZIP directly over the existing `FusionDV` project (after checking paths) or apply its files individually. It only adds three new files: `src/coverage/closure_campaign.py`, `tools/closure_cli.py`, `tests/test_closure_campaign.py` and this README. It does not overwrite `fusiondv.py` or modify the v1 Coverage Adapter.

```powershell
cd C:\Users\kiman\FusionDV
python -m unittest discover -s tests -p test_closure_campaign.py -v
```

## Offline reproducible local demo

```powershell
python tools/closure_cli.py start `
  --baseline examples/coverage/synthetic_baseline.json `
  --session experiments/closure_demo/session.json `
  --budget 3 `
  --policy registry

python tools/closure_cli.py observe `
  --session experiments/closure_demo/session.json `
  --report examples/coverage/synthetic_after.json

python tools/closure_cli.py status `
  --session experiments/closure_demo/session.json
```

At `start`, the planner sees DIV_OVERFLOW and REM_OVERFLOW among the uncovered bins; it proposes **DIV_OVERFLOW / DATA**. At `observe`, a **manually supplied synthetic cumulative report** shows the DIV_OVERFLOW bin increasing from 0 to 1. The next recommendation should be **REM_OVERFLOW / DATA**, since that goal is still uncovered. `CSR_ACCESS` is intentionally marked for manual review because a generic keyword-based route to BMCFuzz has not been proven valid for CVA6.

The session JSON stores state, history, proposed actions, source report snapshots, and a statement that simulator execution and Agent-caused coverage gain are **not established**. It prevents overwrite of existing sessions. To restart, choose a different `--session` pathname.

### Optional Qwen goal selection

Run Ollama locally and pull the model configured for your machine. Then start with `--policy llm`; it selects a goal **only from a verified capability registry** and will reject unsupported choices. It cannot write arbitrary shell commands or claim HIT. When Ollama is unavailable, use `--policy registry`. For an interrupted decision after `observe`, use `python tools/closure_cli.py resume --session <path>`.

### Integrating the real CVA6 verification runner

After mentor provides **CVA6 DUT + SystemVerilog coverage**, implement these external steps:

1. `Arch Test/RISCV-DV` baseline -> compiled program -> actual CVA6 RTL simulation. Require PASS/FAIL and execution evidence.
2. SV monitor or simulator coverage API -> export exact per-bin counts, stable bin IDs, model ID, DUT config, cumulative-merge policy, and paths to native coverage artifacts.
3. Normalize source data into the v1 Adapter JSON schema (`origin="rtl"`) with `evidence.coverage_file` and `evidence.simulator`; **verify the original source evidence separately**. This schema alone is not proof of DUT execution.
4. `closure_cli start` with baseline report, then use pending plan to drive the real generator/testbench through a controlled runner.
5. Only when a **new, valid cumulative RTL report** exists, call `closure_cli observe` and compare delta; inspect exact newly hit bins and test validity.

For credible results compare rule/LLM against fixed baselines at identical target DUT/configuration, bin universe, test budget, and wall-clock limits. Report the generated/executed testcase IDs, seeds, test PASS/FAIL, RTL coverage before/after, and planning/runtime separately. A coverage increase caused by extra tests alone does not prove that an AI policy is better than a deterministic baseline.

## Output statuses

- `AWAITING_REPORT`: action recommendation available; **not run**.
- `DECIDING`: latest external report accepted; next LLM selection incomplete. Run `resume`.
- `BUDGET_EXHAUSTED`: no more rounds within requested budget.
- `REVIEW_REMAINING_HOLES`: remaining holes were unsupported or exhausted their retry quota.
- `MANUAL_REVIEW`: only uncovered bins with no validated strategy mapping remain.
- `NO_HOLES`: all enabled bins already have positive hits, not automatically DUT sign-off.

Do not claim `CLOSED`, `HIT on CVA6`, or `coverage improved by FusionDV` solely from a v2 report. `observed_delta_percentage_points` is a before/after *reported* difference only.
