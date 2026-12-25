"""Build /home/kiman/fusiondv-r7-wip/r7/knowledge/known_issues.json (read-only on inputs)."""
import json, re, os, sys, collections, hashlib
sys.path.insert(0, os.path.dirname(__file__))
import kb

W = '/home/kiman/fusiondv-r7-wip'
OUT = W + '/r7/knowledge/known_issues.json'
S = 'r7/build/src-r7/'          # compiled sources (relative to work tree)
C = S + 'core/'
V = S + 'vendor/openhwgroup/cvfpu/src/'
COV = S + 'src/cov/'
EXT = '/home/kiman/fusiondv-cva6-integration-v110/'
DL = '/mnt/c/Users/kiman/Downloads/'

notes = json.load(open(W + '/r7/provenance/oracle_classes_notes.json'))
IGN99 = sorted(notes['source_ignored_policy_included']['bins'])


def summarize(rx=None, ids=None):
    if ids is None:
        r = re.compile(rx)
        ids = sorted(b for b in kb.U if r.search(b))
    missing = [b for b in ids if b not in kb.U]
    ids = [b for b in ids if b in kb.U]
    st = collections.Counter(kb.stat(b) for b in ids)
    pol = collections.Counter(kb.P[b] for b in ids)
    s = dict(matched=len(ids), policy=dict(pol), r7_status=dict(st),
             stage_f_observed_nonzero=sum(1 for b in ids if kb.U[b]['count'] > 0))
    if missing:
        s['not_in_universe'] = missing
    if len(ids) <= 40:
        s['bins'] = [dict(id=b, policy=kb.P[b], r7=kb.stat(b), stage_f_count=kb.U[b]['count']) for b in ids]
    return s


E = []


def add(id, kind, title, affected, status, evidence, consequence, provenance=None, notes=None, rx=None, ids=None):
    e = dict(id=id, kind=kind, title=title, affected_bins_or_groups=affected, status=status,
             evidence=evidence, consequence_for_planning=consequence)
    if provenance:
        e['provenance'] = provenance
    if notes:
        e['notes'] = notes
    if rx is not None or ids is not None:
        e['bin_summary'] = summarize(rx, ids)
    E.append(e)


KI1 = 'fusiondv-cva6-integration-v110/experiments/cva6_closure/known_issues_v1.json'
KTSV = EXT + 'reports/mentor_coverage_20261102/known_issues.tsv'
KREV = EXT + 'reports/scope_continue_20261104/mentor_issue_source_review.tsv'
IMPL = DL + 'cva6-pulp-v1.0.0-coverage-impl.md'
LED = 'evidence/WT_BUG_LEDGER_VI.md'
R7 = 'BAO_CAO_R7_VI.md'
GOC = 'r7/provenance/gen_oracle_classes.py'
ORA = 'fusiondv-cva6-integration-v110/tools/cva6_oracle.py'
CAMP = 'fusiondv-cva6-integration-v110/tools/cva6_campaign_wt.py'
PB = 'r7/audit_result/pending_bins.tsv'
R5H = 'evidence/r5/hole_inventory.tsv'

# ---------------------------------------------------------------- planner-wide rule first
rx_dev = (r"cg_atomic_permission\.cp_lrsc_permission_scenario\.LR_R_denied|cg_exception\.cp_load_exception_scenario\.LR_.*|"
          r"cg_pmp\.cp_pmp_permission_scenario\.LR_Ronly.*|cg_privilege\.(cp_mprv_clear|cross_xret_mprv_clear).*|"
          r"cg_exception\.cp_tval_contract_scenario\.(software_EBREAK_PC|ECALL_0|interrupt_0)|cg_sv39\.cp_sv39_translation_scenario\.noncanonical_VA_fault")
add('SN-001', 'SAMPLER_NOTE',
    'DUT built in sampler "scenario" mode (CVA6_COV_SPEC_STRICT undefined): deviation bins hit on the deviation itself, and any non-TVAL deviation voids the whole run in the R7 gate',
    {'regex': rx_dev, 'also': 'cg_trap_vector *BASE_plus_4xcause bins when DEV_044 fires (trap_cov.sv:126-133)'},
    'VERIFIED',
    [COV + 'cva6_cov_pkg.sv:295-308 (SPEC_STRICT default 0, scenario mode)',
     COV + 'cva6_cov_pkg.sv:315-328 (dev_e list: DEV_042/044/060/065/071/074x3/082/083/084)',
     'r7/build/verilator_args.json:82 ("+define+" with no CVA6_COV_SPEC_STRICT; no SPIKE_TANDEM)',
     ORA + ':383 (TVAL_DEVIATIONS = DEV_074_ECALL/EBREAK/IRQ_TVAL only)',
     ORA + ':401-402 (any other deviation id -> DEVIATION_REVIEW run blocker)',
     GOC + ':412-414 (known_deviation group, 15 bins)', R7 + ':97'],
    'Never put a stimulus that triggers DEV_042/044/060/065/071 (MRET/SRET with MPRV=1 to S/U, vectored IRQ via non-256B-aligned stvec, LR on R-only PMP or LR faults, non-canonical VA under translation) into a run meant to earn credit for other bins: the whole run is voided.',
    rx=rx_dev)

# ---------------------------------------------------------------- KNOWN RTL ISSUES (mentor list + candidates)
rx042 = r"cg_privilege\.(cp_mprv_clear|cross_xret_mprv_clear)\."
add('KI-042', 'KNOWN_RTL_ISSUE', 'COV-042: MRET/SRET do not clear mstatus.MPRV when returning below M (RVH=0)',
    {'regex': rx042}, 'VERIFIED',
    [C + 'csr_regfile.sv:2020-2041 (MRET: mprv clear only at :2040 inside "if (CVA6Cfg.RVH)" at :2035)',
     C + 'csr_regfile.sv:2063 (SRET mprv clear also inside RVH branch)',
     C + 'include/cv64a6_imafdc_sv39_config_pkg.sv:26 (CVA6ConfigHExtEn = 0)',
     COV + 'privilege_cov.sv:92-98 (oblig; dev_note DEV_042; sample passes 1 for "cleared" unless SPEC_STRICT)',
     KI1 + ':7-14', KTSV + ':2', KREV + ':2 (RTL_SUPPORTS_REPORTED_BUG)', IMPL + ':97',
     'evidence/r4/hole_inventory.json (DEV_042_MPRV_NOT_CLEARED tags on 6 holes)'],
    'Do not target cg_privilege MPRV-clear bins: the only way to hit them is the deviation itself (run voided by SN-001); MRET_to_M_x_required_and_observed is additionally unreachable (SN-010). Needs a reviewed waiver, not tests.',
    provenance=['known_issues_v1.json COV-042', 'mentor known_issues.tsv KNOWN_COV-042', 'coverage-impl.md section 5'],
    notes='Static RTL reading; no fresh DUT run in R7 reproduces it (UNVERIFIED by simulation).', rx=rx042)

