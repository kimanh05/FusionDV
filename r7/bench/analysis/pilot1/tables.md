
### Checkpoint E0

| Arm | Seeds | New validated mean [min–max] | Union | New observed mean | Attempts mean | First new bin (s) | Longest zero-gain streak | s/new bin | Agent USD | Failed / voided | Bug roots (union) |
|---|---|---|---|---|---|---|---|---|---|---|---|
| FusionDV+Claude | 1 | 122 [122–122] | 122 | 79 | 46 | 22.38 | 7 | 2.46 | 0.75 | 0 / 0 | KI-074, KI-DIVSQRT-RM/BOX, KI-FCVT-NV, SI-DIVSQRT-FLAGS |
| UCB1 scheduler | 1 | 146 [146–146] | 146 | 80 | 62 | 5.35 | 6 | 2.06 | 0 | 0 / 0 | KI-074, KI-DIVSQRT-RM/BOX, SI-DIVSQRT-FLAGS |
| Round-robin | 1 | 155 [155–155] | 155 | 90 | 78 | 4.5 | 17 | 1.96 | 0 | 0 / 0 | KI-074, KI-DIVSQRT-RM/BOX, SI-DIVSQRT-FLAGS |
| DRVFuzz only | 1 | 38 [38–38] | 38 | 66 | 100 | 5.31 | 44 | 7.9 | 0 | 0 / 2 | KI-074, KI-DIVSQRT-RM/BOX, SI-DIVSQRT-FLAGS |
| Cascade only | 1 | 129 [129–129] | 129 | 54 | 51 | 9.06 | 9 | 2.33 | 0 | 0 / 0 | — |
| BMC proxy only | 1 | 21 [21–21] | 21 | 19 | 3 | 6.14 | 0 | 0.96 | 0 | 0 / 0 | — |
| riscv-dv PyFlow (ref) | 1 | 0 [0–0] | 0 | 0 | 2 | — | 2 | — | 0 | 2 / 0 | — |

| Arm | gen s | DUT s | Spike s | repro s | agent s | total s | backend share |
|---|---|---|---|---|---|---|---|
| FusionDV+Claude | 47.5 | 27.4 | 16.0 | 8.4 | 126.8 | 300.1 | {'DRVFUZZ': 20, 'CASCADE': 26} |
| UCB1 scheduler | 83.3 | 70.2 | 19.1 | 7.2 | 0 | 300.5 | {'DRVFUZZ': 14, 'CASCADE': 45, 'BMC_PROXY': 3} |
| Round-robin | 79.3 | 76.0 | 25.1 | 7.7 | 0 | 303.8 | {'DRVFUZZ': 37, 'CASCADE': 38, 'BMC_PROXY': 3} |
| DRVFuzz only | 21.6 | 62.9 | 30.9 | 16.7 | 0 | 300.3 | {'DRVFUZZ': 100} |
| Cascade only | 78.4 | 72.5 | 20.7 | 0 | 0 | 300.3 | {'CASCADE': 51} |
| BMC proxy only | 14.9 | 1.1 | 0.1 | 0 | 0 | 20.2 | {'BMC_PROXY': 3} |
| riscv-dv PyFlow (ref) | 0 | 0 | 0 | 0 | 0 | 342.6 | {'RISCV_DV': 2} |

### Checkpoint R7

| Arm | Seeds | New validated mean [min–max] | Union | New observed mean | Attempts mean | First new bin (s) | Longest zero-gain streak | s/new bin | Agent USD | Failed / voided | Bug roots (union) |
|---|---|---|---|---|---|---|---|---|---|---|---|
| FusionDV+Claude | 1 | 4 [4–4] | 4 | 0 | 56 | 16.78 | 34 | 75.52 | 0.6 | 0 / 0 | KI-074, KI-DIVSQRT-RM/BOX, SI-DIVSQRT-FLAGS |
| UCB1 scheduler | 1 | 3 [3–3] | 3 | 0 | 81 | 16.84 | 39 | 100.76 | 0 | 0 / 0 | KI-074, KI-DIVSQRT-RM/BOX, SI-DIVSQRT-FLAGS |
| Round-robin | 1 | 3 [3–3] | 3 | 0 | 74 | 2.12 | 54 | 101.39 | 0 | 0 / 1 | KI-074, KI-DIVSQRT-RM/BOX, SI-DIVSQRT-FLAGS |
| DRVFuzz only | 1 | 1 [1–1] | 1 | 0 | 117 | 2.28 | 116 | 301.31 | 0 | 0 / 3 | KI-074, KI-DIVSQRT-RM/BOX, KI-FCVT-NV, SI-DIVSQRT-FLAGS |
| Cascade only | 1 | 2 [2–2] | 2 | 0 | 53 | 51.66 | 43 | 150.12 | 0 | 0 / 0 | — |
| BMC proxy only | 1 | 0 [0–0] | 0 | 0 | 0 | — | 0 | — | 0 | 0 / 0 | — |
| riscv-dv PyFlow (ref) | 1 | 0 [0–0] | 0 | 0 | 2 | — | 2 | — | 0 | 2 / 0 | — |

| Arm | gen s | DUT s | Spike s | repro s | agent s | total s | backend share |
|---|---|---|---|---|---|---|---|
| FusionDV+Claude | 36.0 | 40.1 | 20.4 | 16.9 | 121.0 | 302.1 | {'DRVFUZZ': 52, 'CASCADE': 4} |
| UCB1 scheduler | 77.9 | 71.3 | 21.4 | 8.6 | 0 | 302.3 | {'DRVFUZZ': 39, 'CASCADE': 42} |
| Round-robin | 69.8 | 81.6 | 26.9 | 14.5 | 0 | 304.2 | {'DRVFUZZ': 37, 'CASCADE': 37} |
| DRVFuzz only | 27.0 | 83.2 | 39.4 | 24.9 | 0 | 301.3 | {'DRVFUZZ': 117} |
| Cascade only | 86.3 | 82.4 | 22.6 | 0 | 0 | 300.2 | {'CASCADE': 53} |
| BMC proxy only | 0 | 0 | 0 | 0 | 0 | 0.0 | {} |
| riscv-dv PyFlow (ref) | 0 | 0 | 0 | 0 | 0 | 340.7 | {'RISCV_DV': 2} |

| Group | Union of all arms | Bins only this arm found |
|---|---|---|
| E0/seed1 | 173 | {'bmc': 0, 'cascade': 3, 'claude': 9, 'drvfuzz': 3, 'riscv_dv': 0, 'round_robin': 4, 'ucb': 1} |
| R7/seed1 | 4 | {'bmc': 0, 'cascade': 0, 'claude': 1, 'drvfuzz': 0, 'riscv_dv': 0, 'round_robin': 0, 'ucb': 0} |
