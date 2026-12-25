# E1 targeted FL holes: measured 2026-10-29 UTC+7

Both deterministic Assembly tests passed independent Spike exit and RTL tohost selfcheck, zero reported deviations. RVFI-Spike instruction trace diff NOT run. Logical observed coverage is not feature-level functional closure.

| Test | FL / TP / coverage | Checker | Unique new bins vs prior1111 |
|---|---|---|---|
| f32_payload_nanbox | FL-019 / TP-012 / COV-020 | Eight exact FP32 patterns, full FLEN64 FLW raw readback, FSW payload and neighboring sentinel, FSD boxed memory, fflags0 | 11 cg_f_ext_mem +2 cg_fp_ctrl |
| pa56_pmp8 | FL-004/050/052 / TP-003/029 / COV-003/057/059 | Entries0..7, NAPOT exact54-bit CSR readback, supported bit53 kept, bits54/63 discarded, OFF/TOR even readback | 5 cg_pa_width +16 cg_pmp |

Total +34 unique vs1111. Logical cumulative1145/2275=50.33%, +289 vs E0,1130 remaining,26 eligible native cov files. F-memory11/11 and PA-width5/5 observed. Per-test new47 vs E0 includes13 already present in historical E1 and must not be added again.

FL-019 is FL row20, TP row13, Matrix sheet2 row21. FL-004 is FL row5, TP row4, Matrix sheet2 row4. FL-050/052 are FL rows51/53, TP row30. Exact rows and original file SHA256 are in fl_holes_mapping.json. Original FL/Testplan/Matrix files were read only.

## Configuration and sampling limits

* Executed build dependency manifest references core/include/cv64a6_imafdc_sv39_config_pkg.sv, with NrPMPEntries=8. FL-050 requires16 entries. Entries8..15 functional storage/matching are unsupported in this configuration. Do not change denominator or call this an RTL bug. Coverpoints that count CSR accesses may still hit unsupported entry bins without proving storage; this test uses only0..7.
* PLEN56 yields pmpaddr[53:0]. Entry0..7 NAPOT checks include bit0=1. OFF/TOR checks deliberately write even addresses because Spike implementation granularity can differ; odd-write forced-zero behavior in FL-052 is not independently proved here. Existing collector OFF/TOR bit0 bins only observe zero readback and do not by themselves prove odd-bit masking.
* FSW collector requires retired record with ops_vld, using captured operand_b; FLW uses retirement result and upper32 ones. This run hits all11 original bins without changing collectors or binary. Selfchecks independently compare payload/box bits. cg_fp_ctrl two incidental bins are measured stimulus evidence, not extra independent requirements checked.
* Sv39105 missing needs page-table/ASID tests and exact A/D fault/repair checks. Inspect collector and ASID width before assuming16 ASID bits are implemented. No unsupported classification made without config evidence.
* Memory-map180 missing needs harness-map and bus-response correlation. No peripheral access test was added.
* fence.t68 missing: custom0x0B is project-specific, controller effects and measurement depend on timing/MTIP/U exit. Generic Spike ISA does not supply this project-specific reference; requires a separate DUT-only oracle or supported custom ISS before dual-selfcheck acceptance.
* perf255 and WFI10 missing remain unclassified for reachability. WFI no-event may stall unless harness supplies wakeup. No claim that missing bins mean RTL bugs.

## Reproduction and provenance

`~/riscv-tools/dvvenv/bin/python ~/fusiondv-cva6-integration-v110/tools/e1_directed_starter/run_e1.py --families fl_holes --count 2 --seed 20261032 --execute`

Linker and nm both enforce tohost0x80004000. Run contains ASM, ELF, compile/Spike/RTL logs, native .dat and summary. provenance holds generator, collector, DUT/config source snapshots and SHA256. Binary hash is in manifest; collectors were not rebuilt or modified. E0 SHA256 remains0689c9d26cdb4b234ee468c03f4b45881ba3530c3badafc4d0217c27c7057836. Old E1 reports and previously accepted .dat hashes verified during cumulative merge. Original generator/runner backups are in audit_holes_20261029T101530. Old cumulative four files preserved under cumulative_history by original summary hash.

Logical merge is reproducible using tools/e1_directed_starter/merge_cumulative.py. It verifies actual native .dat schema, selfcheck eligibility, old accepted hashes, baseline, report hashes; uses boolean union and atomic per-file replacement. Each changed cumulative version is snapshotted. A second run is expected unchanged. No native .dat merge was performed.

Next: targeted SATP/ASID readback + SFENCE forms, then Sv39 A/D page-fault/repair. Keep baseline2275 denominator and separate config/harness restrictions from observed holes.

## All remaining groups after this run

| Group | Hit / total | Remaining |
|---|---|---|
| cg_atomic | 41/65 | 24 |
| cg_atomic_permission | 19/24 | 5 |
| cg_compressed | 116/182 | 66 |
| cg_core_config | 5/6 | 1 |
| cg_csr | 54/130 | 76 |
| cg_d_ext_arith | 20/25 | 5 |
| cg_d_ext_conv | 45/71 | 26 |
| cg_d_ext_fma | 9/10 | 1 |
| cg_d_ext_misc | 13/16 | 3 |
| cg_debug | 11/40 | 29 |
| cg_exception | 11/47 | 36 |
| cg_extra_isa | 53/72 | 19 |
| cg_f_ext_arith | 23/25 | 2 |
| cg_f_ext_conv | 42/61 | 19 |
| cg_f_ext_fma | 9/10 | 1 |
| cg_fence | 4/14 | 10 |
| cg_fence_t | 1/69 | 68 |
| cg_fp_ctrl | 14/33 | 19 |
| cg_interrupt | 17/73 | 56 |
| cg_m_ext | 42/55 | 13 |
| cg_memory_map | 9/189 | 180 |
| cg_perf | 4/259 | 255 |
| cg_pmp | 32/73 | 41 |
| cg_privilege | 7/19 | 12 |
| cg_rv64i_alu | 158/168 | 10 |
| cg_rv64i_mem | 39/43 | 4 |
| cg_superscalar | 9/10 | 1 |
| cg_sv39 | 4/109 | 105 |
| cg_trap_context | 215/220 | 5 |
| cg_trap_vector | 11/39 | 28 |
| cg_wfi | 1/11 | 10 |

Runner metadata follow-up: future runs also snapshot all collector SV files and generator sources automatically; generator hash now selects fl_holes.py for this family. The executed run retains its original source snapshots unchanged.