rx071 = r"cg_exception\.cp_load_exception_scenario\.LR_|cg_atomic_permission\.cp_lrsc_permission_scenario\.LR_R_denied"
add('KI-071', 'KNOWN_RTL_ISSUE', 'COV-017/COV-071: LR faults report store causes 6/7/15 instead of 4/5/13 (LR decoded as fu=STORE)',
    {'regex': rx071}, 'VERIFIED',
    [C + 'decoder.sv:1263-1265 (OpcodeAmo incl. LR -> instruction_o.fu = STORE)',
     C + 'mmu_sv39/mmu.sv:358,394-406,446-483 (lsu_is_store_q selects ACCESS_WRITE and STORE_PAGE_FAULT/ST_ACCESS_FAULT)',
     C + 'load_store_unit.sv:595-596 (misaligned with fu==STORE -> ST_ADDR_MISALIGNED)',
     COV + 'exception_cov.sv:181-199 (LR 6/7/15 mapped to LR_4/5/13 bins + DEV_071)',
     LED + ':69 (lr_misaligned DUT cause 6 / Spike 4; lr_pmp_denied 7 / 5; same ELF replay)',
     KI1 + ':16-25', KTSV + ':3', KREV + ':3', IMPL + ':101'],
    'Do not target LR_cause4/5/13 or LR_R_denied: every hit comes with DEV_071 (run voided) and TRAP cause differs from Spike; waiver required.',
    provenance=['known_issues_v1.json COV-017/071', 'mentor tsv KNOWN_COV-017_071', 'WT bug ledger re-audit replay'], rx=rx071)

add('KI-060', 'KNOWN_RTL_ISSUE', 'COV-060: LR on a PMP R=1/W=0 region is checked as a write and faults (cause 7)',
    {'ids': ['cg_pmp.cp_pmp_permission_scenario.LR_Ronly_allow']}, 'VERIFIED',
    [C + 'decoder.sv:1263-1265', C + 'load_store_unit.sv:218 (lsu_is_store_i = st_translation_req)',
     C + 'mmu_sv39/mmu.sv:358 (pmp_access_type = lsu_is_store_q ? ACCESS_WRITE : ACCESS_READ)',
     COV + 'pmp_cov.sv:176-184 (scenario hit on fault + DEV_060)',
     LED + ':69 (lr_pmp_readonly: DUT to FAIL handler, Spike LR returns 0xabcdef)',
     'BAO_CAO_BAN_GIAO_VI.md:45 (CVA6 trap cause 7 at LR.D, Spike reads; DEV_060/DEV_071; 0 credit)',
     R5H + ':375 (BLOCKED_KNOWN_BUG)', KI1 + ':27-35', KTSV + ':4', KREV + ':4'],
    'Skip LR_Ronly_allow: on this RTL the bin is only hit through the fault path, which carries DEV_060/071 and a Spike TRAP mismatch.',
    ids=['cg_pmp.cp_pmp_permission_scenario.LR_Ronly_allow'])

rx074 = r"cg_exception\.cp_tval_contract_scenario\.(ECALL_0|software_EBREAK_PC|interrupt_0)|cg_trap_context\.cp_tval_payload_class\.PC"
add('KI-074', 'KNOWN_RTL_ISSUE', 'COV-074: xtval holds the instruction encoding on ECALL/EBREAK (and, by static reading, on interrupts) instead of 0 / PC',
    {'regex': rx074}, 'VERIFIED',
    [C + 'decoder.sv:1506-1508 (ex.tval = instruction bits for every decoder exception when TvalEn)',
     C + 'decoder.sv:1524-1541 (ECALL/EBREAK paths do not override tval)',
     C + 'csr_regfile.sv:1791-1798,1835-1842 (zeroing only when ariane_pkg::ZERO_TVAL)',
     C + 'include/ariane_pkg.sv:119-125 (ZERO_TVAL=1 only under SPIKE_TANDEM)',
     C + 'include/cv64a6_imafdc_sv39_config_pkg.sv:68 (TvalEn = 1)',
     COV + 'exception_cov.sv:133-161 (DEV_074_IRQ/EBREAK/ECALL; bins hit in scenario mode)',
     LED + ':33,39,73 (mtval RTL 0x73 vs Spike 0; E-stage credit only for cause/source/target bins)',
     LED + ':75 (DEV_074_EBREAK_TVAL still open)', ORA + ':413-414 (bins with "tval" in name need TRAP_TVAL)',
     KI1 + ':37-45', KTSV + ':5', KREV + ':5 (REPRODUCED_ECALL_MONITOR_DEVIATION)'],
    'ECALL/EBREAK/IRQ tests remain usable for cause/epc/privilege bins (TVAL deviations do not void runs), but do not target the ECALL_0/software_EBREAK_PC/interrupt_0 tval bins; cp_tval_payload_class.PC also looks unreachable (see notes).',
    notes='IRQ part is static reading only (UNVERIFIED by run). cp_tval_payload_class.PC: trap_cov.sv:105-114 classifies tv==pc as PC only if not VA/encoding; with EBREAK tval=encoding this appears unreachable on this RTL - UNVERIFIED inference.',
    rx=rx074)

rx044 = r"cg_trap_vector\.(cp_target_check\.PC_equals_BASE_plus_4xcause|cross_mode_target_check\..*4xcause|cross_vectored_csr_cause\.stvec_)"
add('KI-044', 'KNOWN_RTL_ISSUE', 'COV-044: vectored trap target is {base[63:8],cause,00}; stvec base is not forced to 256B alignment (mtvec is)',
    {'regex': rx044}, 'VERIFIED',
    [C + 'csr_regfile.sv:2303-2312 (trap_vector_base_o[7:2] = cause)', C + 'csr_regfile.sv:1163 (stvec write keeps base bits)',
     C + 'csr_regfile.sv:1411-1415 (mtvec vectored forced to 256B alignment)',
     COV + 'trap_cov.sv:126-133 (DEV_044 when handler pc == RTL target != base+4*cause)',
     KI1 + ':77-85', KTSV + ':9', KREV + ':9 (CONTRACT_REVIEW_NOT_GENERIC_ISA_BUG)', IMPL + ':98',
     'evidence/r4/hole_inventory.json (DEV_044_VECTOR_OFFSET_OR tags on 11 holes)'],
    'Always program stvec (vectored) with a 256B-aligned base; a misaligned base fires DEV_044 and voids the run.',
    rx=rx044)

add('KI-065', 'KNOWN_RTL_ISSUE', 'COV-065: non-canonical Sv39 VA raises ACCESS fault (1/5/7) instead of PAGE fault (12/13/15) on fetch AND load/store',
    {'ids': ['cg_sv39.cp_sv39_translation_scenario.noncanonical_VA_fault']}, 'VERIFIED',
    [C + 'mmu_sv39/mmu.sv:221-226 (fetch: INSTR_ACCESS_FAULT)', C + 'load_store_unit.sv:163,606-625 (overflow -> LD/ST_ACCESS_FAULT)',
     COV + 'sv39_cov.sv:326-337 (bin + DEV_065)', IMPL + ':100,106-108 (author correction: data path also checks)',
     KI1 + ':87-95', KTSV + ':10', KREV + ':10'],
    'Do not target noncanonical_VA_fault and keep non-canonical addresses out of translated multi-bin tests: the hit fires DEV_065 (run voided) and TRAP/TRAP_TVAL differ from Spike.',
    notes='Mentor text "observed only on fetch" (known_issues_v1.json:91) is contradicted by RTL load_store_unit.sv:163/606 and by the sampler author (coverage-impl.md:106-108); the real deviation is the cause class.',
    ids=['cg_sv39.cp_sv39_translation_scenario.noncanonical_VA_fault'])

