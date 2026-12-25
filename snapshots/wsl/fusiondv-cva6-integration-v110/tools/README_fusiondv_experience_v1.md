# FusionDV Experience Memory v1 + coverage planner v1.13

Files:
- `fusiondv_experience_memory_v1.py`: historical evidence collector (Python stdlib only)
- `cva6_coverage_plan_v113.py`: planner building on v1.12, consuming the collector's compact context. It still relies on `src/coverage/coverage_adapter.py` in the working FusionDV source and optionally Windows Ollama.

Deploy both files to `~/fusiondv-cva6-integration-v110/tools/`.

```bash
export CVA6="$HOME/riscv-tools/cva6-pulp-v1.0.0"
export FUSION="$HOME/fusiondv-cva6-integration-v110"
export DRV_WORKTREE="$HOME/riscv-tools/DRVFuzz-cva6-rv64imafdc"
cd "$FUSION"
python3 tools/fusiondv_experience_memory_v1.py collect \
  --cva6-root "$CVA6" --fusion-root "$FUSION" \
  --drv-root "$DRV_WORKTREE" \
  --out experiments/cva6_closure/experience_memory_v1.json \
  --context-out experiments/cva6_closure/experience_context_v1.json
python3 tools/cva6_coverage_plan_v113.py \
  --report "$CVA6/logs/round1f/bridge/round1f_coverage.json" \
  --feedback "experiments/cva6_closure/round1f/coverage_feedback.json" \
  --experience "experiments/cva6_closure/experience_context_v1.json" \
  --out experiments/cva6_closure/qwen_plan_round1g_with_history.json \
  --llm --model qwen3:4b-instruct --llm-timeout 120
```

Evidence policy: indexes relevant round1* artifacts, absolute path, size and SHA256 where file <=64 MiB; embeds all cumulative native RTL coverage bin hits and diffs; reads prior Qwen plans and confirmed feedback; scans available logs for DUT completion and deviation markers. Sources remain at their original disk paths, not reproduced in full. Plan-only does not imply execution; tohost completion does not imply Spike-DUT architectural equivalence. No model weights are trained. Run collector again after each verified round; audit warnings. Aborted scans do not produce new memory outputs.

Validated with a synthetic repository/file fixture: test extraction of native coverage, round deltas, target feedback, capability evidence, plan history, and fail-closed rejection when planner memory is stale. This does not substitute for running on the user's actual local workspace.
