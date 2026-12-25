# FusionDV v1.0 — REAL ISS backend experiment

**These are new, real executions of the v0.9.3 backends. Not DUT functional coverage.**

| Configuration | HIT / valid | HIT rate | 95% Wilson* | Errors/other | Median wall |
|---|---:|---:|---|---:|---:|
| data_p05 | 3/10 | 30.0% | (0.1078, 0.6032) | 0 | 2.453s |
| data_p10 | 7/10 | 70.0% | (0.3968, 0.8922) | 0 | 2.359s |
| sequence_hazard | 0/10 | 0.0% | (0.0, 0.2775) | 0 | 10.812s |
| sequence_random | 0/8 | 0.0% | (0.0, 0.3244) | 2 | 10.68s |
| sequence_combined | 0/8 | 0.0% | (0.0, 0.3244) | 2 | 12.367s |

*Intervals are descriptive only and may not have textbook frequentist interpretation with chosen fixed seeds.
DATA p=0.5 and p=1.0 are separate random draws (unpaired); cannot attribute a small difference to policy.
Do not claim these scores reflect AI routing superiority. See the independent planner-only benchmark.
If no SEQUENCE HIT is observed, report it as MISS and investigate generated/retired instructions.