add('KI-PMP-TOR', 'KNOWN_RTL_ISSUE', 'PMP: locked TOR entry i+1 does not lock pmpaddr[i] when entry i is not TOR (guard tests entry i mode)',
    {'groups': ['cg_pmp (pmpaddr writes below a locked TOR)', 'any CSR_STATE bin in such a run']}, 'VERIFIED',
    [C + 'csr_regfile.sv:1640-1644 (!(pmpcfg_q[index+1].locked && pmpcfg_q[index].addr_mode == TOR))',
     LED + ':36 (stage D locked_tor_data_range: RTL pmpaddr0 0x20002000->0x20002010, Spike keeps)', LED + ':72',
     KTSV + ':11', KREV + ':11', EXT + 'experiments/manual_directed/pmp_tor_lower_bound_confirm_20261101/comparison.json',
     'BAO_CAO_BAN_GIAO_VI.md:48 (PMP TOR lower-bound lock diagnostic only)'],
    'Avoid writing pmpaddr[i] below a locked TOR entry while entry i is OFF/NA4/NAPOT in credit runs (CSR_STATE mismatch vs Spike); with entry i=TOR the guard works.',
    notes='Not in the mentor list (candidate found by the project).')

add('KI-MPP2', 'KNOWN_RTL_ISSUE', 'mstatus.MPP accepts reserved value 2 (no WARL legalization, RVU=1); Spike legalizes',
    {'ids': ['cg_csr.cross_status_field_value.MPP_x_value_2']}, 'VERIFIED',
    [C + 'csr_regfile.sv:1338-1353 (mstatus_d = csr_wdata; MPP untouched)', C + 'csr_regfile.sv:1652-1654 (MPP forced only when !RVU)',
     LED + ':38,74 (RTL mstatus 0x...7000 vs Spike 0x...6000)', R7 + ':228', R5H + ':67 (SAMPLER_NATIVE_MISMATCH: ignore rule in SV)'],
    'Do not write MPP=2 in credit runs (CSR_STATE mismatch); the bin is also an SV ignore_bins entry kept in the denominator (SE-IGN99), so it awaits a scope decision.',
    ids=['cg_csr.cross_status_field_value.MPP_x_value_2'])

add('KI-ZEXTH', 'KNOWN_RTL_ISSUE', 'RV64 ZEXT.H (OP-32 funct7=0x04,funct3=4) and C.ZEXT.H decode as illegal',
    {'ids': ['cg_extra_isa.cp_zbb_opcode.ZEXT_H', 'cg_extra_isa.cp_exact_opcode.C_ZEXT_H']}, 'VERIFIED',
    [C + 'decoder.sv:754 (ZEXTH only under OpcodeOp, :434)', C + 'decoder.sv:787-826 (OpcodeOp32 bitmanip table has no {0000100,100})',
     C + 'compressed_decoder.sv:610-622 (c.zext.h expands to OpcodeOp32 funct7=4 funct3=4)',
     LED + ':71 (zext_h/compressed_zext_h: RTL illegal, Spike writes 0xbeef)', R5H + ':108-109 (BLOCKED_KNOWN_BUG)',
     KTSV + ':13', KREV + ':13'],
    'Do not target ZEXT_H/C_ZEXT_H; they are unreachable on this RTL (always illegal-instruction trap).',
    ids=['cg_extra_isa.cp_zbb_opcode.ZEXT_H', 'cg_extra_isa.cp_exact_opcode.C_ZEXT_H'])

rxfcvt = r"cg_[fd]_ext_conv\.cross_conv_opcode_boundary\.FCVT_(W|L)_[SD]_x_min_in_range"
add('KI-FCVT-NV', 'KNOWN_RTL_ISSUE', 'FCVT.W/L from FP with exact INT_MIN (-2^31 / -2^63) raises NV although the value is representable',
    {'regex': rxfcvt}, 'VERIFIED',
    [V + 'fpnew_cast_multi.sv:441-445 (input_exp >= int_width-1+op_mod -> of_before_round)',
     V + 'fpnew_cast_multi.sv:697-702 (of_before_round -> special result, NV)',
     EXT + 'experiments/manual_directed/fp_exact_boundaries_20261101/comparison.json (csrr fflags: RTL x6=16, Spike 0; older work-ver-cov binary)',
     KTSV + ':12', KREV + ':12', COV + 'd_ext_cov.sv:143-149 (bnd_mask: NV -> just_below/above, else res==INT_MIN -> min_in_range)'],
    'Exact INT_MIN inputs will never hit min_in_range on this DUT (NV set); see SN-FCVT-REACH before spending budget on these 4 bins.',
    notes='Root cause from static reading plus one archived mismatch; not re-run on the R7 DUT.', rx=rxfcvt)

rxdiv = r"cg_[fd]_ext_arith\.cp_[fd]_arith_opcode\.(FDIV|FSQRT)_[SD]|cg_fp_ctrl\.cp_rm\.(RDN|RUP|RMM)"
add('KI-DIVSQRT-RM', 'KNOWN_RTL_ISSUE', 'FDIV/FSQRT (PULP div_sqrt_mvp) misround RDN/RUP/RMM: encodings 2/3 swapped (PLUSINF/MINUSINF) and RMM treated as truncate',
    {'regex': rxdiv, 'note': 'bins already KEPT; issue affects FPR_RESULT/FFLAGS of any run using these ops+modes'}, 'VERIFIED',
    ['r7/audit_result/fpu_findings.json (28 rows kind=result arbiter=DUT_WRONG, only RDN/RUP/RMM; summary lines 1-50)',
     V + 'fpu_div_sqrt_mvp/hdl/defs_div_sqrt_mvp.sv:17-21 (C_RM_PLUSINF=2, C_RM_MINUSINF=3)',
     V + 'fpnew_pkg.sv:138-142 (RDN=2, RUP=3, RMM=4)',
     V + 'fpnew_divsqrt_multi.sv:278-285 (RM_SI <= rnd_mode_q unmapped)',
     V + 'fpu_div_sqrt_mvp/hdl/norm_div_sqrt_mvp.sv:403-414 (RMM falls to default: no round-up)',
     V + 'fpnew_top.sv:21 (PulpDivsqrt=1 default)', R7 + ':219-223'],
    'In generated FP tests use only RNE/RTZ for FDIV/FSQRT (static or via frm) unless the target needs RDN/RUP/RMM, in which case expect FPR_RESULT mismatch and no credit.',
    notes='Root-cause mapping (encoding mismatch) is my static reading of vendored cvfpu, consistent with all 28 arbitrated rows; not confirmed by waveform.', rx=rxdiv)

