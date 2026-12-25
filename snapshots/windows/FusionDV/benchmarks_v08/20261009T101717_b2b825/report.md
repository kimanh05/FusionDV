# FusionDV v0.8 — DRVFuzz ISS Benchmark

Requested: 30 independent trials/policy; budget <= 2 new DRVFuzz executions/trial.

| Policy | Valid / done | Errors | 4/4 (valid) | 95% CI | Mean calls | Mean end-to-end (s) | Mean checked ISA |
|---|---|---|---|---|---|---|---|
| fixed_off | 30 / 30 | 0 | 0.0% | 0.0% / 11.3% | 2 | 3.25 | 25.83 |
| fixed_on | 30 / 30 | 0 | 46.7% | 30.2% / 63.9% | 1.80 | 3.06 | 20.50 |
| rule | 30 / 30 | 0 | 53.3% | 36.1% / 69.8% | 1.73 | 2.88 | 21.80 |
| llm | 30 / 30 | 0 | 90.0% | 74.4% / 96.5% | 1.43 | 13.73 | 15.83 |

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
