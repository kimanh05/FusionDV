
### Checkpoint E0

| Arm | Seeds | New validated mean [min–max] | Union | New observed mean | Attempts mean | First new bin (s) | Longest zero-gain streak | s/new bin | Agent USD | Failed / voided |
|---|---|---|---|---|---|---|---|---|---|---|
| FusionDV+Claude | 3 | 169.67 [163–175] | 201 | 111.33 | 97.33 | 16.94 | 12.67 | 3.54 | 1.4 | 0 / 1 |
| UCB1 scheduler | 3 | 173.67 [170–179] | 202 | 92.67 | 198.33 | 3.93 | 34.67 | 3.46 | 0 | 0 / 0.33 |
| Round-robin | 3 | 172 [162–178] | 201 | 104.67 | 172.33 | 2.56 | 26 | 3.49 | 0 | 0 / 0 |
| DRVFuzz only (Mode A) | 3 | 78.67 [43–104] | 115 | 72 | 315.67 | 2.37 | 87.33 | 8.82 | 0 | 0 / 1 |
| Cascade only | 3 | 148 [142–155] | 173 | 64.33 | 120.33 | 6.56 | 16.33 | 4.06 | 0 | 0 / 0 |
| BMC proxy only | 3 | 21 [21–21] | 21 | 19 | 3 | 4.56 | 0 | 0.84 | 0 | 0 / 0 |

| Arm | gen s | DUT s | Spike s | agent s | other s | total s | backend share (attempts, all seeds) |
|---|---|---|---|---|---|---|---|
| FusionDV+Claude | 103.5 | 92.2 | 46.0 | 218.3 | 140.0 | 600 | {'DRVFUZZ': 145, 'CASCADE': 139, 'BMC_PROXY': 8} |
| UCB1 scheduler | 159.9 | 130.2 | 45.7 | 0.0 | 264.1 | 600 | {'CASCADE': 292, 'DRVFUZZ': 294, 'BMC_PROXY': 9} |
| Round-robin | 147.9 | 153.4 | 60.0 | 0.0 | 238.7 | 600 | {'DRVFUZZ': 253, 'CASCADE': 255, 'BMC_PROXY': 9} |
| DRVFuzz only (Mode A) | 55.4 | 153.9 | 84.8 | 0.0 | 306.0 | 600 | {'DRVFUZZ': 947} |
| Cascade only | 170.7 | 156.6 | 52.5 | 0.0 | 220.2 | 600 | {'CASCADE': 361} |
| BMC proxy only | 13.2 | 1.4 | 0.1 | 0.0 | 2.9 | 17.6 | {'BMC_PROXY': 9} |

| Arm | Verified KI reached (union) | First verified KI (s, mean) | Suspected KI | RTL candidates (union, need triage) |
|---|---|---|---|---|
| FusionDV+Claude | KI-074, KI-DIVSQRT-BOX, KI-DIVSQRT-RM | 18.71 | — | 6: FFLAGS:fdiv.d:rm0, FFLAGS:fdiv.s:rm0, FFLAGS:fdiv.s:rm1, FFLAGS:fnmadd.s, FPR_RESULT:fdiv.d:rm1, FPR_RESULT:fdiv.s:rm1 |
| UCB1 scheduler | KI-074, KI-DIVSQRT-BOX, KI-DIVSQRT-RM | 9.21 | — | 4: FFLAGS:fcvt.d.s, FPR_RESULT:fdiv.d:rm1, FPR_RESULT:fdiv.s:rm0, FPR_RESULT:fdiv.s:rm1 |
| Round-robin | KI-074, KI-DIVSQRT-BOX, KI-DIVSQRT-RM, KI-FCVT-NV | 11.92 | — | 6: FFLAGS:fcvt.d.s, FFLAGS:fcvt.s.d, FFLAGS:fdiv.d:rm1, FFLAGS:fdiv.s:rm0, FFLAGS:fdiv.s:rm1, FFLAGS:fmadd.d |
| DRVFuzz only (Mode A) | KI-074, KI-DIVSQRT-BOX, KI-DIVSQRT-RM, KI-FCVT-NV | 7.25 | SI-DIVSQRT-FLAGS | 8: FFLAGS:fcvt.d.s, FFLAGS:fcvt.s.d, FFLAGS:fdiv.d:rm0, FFLAGS:fdiv.d:rm1, FFLAGS:fdiv.s:rm0, FFLAGS:fdiv.s:rm1 |
| Cascade only | KI-FCVT-NV | 14.14 | — | 0: — |
| BMC proxy only | — | — | — | 0: — |