add('KI-DIVSQRT-BOX', 'KNOWN_RTL_ISSUE', 'FSQRT.S with non-NaN-boxed operand returns +0 instead of canonical NaN (div/sqrt ignores is_boxed_i)',
    {'groups': ['cg_f_ext_arith FSQRT_S value-class bins (FP_OPERAND_BOX)', 'FDIV.S same path (unobserved)']}, 'VERIFIED',
    ['r7/audit_result/fpu_findings.json:53,237,372,507 (4 rows kind=unboxed_operand: DUT 0xffffffff00000000 vs Spike 0xffffffff7fc00000)',
     V + 'fpnew_divsqrt_multi.sv:33 (is_boxed_i declared; no other use in file)', R7 + ':224-225'],
    'Do not feed un-NaN-boxed single operands to FSQRT.S/FDIV.S in credit runs (FPR_RESULT mismatch); FDIV.S behaviour is UNVERIFIED (inferred only).')

add('SI-DIVSQRT-FLAGS', 'SUSPECTED_RTL_ISSUE', 'FDIV/FSQRT raise OF with infinite operand (60 rows) and UF on exact subnormal result (20 rows); Spike raises neither',
    {'groups': ['cg_fp_ctrl.cp_fflags.OF', 'cg_fp_ctrl.cp_fflags.UF', 'FFLAGS class of FDIV/FSQRT bins']}, 'DOCUMENTED_ONLY',
    ['r7/audit_result/fpu_findings.json (80 rows kind=flags, arbiter=null: dut_flags 4 vs 0 x60, 2 vs 0 x20)', R7 + ':226'],
    'Avoid infinity operands and exact-subnormal quotients in FDIV/FSQRT when the run must pass FFLAGS; adjudication (who is right) not automated.',
    notes='Spike-correct per IEEE 754 is the report author opinion (BAO_CAO_R7_VI.md:226); UNVERIFIED by an independent oracle.')

add('SI-UNMAPPED', 'SUSPECTED_RTL_ISSUE', 'Load/store to unmapped 0x50000000: harness returns AXI R/B error, RTL retires without trap, Spike raises access fault',
    {'groups': ['cg_memory_map unmapped/error bins', 'cg_exception access-fault bins via bus error']}, 'DOCUMENTED_ONLY',
    [LED + ':70 (unmapped_read/unmapped_write, same-ELF replay at re-audit)'],
    'Keep unmapped/error addresses out of credit runs (COMMIT_FLOW diverges and voids the run); classification RTL vs harness is UNVERIFIED.')

add('KI-083', 'KNOWN_RTL_ISSUE', 'COV-083: dcsr.prv=2 write is kept (no WARL legalization)', {'groups': ['cg_debug (not in native universe)']}, 'VERIFIED',
    [C + 'csr_regfile.sv:1021-1029 (dcsr_d = csr_wdata; prv not legalized)', COV + 'debug_cov.sv:170-177 (DEV_083)', KI1 + ':57-65', KTSV + ':7', KREV + ':7'],
    'No planning action: cg_debug is out of scope (SE-DEBUG); do not spend runs on Debug mode.')
add('KI-082', 'SUSPECTED_RTL_ISSUE', 'COV-082: EBREAK entering Debug also performs the normal trap CSR update (mepc/mcause/mtval/mstatus)', {'groups': ['cg_debug (not in native universe)']}, 'DOCUMENTED_ONLY',
    [COV + 'debug_cov.sv:140-150 (sampler author comment + DEV_082)', KI1 + ':47-55', KTSV + ':6', KREV + ':6 (RTL_SUPPORTS_REPORTED_ENTRY_PRIORITY_GAP_NO_NEW_REPRODUCER)'],
    'No planning action (debug out of scope, DUT runs with +debug_disable=1).', notes='RTL path not re-read in this pass: UNVERIFIED here.')
add('KI-084', 'SUSPECTED_RTL_ISSUE', 'COV-084: Debug region not protected against normal-mode access', {'groups': ['cg_debug (not in native universe)']}, 'DOCUMENTED_ONLY',
    [COV + 'debug_cov.sv:94-127 (DEV_084)', KI1 + ':67-75', KTSV + ':8', KREV + ':8 (PLATFORM_CONTRACT_REQUIRED)'],
    'No planning action: debug_cov is not instantiated, so DEV_084 cannot fire and no native bin depends on it.',
    notes='debug_cov is not instantiated (cva6_cov_top.sv:434-436), so DEV_082/083/084 cannot be emitted by the R7 DUT.')

# ---------------------------------------------------------------- SAMPLER NOTES
add('SN-FCVT-REACH', 'SAMPLER_NOTE', 'FP->int boundary bins: several min/max_in_range crosses are mathematically or RTL-unreachable; FCVT_W_D min is reachable only through rounding',
    {'unreachable_by_math_UNVERIFIED': ['cg_f_ext_conv.cross_conv_opcode_boundary.FCVT_W_S_x_max_in_range', 'FCVT_WU_S_x_max_in_range', 'FCVT_L_S_x_max_in_range', 'FCVT_LU_S_x_max_in_range', 'cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_L_D_x_max_in_range', 'FCVT_LU_D_x_max_in_range'],
     'unreachable_by_KI-FCVT-NV_UNVERIFIED': ['FCVT_W_S_x_min_in_range', 'FCVT_L_S_x_min_in_range', 'FCVT_L_D_x_min_in_range'],
     'reachable_candidate_UNVERIFIED': ['cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_W_D_x_min_in_range (e.g. -2147483647.5 with RNE/RDN/RMM -> 0x80000000, NV=0, NX=1)']},
    'UNVERIFIED',
    [COV + 'd_ext_cov.sv:140-151 (bnd_mask: min/max require exact INT_MIN/MAX result with NV clear)',
     V + 'fpnew_cast_multi.sv:441-445,597-609 (of_before_round for exp>=W-1; of_after_round only positive)',
     'r7/runs/fair_r7/claude/round1wt_6/decision_0.json (Claude marked FCVT_LU_D_x_max_in_range BLOCKED_NEEDS_EXTENSION)'],
    'Do not schedule the 9 listed unreachable crosses; FCVT_W_D_x_min_in_range is the only one worth one directed attempt (non-integer operand just above -2^31).',
    notes='Reasoning: float/double spacing near 2^31/2^63/2^64 makes INT_MAX/UINT_MAX unrepresentable, and exact INT_MIN sets NV on this RTL. Static inference only - no simulation.')

