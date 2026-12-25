# E1 VM directed results

Measured cumulative: **1240/2275 (54.51%)**, up95 unique bins from1145/2275 (50.33%). Remaining1035. E0 stays856/2275, SHA2560689c9d26cdb4b234ee468c03f4b45881ba3530c3badafc4d0217c27c7057836.

Four tests passed independent GCC build, Spike exit0 and RTL tohost selfcheck, no reported deviations. RVFI-Spike trace diff not run. These are observed RTL coverage bins, not a claim of complete functional verification. Native .dat files retained; cumulative is a logical boolean union, no native .dat merge.

## Executed tests and sequential unique contributions

| Test | Requirement and oracle | Unique bins added |
|---|---|---:|
| fl_vm_000_satp_patterns_warl | FL-056/058, TP-032, COV-063/064: Bare/Sv39; exact44-bit PPN and16-bit ASID zero/allones/walking-one readback; unsupported MODE15 changes ASID,PPN,both, entire SATP unchanged with no trap. Arbitrary PPN used only in physical M mode. | 69 |
| fl_vm_001_sfence_mapping | FL-057/061, TP-033/034, COV-065/068:3-level4KiB S-effective data translation using MPRV; old/new mapping across all4 SFENCE scopes; new PA/data checked after fence; translated stores checked physically. Before-fence may legally see either old or new, and non-target translations may be over-fenced. | 8 |
| fl_vm_002_ad_data_fault_retry | FL-057/059/061 plus FL-064/065/067, TP-033/034, COV-065/066/068: A0 load/store,D0 store exact cause13/15, mepc and mtval; PTE and data unchanged at fault; software sets A/D, fences, retries with exactly1 fault per scenario; postretry data/PTE checked. | 11 |
| fl_vm_003_ad_fetch_fault_retry | FL-057/059/061 plus FL-063/067, TP-033/034, COV-065/066/068: S-mode A0 fetch exact cause12/PC/VA, unchanged PTE; software sets A,fences,retries; intentional illegal instruction marker then produces exact cause2/PC/encoding, proving successful instruction fetch. MPP=S checked. | 7 |

Per-test contributions above are sequential unions, not raw new-vs-E0 counts. First3 tests together add88 bins; fetch test adds7 more.

## Changed groups

| Group | Before | After | Added |
|---|---:|---:|---:|
| cg_core_config | 5/6 | 6/6 | 1 |
| cg_csr | 54/130 | 56/130 | 2 |
| cg_exception | 11/47 | 15/47 | 4 |
| cg_privilege | 7/19 | 10/19 | 3 |
| cg_sv39 | 4/109 | 89/109 | 85 |

## VM coverage and limits

cg_sv39 is89/109,20 missing. All66 SATP field/mode bins,5 SATP WARL scenario bins,8 A/D bins,6 SFENCE scope/visibility bins are observed. 4KiB leaf and fetch/load/store access bins are hit. cg_core_config is now6/6.

ASID width confirmed: core/include/ariane_pkg.sv ASID_WIDTH=16 for RV64; core/cva6.sv connects ASID_WIDTH into csr_regfile.AsidWidth; CSR masks fields accordingly. Full16-bit architectural readback also passed in both simulators.

The collector's field-pattern bins sample committed write values. Test0 additionally checks full CSR readback after every supported write, so these hits are accompanied by storage checks. Unsupported MODE15 is a representative negative encoding, not all unsupported MODE encodings. No reset signal test was added; initial SATP zero was checked after bare startup.

Old-mapping-before-fence is an observation, not a mandatory ISA outcome. Both old/new values are allowed by the checker before the fence. After each requested fence scope the checker strictly requires the new mapping. No claim of retaining non-target TLB entries is made.

Data translation tests use MPRV effective S privilege while executing M-mode physical code. The fetch test actually enters S mode. S-mode TVM gates, SUM/MXR/U permission matrix, superpages and noncanonical addresses remain untested in these scenarios. No RTL, collector or binary modifications were made. .vmdata page tables reside at0x80008000 onward; linker/nm enforce tohost0x80004000.

## Exact remaining SV39 bins