### Checkpoint R7

| Arm | Seeds | New validated mean [min–max] | Union | New observed mean | Attempts mean | First new bin (s) | Longest zero-gain streak | s/new bin | Agent USD | Failed / voided |
|---|---|---|---|---|---|---|---|---|---|---|
| FusionDV+Claude | 3 | 4.33 [4–5] | 5 | 0 | 130.33 | 14.84 | 112.33 | 139.69 | 1.27 | 0 / 3 |
| UCB1 scheduler | 3 | 4.33 [4–5] | 5 | 0 | 217.33 | 5.85 | 171.33 | 140.0 | 0 | 0 / 1 |
| Round-robin | 3 | 3 [3–3] | 3 | 0 | 190 | 2.01 | 121.33 | 200.0 | 0 | 0 / 1 |
| DRVFuzz only (Mode A) | 3 | 2 [1–3] | 4 | 0 | 344.33 | 2.07 | 308.33 | 366.67 | 0 | 0 / 2 |
| Cascade only | 3 | 2.33 [2–3] | 3 | 0 | 130 | 243.27 | 71.33 | 266.67 | 0 | 0 / 0 |
| BMC proxy only | 3 | 0 [0–0] | 0 | 0 | 0 | — | 0 | — | 0 | 0 / 0 |

| Arm | gen s | DUT s | Spike s | agent s | other s | total s | backend share (attempts, all seeds) |
|---|---|---|---|---|---|---|---|
| FusionDV+Claude | 80.5 | 85.4 | 54.9 | 238.9 | 139.0 | 598.8 | {'DRVFUZZ': 328, 'CASCADE': 63} |
| UCB1 scheduler | 152.0 | 125.9 | 49.2 | 0.0 | 273.0 | 600 | {'CASCADE': 323, 'DRVFUZZ': 329} |
| Round-robin | 139.4 | 153.5 | 62.1 | 0.0 | 245.1 | 600 | {'DRVFUZZ': 286, 'CASCADE': 284} |
| DRVFuzz only (Mode A) | 57.3 | 144.7 | 87.2 | 0.0 | 310.8 | 600 | {'DRVFUZZ': 1033} |
| Cascade only | 169.3 | 158.0 | 52.6 | 0.0 | 220.2 | 600 | {'CASCADE': 390} |
| BMC proxy only | 0 | 0 | 0 | 0.0 | 0.0 | 0.0 | {} |

