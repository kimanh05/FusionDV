
### Checkpoint E0

| Arm | Seeds | New validated mean [min–max] | Union | New observed mean | Attempts mean | First new bin (s) | Longest zero-gain streak | s/new bin | Agent USD | Failed / voided |
|---|---|---|---|---|---|---|---|---|---|---|
| FusionDV+Claude | 1 | 147 [147–147] | 147 | 89 | 55 | 14.86 | 7 | 2.04 | 0.92 | 0 / 4 |
| Hybrid UCB+Claude | 1 | 158 [158–158] | 158 | 90 | 101 | 4.41 | 15 | 1.89 | 0.09 | 0 / 0 |
| UCB1 scheduler | 1 | 163 [163–163] | 163 | 91 | 110 | 5.04 | 12 | 1.84 | 0 | 0 / 0 |
| Round-robin | 1 | 160 [160–160] | 160 | 94 | 96 | 1.64 | 17 | 1.88 | 0 | 0 / 1 |
| DRVFuzz only (Mode A) | 1 | 88 [88–88] | 88 | 73 | 165 | 2.45 | 45 | 3.41 | 0 | 0 / 2 |
| DRVFuzz native (Mode B) | 1 | 66 [66–66] | 66 | 62 | 270 | 1.19 | 64 | 4.55 | 0 | 0 / 5 |
| DRVFuzz native+guided (Mode B) | 1 | 100 [100–100] | 100 | 55 | 263 | 1.2 | 25 | 3.0 | 0 | 0 / 2 |
| Cascade only | 1 | 137 [137–137] | 137 | 57 | 65 | 4.54 | 9 | 2.19 | 0 | 0 / 0 |
| BMC proxy only | 1 | 21 [21–21] | 21 | 19 | 3 | 3.29 | 0 | 0.67 | 0 | 0 / 0 |

| Arm | gen s | DUT s | Spike s | agent s | other s | total s | backend share (attempts, all seeds) |
|---|---|---|---|---|---|---|---|
| FusionDV+Claude | 44.1 | 30.4 | 23.4 | 139.6 | 62.4 | 300 | {'DRVFUZZ': 32, 'CASCADE': 21, 'BMC_PROXY': 2} |
| Hybrid UCB+Claude | 69.3 | 59.3 | 23.0 | 24.1 | 123.6 | 299.3 | {'CASCADE': 44, 'BMC_PROXY': 3, 'DRVFUZZ': 54} |
| UCB1 scheduler | 79.8 | 56.9 | 23.5 | 0.0 | 139.9 | 300 | {'CASCADE': 53, 'BMC_PROXY': 3, 'DRVFUZZ': 54} |
| Round-robin | 73.8 | 76.1 | 27.9 | 0.0 | 122.3 | 300 | {'DRVFUZZ': 46, 'CASCADE': 47, 'BMC_PROXY': 3} |
| DRVFuzz only (Mode A) | 27.2 | 66.5 | 46.1 | 0.0 | 160.2 | 300 | {'DRVFUZZ': 165} |
| DRVFuzz native (Mode B) | 0 | 92.0 | 0 | 0 | 0.0 | 300 | {'DRVFUZZ': 270} |
| DRVFuzz native+guided (Mode B) | 0 | 91.0 | 0 | 0 | 0.0 | 300 | {'DRVFUZZ': 263} |
| Cascade only | 82.7 | 82.1 | 23.9 | 0.0 | 111.3 | 300 | {'CASCADE': 65} |
| BMC proxy only | 10.3 | 0.8 | 0.1 | 0.0 | 2.8 | 14.0 | {'BMC_PROXY': 3} |

