# FusionDV v0.8 — DRVFuzz ISS Benchmark

Requested: 5 independent trials/policy; budget <= 2 new DRVFuzz executions/trial.

| Policy | Valid / done | Errors | 4/4 (valid) | 95% CI | Mean calls | Mean end-to-end (s) | Mean checked ISA |
|---|---|---|---|---|---|---|---|
| fixed_off | 5 / 5 | 0 | 0.0% | 0.0% / 43.5% | 2 | 4.02 | 21.20 |
| fixed_on | 5 / 5 | 0 | 60.0% | 23.1% / 88.2% | 1.80 | 3.04 | 23.40 |
| rule | 5 / 5 | 0 | 60.0% | 23.1% / 88.2% | 1.60 | 2.77 | 17.60 |
| llm | 5 / 5 | 0 | 100.0% | 56.5% / 100.0% | 1.20 | 11.26 | 15.20 |

**Scope:** Four oracle-checked ISS trace conditions on Spike; NOT DUT functional coverage.
All policies start from the same historical RISCV-DV v0.5 baseline ISS result.
A goal HIT may be accumulated across separate Spike executions.
'4/4' means all four conditions were observed in the suite, not one DUT run.
DRVFuzz RNG seed cannot currently be controlled; trials are unpaired random samples.
SDModel probability is injection probability, not probability of goal closure.
Valid-rate excludes error trials; count errors separately. Wilson 95% intervals are descriptive only.
Results are preliminary when N is small; overlapping CIs are not a formal policy superiority test.

## Baseline

```json
{
  "DIV_OVERFLOW": "MISS",
  "DIV_BY_ZERO_NONZERO": "HIT",
  "REM_OVERFLOW": "MISS",
  "REM_BY_ZERO_NEGATIVE": "HIT"
}
```
