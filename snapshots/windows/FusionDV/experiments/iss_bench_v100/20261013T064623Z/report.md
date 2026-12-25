# FusionDV v1.0 — REAL ISS backend experiment

**These are new, real executions of the v0.9.3 backends. Not DUT functional coverage.**

| Configuration | HIT / valid | HIT rate | 95% Wilson* | Errors/other | Median wall |
|---|---:|---:|---|---:|---:|
| data_p05 | 0/3 | 0.0% | (0.0, 0.5615) | 0 | 2.515s |
| data_p10 | 2/3 | 66.7% | (0.2077, 0.9385) | 0 | 2.86s |
| sequence_hazard | 0/3 | 0.0% | (0.0, 0.5615) | 0 | 12.937s |
| sequence_random | 0/3 | 0.0% | (0.0, 0.5615) | 0 | 11.578s |
| sequence_combined | 0/2 | 0.0% | (0.0, 0.6576) | 1 | 12.0s |

*Intervals are descriptive only and may not have textbook frequentist interpretation with chosen fixed seeds.
DATA p=0.5 and p=1.0 are separate random draws (unpaired); cannot attribute a small difference to policy.
Do not claim these scores reflect AI routing superiority. See the independent planner-only benchmark.
If no SEQUENCE HIT is observed, report it as MISS and investigate generated/retired instructions.
