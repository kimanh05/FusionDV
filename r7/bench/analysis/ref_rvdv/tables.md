
### Checkpoint E0

| Arm | Seeds | New validated mean [min–max] | Union | New observed mean | Attempts mean | First new bin (s) | Longest zero-gain streak | s/new bin | Agent USD | Failed / voided |
|---|---|---|---|---|---|---|---|---|---|---|
| riscv-dv PyFlow (ref) | 2 | 0 [0–0] | 0 | 2 | 5.5 | — | 5.5 | — | 0 | 4 / 0 |

| Arm | gen s | DUT s | Spike s | agent s | other s | total s | backend share (attempts, all seeds) |
|---|---|---|---|---|---|---|---|
| riscv-dv PyFlow (ref) | 347.9 | 2.1 | 2.6 | 0.0 | 247.4 | 600 | {'RISCV_DV': 11} |

| Arm | Verified KI reached (union) | First verified KI (s, mean) | Suspected KI | RTL candidates (union, need triage) |
|---|---|---|---|---|
| riscv-dv PyFlow (ref) | KI-074, KI-DIVSQRT-BOX, KI-DIVSQRT-RM | 152.3 | — | 0: — |

| Checkpoint/arm | validated per testcase | seconds to reach +N validated (mean; 'a/b seeds' if not all reached) |
|---|---|---|
| E0/riscv_dv | 0.0 | {'5': '0/2 seeds', '10': '0/2 seeds', '25': '0/2 seeds', '50': '0/2 seeds', '100': '0/2 seeds', '150': '0/2 seeds', '200': '0/2 seeds'} |

| Group | Union of all arms | Bins only this arm found |
|---|---|---|
| E0/seed2 | 0 | {'riscv_dv': 0} |
| E0/seed3 | 0 | {'riscv_dv': 0} |