add('SN-NANBOX', 'SAMPLER_NOTE', 'R7 sampler fix: f_ext_cov reads FP32 operands through f32_unbox (unboxed -> canonical NaN); R6 counts for 28 f_ext bins were wrong',
    {'groups': ['cg_f_ext_arith.cp_f32_value_class.*', 'cg_f_ext_conv.*', 'cg_f_ext_misc.*', 'cg_f_ext_fma (fma_disc_s)'], 'fp_operand_box_bins': len(notes['fp_operand_box_bins'])},
    'VERIFIED',
    [COV + 'cva6_cov_pkg.sv:731 (f32_unbox)', COV + 'f_ext_cov.sv:162,194,199,204', 'r7/build/patches/0002-sampler-nan-boxing.patch',
     'r7/sampler_delta/result.json (822 ELFs, 52 changed, keys identical)', 'r7/provenance/nanbox_scope.json', R7 + ':37-65', ORA + ':438-440 (FP_OPERAND_BOX satisfied by pinned sampler)'],
    'Plan FP32 stimuli with properly NaN-boxed operands (fmv.w.x / flw); unboxed operands now classify as qNaN, and only the R7 DUT (62842db5...) counts correctly.')

add('SN-STALE-SRC', 'SAMPLER_NOTE', 'riscv-tools/cva6-pulp-v1.0.0/src/cov is stale for atomic_cov.sv, pmp_cov.sv, cva6_cov_top.sv; R4/R5 hole inventories were computed on the stale SHAs',
    {'groups': ['cg_atomic', 'cg_pmp', 'cg_debug']}, 'VERIFIED',
    ['diff riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv vs ' + COV + 'atomic_cov.sv: compiled :62-67 adds ignore_bins atomic_on_bootrom',
     'diff pmp_cov.sv: compiled :42,49,273-284 bound entries to NR_PMP (8)', 'diff cva6_cov_top.sv: compiled :434-436 drops debug_cov, :439 adds cva6_cov_log',
     R5H + ' (sampler_sha256 08bb1e48... for atomic, ae8c909e... for pmp = stale copy; compiled a760536e..., a1e96eba...)', R7 + ':50,230'],
    'Re-derive any cg_atomic/cg_pmp hole reasoning from r7/build/src-r7/src/cov, not from R4/R5 inventories; stale-source conclusions about atomic BootROM crosses or PMP entry ids are not trustworthy.')

add('SN-UNREACH-R5', 'SAMPLER_NOTE', 'R5 UNREACHABLE_PROVEN (70) plus bnd_mask/compressed constraints: 32 FP boundary crosses and 28 compressed crosses cannot reach the sampler',
    {'regex': r"cg_compressed\.cross_c_alu_(reg|imm)\.|cg_[fd]_ext_conv\.cross_conv_opcode_boundary\.(FCVT_[SD]_[SD]|FMV_)", 'r5_status_counts': {'UNREACHABLE_PROVEN': 70}},
    'DOCUMENTED_ONLY',
    [R5H + ' (status column; e.g. :73-74,:82-83,:87-92,:126-131)', 'BAO_CAO_BAN_GIAO_VI.md:25 (32/49 FP boundary blocked by bnd_mask)',
     LED + ':56 (60 bins: 32 FP + 28 compressed), :57 (3 zero shifts proven reachable via HINT, credited)', 'README_R5_VI.md:7'],
    'Do not schedule R5 UNREACHABLE_PROVEN ids; note 3 compressed zero-shift bins were later proven reachable (LED:57), so re-check any compressed id against src-r7 before discarding.',
    notes='Many of these overlap the 99 SV ignore_bins (SE-IGN99).', ids=sorted(r['id'] for r in __import__('csv').DictReader(open(W + '/' + R5H), delimiter='\t') if r['status'] == 'UNREACHABLE_PROVEN'))

add('SN-DELEG', 'SAMPLER_NOTE', 'Delegation masks make ECALL M->S, S->S(*) and M-level IRQ -> S unreachable',
    {'ids': ['cg_exception.cross_ecall_source_target.M_x_S', 'cg_exception.cross_ecall_source_target.S_x_S'],
     'regex': r"cg_interrupt\.cross_irq_source_scenario\.M(E|S|T)IP_x_(eligible_delegated_take_S|delegated_pending_visible_via_sip_sie)|cg_trap_vector\.cross_vectored_csr_cause\.stvec_x_M"},
    'VERIFIED',
    [C + 'csr_regfile.sv:1360-1377 (medeleg mask excludes ENV_CALL_SMODE/MMODE)', C + 'csr_regfile.sv:1386-1388 (mideleg mask = SSIP|STIP|SEIP)',
     LED + ':58', 'README_R5_VI.md:13 (S->S has ignore rule in SV)'],
    'Do not target M-interrupt delegation or ECALL->S from S/M; they cannot occur on this RTL.',
    rx=r"cg_exception\.cross_ecall_source_target\.(M|S)_x_S|cg_interrupt\.cross_irq_source_scenario\.M(E|S|T)IP_x_(eligible_delegated_take_S|delegated_pending_visible_via_sip_sie)|cg_trap_vector\.cross_vectored_csr_cause\.stvec_x_M")

add('SN-PROOFS-R5', 'SAMPLER_NOTE', 'Sampler proofs: Direct x PC_equals_BASE_plus_4xcause and MRET_to_M x required_and_observed are unreachable',
    {'ids': ['cg_trap_vector.cross_mode_target_check.Direct_x_PC_equals_BASE_plus_4xcause', 'cg_privilege.cross_xret_mprv_clear.MRET_to_M_x_required_and_observed']},
    'VERIFIED', ['README_R5_VI.md:14', COV + 'trap_cov.sv:126 (BASE_4XCAUSE only when vectored && irq)', COV + 'privilege_cov.sv:93 (oblig requires post != M)'],
    'Never schedule these two ids.',
    ids=['cg_trap_vector.cross_mode_target_check.Direct_x_PC_equals_BASE_plus_4xcause', 'cg_privilege.cross_xret_mprv_clear.MRET_to_M_x_required_and_observed'])

add('SN-CSR-WL', 'SAMPLER_NOTE', 'cross_csr_legality unimplemented x commit depends on a collector-maintained CSR whitelist (SV ignore rule present)',
    {'regex': r"cg_csr\.cross_csr_legality\.unimplemented_x_[MSU]_x_commit"}, 'DOCUMENTED_ONLY',
    [LED + ':60', R5H + ':64-66 (SAMPLER_NATIVE_MISMATCH)'],
    'Treat as unreachable unless the whitelist is proven equal to RTL decode; do not spend runs.',
    rx=r"cg_csr\.cross_csr_legality\.unimplemented_x_[MSU]_x_commit")

add('SN-FENCEI', 'SAMPLER_NOTE', 'FENCE.I visibility monitor: functional PASS but native visibility bin can MISS',
    {'regex': r"cg_fence\.cp_fencei_visibility\."}, 'DOCUMENTED_ONLY',
    [KTSV + ':20', KREV + ':20 (COVERAGE_MONITOR_GAP)', PB + ':18 (old_instruction_observed_before_fence ONLY_IN_VOID_RUNS)'],
    'A self-modifying-code test may pass functionally yet not hit the bin; check sampler fence_cov.sv before investing more than one attempt.',
    rx=r"cg_fence\.cp_fencei_visibility\.")