| Arm | Verified KI reached (union) | First verified KI (s, mean) | Suspected KI | RTL candidates (union, need triage) |
|---|---|---|---|---|
| FusionDV+Claude | KI-074, KI-DIVSQRT-BOX, KI-DIVSQRT-RM | 14.86 | — | 1: FFLAGS:fdiv.s:rm1 |
| Hybrid UCB+Claude | KI-074, KI-DIVSQRT-BOX, KI-DIVSQRT-RM | 13.08 | — | 2: FFLAGS:fdiv.d:rm1, FFLAGS:fmadd.d |
| UCB1 scheduler | KI-074, KI-DIVSQRT-BOX, KI-DIVSQRT-RM | 13.0 | — | 2: FFLAGS:fdiv.s:rm0, FPR_RESULT:fdiv.d:rm0 |
| Round-robin | KI-074, KI-DIVSQRT-BOX, KI-DIVSQRT-RM | 1.64 | — | 0: — |
| DRVFuzz only (Mode A) | KI-074, KI-DIVSQRT-BOX, KI-DIVSQRT-RM, KI-FCVT-NV | 6.21 | SI-DIVSQRT-FLAGS | 7: FFLAGS:fdiv.s:rm0, FFLAGS:fdiv.s:rm1, FFLAGS:fsqrt.s:rm1, FPR_RESULT:fcvt.s.d, FPR_RESULT:fdiv.d:rm0, FPR_RESULT:fdiv.d:rm1 |
| DRVFuzz native (Mode B) | KI-074, KI-DIVSQRT-BOX, KI-DIVSQRT-RM | 1.19 | — | 6: FFLAGS:fcvt.s.d, FFLAGS:fdiv.s:rm0, FFLAGS:fdiv.s:rm1, FPR_RESULT:fcvt.s.d, FPR_RESULT:fdiv.s:rm0, FPR_RESULT:fdiv.s:rm1 |
| DRVFuzz native+guided (Mode B) | KI-074, KI-DIVSQRT-BOX, KI-DIVSQRT-RM | 2.08 | — | 3: FFLAGS:fdiv.d:rm0, FFLAGS:fdiv.s:rm0, FFLAGS:fdiv.s:rm1 |
| Cascade only | — | — | — | 0: — |
| BMC proxy only | — | — | — | 0: — |

### Checkpoint R7

| Arm | Seeds | New validated mean [min–max] | Union | New observed mean | Attempts mean | First new bin (s) | Longest zero-gain streak | s/new bin | Agent USD | Failed / voided |
|---|---|---|---|---|---|---|---|---|---|---|
| FusionDV+Claude | 1 | 4 [4–4] | 4 | 0 | 66 | 16.66 | 60 | 75.0 | 0.71 | 0 / 1 |
| Hybrid UCB+Claude | 1 | 4 [4–4] | 4 | 0 | 92 | 9.52 | 74 | 75.0 | 0.36 | 0 / 2 |
| UCB1 scheduler | 1 | 4 [4–4] | 4 | 0 | 111 | 9.82 | 42 | 75.0 | 0 | 0 / 0 |
| Round-robin | 1 | 3 [3–3] | 3 | 0 | 98 | 1.61 | 78 | 100.0 | 0 | 0 / 1 |
| DRVFuzz only (Mode A) | 1 | 1 [1–1] | 1 | 0 | 171 | 2.34 | 170 | 300.0 | 0 | 0 / 0 |
| DRVFuzz native (Mode B) | 1 | 1 [1–1] | 1 | 0 | 276 | 1.22 | 275 | 300.0 | 0 | 0 / 4 |
| DRVFuzz native+guided (Mode B) | 1 | 1 [1–1] | 1 | 0 | 271 | 1.07 | 270 | 300.0 | 0 | 0 / 2 |
| Cascade only | 1 | 2 [2–2] | 2 | 0 | 68 | 46.24 | 58 | 150.0 | 0 | 0 / 0 |
| BMC proxy only | 1 | 0 [0–0] | 0 | 0 | 0 | — | 0 | — | 0 | 0 / 0 |

