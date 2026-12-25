# E2 / E3 benchmark — actual bounded run

| Metric | E2 deterministic | E3 Qwen |
|---|---:|---:|
| Frozen E0 | 856/2275 | 856/2275 |
| rounds | 3 | 3 |
| completed | 3 | 3 |
| observed_unique | 46 | 28 |
| eligible_scoped_unique | 25 | 0 |
| accepted_unique | 0 | 0 |
| wall_seconds | 104.667 | 213.939 |
| generation_charge_seconds | 5.303 | 1.781 |

Accepted coverage remains 856/2275. Candidates are observed, not signed off. No denominator changes. E1 is separate.

This is a scheduling pilot using a shared, lazily generated backend/round corpus. Cached generation makes arm wall time asymmetric; generation charge is shown separately. Do not claim speed superiority from wall time. DRVFuzz regeneration is not seeded; exact replay requires this preserved corpus. Cascade uses seed+slot.

Scoped matching checks PC/opcode/privilege/GPR/FPR only. Full CSR/memory/PTE/trap review remains required, so accepted reward is zero until manual signoff. External JSON experience is retrieval memory; it does not train Qwen weights. E3 reads only its own earlier feedback.

DEV_074_EBREAK_TVAL tests xtval==PC; mapping to mentor COV-074 expected zero is unconfirmed. All deviations remain quarantined. STATE/BMC JALR excluded equally from both arms. No precise target guarantee from random generators.

No measured Agent superiority can be established by this small run. Inspect per-round feedback, decisions, traces, and Qwen metrics before interpretation.

## Reproduce

```bash
cd ~/fusiondv-cva6-integration-v110
~/riscv-tools/dvvenv/bin/python tools/cva6_e2_e3_benchmark_v1.py --run-id replay_$(date -u +%Y%m%dT%H%M%SZ) --cycles 3 --seed 12572 --timeout 120 --max-cycles 30000 --corpus /home/kiman/fusiondv-cva6-integration-v110/experiments/e2_e3_benchmark/pilot_20261030_v1/corpus
```

Replay preserves testcase bytes; Qwen scheduling may still differ between calls/hardware/runtime. Remove --corpus only to create a new corpus, not an exact regeneration.