add('SN-CEBREAK', 'SAMPLER_NOTE', 'C.EBREAK lacks a raw trap sample (compressed EBREAK bin not fed)', {'groups': ['cg_compressed c_ebreak bins']}, 'DOCUMENTED_ONLY',
    [LED + ':75', 'BAO_CAO_BAN_GIAO_VI.md:20 (c_ebreak depends on trap/debug and raw instruction)'],
    'Low priority; verify sampler path in compressed_cov.sv before targeting.', rx=r"cg_compressed\..*c_ebreak")

add('SN-TVAL-NAME', 'SAMPLER_NOTE', 'Oracle adds TRAP_TVAL to every bin whose id contains "tval"', {'regex': r"(?i)tval"}, 'VERIFIED',
    [ORA + ':408-415'], 'Any tval-named bin needs a run whose trap tval matches Spike exactly; ECALL/EBREAK/IRQ traps never satisfy this on this RTL (KI-074).', rx=r"(?i)tval")

add('SN-VTCPU', 'SAMPLER_NOTE', 'Planning documents (Coverage Matrix/Testplan) describe VtCPU cv64a6_sc_imafdc_sv39_wb, not this WT DUT; COV crosswalk is partial',
    {'groups': ['all COV-xxx / FL / TP references']}, 'VERIFIED',
    ['BAO_CAO_R6_VI.md:9,11', 'evidence/r6/inputs/Pasted text(20261106-012445).txt:1 (matrix columns; VtCPU_* module names)'],
    'Use COV/FL/TP ids only as hints; the native WT sampler id and src-r7 predicate are authoritative.')

# ---------------------------------------------------------------- ORACLE LIMITS
rxcust = r"cg_fence_t\..*|cg_csr\.(cp_cache|cross_cache).*|cg_fp_ctrl\.(cp_ftran_pattern|cp_fp_csr\.ftran).*"
add('OL-CUSTOM', 'ORACLE_LIMIT', 'Custom ISA (fence.t opcode 0x0B, cache CSRs 0x7C0/0x7C1, ftran 0x800) outside Spike ISA', {'regex': rxcust}, 'VERIFIED',
    [GOC + ':400-402', KTSV + ':18-19', KREV + ':18-19', PB + ':2-17,19', R7 + ':239,246', LED + ':55 (86 custom bins out of the directed pass)', 'BAO_CAO_BAN_GIAO_VI.md:20'],
    'No Spike credit path exists; only a reviewed custom oracle (self-check + reference constants) could validate these - do not plan Spike-compare runs for them.', rx=rxcust)

add('OL-SPIKE-ISA', 'ORACLE_LIMIT', 'Campaign/audit Spike ISA string omits Zicond and Zcb (and fence.t/custom CSRs)', {'groups': ['cg_extra_isa Zcb/Zicond opcode bins', 'cg_compressed Zcb']}, 'VERIFIED',
    [CAMP + ':390-391 (--isa=rv64gc_zba_zbb_zbs_zbc_zicsr_zifencei --pmpregions=8)', 'r7/tools/audit_run.py:13,45-46 (fallback ISA; recorded args reused)',
     'r7/corpus/manifest.json (KEEP evidence for C_ZEXT_B/CZERO_EQZ came from c70:330/c70:308 replayed with --isa=rv64gc_zba_zbb_zbs_zbc_zicond_zcb)'],
    'Do not emit Zcb (c.zext.b, c.lbu, c.mul, ...) or czero.* in campaign ELFs: Spike will trap illegal, COMMIT_FLOW diverges and the run is voided.',
    notes='Consequence is an inference from the ISA string; not exercised in this pass.')

add('OL-MICROARCH', 'ORACLE_LIMIT', 'MICROARCH/SAMPLER_ONLY classes never validate via Spike (PTW/TLB, superscalar, branch predictor, issue/retire counts)',
    {'regex': r"cg_superscalar\..*|cg_sv39\.(cp_sv39_translation_scenario\.L.*|cp_translation_access_type|cp_ad_access_scenario|cp_walker_update|cp_mapping_visibility).*"}, 'VERIFIED',
    [ORA + ':384 (NO_REFERENCE)', ORA + ':435-436', GOC + ':409-411 (speculative_sampling)', PB + ':61-86', 'r7/audit_result/credit_ledger.json (pending_reasons MICROARCH 41)', R7 + ':85,238,242'],
    'Do not plan runs to newly validate MICROARCH bins; they stay PENDING/unvalidated regardless of stimulus until a microarchitectural oracle exists.',
    rx=r"cg_superscalar\..*|cg_sv39\.(cp_sv39_translation_scenario\.L.*|cp_translation_access_type|cp_ad_access_scenario|cp_walker_update|cp_mapping_visibility).*")

add('OL-BOOT', 'ORACLE_LIMIT', 'Compare window starts at PC 0x80000000; boot ROM commits (0x10000-0x10014) are never compared', {'regex': r"cg_reset_boot\.|BOOTROM"}, 'VERIFIED',
    [ORA + ':6,48', ORA + ':445-446 (OUTSIDE_COMPARE_WINDOW when count <= baseline)', GOC + ':403-405', PB + ':57-60', R7 + ':104,243-244'],
    'Reset/boot bins and boot-ROM-only hits cannot gain credit by new tests; skip them.', rx=r"cg_reset_boot\.|BOOTROM")

add('OL-PLATFORM', 'ORACLE_LIMIT', 'DUT harness memory map differs from Spike platform (CLINT alias at 0x02010000, UART, cache-controlled regions)', {'regex': r"cg_memory_map\."}, 'VERIFIED',
    [GOC + ':406-408', LED + ':31 (0x02010000 RTL reads 1,0,1,0; Spike 0,0,0,0)', LED + ':41-42,63', PB + ':23-37', R7 + ':241'],
    'Memory-map bins need the independent RVFI/PC oracle used in WT stage B/F, not Spike lockstep; plan only with that oracle.', rx=r"cg_memory_map\.")

add('OL-COUNTERS', 'ORACLE_LIMIT', 'Cycle/HPM counter values, mhpmcounter3..8 storage and mcountinhibit differ from Spike by construction', {'regex': r"cg_perf\."}, 'VERIFIED',
    [GOC + ':415-416', KTSV + ':16-17', KREV + ':16-17', PB + ':38-53', C + 'perf_counters.sv (HPM implementation)'],
    'Perf bins that read counters into rd cannot pass write lockstep; only access-legality bins (r7_overrides in configs/wt_oracle_classes.json) are plannable.', rx=r"cg_perf\.")

add('OL-PMP-G', 'ORACLE_LIMIT', 'PMP granularity G=1: DUT drops NA4 writes and clears bit0 on OFF/TOR readback; Spike run without --pmpgranularity', {'regex': r"cg_pmp\.(cp_na4_attempt_outcome|cp_bit0_readback)\."}, 'VERIFIED',
    [C + 'csr_regfile.sv:2576-2578 (NA4 and R=0/W=1 writes dropped)', GOC + ':421-422', CAMP + ':390-391', KTSV + ':14-15', KREV + ':14-15', PB + ':54-56'],
    'Do not rely on Spike for NA4/bit0 behaviour; needs Spike --pmpgranularity matching G or a dedicated oracle.', rx=r"cg_pmp\.(cp_na4_attempt_outcome|cp_bit0_readback)\.")