| Arm | gen s | DUT s | Spike s | agent s | other s | total s | backend share (attempts, all seeds) |
|---|---|---|---|---|---|---|---|
| FusionDV+Claude | 37.4 | 32.1 | 22.5 | 132.3 | 75.7 | 300 | {'DRVFUZZ': 54, 'CASCADE': 12} |
| Hybrid UCB+Claude | 55.6 | 47.9 | 25.4 | 60.6 | 110.5 | 300 | {'CASCADE': 24, 'DRVFUZZ': 68} |
| UCB1 scheduler | 71.6 | 59.6 | 24.4 | 0.0 | 144.4 | 300 | {'CASCADE': 55, 'DRVFUZZ': 56} |
| Round-robin | 65.5 | 79.2 | 29.1 | 0.0 | 126.2 | 300 | {'DRVFUZZ': 49, 'CASCADE': 49} |
| DRVFuzz only (Mode A) | 27.5 | 66.8 | 45.7 | 0.0 | 159.9 | 300 | {'DRVFUZZ': 171} |
| DRVFuzz native (Mode B) | 0 | 91.8 | 0 | 0 | 0.0 | 300 | {'DRVFUZZ': 276} |
| DRVFuzz native+guided (Mode B) | 0 | 89.0 | 0 | 0 | 0.0 | 300 | {'DRVFUZZ': 271} |
| Cascade only | 81.1 | 81.8 | 24.0 | 0.0 | 113.1 | 300 | {'CASCADE': 68} |
| BMC proxy only | 0 | 0 | 0 | 0.0 | 0.0 | 0.0 | {} |

| Arm | Verified KI reached (union) | First verified KI (s, mean) | Suspected KI | RTL candidates (union, need triage) |
|---|---|---|---|---|
| FusionDV+Claude | KI-074, KI-DIVSQRT-BOX, KI-DIVSQRT-RM | 39.38 | — | 3: FFLAGS:fdiv.d:rm1, FFLAGS:fdiv.s:rm1, FPR_RESULT:fdiv.d:rm1 |
| Hybrid UCB+Claude | KI-074, KI-DIVSQRT-BOX, KI-DIVSQRT-RM | 9.52 | — | 4: FFLAGS:fcvt.d.s, FFLAGS:fcvt.s.d, FFLAGS:fdiv.s:rm0, FFLAGS:fnmadd.s |
| UCB1 scheduler | KI-074, KI-DIVSQRT-BOX, KI-DIVSQRT-RM | 9.82 | — | 2: FFLAGS:fdiv.d:rm0, FFLAGS:fdiv.d:rm1 |
| Round-robin | KI-074, KI-DIVSQRT-BOX, KI-DIVSQRT-RM | 1.61 | — | 3: FFLAGS:fdiv.d:rm0, FFLAGS:fdiv.d:rm1, FPR_RESULT:fdiv.s:rm0 |
| DRVFuzz only (Mode A) | KI-074, KI-DIVSQRT-BOX, KI-DIVSQRT-RM | 2.34 | — | 5: FFLAGS:fcvt.d.s, FFLAGS:fcvt.s.d, FFLAGS:fdiv.s:rm0, FPR_RESULT:fdiv.d:rm1, FPR_RESULT:fdiv.s:rm0 |
| DRVFuzz native (Mode B) | KI-074, KI-DIVSQRT-BOX, KI-DIVSQRT-RM | 1.22 | — | 4: FFLAGS:fdiv.d:rm0, FFLAGS:fdiv.d:rm1, FPR_RESULT:fdiv.d:rm0, FPR_RESULT:fdiv.d:rm1 |
| DRVFuzz native+guided (Mode B) | KI-074, KI-DIVSQRT-BOX, KI-DIVSQRT-RM | 1.07 | — | 5: FFLAGS:fcvt.d.s, FFLAGS:fdiv.d:rm0, FFLAGS:fdiv.s:rm0, FPR_RESULT:fcvt.s.d, FPR_RESULT:fdiv.d:rm1 |
| Cascade only | — | — | — | 0: — |
| BMC proxy only | — | — | — | 0: — |

