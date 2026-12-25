# FusionDV v1.0 — Router-only baseline evaluation

**Not DUT functional coverage. No backend was executed.**

Goals: 5 (4 DATA, 1 SEQUENCE), repeats: 2.

| Policy | Correct routes | Strict accuracy | 95% Wilson (descriptive) | Median planner | Errors |
|---|---:|---:|---|---:|---:|
| always_data | 8/10 | 80.0% | 0.49–0.94 | 0.0s | 0 |
| registry | 10/10 | 100.0% | 0.72–1.00 | 0.0s | 0 |
| llm | 10/10 | 100.0% | 0.72–1.00 | 10.538s | 0 |

## Interpretation
Matching the expected strategy on this five-goal task does not demonstrate intelligent coverage closure.
Rule/registry can achieve 100% on this small taxonomy. The point is validating the real Qwen route output and its latency.
Compare actual coverage HIT and elapsed time separately in `benchmark_iss_v100.py`; do not combine their rates.
The five goal definitions are fixed, so repeats do not constitute independent unseen examples.
