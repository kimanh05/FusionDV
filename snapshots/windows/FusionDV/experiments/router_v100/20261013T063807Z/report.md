# FusionDV v1.0 — Router-only baseline evaluation

**Not DUT functional coverage. No backend was executed.**

Goals: 5 (4 DATA, 1 SEQUENCE), repeats: 10.

| Policy | Correct routes | Strict accuracy | 95% Wilson (descriptive) | Median planner | Errors |
|---|---:|---:|---|---:|---:|
| always_data | 40/50 | 80.0% | 0.67–0.89 | 0.0s | 0 |
| registry | 50/50 | 100.0% | 0.93–1.00 | 0.0s | 0 |
| llm | 50/50 | 100.0% | 0.93–1.00 | 10.369s | 0 |

## Interpretation
Matching the expected strategy on this five-goal task does not demonstrate intelligent coverage closure.
Rule/registry can achieve 100% on this small taxonomy. The point is validating the real Qwen route output and its latency.
Compare actual coverage HIT and elapsed time separately in `benchmark_iss_v100.py`; do not combine their rates.
The five goal definitions are fixed, so repeats do not constitute independent unseen examples.