| Group | K (equal testcases) | Validated after K testcases |
|---|---|---|
| E0/seed1 | 55 | {'cascade': 130, 'claude': 147, 'drvfuzz': 77, 'drvfuzz_native': 36, 'drvfuzz_native_guided': 36, 'hybrid': 148, 'round_robin': 153, 'ucb': 151} |
| R7/seed1 | 66 | {'cascade': 2, 'claude': 4, 'drvfuzz': 1, 'drvfuzz_native': 1, 'drvfuzz_native_guided': 1, 'hybrid': 4, 'round_robin': 3, 'ucb': 3} |

| Checkpoint/arm | validated per testcase | seconds to reach +N validated (mean; 'a/b seeds' if not all reached) |
|---|---|---|
| E0/bmc | 7.0 | {'5': 8.9, '10': 8.9, '25': '0/1 seeds', '50': '0/1 seeds', '100': '0/1 seeds', '150': '0/1 seeds', '200': '0/1 seeds'} |
| E0/cascade | 2.108 | {'5': 4.5, '10': 4.5, '25': 4.5, '50': 13.6, '100': 41.8, '150': '0/1 seeds', '200': '0/1 seeds'} |
| E0/claude | 2.673 | {'5': 14.9, '10': 14.9, '25': 24.7, '50': 70.5, '100': 122.9, '150': '0/1 seeds', '200': '0/1 seeds'} |
| E0/drvfuzz | 0.533 | {'5': 2.5, '10': 2.5, '25': 9.9, '50': 9.9, '100': '0/1 seeds', '150': '0/1 seeds', '200': '0/1 seeds'} |
| E0/drvfuzz_native | 0.244 | {'5': 3.8, '10': 5.1, '25': 13.0, '50': 128.7, '100': '0/1 seeds', '150': '0/1 seeds', '200': '0/1 seeds'} |
| E0/drvfuzz_native_guided | 0.38 | {'5': 1.2, '10': 1.2, '25': 7.6, '50': 69.4, '100': 283.1, '150': '0/1 seeds', '200': '0/1 seeds'} |
| E0/hybrid | 1.564 | {'5': 4.4, '10': 4.4, '25': 4.4, '50': 7.9, '100': 34.7, '150': 160.5, '200': '0/1 seeds'} |
| E0/round_robin | 1.667 | {'5': 1.6, '10': 6.0, '25': 6.0, '50': 6.0, '100': 37.4, '150': 141.1, '200': '0/1 seeds'} |
| E0/ucb | 1.482 | {'5': 5.0, '10': 5.0, '25': 5.0, '50': 8.2, '100': 33.8, '150': 131.7, '200': '0/1 seeds'} |
| R7/bmc | None | {'5': '0/1 seeds', '10': '0/1 seeds', '25': '0/1 seeds', '50': '0/1 seeds', '100': '0/1 seeds', '150': '0/1 seeds', '200': '0/1 seeds'} |
| R7/cascade | 0.029 | {'5': '0/1 seeds', '10': '0/1 seeds', '25': '0/1 seeds', '50': '0/1 seeds', '100': '0/1 seeds', '150': '0/1 seeds', '200': '0/1 seeds'} |
| R7/claude | 0.061 | {'5': '0/1 seeds', '10': '0/1 seeds', '25': '0/1 seeds', '50': '0/1 seeds', '100': '0/1 seeds', '150': '0/1 seeds', '200': '0/1 seeds'} |
| R7/drvfuzz | 0.006 | {'5': '0/1 seeds', '10': '0/1 seeds', '25': '0/1 seeds', '50': '0/1 seeds', '100': '0/1 seeds', '150': '0/1 seeds', '200': '0/1 seeds'} |
| R7/drvfuzz_native | 0.004 | {'5': '0/1 seeds', '10': '0/1 seeds', '25': '0/1 seeds', '50': '0/1 seeds', '100': '0/1 seeds', '150': '0/1 seeds', '200': '0/1 seeds'} |
| R7/drvfuzz_native_guided | 0.004 | {'5': '0/1 seeds', '10': '0/1 seeds', '25': '0/1 seeds', '50': '0/1 seeds', '100': '0/1 seeds', '150': '0/1 seeds', '200': '0/1 seeds'} |
| R7/hybrid | 0.043 | {'5': '0/1 seeds', '10': '0/1 seeds', '25': '0/1 seeds', '50': '0/1 seeds', '100': '0/1 seeds', '150': '0/1 seeds', '200': '0/1 seeds'} |
| R7/round_robin | 0.031 | {'5': '0/1 seeds', '10': '0/1 seeds', '25': '0/1 seeds', '50': '0/1 seeds', '100': '0/1 seeds', '150': '0/1 seeds', '200': '0/1 seeds'} |
| R7/ucb | 0.036 | {'5': '0/1 seeds', '10': '0/1 seeds', '25': '0/1 seeds', '50': '0/1 seeds', '100': '0/1 seeds', '150': '0/1 seeds', '200': '0/1 seeds'} |