add('OL-MISA', 'ORACLE_LIMIT', 'misa is read-only on DUT (writes ignored); Spike rv64gc profile reports and changes different value', {'regex': r"cg_csr\..*misa|cg_core_config\.cp_xlen\."}, 'VERIFIED',
    [C + 'csr_regfile.sv:1357 (CSR_MISA write: no-op)', C + 'csr_regfile.sv:560', LED + ':40 (RTL 0x800000000014112f constant; Spike 0x...112d -> 0x...1129)', GOC + ':419-420 (constant_config)'],
    'misa bins need the independent WARL oracle; never expect Spike to match a misa write.', rx=r"cg_csr\..*misa|cg_core_config\.cp_xlen\.")

add('OL-IDCSR', 'ORACLE_LIMIT', 'ID CSRs (marchid/mvendorid/...) are implementation-defined; need reference constants', {'regex': r"cg_csr\.cp_id_csr\."}, 'VERIFIED',
    [GOC + ':417-418', PB + ':8-9'], 'Plan only with a reference-constant oracle.', rx=r"cg_csr\.cp_id_csr\.")

add('OL-IRQ', 'ORACLE_LIMIT', 'Interrupt bins need a compared mip read (MIP_READ cannot be VACUOUS); IRQ delivery, PLIC claim/complete and no-retrigger never validated', {'regex': r"cg_interrupt\."}, 'VERIFIED',
    [ORA + ':418-425,440-442', R7 + ':83', LED + ':47', 'configs/wt_oracle_classes.json r7_overrides (cg_interrupt no_take +GPR_RESULT,MIP_READ)', PB + ':20-22'],
    'Every interrupt test must read mip (csrr) while the source is pending and compare it; otherwise credit is withheld.', rx=r"cg_interrupt\.")

add('OL-VOID', 'ORACLE_LIMIT', '36 PENDING bins have hits only in runs voided by the R7 gate (ONLY_IN_VOID_RUNS)', {'ids': [l.split('\t')[0] for l in open(W + '/' + PB).read().splitlines()[1:] if '\tONLY_IN_VOID_RUNS\t' in l]}, 'VERIFIED',
    [PB, 'r7/audit_result/credit_ledger.json (pending_reasons ONLY_IN_VOID_RUNS 36)'],
    'These are the most plannable PENDING bins: a fresh clean run (no deviations, commit-flow match, required classes PASS) can re-validate them unless they also carry MICROARCH.',
    ids=[l.split('\t')[0] for l in open(W + '/' + PB).read().splitlines()[1:] if '\tONLY_IN_VOID_RUNS\t' in l])

add('OL-C70', 'ORACLE_LIMIT', 'C70 benchmark: 193 bins have no oracle class and cannot be validated', {'groups': ['C70 universe (held-out)']}, 'DOCUMENTED_ONLY',
    [R7 + ':248', 'TESTPLAN.md:10 (C70 measurement blocked: 2.275 vs 2.219 baseline mismatch)'],
    'Never use C70/E0 held-out data in WT planning context.')

# ---------------------------------------------------------------- TESTBENCH LIMITS
rxhook = r"cg_pmp\.(cp_fault_combination|cp_selected_fault)\..*|cg_exception\.cp_priority_scenario\.(data_misaligned_plus_page|data_page_plus_access|crafted_fetch|illegal_vs_lower).*"
add('TL-HOOKS', 'TESTBENCH_LIMIT', 'tb_fault_setup_* hooks declared in cva6_cov_pkg but nothing writes them', {'regex': rxhook}, 'VERIFIED',
    [GOC + ':423-424', IMPL + ':120-128 (hook usage)', COV + 'cva6_cov_pkg.sv:277-289 (tb_fault_setup_* declared, default 0)'],
    'Unreachable until a harness hook writer exists; request harness work instead of tests.', rx=rxhook)

add('TL-HARNESS', 'TESTBENCH_LIMIT', 'Harness gaps: atomic on ROM/MMIO, UART mismatched map, cache-controlled region, clock/reset/peripheral; R5 counted 97 NEEDS_HARNESS',
    {'regex': r"cg_atomic\.cross_atomic_kind_region\.|cg_atomic\.cp_region_capability\.|cg_memory_map\."}, 'DOCUMENTED_ONLY',
    [LED + ':59,63', 'README_R5_VI.md:7,25', R5H + ' (status NEEDS_HARNESS: 97)'],
    'Prefer harness requests over stimulus for these; atomic BootROM crosses are additionally SV ignore_bins (SE-IGN99).',
    rx=r"cg_atomic\.cross_atomic_kind_region\.|cg_atomic\.cp_region_capability\.")

add('TL-DEBUG', 'TESTBENCH_LIMIT', 'Campaign DUT runs with +debug_disable=1', {'groups': ['Debug mode, dcsr, dpc']}, 'VERIFIED',
    [CAMP + ':387-389'], 'Do not plan debug-mode stimulus.')

add('TL-HISTORY', 'TESTBENCH_LIMIT', '6 evidence/r5-development runs cannot be rebuilt (R5 ZIP/work dir gone); R5 gate withheld any run with a trap', {'groups': ['history index']}, 'DOCUMENTED_ONLY',
    [R7 + ':158-161', 'BAO_CAO_BAN_GIAO_VI.md:52 (trap runs WITHHELD)', 'README_R5_VI.md:24'],
    'Do not treat pre-R7 "no credit on trap" history as evidence a trap bin is hard; the R7 gate compares TRAP classes.')

# ---------------------------------------------------------------- SCOPE
ex = [b for b in kb.U if kb.P[b] != 'include']
add('SE-POLICY199', 'SCOPE_EXCLUSION', 'Frozen policy excludes 199 of 2219 native bins (2020 applicable)',
    {'by_coverpoint': dict(collections.Counter(b.rsplit('.', 1)[0] for b in ex))}, 'VERIFIED',
    ['evidence/wt_stage_f/frozen_policy.tsv (199 exclude rows)', 'BAO_CAO_BAN_GIAO_VI.md:10 (193 N/A + 6 ignore)', COV + 'cva6_cov_defines.svh:9-15 (NA bins -> ignore_bins unless CVA6_COV_KEEP_NA)'],
    'Never plan excluded bins; they include the deviation-indicator bins cp_mprv_clear.required_but_not_cleared and cp_target_check.target_mismatch.',
    ids=sorted(ex))
E[-1]['bin_summary']['bins_excluded'] = sorted(ex)

add('SE-IGN99', 'SCOPE_EXCLUSION', '99 bins declared ignore_bins in SV are still in the 2020 denominator (4 already credited); decision pending with the user',
    {'ids_source': 'r7/provenance/oracle_classes_notes.json:source_ignored_policy_included'}, 'VERIFIED',
    ['r7/provenance/oracle_classes_notes.json (source_ignored_policy_included: count 99, observed 4, with SV file:line per bin)', R7 + ':232,272'],
    'Treat these 99 as lowest priority (most are unreachable by the SV author intent); do not count on them for gain until the scope decision is made.',
    ids=IGN99)