| Arm | Verified KI reached (union) | First verified KI (s, mean) | Suspected KI | RTL candidates (union, need triage) |
|---|---|---|---|---|
| FusionDV+Claude | KI-074, KI-DIVSQRT-BOX, KI-DIVSQRT-RM, KI-FCVT-NV | 38.04 | SI-DIVSQRT-FLAGS | 6: FFLAGS:fdiv.d:rm0, FFLAGS:fdiv.s:rm0, FFLAGS:fdiv.s:rm1, FPR_RESULT:fdiv.d:rm0, FPR_RESULT:fdiv.d:rm1, FPR_RESULT:fdiv.s:rm1 |
| UCB1 scheduler | KI-074, KI-DIVSQRT-BOX, KI-DIVSQRT-RM, KI-FCVT-NV | 8.72 | — | 4: FFLAGS:fcvt.d.s, FFLAGS:fdiv.d:rm0, FPR_RESULT:fdiv.d:rm1, FPR_RESULT:fdiv.s:rm0 |
| Round-robin | KI-074, KI-DIVSQRT-BOX, KI-DIVSQRT-RM, KI-FCVT-NV | 6.02 | SI-DIVSQRT-FLAGS | 11: FFLAGS:fcvt.d.s, FFLAGS:fdiv.d:rm0, FFLAGS:fdiv.d:rm1, FFLAGS:fdiv.s:rm0, FFLAGS:fdiv.s:rm1, FFLAGS:fmadd.s |
| DRVFuzz only (Mode A) | KI-074, KI-DIVSQRT-BOX, KI-DIVSQRT-RM | 2.07 | SI-DIVSQRT-FLAGS | 11: FFLAGS:fcvt.d.s, FFLAGS:fcvt.s.d, FFLAGS:fdiv.d:rm0, FFLAGS:fdiv.d:rm1, FFLAGS:fdiv.s:rm0, FFLAGS:fdiv.s:rm1 |
| Cascade only | KI-FCVT-NV | 13.35 | — | 0: — |
| BMC proxy only | — | — | — | 0: — |

| Group | K (equal testcases) | Validated after K testcases |
|---|---|---|
| E0/seed2 | 89 | {'cascade': 145, 'claude': 171, 'drvfuzz': 40, 'round_robin': 159, 'ucb': 155} |
| E0/seed3 | 94 | {'cascade': 138, 'claude': 163, 'drvfuzz': 89, 'round_robin': 158, 'ucb': 159} |
| E0/seed4 | 109 | {'cascade': 149, 'claude': 175, 'drvfuzz': 40, 'round_robin': 173, 'ucb': 168} |
| R7/seed2 | 122 | {'cascade': 2, 'claude': 5, 'drvfuzz': 3, 'round_robin': 1, 'ucb': 4} |
| R7/seed3 | 128 | {'cascade': 3, 'claude': 4, 'drvfuzz': 1, 'round_robin': 3, 'ucb': 4} |
| R7/seed4 | 129 | {'cascade': 2, 'claude': 4, 'drvfuzz': 1, 'round_robin': 3, 'ucb': 4} |

| Checkpoint/arm | validated per testcase | seconds to reach +N validated (mean; 'a/b seeds' if not all reached) |
|---|---|---|
| E0/bmc | 7.0 | {'5': 11.4, '10': 11.4, '25': '0/3 seeds', '50': '0/3 seeds', '100': '0/3 seeds', '150': '0/3 seeds', '200': '0/3 seeds'} |
| E0/cascade | 1.233 | {'5': 6.6, '10': 6.6, '25': 6.6, '50': 18.8, '100': 72.8, '150': '1/3 seeds', '200': '0/3 seeds'} |
| E0/claude | 1.754 | {'5': 16.9, '10': 16.9, '25': 22.6, '50': 70.5, '100': 165.3, '150': 424.1, '200': '0/3 seeds'} |
| E0/drvfuzz | 0.255 | {'5': 2.4, '10': 3.1, '25': 13.3, '50': '2/3 seeds', '100': '1/3 seeds', '150': '0/3 seeds', '200': '0/3 seeds'} |
| E0/round_robin | 1.002 | {'5': 2.6, '10': 4.2, '25': 8.3, '50': 10.8, '100': 78.3, '150': 280.2, '200': '0/3 seeds'} |
| E0/ucb | 0.878 | {'5': 3.9, '10': 3.9, '25': 6.5, '50': 12.6, '100': 49.9, '150': 218.0, '200': '0/3 seeds'} |
| R7/bmc | None | {'5': '0/3 seeds', '10': '0/3 seeds', '25': '0/3 seeds', '50': '0/3 seeds', '100': '0/3 seeds', '150': '0/3 seeds', '200': '0/3 seeds'} |
| R7/cascade | 0.018 | {'5': '0/3 seeds', '10': '0/3 seeds', '25': '0/3 seeds', '50': '0/3 seeds', '100': '0/3 seeds', '150': '0/3 seeds', '200': '0/3 seeds'} |
| R7/claude | 0.034 | {'5': '1/3 seeds', '10': '0/3 seeds', '25': '0/3 seeds', '50': '0/3 seeds', '100': '0/3 seeds', '150': '0/3 seeds', '200': '0/3 seeds'} |
| R7/drvfuzz | 0.006 | {'5': '0/3 seeds', '10': '0/3 seeds', '25': '0/3 seeds', '50': '0/3 seeds', '100': '0/3 seeds', '150': '0/3 seeds', '200': '0/3 seeds'} |
| R7/round_robin | 0.016 | {'5': '0/3 seeds', '10': '0/3 seeds', '25': '0/3 seeds', '50': '0/3 seeds', '100': '0/3 seeds', '150': '0/3 seeds', '200': '0/3 seeds'} |
| R7/ucb | 0.02 | {'5': '1/3 seeds', '10': '0/3 seeds', '25': '0/3 seeds', '50': '0/3 seeds', '100': '0/3 seeds', '150': '0/3 seeds', '200': '0/3 seeds'} |