| Checkpoint/arm | per-seed new validated | sd | plateau episodes (mean) | bins / wall s | agent calls | job CPU s | peak tree RSS MB | min MemAvailable MB |
|---|---|---|---|---|---|---|---|---|
| E0/bmc | {1: 21} | None | 0 | 1.5 | 0 | 13.3 | 291 | 3718 |
| E0/cascade | {1: 137} | None | 0 | 0.46 | 0 | 304.6 | 429 | 3340 |
| E0/claude | {1: 147} | None | 0 | 0.49 | 11 | 183.8 | 347 | 3374 |
| E0/drvfuzz | {1: 88} | None | 6 | 0.29 | 0 | 276.1 | 325 | 3340 |
| E0/drvfuzz_native | {1: 66} | None | 8 | 0.22 | 0 | 544.0 | 326 | 3525 |
| E0/drvfuzz_native_guided | {1: 100} | None | 7 | 0.33 | 0 | 535.1 | 333 | 3525 |
| E0/hybrid | {1: 158} | None | 2 | 0.53 | 2 | 270.1 | 437 | 3374 |
| E0/round_robin | {1: 160} | None | 2 | 0.53 | 0 | 293.6 | 437 | 3336 |
| E0/ucb | {1: 163} | None | 2 | 0.54 | 0 | 296.2 | 421 | 3336 |
| R7/bmc | {1: 0} | None | 0 | 0.0 | 0 | 1.1 | — | 4050 |
| R7/cascade | {1: 2} | None | 1 | 0.01 | 0 | 305.2 | 424 | 3345 |
| R7/claude | {1: 4} | None | 1 | 0.01 | 10 | 180.6 | 350 | 3426 |
| R7/drvfuzz | {1: 1} | None | 1 | 0.0 | 0 | 274.8 | 319 | 3345 |
| R7/drvfuzz_native | {1: 1} | None | 1 | 0.0 | 0 | 546.1 | 326 | 3549 |
| R7/drvfuzz_native_guided | {1: 1} | None | 1 | 0.0 | 0 | 540.6 | 331 | 3549 |
| R7/hybrid | {1: 4} | None | 2 | 0.01 | 4 | 240.7 | 433 | 3426 |
| R7/round_robin | {1: 3} | None | 2 | 0.01 | 0 | 294.4 | 432 | 3249 |
| R7/ucb | {1: 4} | None | 3 | 0.01 | 0 | 294.0 | 433 | 3249 |