- cg_sv39.cp_pte_permission_scenario.S_load_U_page_SUM0_fault
- cg_sv39.cp_pte_permission_scenario.S_load_U_page_SUM1_allow
- cg_sv39.cp_pte_permission_scenario.S_load_Xonly_MXR0_fault
- cg_sv39.cp_pte_permission_scenario.S_load_Xonly_MXR1_allow
- cg_sv39.cp_pte_permission_scenario.U_fetch_U_Xpage_allow
- cg_sv39.cp_pte_permission_scenario.U_load_U_Rpage_allow
- cg_sv39.cp_pte_permission_scenario.U_store_U_Wpage_allow
- cg_sv39.cp_pte_permission_scenario.W1_R0_reserved_fault
- cg_sv39.cp_pte_permission_scenario.reserved_or_invalid_PTE_fault
- cg_sv39.cp_sv39_translation_scenario.L1_superpage_aligned_success
- cg_sv39.cp_sv39_translation_scenario.L1_superpage_misaligned_fault
- cg_sv39.cp_sv39_translation_scenario.L2_superpage_aligned_success
- cg_sv39.cp_sv39_translation_scenario.L2_superpage_misaligned_fault
- cg_sv39.cp_sv39_translation_scenario.noncanonical_VA_fault
- cg_sv39.cp_tvm_vmop_scenario.TVM0_S_SFENCE_allowed
- cg_sv39.cp_tvm_vmop_scenario.TVM0_S_satp_read_allowed
- cg_sv39.cp_tvm_vmop_scenario.TVM0_S_satp_write_allowed
- cg_sv39.cp_tvm_vmop_scenario.TVM1_S_SFENCE_IllegalInstruction
- cg_sv39.cp_tvm_vmop_scenario.TVM1_S_satp_read_IllegalInstruction
- cg_sv39.cp_tvm_vmop_scenario.TVM1_S_satp_write_IllegalInstruction

## Next priorities

1. TVM=0/1 S-mode SATP read/write and SFENCE with exact IllegalInstruction checking (6 bins).
2. PTE U/R/W/X, SUM/MXR, invalid/reserved PTE cases (9 bins).
3. Aligned/misaligned2MiB and1GiB superpages (4 bins), then noncanonical VA (1 bin). Existing collector documents a noncanonical access-vs-page-fault deviation; classify measured behavior and never accept a deviation simply to raise coverage.

Other major holes remain memory-map180, performance255, fence.t68, interrupt56, PMP41 and WFI10. Hardware config is still8 PMP entries vs FL16; unchanged denominator2275. Missing bins are not automatically DUT bugs.

## Reproduction

All4 scenarios in one new run:

```bash
~/riscv-tools/dvvenv/bin/python ~/fusiondv-cva6-integration-v110/tools/e1_directed_starter/run_e1.py --families fl_vm --count 4 --seed 20261033 --execute
```

Executed first3 with --count3 --seed20261033; executed fetch separately with --start-index3 --count1 --seed20261034. Current generator reproduces all4 executed Assembly files byte-for-byte. Replays should add0 unique bins absent new behavior.

FL original row snapshots/hashes live in each run's fl_mapping.json (selected from fl_vm_mapping.json). Manifest records generator/RTL binary/bridge/source hashes; provenance snapshots include collectors and DUT configuration. VM_RESULTS_PROVENANCE.json records ASM/ELF/log/.dat hashes, exact test/run paths, and incremental bin names. Source snapshots identify inspected code; binary hash identifies the executed model; no fresh rebuild equivalence is asserted.

Logical merge verifies E0 hash, old accepted coverage hashes, reports and matching2275-bin schema; preserves old cumulative under cumulative_history; boolean union prevents double counting. Old runs stay immutable.

## Full current group coverage

| Group | Hit/total | Remaining |
|---|---:|---:|
| cg_atomic | 41/65 | 24 |
| cg_atomic_permission | 19/24 | 5 |
| cg_compressed | 116/182 | 66 |
| cg_core_config | 6/6 | 0 |
| cg_csr | 56/130 | 74 |
| cg_d_ext_arith | 20/25 | 5 |
| cg_d_ext_conv | 45/71 | 26 |
| cg_d_ext_fma | 9/10 | 1 |
| cg_d_ext_mem | 10/10 | 0 |
| cg_d_ext_misc | 13/16 | 3 |
| cg_debug | 11/40 | 29 |
| cg_exception | 15/47 | 32 |
| cg_extra_isa | 53/72 | 19 |
| cg_f_ext_arith | 23/25 | 2 |
| cg_f_ext_conv | 42/61 | 19 |
| cg_f_ext_fma | 9/10 | 1 |
| cg_f_ext_mem | 11/11 | 0 |
| cg_f_ext_misc | 16/16 | 0 |
| cg_fence | 4/14 | 10 |
| cg_fence_t | 1/69 | 68 |
| cg_fp_ctrl | 14/33 | 19 |
| cg_interrupt | 17/73 | 56 |
| cg_m_ext | 42/55 | 13 |
| cg_memory_map | 9/189 | 180 |
| cg_pa_width | 5/5 | 0 |
| cg_perf | 4/259 | 255 |
| cg_pmp | 32/73 | 41 |
| cg_privilege | 10/19 | 9 |
| cg_reset_boot | 4/4 | 0 |
| cg_rv64_width | 14/14 | 0 |
| cg_rv64i_alu | 158/168 | 10 |
| cg_rv64i_ctrl | 47/47 | 0 |
| cg_rv64i_mem | 39/43 | 4 |
| cg_superscalar | 9/10 | 1 |
| cg_sv39 | 89/109 | 20 |
| cg_trap_context | 215/220 | 5 |
| cg_trap_vector | 11/39 | 28 |
| cg_wfi | 1/11 | 10 |