add('SE-DEBUG', 'SCOPE_EXCLUSION', 'cg_debug (COV-081..084) excluded by mentor decision; debug_cov not instantiated', {'groups': ['cg_debug']}, 'VERIFIED',
    [COV + 'cva6_cov_top.sv:434-436'], 'Nothing to plan for COV-081..084.')

add('SE-HPD', 'SCOPE_EXCLUSION', 'HPDcache build is a separate smoke; not merged into the WT universe or score', {'groups': ['HPDcache config']}, 'DOCUMENTED_ONLY',
    [LED + ':79-83'], 'Plan only against the WT DUT; never merge HPDcache coverage.')

add('SE-PENDING85', 'SCOPE_EXCLUSION', '85 R6-credited bins are PENDING in R7 (still counted in 1624, excluded from proven 1539)', {'regex': 'see r7/audit_result/pending_bins.tsv'}, 'VERIFIED',
    ['r7/audit_result/credit_ledger.json (pending 85, pending_reasons, pending_by_group)', PB, 'fusiondv-cva6-integration-v110/configs/wt_r7_checkpoint.json (pending list)', R7 + ':234-246'],
    'With --post-r7 these are open targets; prioritise the ONLY_IN_VOID_RUNS subset (OL-VOID) and skip MICROARCH/OUTSIDE_COMPARE_WINDOW ones.',
    ids=json.load(open(W + '/fusiondv-cva6-integration-v110/configs/wt_r7_checkpoint.json'))['pending'])

# ---------------------------------------------------------------- sources
found = [
    dict(path=KI1, note='9 mentor-reported issues (2026-10-23), mapped_bin_ids empty, bin_mapping_status NOT_VERIFIED'),
    dict(path=LED, note='WT bug ledger 05/11/2026 (open/reproduced bugs, harness limits)'),
    dict(path='EXCLUSIONS.md', note='release packaging scope only; contains no bin exclusions'),
    dict(path='TESTPLAN.md', note='C70 benchmark protocol; C70 blocked note at :10'),
    dict(path='BAO_CAO_R6_VI.md'), dict(path=R7), dict(path='README_R5_VI.md'), dict(path='BAO_CAO_BAN_GIAO_VI.md', note='actually the R3 report'),
    dict(path='evidence/r4/audit_capabilities.json, evidence/r4/hole_inventory.json'),
    dict(path='evidence/r5/hole_inventory.tsv, audit_summary.json, KET_QUA_WT_R5_VI.md', note='computed on stale atomic/pmp sampler SHAs'),
    dict(path='evidence/r6/* (comparison.json, inputs/ Coverage Matrix + Testplan pastes)'),
    dict(path='r7/audit_result/fpu_findings.json'), dict(path=PB), dict(path='r7/audit_result/ledger.json, credit_ledger.json'),
    dict(path='fusiondv-cva6-integration-v110/configs/wt_r7_checkpoint.json'),
    dict(path=COV + 'cva6_cov_pkg.sv:295-351', note='deviation enum and dev_note'),
    dict(path='r7/provenance/oracle_classes_notes.json, gen_oracle_classes.py', note='ambiguous-class regexes, 99 ignore_bins list'),
    dict(path=KTSV, note='OUTSIDE work tree: mentor known issues + 11 project candidates (2026-11-02); copy also in OneDrive/Tai lieu/ChatGPT/TT Viettel/mentor_coverage_20261102/'),
    dict(path=KREV, note='OUTSIDE: per-issue RTL source review classifications'),
    dict(path=EXT + 'reports/mentor_issues/ISSUES_VI.md', note='OUTSIDE: same 19 issues as known_issues.tsv, prose'),
    dict(path=EXT + 'reports/mentor_coverage_20261102/issue_evidence_verification.json', note='OUTSIDE: found, not parsed in this pass'),
    dict(path=IMPL, note='OUTSIDE (Downloads, 2026-10-22): sampler implementation doc with deviation table (section 5, :87-108) - closest to an original known-issue source'),
    dict(path='/mnt/c/Users/kiman/Downloads/CVA6_Coverage_Matrix_KA_Design_Hierarchy_v2.2.4_FINAL*.tsv', note='OUTSIDE: coverage matrix copies; Waiver/Comments columns hold LIMITATION notes, no known-issue list'),
]
missing = [
    dict(item='Original mentor Known Issues document dated 2026-10-23 cited by known_issues_v1.json:3', searched='name search known|issue|ledger|errata|bug|vtcpu in reports/, docs/, Downloads, Documents, OneDrive (depth<=9) plus content grep for COV-042/MRET.*MPRV in md/txt/tsv/csv/tex', result='not found; only derived copies (known_issues_v1.json, known_issues.tsv, ISSUES_VI.md) and the sampler impl doc'),
    dict(item='Bin mapping for the 9 mentor issues', note='known_issues_v1.json has mapped_bin_ids [] for all; this file supplies regex mappings derived from src-r7 dev_note sites'),
    dict(item='/home/kiman/fusiondv-cva6-integration-v110/docs: no known-issue file (contains BENCHMARK_PROTOCOL_VI.md, FUSIONDV_CODEBASE_GUIDE_VI.md, branch_a_inputs_20261101)'),
    dict(item='/mnt/c/Users/kiman/Documents: no matching file names'),
    dict(item='evidence/r5-development (6 runs) and R5 ZIP/work dir', note=R7 + ':161'),
    dict(item='evidence/replay_summary.json and evidence/evidence_wsl.tar.gz referenced by WT_BUG_LEDGER_VI.md:77', note='not present in work tree'),
    dict(item='Independent adjudication of FDIV/FSQRT OF/UF flag rows', note='arbiter null in fpu_findings.json'),
    dict(item='Fresh R7-DUT reproduction for COV-042/044/065/083, IRQ tval, FCVT INT_MIN NV, FDIV.S unboxed', note='static RTL evidence only'),
]
out = dict(schema='fusiondv.known_issues.v1', generated='2026-11-08', generator='python3 -B (static read only; no DUT/Spike/LLM run)',
           universe=dict(native=len(kb.U), excluded=len(ex), applicable=len(kb.U) - len(ex)),
           r7_status_semantics=dict(R7_KEPT='in wt_r7_checkpoint.json kept', R7_PROMOTED='promoted', R7_PENDING='pending (R6 credit, not proven by R7 gate)',
                                   R7_ELIGIBLE_AWAITING='ledger.json new_eligible (awaiting user decision)', NOT_VALIDATED='no credit'),
           entries=E, sources_found=found, sources_missing=missing)
os.makedirs(os.path.dirname(OUT), exist_ok=True)
json.dump(out, open(OUT, 'w'), indent=1, ensure_ascii=False)
print(OUT, len(E), hashlib.sha256(open(OUT, 'rb').read()).hexdigest()[:16])
for e in E:
    print(e['id'], e['kind'], e['status'], e.get('bin_summary', {}).get('matched'), e.get('bin_summary', {}).get('r7_status'))