| Paired comparison (per seed, A minus B) | diffs | mean | sd | wins/losses/ties | sign-test p |
|---|---|---|---|---|---|
| E0/claude-vs-round_robin/bins_per_wall_second | [-0.0433] | -0.0433 | None | 0/1/0 | 1.0 |
| E0/claude-vs-round_robin/new_validated | [-13] | -13 | None | 0/1/0 | 1.0 |
| E0/claude-vs-round_robin/validated_at_equal_testcases | [-6] | -6 | None | 0/1/ |  |
| E0/claude-vs-ucb/bins_per_wall_second | [-0.0533] | -0.0533 | None | 0/1/0 | 1.0 |
| E0/claude-vs-ucb/new_validated | [-16] | -16 | None | 0/1/0 | 1.0 |
| E0/claude-vs-ucb/validated_at_equal_testcases | [-4] | -4 | None | 0/1/ |  |
| E0/drvfuzz_native-vs-drvfuzz/bins_per_wall_second | [-0.0733] | -0.0733 | None | 0/1/0 | 1.0 |
| E0/drvfuzz_native-vs-drvfuzz/new_validated | [-22] | -22 | None | 0/1/0 | 1.0 |
| E0/drvfuzz_native-vs-drvfuzz/validated_at_equal_testcases | [-31] | -31 | None | 0/1/ |  |
| E0/drvfuzz_native_guided-vs-drvfuzz/bins_per_wall_second | [0.04] | 0.04 | None | 1/0/0 | 1.0 |
| E0/drvfuzz_native_guided-vs-drvfuzz/new_validated | [12] | 12 | None | 1/0/0 | 1.0 |
| E0/drvfuzz_native_guided-vs-drvfuzz/validated_at_equal_testcases | [-6] | -6 | None | 0/1/ |  |
| E0/hybrid-vs-claude/bins_per_wall_second | [0.0378] | 0.0378 | None | 1/0/0 | 1.0 |
| E0/hybrid-vs-claude/new_validated | [11] | 11 | None | 1/0/0 | 1.0 |
| E0/hybrid-vs-claude/validated_at_equal_testcases | [1] | 1 | None | 1/0/ |  |
| E0/hybrid-vs-round_robin/bins_per_wall_second | [-0.0055] | -0.0055 | None | 0/1/0 | 1.0 |
| E0/hybrid-vs-round_robin/new_validated | [-2] | -2 | None | 0/1/0 | 1.0 |
| E0/hybrid-vs-round_robin/validated_at_equal_testcases | [-2] | -2 | None | 0/1/ |  |
| E0/hybrid-vs-ucb/bins_per_wall_second | [-0.0155] | -0.0155 | None | 0/1/0 | 1.0 |
| E0/hybrid-vs-ucb/new_validated | [-5] | -5 | None | 0/1/0 | 1.0 |
| E0/hybrid-vs-ucb/validated_at_equal_testcases | [-4] | -4 | None | 0/1/ |  |
| E0/ucb-vs-cascade/bins_per_wall_second | [0.0866] | 0.0866 | None | 1/0/0 | 1.0 |
| E0/ucb-vs-cascade/new_validated | [26] | 26 | None | 1/0/0 | 1.0 |
| E0/ucb-vs-cascade/validated_at_equal_testcases | [16] | 16 | None | 1/0/ |  |
| E0/ucb-vs-round_robin/bins_per_wall_second | [0.01] | 0.01 | None | 1/0/0 | 1.0 |
| E0/ucb-vs-round_robin/new_validated | [3] | 3 | None | 1/0/0 | 1.0 |
| E0/ucb-vs-round_robin/validated_at_equal_testcases | [0] | 0 | None | 0/0/ |  |
| R7/claude-vs-round_robin/bins_per_wall_second | [0.0033] | 0.0033 | None | 1/0/0 | 1.0 |
| R7/claude-vs-round_robin/new_validated | [1] | 1 | None | 1/0/0 | 1.0 |
| R7/claude-vs-round_robin/validated_at_equal_testcases | [1] | 1 | None | 1/0/ |  |
| R7/claude-vs-ucb/bins_per_wall_second | [0.0] | 0.0 | None | 0/0/1 | 1.0 |
| R7/claude-vs-ucb/new_validated | [0] | 0 | None | 0/0/1 | 1.0 |
| R7/claude-vs-ucb/validated_at_equal_testcases | [1] | 1 | None | 1/0/ |  |
| R7/drvfuzz_native-vs-drvfuzz/bins_per_wall_second | [0.0] | 0.0 | None | 0/0/1 | 1.0 |
| R7/drvfuzz_native-vs-drvfuzz/new_validated | [0] | 0 | None | 0/0/1 | 1.0 |
| R7/drvfuzz_native-vs-drvfuzz/validated_at_equal_testcases | [0] | 0 | None | 0/0/ |  |
| R7/drvfuzz_native_guided-vs-drvfuzz/bins_per_wall_second | [0.0] | 0.0 | None | 0/0/1 | 1.0 |
| R7/drvfuzz_native_guided-vs-drvfuzz/new_validated | [0] | 0 | None | 0/0/1 | 1.0 |
| R7/drvfuzz_native_guided-vs-drvfuzz/validated_at_equal_testcases | [0] | 0 | None | 0/0/ |  |
| R7/hybrid-vs-claude/bins_per_wall_second | [0.0] | 0.0 | None | 0/0/1 | 1.0 |
| R7/hybrid-vs-claude/new_validated | [0] | 0 | None | 0/0/1 | 1.0 |
| R7/hybrid-vs-claude/validated_at_equal_testcases | [0] | 0 | None | 0/0/ |  |
| R7/hybrid-vs-round_robin/bins_per_wall_second | [0.0033] | 0.0033 | None | 1/0/0 | 1.0 |
| R7/hybrid-vs-round_robin/new_validated | [1] | 1 | None | 1/0/0 | 1.0 |
| R7/hybrid-vs-round_robin/validated_at_equal_testcases | [1] | 1 | None | 1/0/ |  |
| R7/hybrid-vs-ucb/bins_per_wall_second | [0.0] | 0.0 | None | 0/0/1 | 1.0 |
| R7/hybrid-vs-ucb/new_validated | [0] | 0 | None | 0/0/1 | 1.0 |
| R7/hybrid-vs-ucb/validated_at_equal_testcases | [0] | 0 | None | 0/0/ |  |
| R7/ucb-vs-cascade/bins_per_wall_second | [0.0066] | 0.0066 | None | 1/0/0 | 1.0 |
| R7/ucb-vs-cascade/new_validated | [2] | 2 | None | 1/0/0 | 1.0 |
| R7/ucb-vs-cascade/validated_at_equal_testcases | [1] | 1 | None | 1/0/ |  |
| R7/ucb-vs-round_robin/bins_per_wall_second | [0.0033] | 0.0033 | None | 1/0/0 | 1.0 |
| R7/ucb-vs-round_robin/new_validated | [1] | 1 | None | 1/0/0 | 1.0 |
| R7/ucb-vs-round_robin/validated_at_equal_testcases | [1] | 1 | None | 1/0/ |  |

| Group | Union of all arms | Bins only this arm found |
|---|---|---|
| E0/seed1 | 207 | {'bmc': 0, 'cascade': 3, 'claude': 7, 'drvfuzz': 6, 'drvfuzz_native': 2, 'drvfuzz_native_guided': 3, 'hybrid': 2, 'round_robin': 0, 'ucb': 1} |
| R7/seed1 | 4 | {'bmc': 0, 'cascade': 0, 'claude': 0, 'drvfuzz': 0, 'drvfuzz_native': 0, 'drvfuzz_native_guided': 0, 'hybrid': 0, 'round_robin': 0, 'ucb': 0} |
