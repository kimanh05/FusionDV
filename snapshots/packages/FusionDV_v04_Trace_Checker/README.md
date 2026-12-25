# FusionDV — Spike commit trace analyzer (v0.4 add-on)

The script analyzes **existing real Spike --log-commits traces**; it does not regenerate RISCV-DV programs. It detects exact instruction register operands at retirement for four examples of synthetic ISS coverage goals: DIV_OVERFLOW, DIV_BY_ZERO_NONZERO, REM_OVERFLOW, REM_BY_ZERO_NEGATIVE.

## Run on existing trace (Ubuntu WSL2)

```bash
cd /mnt/c/Users/kiman/FusionDV
TRACE="$HOME/fusiondv-iss-v04/riscvdv-runs/20261009T023718_5352de3a/asm_test/riscv_arithmetic_basic_test_0.spike.trace"
python3 fusiondv_trace_checker.py --trace "$TRACE" --output "$HOME/fusiondv-iss-v04/trace_feedback.json"
```

The fields `iss_goal_condition` and `oracle_pass_count` are different: an instruction can match operands yet write `x0`, so there is no observable result to validate. A hit here means an *ISS trace* condition occurred, not that the RTL coverage bin hit. The `oracle_failure_count` checks DIV/REM output in Spike against independent ISA arithmetic implemented in the checker; this is NOT a DUT-versus-ISS comparison.

Tests: `python3 -m unittest test_trace_checker.py`.