| Checkpoint/arm | per-seed new validated | sd | plateau episodes (mean) | bins / wall s | agent calls | job CPU s | peak tree RSS MB | min MemAvailable MB |
|---|---|---|---|---|---|---|---|---|
| E0/bmc | {2: 21, 3: 21, 4: 21} | 0.0 | 0 | 1.21 | 0 | — | — | — |
| E0/cascade | {2: 147, 3: 142, 4: 155} | 6.56 | 2.33 | 0.25 | 0 | — | — | — |
| E0/claude | {2: 171, 3: 163, 4: 175} | 6.11 | 1 | 0.28 | 0 | — | — | — |
| E0/drvfuzz | {2: 89, 3: 104, 4: 43} | 31.79 | 6.33 | 0.13 | 0 | — | — | — |
| E0/round_robin | {2: 176, 3: 162, 4: 178} | 8.72 | 2.67 | 0.29 | 0 | — | — | — |
| E0/ucb | {2: 170, 3: 172, 4: 179} | 4.73 | 4 | 0.29 | 0 | — | — | — |
| R7/bmc | {2: 0, 3: 0, 4: 0} | 0.0 | 0 | 0.0 | 0 | — | — | — |
| R7/cascade | {2: 2, 3: 3, 4: 2} | 0.58 | 2.33 | 0.0 | 0 | — | — | — |
| R7/claude | {2: 5, 3: 4, 4: 4} | 0.58 | 1.33 | 0.01 | 0 | — | — | — |
| R7/drvfuzz | {2: 3, 3: 2, 4: 1} | 1.0 | 1.33 | 0.0 | 0 | — | — | — |
| R7/round_robin | {2: 3, 3: 3, 4: 3} | 0.0 | 2 | 0.01 | 0 | — | — | — |
| R7/ucb | {2: 4, 3: 5, 4: 4} | 0.58 | 2.67 | 0.01 | 0 | — | — | — |

| Paired comparison (per seed, A minus B) | diffs | mean | sd | wins/losses/ties | sign-test p |
|---|---|---|---|---|---|
| E0/claude-vs-round_robin/bins_per_wall_second | [-0.0083, 0.0017, -0.005] | -0.0039 | 0.0051 | 1/2/0 | 1.0 |
| E0/claude-vs-round_robin/new_validated | [-5, 1, -3] | -2.3333 | 3.0551 | 1/2/0 | 1.0 |
| E0/claude-vs-round_robin/validated_at_equal_testcases | [12, 5, 2] | 6.33 | None | 3/0/ |  |
| E0/claude-vs-ucb/bins_per_wall_second | [0.0017, -0.015, -0.0066] | -0.0066 | 0.0084 | 1/2/0 | 1.0 |
| E0/claude-vs-ucb/new_validated | [1, -9, -4] | -4 | 5.0 | 1/2/0 | 1.0 |
| E0/claude-vs-ucb/validated_at_equal_testcases | [16, 4, 7] | 9 | None | 3/0/ |  |
| E0/ucb-vs-cascade/bins_per_wall_second | [0.0383, 0.05, 0.04] | 0.0428 | 0.0063 | 3/0/0 | 0.25 |
| E0/ucb-vs-cascade/new_validated | [23, 30, 24] | 25.6667 | 3.7859 | 3/0/0 | 0.25 |
| E0/ucb-vs-cascade/validated_at_equal_testcases | [13, 22, 15] | 16.67 | None | 3/0/ |  |
| E0/ucb-vs-round_robin/bins_per_wall_second | [-0.01, 0.0167, 0.0016] | 0.0028 | 0.0134 | 2/1/0 | 1.0 |
| E0/ucb-vs-round_robin/new_validated | [-6, 10, 1] | 1.6667 | 8.0208 | 2/1/0 | 1.0 |
| E0/ucb-vs-round_robin/validated_at_equal_testcases | [-10, 7, 1] | -0.67 | None | 2/1/ |  |
| R7/claude-vs-round_robin/bins_per_wall_second | [0.0033, 0.0017, 0.0017] | 0.0022 | 0.0009 | 3/0/0 | 0.25 |
| R7/claude-vs-round_robin/new_validated | [2, 1, 1] | 1.3333 | 0.5774 | 3/0/0 | 0.25 |
| R7/claude-vs-round_robin/validated_at_equal_testcases | [4, 1, 1] | 2 | None | 3/0/ |  |
| R7/claude-vs-ucb/bins_per_wall_second | [0.0016, -0.0016, 0.0] | 0.0 | 0.0016 | 1/1/1 | 1.0 |
| R7/claude-vs-ucb/new_validated | [1, -1, 0] | 0 | 1.0 | 1/1/1 | 1.0 |
| R7/claude-vs-ucb/validated_at_equal_testcases | [1, 0, 0] | 0.33 | None | 1/0/ |  |
| R7/ucb-vs-cascade/bins_per_wall_second | [0.0034, 0.0033, 0.0034] | 0.0034 | 0.0001 | 3/0/0 | 0.25 |
| R7/ucb-vs-cascade/new_validated | [2, 2, 2] | 2 | 0.0 | 3/0/0 | 0.25 |
| R7/ucb-vs-cascade/validated_at_equal_testcases | [2, 1, 2] | 1.67 | None | 3/0/ |  |
| R7/ucb-vs-round_robin/bins_per_wall_second | [0.0017, 0.0033, 0.0017] | 0.0022 | 0.0009 | 3/0/0 | 0.25 |
| R7/ucb-vs-round_robin/new_validated | [1, 2, 1] | 1.3333 | 0.5774 | 3/0/0 | 0.25 |
| R7/ucb-vs-round_robin/validated_at_equal_testcases | [1, 1, 1] | 1 | None | 3/0/ |  |

| Group | Union of all arms | Bins only this arm found |
|---|---|---|
| E0/seed2 | 199 | {'bmc': 0, 'cascade': 1, 'claude': 6, 'drvfuzz': 5, 'round_robin': 1, 'ucb': 4} |
| E0/seed3 | 214 | {'bmc': 0, 'cascade': 1, 'claude': 13, 'drvfuzz': 8, 'round_robin': 1, 'ucb': 7} |
| E0/seed4 | 212 | {'bmc': 0, 'cascade': 5, 'claude': 10, 'drvfuzz': 1, 'round_robin': 3, 'ucb': 9} |
| R7/seed2 | 5 | {'bmc': 0, 'cascade': 0, 'claude': 1, 'drvfuzz': 0, 'round_robin': 0, 'ucb': 0} |
| R7/seed3 | 5 | {'bmc': 0, 'cascade': 0, 'claude': 0, 'drvfuzz': 0, 'round_robin': 0, 'ucb': 0} |
| R7/seed4 | 4 | {'bmc': 0, 'cascade': 0, 'claude': 0, 'drvfuzz': 0, 'round_robin': 0, 'ucb': 0} |
