#!/usr/bin/env python3
"""Derive the per-bin oracle class table for the WT native universe.

Reads the frozen universe and writes, next to this script:
  oracle_classes.json        {"rules": [...], "bins": {...}}
  oracle_classes_notes.json  semantics, counts, gate comparison, ambiguous groups

Rule matching: point_regex is re.fullmatch'ed against "<point>.<bin>" within
"group". The first matching rule wins, so bin-specific rules precede general ones.

Classes are the UNION over every sampler hit path of the bin. A class whose event
did not occur in the crediting run is vacuously equal (for example TRAP in a run
with no trap on either side), so the union does not block a clean run.

Run with: python3 -B r7/provenance/gen_oracle_classes.py
Touches no simulator, Spike or LLM. Writes only under r7/provenance/.
"""
import collections
import json
import re
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
STAGE = ROOT / "evidence/wt_stage_f"

NAMES = dict(F="COMMIT_FLOW", G="GPR_RESULT", R="FPR_RESULT", X="FFLAGS", B="FP_OPERAND_BOX",
             S="STORE_MEM", L="LOAD_MEM", C="CSR_STATE", T="TRAP", I="INTERRUPT",
             M="MICROARCH", O="SAMPLER_ONLY")
ORDER = list(NAMES.values())
RULES = []


def r(group, regex, codes, rationale, ref):
    RULES.append(dict(group=group, point_regex=regex,
                      classes=[NAMES[c] for c in codes.split()],
                      rationale=rationale, sampler_ref=ref))


# ---- core_config_cov.sv ---------------------------------------------------
f = "core_config_cov.sv"
r("cg_core_config", r"cp_xlen\..*", "F C",
  "Sampled from the constant isa_code[63:62] on every retire; only a misa read can confirm it.", f + ":16")
r("cg_core_config", r"cp_priv_support\..*", "F", "r.priv at retire equals the privilege field of the commit.", f + ":19")
r("cg_core_config", r"cp_translation_mode_support\..*", "F C", "satp.MODE at retire.", f + ":24")
r("cg_pa_width", r"cp_pmpaddr_write_class\..*", "F C", "Written pmpaddr value (csr.wval); no rd effect.", f + ":39")
r("cg_pa_width", r"cp_pmpaddr_readback_class\..*", "F G C", "Readback rdata reaches rd and must equal the WARL pmpaddr.", f + ":44")
r("cg_rv64_width", r"cp_width_op\.LD", "F G L", "Load width: rd plus load address and data.", f + ":57")
r("cg_rv64_width", r"cp_width_op\.SD", "F S", "Store width: visible only in store address and data.", f + ":57")
r("cg_rv64_width", r".*", "F G", "W-form result bits come from wdata at retire.", f + ":56")

# ---- reset_boot_cov.sv ----------------------------------------------------
f = "reset_boot_cov.sv"
r("cg_reset_boot", r"cp_first_pc\..*", "F M",
  "First retire is the DUT bootrom. read_commits only opens its window at pc 0x80000000, so reset PC is never compared and Spike boots elsewhere.", f + ":17")
r("cg_reset_boot", r"cp_reset_priv\..*", "F M", "Reset privilege at first retire is outside the compare window.", f + ":20")
r("cg_reset_boot", r"cp_reset_satp\..*", "C M", "Reset satp at first retire is outside the compare window.", f + ":23")
r("cg_reset_boot", r"cp_reset_mtvec\..*", "C M", "boot_addr+0x40 is an implementation reset value that Spike does not share.", f + ":26")

# ---- superscalar_cov.sv ---------------------------------------------------
f = "superscalar_cov.sv"
r("cg_superscalar", r"cp_branch_outcome\..*", "F M",
  "Sampled at ex-stage branch resolve with no commit qualifier, so a squashed wrong-path branch also hits. Retired outcome alone is COMMIT_FLOW.", f + ":29")
r("cg_superscalar", r".*", "M", "Issue/retire width and predictor events have no architectural compare.", f + ":19")

# ---- rv64i ----------------------------------------------------------------
r("cg_rv64i_alu", r".*", "F G", "Opcode, operands and result of integer ALU ops; operands are transitively checked by write lockstep.", "rv64i_cov.sv:22")
f = "rv64i_ctrl_cov.sv"
r("cg_rv64i_ctrl", r"cp_rd_class\.x0|cross_jump_opcode_rd_class\..*_x_x0", "F", "Jump with rd=x0 writes nothing; next PC is the only effect.", f + ":40")
r("cg_rv64i_ctrl", r"cp_jump_opcode\..*|cp_rd_class\..*|cp_jalr_preclear_bit0\..*|cross_jump_opcode_rd_class\..*", "F G",
  "Next PC plus the link value in rd. Pre-clear bit0 comes from rs1+imm and is not visible in the cleared target.", f + ":36")
r("cg_rv64i_ctrl", r".*", "F", "Branch outcome and direction are fully determined by the next committed PC.", f + ":21")
f = "rv64i_mem_cov.sv"
r("cg_rv64i_mem", r"cp_load_opcode\..*|cp_load_data_class\..*|cp_addr_offset_class\..*", "F G L", "Integer load: rd plus load address and data.", f + ":19")
r("cg_rv64i_mem", r"cp_store_opcode\..*|cp_store_byte_lane\..*", "F S", "Integer store: no rd, so the effect exists only in store address and data.", f + ":34")

# ---- m_ext_cov.sv ---------------------------------------------------------
r("cg_m_ext", r".*", "F G", "Mul/div results in rd; operand classes transitively checked.", "m_ext_cov.sv:15")

# ---- atomic_cov.sv --------------------------------------------------------
f = "atomic_cov.sv"
r("cg_atomic", r"cp_lrsc_opcode\.LR_[WD]", "F G L", "Retired LR.", f + ":26")
r("cg_atomic", r"cp_lrsc_opcode\.SC_[WD]", "F G S", "Retired SC: rd status plus the store.", f + ":26")
r("cg_atomic", r"cp_width\..*", "F G L S", "Retired LR or SC of that width.", f + ":29")
r("cg_atomic", r"cp_sc_outcome\..*", "F G S", "rd status and presence or absence of the store must agree.", f + ":33")
r("cg_atomic", r"cp_amo_opcode_width\..*", "F G L S", "AMO read-modify-write: old value in rd, load and store.", f + ":38")
r("cg_atomic", r"cp_atomic_kind\.LR", "F G L T", "Sampled on retire and on trap.", f + ":50")
r("cg_atomic", r"cp_atomic_kind\.SC", "F G S T", "Sampled on retire and on trap.", f + ":50")
r("cg_atomic", r"cp_atomic_kind\.AMO", "F G L S T", "Sampled on retire and on trap.", f + ":50")
r("cg_atomic", r"cp_aq_rl\..*", "F T", "Encoding bits raw[26:25] only; ordering effect is not compared by any class here.", f + ":53")
r("cg_atomic", r"cp_region_capability\.main_RAM.*", "F L S T", "Region from rs1 value; address class.", f + ":56")
r("cg_atomic", r"cp_region_capability\..*", "F L S T M", "Non-RAM region: Spike has no matching device map.", f + ":56")
r("cg_atomic", r"cross_atomic_kind_region\.LR_x_main_RAM.*", "F G L T", "LR on RAM.", f + ":64")
r("cg_atomic", r"cross_atomic_kind_region\.SC_x_main_RAM.*", "F G S T", "SC on RAM.", f + ":64")
r("cg_atomic", r"cross_atomic_kind_region\.AMO_x_main_RAM.*", "F G L S T", "AMO on RAM.", f + ":64")
r("cg_atomic", r"cross_atomic_kind_region\.LR_x_.*", "F G L T M", "LR on a non-RAM region.", f + ":64")
r("cg_atomic", r"cross_atomic_kind_region\.SC_x_.*", "F G S T M", "SC on a non-RAM region.", f + ":64")
r("cg_atomic", r"cross_atomic_kind_region\.AMO_x_.*", "F G L S T M", "AMO on a non-RAM region.", f + ":64")
r("cg_atomic", r"cross_aq_rl_main_ram\..*_x_main_RAM.*", "F L S T", "aq/rl encoding on a RAM access.", f + ":69")
r("cg_atomic", r"cross_aq_rl_main_ram\..*", "F L S T M", "Non-RAM aq/rl cross; source ignore_bins, kept by policy.", f + ":69")
r("cg_atomic_permission", r"cp_lrsc_permission_scenario\.LR_R_allowed", "F G L", "LR retired.", f + ":88")
r("cg_atomic_permission", r"cp_lrsc_permission_scenario\.LR_R_denied", "F T", "LR faulted; DEV_060 and DEV_071 say RTL cause and access type differ from spec.", f + ":89")
r("cg_atomic_permission", r"cp_lrsc_permission_scenario\.SC_W_allowed", "F G S", "SC retired.", f + ":90")
r("cg_atomic_permission", r"cp_lrsc_permission_scenario\.SC_W_denied", "F S T", "SC faulted; no store may appear.", f + ":91")
r("cg_atomic_permission", r"cp_lrsc_permission_scenario\.LRSC_region_allowed", "F G L S", "LR or SC retired in a capable region.", f + ":92")
r("cg_atomic_permission", r"cp_amo_permission_scenario\.AMO_W_denied", "F S T", "AMO faulted; no store may appear.", f + ":97")
r("cg_atomic_permission", r"cp_amo_permission_scenario\..*", "F G L S", "AMO retired.", f + ":96")
r("cg_atomic_permission", r"cp_aq_rl\..*", "F T", "Encoding bits only.", f + ":101")
r("cg_atomic_permission", r"cp_atomic_class\..*|cross_aq_rl_atomic_class\..*", "F G L S T", "Any allowed or denied atomic.", f + ":105")

# ---- f_ext_cov.sv / d_ext_cov.sv ------------------------------------------
f = "f_ext_cov.sv"
r("cg_f_ext_mem", r"cp_f_mem_opcode\.FLW", "F R L", "FLW: FPR write and load.", f + ":24")
r("cg_f_ext_mem", r"cp_f_mem_opcode\.FSW", "F S", "FSW: store only.", f + ":25")
r("cg_f_ext_mem", r"cp_f32_value_class\..*", "F R L S",
  "FLW path uses result[31:0], FSW path uses opb[31:0] (lines 188-189). FSW stores low bits raw, so no box check applies.", f + ":27")
r("cg_f_ext_mem", r"cp_flw_nanbox\..*", "F R L", "Result box is visible in the full 64-bit FPR write.", f + ":37")
r("cg_f_ext_arith", r"cp_rounding_mode\..*", "F R X C", "rm_eff reads fcsr.frm when rm=DYN (top:237); frm is not visible in result when exact.", f + ":49")
r("cg_f_ext_arith", r"cp_f32_value_class\..*", "F R X B",
  "f32_cls(src[k][31:0]) ignores src[63:32] (line 194); an unboxed operand is canonical NaN architecturally.", f + ":52")
r("cg_f_ext_arith", r".*", "F R X", "FP result and accrued flags.", f + ":45")
r("cg_f_ext_fma", r"cp_rounding_mode\..*", "F R X C", "rm_eff reads fcsr.frm when rm=DYN.", f + ":76")
r("cg_f_ext_fma", r"cp_fused_discriminator\..*", "F R X B", "Discriminator uses opa/opb/imm[31:0] without a box check (line 199).", f + ":80")
r("cg_f_ext_fma", r".*", "F R X", "FP result and accrued flags.", f + ":72")
r("cg_f_ext_misc", r"cp_f_misc_opcode\.(FEQ|FLT|FLE)_S", "F G X", "Compare result in rd; NV on NaN.", f + ":89")
r("cg_f_ext_misc", r"cp_f_misc_opcode\.FCLASS_S", "F G", "Class mask in rd; no flags.", f + ":90")
r("cg_f_ext_misc", r"cp_f_misc_opcode\.(FMIN|FMAX)_S", "F R X", "FP result; NV on sNaN.", f + ":90")
r("cg_f_ext_misc", r"cp_f_misc_opcode\.FSGNJX?N?_S", "F R", "Sign injection: FPR result only.", f + ":91")
r("cg_f_ext_misc", r"cp_f32_special_class\..*", "F G R X B", "f32_cls(src[k][31:0]) with no box check (line 204).", f + ":93")
r("cg_f_ext_conv", r"cp_f_conv_opcode\.FCVT_(W|WU|L|LU)_S", "F G X", "F to I: rd and NV/NX.", f + ":109")
r("cg_f_ext_conv", r"cp_f_conv_opcode\.FCVT_S_(W|WU|L|LU)", "F R X", "I to F: FPR and NX.", f + ":111")
r("cg_f_ext_conv", r"cp_f_conv_opcode\.FMV_X_W", "F G", "Raw move to rd.", f + ":113")
r("cg_f_ext_conv", r"cp_f_conv_opcode\.FMV_W_X", "F R", "Raw move to FPR.", f + ":113")
r("cg_f_ext_conv", r"cp_int_signedness\..*", "F G R X", "Union of F to I and I to F.", f + ":115")
r("cg_f_ext_conv", r"cp_rounding_mode\..*", "F G R X C", "Union plus frm for DYN.", f + ":119")
r("cg_f_ext_conv", r"cp_boundary_class\.just_below_min_or_above_max", "F G X B",
  "F to I only. bnd_mask tests src[31:0] then NV, so an unboxed non-NaN low word reaches this bin (lines 162-164).", f + ":126")
r("cg_f_ext_conv", r"cp_boundary_class\..*", "F G R X B",
  "Union of F to I (needs a real operand; zero is falsely reachable via src[30:0]==0, line 163) and I to F.", f + ":122")
r("cg_f_ext_conv", r"cross_conv_opcode_boundary\.FCVT_(W|WU|L|LU)_S_x_.*", "F G X B",
  "FCVT_x_zero and x_just_below are false-credit paths for an unboxed operand; min/max need NV=0, which an unboxed operand cannot give.", f + ":129")
r("cg_f_ext_conv", r"cross_conv_opcode_boundary\.FCVT_S_(W|WU|L|LU)_x_.*", "F R X", "Integer source in opa; result FPR and NX.", f + ":129")
r("cg_f_ext_conv", r"cross_conv_opcode_boundary\.FMV_X_W_x_.*", "F G", "Source ignore_bins fmv, kept by policy; bnd_mask never sets it.", f + ":130")
r("cg_f_ext_conv", r"cross_conv_opcode_boundary\.FMV_W_X_x_.*", "F R", "Source ignore_bins fmv, kept by policy; bnd_mask never sets it.", f + ":130")

f = "d_ext_cov.sv"
r("cg_d_ext_mem", r"cp_d_mem_opcode\.FLD", "F R L", "FLD: FPR write and load.", f + ":15")
r("cg_d_ext_mem", r"cp_d_mem_opcode\.FSD", "F S", "FSD: store only.", f + ":16")
r("cg_d_ext_mem", r"cp_f64_value_class\..*", "F R L S", "FLD path uses result, FSD path uses opb.", f + ":18")
r("cg_d_ext_arith", r"cp_rounding_mode\..*", "F R X C", "rm_eff reads fcsr.frm when rm=DYN.", f + ":37")
r("cg_d_ext_arith", r".*", "F R X", "FP result and accrued flags; 64-bit operands need no box.", f + ":34")
r("cg_d_ext_fma", r"cp_rounding_mode\..*", "F R X C", "rm_eff reads fcsr.frm when rm=DYN.", f + ":64")
r("cg_d_ext_fma", r".*", "F R X", "FP result and accrued flags.", f + ":60")
r("cg_d_ext_misc", r"cp_d_misc_opcode\.(FEQ|FLT|FLE)_D", "F G X", "Compare result in rd; NV on NaN.", f + ":76")
r("cg_d_ext_misc", r"cp_d_misc_opcode\.FCLASS_D", "F G", "Class mask in rd; no flags.", f + ":77")
r("cg_d_ext_misc", r"cp_d_misc_opcode\.(FMIN|FMAX)_D", "F R X", "FP result; NV on sNaN.", f + ":77")
r("cg_d_ext_misc", r"cp_d_misc_opcode\.FSGNJX?N?_D", "F R", "Sign injection: FPR result only.", f + ":78")
r("cg_d_ext_misc", r"cp_f64_special_class\..*", "F G R X", "Operand class across compare, class, min/max and sign ops.", f + ":80")
r("cg_d_ext_conv", r"cp_d_conv_opcode\.FCVT_(W|WU|L|LU)_D", "F G X", "F to I: rd and NV/NX.", f + ":93")
r("cg_d_ext_conv", r"cp_d_conv_opcode\.FCVT_D_(W|WU|L|LU|S)|cp_d_conv_opcode\.FCVT_S_D", "F R X",
  "Result in FPR plus flags. Opcode bin: operand value is not part of its meaning, so no box class.", f + ":95")
r("cg_d_ext_conv", r"cp_d_conv_opcode\.FMV_X_D", "F G", "Raw move to rd.", f + ":98")
r("cg_d_ext_conv", r"cp_d_conv_opcode\.FMV_D_X", "F R", "Raw move to FPR.", f + ":98")
r("cg_d_ext_conv", r"cp_int_signedness\..*", "F G R X", "Union of F to I and I to F.", f + ":100")
r("cg_d_ext_conv", r"cp_rounding_mode\..*", "F G R X C", "Union plus frm for DYN.", f + ":105")
r("cg_d_ext_conv", r"cp_boundary_class\.just_below_min_or_above_max", "F G X", "F to I only.", f + ":112")
r("cg_d_ext_conv", r"cp_boundary_class\..*", "F G R X", "Union of F to I and I to F.", f + ":108")
r("cg_d_ext_conv", r"cross_conv_opcode_boundary\.FCVT_(W|WU|L|LU)_D_x_.*", "F G X", "F to I boundary.", f + ":114")
r("cg_d_ext_conv", r"cross_conv_opcode_boundary\.FCVT_D_(W|WU|L|LU)_x_.*", "F R X", "I to F boundary.", f + ":114")
r("cg_d_ext_conv", r"cross_conv_opcode_boundary\.FCVT_(S_D|D_S)_x_.*", "F R X", "Source ignore_bins no_int, kept by policy.", f + ":115")
r("cg_d_ext_conv", r"cross_conv_opcode_boundary\.FMV_X_D_x_.*", "F G", "Source ignore_bins no_int, kept by policy.", f + ":115")
r("cg_d_ext_conv", r"cross_conv_opcode_boundary\.FMV_D_X_x_.*", "F R", "Source ignore_bins no_int, kept by policy.", f + ":115")

# ---- fp_ctrl_cov.sv -------------------------------------------------------
f = "fp_ctrl_cov.sv"
r("cg_fp_ctrl", r"cp_fs_state\..*", "F C T", "mstatus.FS at FP retire, FP CSR access or FP trap.", f + ":27")
r("cg_fp_ctrl", r"cp_fp_csr\.ftran", "F C T M", "Custom CSR 0x800 is not in the Spike ISA string.", f + ":32")
r("cg_fp_ctrl", r"cp_fp_csr\..*", "F G C T", "FP CSR access: rd, CSR value, or illegal with FS=Off.", f + ":32")
r("cg_fp_ctrl", r"cp_alias_direction\..*", "F G C", "Write one alias, read another; rdata reaches rd.", f + ":34")
r("cg_fp_ctrl", r"cp_rm\..*", "F G C", "frm value carried by a CSR access.", f + ":40")
r("cg_fp_ctrl", r"cp_fflags\..*", "F G C X", "fflags value carried by a CSR access.", f + ":43")
r("cg_fp_ctrl", r"cp_ftran_pattern\..*", "F C M", "Custom CSR 0x800 write pattern.", f + ":51")
r("cg_fp_ctrl", r"cp_fs_off_access\..*", "F C T", "Illegal instruction with FS=Off.", f + ":57")

# ---- compressed_cov.sv ----------------------------------------------------
f = "compressed_cov.sv"
r("cg_compressed", r"cp_c_mem_opcode\.c_(lw|ld|lwsp|ldsp)", "F G L", "Compressed load.", f + ":22")
r("cg_compressed", r"cp_c_mem_opcode\.c_(sw|sd|swsp|sdsp)", "F S", "Compressed store.", f + ":22")
r("cg_compressed", r"cp_c_form\..*", "F G L S", "Form bin is hit by loads and stores.", f + ":25")
r("cg_compressed", r"cp_c_alu_opcode\.c_nop|cross_c_alu_(imm|reg)\.c_nop_x_.*", "F", "C.NOP has no architectural effect beyond retirement.", f + ":31")
r("cg_compressed", r"cp_c_alu_opcode\..*|cp_c_imm_class\..*|cp_c_reg_class\..*|cross_c_alu_(imm|reg)\..*", "F G", "Compressed ALU result in rd.", f + ":30")
r("cg_compressed", r"cp_c_ctrl_opcode\.c_jalr", "F G", "Next PC and x1 link.", f + ":65")
r("cg_compressed", r"cp_c_ctrl_opcode\.c_ebreak", "F T", "Observed only at trap or debug entry (lines 124-126).", f + ":66")
r("cg_compressed", r"cp_halfword_pc\..*", "F T", "Includes the C.EBREAK trap path.", f + ":76")
r("cg_compressed", r".*", "F", "Next-PC and instruction-length sequence.", f + ":65")

# ---- extra_isa_cov.sv -----------------------------------------------------
f = "extra_isa_cov.sv"
r("cg_extra_isa", r"cp_extension\.Zcb", "F G L S", "Zcb includes C.LBU/LHU/LH/SB/SH.", f + ":61")
r("cg_extra_isa", r"cp_exact_opcode\.C_(LBU|LHU|LH)", "F G L", "Zcb load.", f + ":65")
r("cg_extra_isa", r"cp_exact_opcode\.C_(SB|SH)", "F S", "Zcb store.", f + ":66")
r("cg_extra_isa", r".*", "F G", "Zb*/Zicond/Zcb ALU result in rd; operand classes transitively checked.", f + ":21")

# ---- csr_cov.sv -----------------------------------------------------------
f = "csr_cov.sv"
r("cg_csr", r"cp_access_class\..*", "F G C", "Legal CSR access only.", f + ":35")
r("cg_csr", r"cp_csr_addr_class\.unimplemented", "F T", "Reachable only as Illegal Instruction.", f + ":50")
r("cg_csr", r"cp_outcome\.commit|cross_csr_legality\..*_x_commit", "F G C", "Committed CSR access: rd and CSR effect.", f + ":59")
r("cg_csr", r"cp_outcome\.Illegal_Instruction|cross_csr_legality\..*_x_Illegal_Instruction", "F T", "Trap cause 2 on a CSR access.", f + ":60")
r("cg_csr", r"cp_csr_op\..*|cp_zero_semantic\..*|cp_csr_addr_class\..*|cp_priv\..*|cp_access_kind\..*", "F G C T",
  "csr.valid covers commit and illegal trap (top:282-283).", f + ":30")
r("cg_csr", r"cp_status_field\.(MIE|SIE)|cross_status_field_value\.(MIE|SIE)_x_.*|cp_dependent_operation\.interrupt", "F C I",
  "Sampled at pending-and-enabled edge or interrupt trap (lines 153-156).", f + ":70")
r("cg_csr", r"cp_status_field\.(MPIE|SPIE|MPP|SPP)|cross_status_field_value\.(MPIE|SPIE|MPP|SPP)_x_.*|cp_dependent_operation\.xRET", "F C",
  "Sampled at xRET retire (lines 162-163).", f + ":71")
r("cg_csr", r"cp_field_value\..*", "F C T I", "Value bin is shared by all fields and dependent operations.", f + ":74")
r("cg_csr", r"cp_status_field\..*|cross_status_field_value\..*|cp_dependent_operation\..*", "F C T", "Memory or FP dependent op, retire or trap.", f + ":70")
r("cg_csr", r"cp_id_csr\..*", "F G C", "Read of ID CSR; several values are implementation-defined.", f + ":88")
r("cg_csr", r"cp_cache_csr\..*|cp_cache_access_kind\..*|cp_cache_value\..*|cross_cache_csr_.*", "F C M",
  "Custom CSRs 0x7C0/0x7C1 are not in the Spike ISA string; report treats them as outside work scope.", f + ":93")

# ---- privilege_cov.sv -----------------------------------------------------
f = "privilege_cov.sv"
r("cg_privilege", r"cp_transition_scenario\..*_via_(MRET|SRET)", "F C", "Next privilege from mstatus xPP.", f + ":28")
r("cg_privilege", r"cp_transition_scenario\..*", "F C T I", "Any trap, exception or interrupt (line 109 does not filter is_irq).", f + ":31")
r("cg_privilege", r"cp_xret_scenario\..*", "F C", "Post-state privilege after xRET.", f + ":38")
r("cg_privilege", r"cp_mprv_clear\..*|cross_xret_mprv_clear\..*", "F C", "mstatus.MPRV after xRET; hit forced to 1 when not SPEC_STRICT (line 98).", f + ":42")

# ---- trap_cov.sv ----------------------------------------------------------
f = "trap_cov.sv"
r("cg_trap_vector", r"cp_trap_kind\.exception|cross_vector_mode_csr_kind\..*_x_exception", "F C T", "Exception vector target.", f + ":34")
r("cg_trap_vector", r".*", "F C T I", "Handler PC from xtvec, including interrupt paths.", f + ":29")
r("cg_trap_context", r"cp_tval_payload_class\.faulting_VA", "F C T", "tval_class TV_VA is exception only (line 109).", f + ":74")
r("cg_trap_context", r"cp_scratch_pattern\..*|cp_scratch_csr\..*|cross_scratch_csr_pattern\..*", "F C", "Scratch CSR write pattern.", f + ":76")
r("cg_trap_context", r"cp_delegation_scenario\.U_interrupt.*", "F C T I", "Observed delegation of an interrupt.", f + ":90")
r("cg_trap_context", r"cp_delegation_scenario\..*", "F C T", "Observed delegation of an exception.", f + ":88")
r("cg_trap_context", r".*", "F C T I", "xepc/xcause/xtval one cycle after any trap, including interrupts.", f + ":65")

# ---- wfi_cov.sv -----------------------------------------------------------
f = "wfi_cov.sv"
r("cg_wfi", r"cp_wfi_scenario\.M_WFI_no_event", "F C", "WFI retire in M.", f + ":23")
r("cg_wfi", r"cp_wfi_scenario\.M_WFI_event_pending_enabled", "F C I", "Depends on mip & mie at WFI.", f + ":24")
r("cg_wfi", r"cp_wfi_scenario\..*", "F C T", "Lower-privilege WFI retires or traps depending on TW.", f + ":25")
r("cg_wfi", r"cp_tsr_sret_scenario\.TSR0.*", "F C", "SRET allowed under TSR=0.", f + ":31")
r("cg_wfi", r"cp_tsr_sret_scenario\.TSR1.*", "F C T", "SRET illegal under TSR=1.", f + ":32")
r("cg_wfi", r"cp_tw_wfi_scenario\.lower_priv_WFI_TW1.*", "F C T", "WFI illegal under TW=1.", f + ":38")
r("cg_wfi", r"cp_tw_wfi_scenario\..*", "F C", "WFI allowed.", f + ":35")

# ---- memory_map_cov.sv ----------------------------------------------------
f = "memory_map_cov.sv"
REG = r"(?:RAM_(?:start|middle|end_minus_1))"
r("cg_memory_map", rf"cp_boundary_address\.{REG}", "F L S T", "RAM boundary: Spike has this memory.", f + ":33")
r("cg_memory_map", r"cp_boundary_address\..*", "F L S T M", "Non-RAM boundary from the matrix map: DUT and Spike platforms differ.", f + ":36")
r("cg_memory_map", r"cp_access_type\.R", "F L T", "Load, retire or fault.", f + ":53")
r("cg_memory_map", r"cp_access_type\.W", "F S T", "Store, retire or fault.", f + ":53")
r("cg_memory_map", r"cp_access_type\.X", "F T", "Fetch, retire or fault.", f + ":53")
r("cg_memory_map", r"cp_access_type\.(AMO|LRSC)", "F L S T", "Atomic access, retire or fault.", f + ":53")
r("cg_memory_map", r"cp_outcome\.allowed", "F L S", "Access retired.", f + ":56")
r("cg_memory_map", r"cp_outcome\.access_fault", "F T", "Trap cause 1/5/7.", f + ":57")
r("cg_memory_map", rf"cross_boundary_access\.{REG}_x_R", "F L T", "RAM load boundary.", f + ":61")
r("cg_memory_map", rf"cross_boundary_access\.{REG}_x_W", "F S T", "RAM store boundary.", f + ":61")
r("cg_memory_map", rf"cross_boundary_access\.{REG}_x_X", "F T", "RAM fetch boundary.", f + ":61")
r("cg_memory_map", rf"cross_boundary_access\.{REG}_x_(AMO|LRSC)", "F L S T", "RAM atomic boundary.", f + ":61")
r("cg_memory_map", r"cross_(window_)?boundary_access\..*_x_R", "F L T M", "Non-RAM load boundary.", f + ":61")
r("cg_memory_map", r"cross_(window_)?boundary_access\..*_x_W", "F S T M", "Non-RAM store boundary.", f + ":61")
r("cg_memory_map", r"cross_(window_)?boundary_access\..*_x_X", "F T M", "Non-RAM fetch boundary.", f + ":61")
r("cg_memory_map", r"cross_(window_)?boundary_access\..*_x_(AMO|LRSC)", "F L S T M", "Non-RAM atomic boundary.", f + ":61")
r("cg_memory_map", r"cp_region\..*|cp_region_window\..*|cp_boundary_class\..*", "F L S T M", "Non-RAM region or window bins.", f + ":63")
r("cg_memory_map", r"cp_special_region_scenario\.normal_mode_debug_region_access_fault", "F T M", "Debug region fault; DEV_084 says the RTL may not fault.", f + ":79")
r("cg_memory_map", r"cp_special_region_scenario\.Debug_mode_debug_region_access_allowed", "F L S M", "Needs Debug Mode; replay runs with +debug_disable=1.", f + ":80")
r("cg_memory_map", r"cp_special_region_scenario\.unmapped_data_access_fault", "F C T", "Data fault comes from PMP (no data-side PMA in RTL, lines 22-25).", f + ":81")
r("cg_memory_map", r"cp_special_region_scenario\.beyond_RAM_fetch_bus_error_case", "F T M", "Matrix RAM ends at 0x90000000; Spike default memory differs.", f + ":82")
r("cg_memory_map", r"cp_bus_response\..*", "F T M", "Internal bus error strobe within OBS_WINDOW.", f + ":85")

# ---- pmp_cov.sv -----------------------------------------------------------
f = "pmp_cov.sv"
r("cg_pmp", r"cp_pmp_entry\..*|cp_cfg_register\..*|cp_addr_register\..*", "F G C", "pmpcfg/pmpaddr CSR access.", f + ":41")
r("cg_pmp", r"cp_pmp_mode\..*|cp_napot_size\..*|cp_na4_attempt_outcome\..*", "F C", "Resolved from pmpcfg_q one cycle after the write.", f + ":52")
r("cg_pmp", r"cp_bit0_readback\..*|cp_highbit_discard\..*", "F G C", "Readback rdata reaches rd.", f + ":64")
r("cg_pmp", r"cp_pmp_permission_scenario\.M_no_match_allow", "F L S C", "Fetch or data access allowed by reference decision.", f + ":73")
r("cg_pmp", r"cp_pmp_permission_scenario\.R_allow_load", "F L C", "Load allowed by reference decision.", f + ":74")
r("cg_pmp", r"cp_pmp_permission_scenario\.X_allow_fetch", "F C", "Fetch allowed by reference decision.", f + ":75")
r("cg_pmp", r"cp_pmp_permission_scenario\.W_allow_store", "F S C", "Store allowed by reference decision.", f + ":76")
r("cg_pmp", r"cp_pmp_permission_scenario\.(W_deny_store|SC_Wdeny_fault|AMO_Wdeny_fault)", "F S T C", "Write denied; no store may appear.", f + ":76")
r("cg_pmp", r"cp_pmp_permission_scenario\.LR_Ronly_allow", "F L T C", "DEV_060: hit on fault when not SPEC_STRICT (line 184).", f + ":77")
r("cg_pmp", r"cp_pmp_permission_scenario\..*", "F T C", "Denied access: cause and reference decision.", f + ":73")
r("cg_pmp", r"cp_pmp_priority_lock_scenario\.(overlap_lowest_index_wins|locked_permission_applies_to_M)", "F L S T C", "Decision on a protected access.", f + ":82")
r("cg_pmp", r"cp_pmp_priority_lock_scenario\..*", "F C", "CSR write effect on pmpcfg/pmpaddr.", f + ":83")
r("cg_pmp", r"cp_fault_combination\..*|cp_selected_fault\..*", "F T O",
  "Competing fault is declared by tb_fault_setup_* (lines 200-205), and nothing assigns that hook.", f + ":90")

# ---- sv39_cov.sv ----------------------------------------------------------
f = "sv39_cov.sv"
r("cg_sv39", r"cp_satp_mode\..*|cp_ppn_pattern\..*|cp_asid_pattern\..*|cp_satp_write_scenario\..*", "F C", "satp write value or readback.", f + ":43")
r("cg_sv39", r"cp_sv39_translation_scenario\.noncanonical_VA_fault", "F C T", "Committed trap; DEV_065 says RTL cause differs from spec.", f + ":71")
r("cg_sv39", r"cp_sv39_translation_scenario\..*_success", "F L S C M", "Sampled on TLB refill, not at commit, so speculative walks hit (lines 273-280).", f + ":66")
r("cg_sv39", r"cp_sv39_translation_scenario\..*", "F C T M", "Sampled on ptw_error, not at commit (line 231).", f + ":69")
r("cg_sv39", r"cp_translation_access_type\.fetch", "F C M", "TLB refill event.", f + ":75")
r("cg_sv39", r"cp_translation_access_type\.load", "F L C M", "TLB refill event.", f + ":75")
r("cg_sv39", r"cp_translation_access_type\.store", "F S C M", "TLB refill event.", f + ":75")
r("cg_sv39", r"cp_ad_access_scenario\.SW_set_.*", "F S C M", "Software PTE update then refill.", f + ":83")
r("cg_sv39", r"cp_ad_access_scenario\..*", "F C T M", "Sampled on ptw_error, not at commit (line 232).", f + ":79")
r("cg_sv39", r"cp_walker_update\..*", "F M", "PTW write absence is internal; no trace line shows it.", f + ":86")
r("cg_sv39", r"cp_pte_permission_scenario\.(U_load_U_Rpage_allow|S_load_U_page_SUM1_allow|S_load_Xonly_MXR1_allow)", "F L C", "Translated load allowed.", f + ":92")
r("cg_sv39", r"cp_pte_permission_scenario\.U_store_U_Wpage_allow", "F S C", "Translated store allowed.", f + ":93")
r("cg_sv39", r"cp_pte_permission_scenario\.U_fetch_U_Xpage_allow", "F C", "Translated fetch allowed.", f + ":94")
r("cg_sv39", r"cp_pte_permission_scenario\..*", "F C T", "Page fault on PTE or status permission.", f + ":95")
r("cg_sv39", r"cp_sfence_scope\..*", "F", "rs1/rs2 indices of a retired SFENCE.VMA; flush effect is in cp_mapping_visibility.", f + ":103")
r("cg_sv39", r"cp_mapping_visibility\..*", "F S C M", "TLB staleness relative to a software PTE store.", f + ":109")
r("cg_sv39", r"cp_tvm_vmop_scenario\.TVM0_S_satp_read_allowed", "F G C", "Allowed satp read reaches rd.", f + ":115")
r("cg_sv39", r"cp_tvm_vmop_scenario\.TVM0_.*", "F C", "Allowed satp write or SFENCE.", f + ":116")
r("cg_sv39", r"cp_tvm_vmop_scenario\.TVM1_.*", "F C T", "Illegal instruction under TVM=1.", f + ":118")

# ---- exception_cov.sv -----------------------------------------------------
f = "exception_cov.sv"
r("cg_exception", r"cp_instruction_exception_cause\..*|cp_load_exception_scenario\..*", "F T", "Cause and epc of the trap.", f + ":34")
r("cg_exception", r"cp_store_exception_scenario\..*|cp_mem_side_effect\..*", "F S T", "Faulting store: cause plus absence of any store.", f + ":52")
r("cg_exception", r"cp_ecall_source\..*|cp_cause\..*|cp_target_priv\..*|cross_ecall_source_target\..*", "F T", "ECALL cause and observed target privilege.", f + ":64")
r("cg_exception", r"cp_tval_contract_scenario\.interrupt_0", "F C T I", "xtval after an interrupt; DEV_074 hits regardless when not SPEC_STRICT.", f + ":86")
r("cg_exception", r"cp_tval_contract_scenario\..*", "F C T", "xtval one cycle after the trap.", f + ":79")
r("cg_exception", r"cp_priority_scenario\.data_misaligned_plus_access_selects_misaligned", "F C T",
  "Reachable without the hook through a non-canonical address (lines 226-227).", f + ":92")
r("cg_exception", r"cp_priority_scenario\..*", "F T O", "Competing fault is declared by tb_fault_setup_* and nothing assigns that hook.", f + ":89")

# ---- fence_cov.sv / fence_t_cov.sv ----------------------------------------
f = "fence_cov.sv"
r("cg_fence", r"cp_fencei_visibility\.old_instruction_observed_before_fence", "F S M", "Stale fetch is allowed by spec and is an implementation behaviour.", f + ":33")
r("cg_fence", r"cp_fencei_visibility\.new_instruction_observed_after_fence", "F S", "New bytes retire after FENCE.I.", f + ":34")
r("cg_fence", r".*", "F", "pred/succ fields of a retired FENCE.", f + ":24")
f = "fence_t_cov.sv"
r("cg_fence_t", r"cp_opcode0b\..*|cp_field_pattern\..*", "F M", "Custom opcode 0x0B, not in the Spike ISA string.", f + ":36")
r("cg_fence_t", r"cp_pad_class\..*|cp_pad_pattern\..*|cp_ceil_high_zero\..*", "C M", "Custom CSRs 0x7C3/0x7C4.", f + ":49")
r("cg_fence_t", r".*", "M", "Controller FSM, pad and ceiling timing events.", f + ":53")

# ---- interrupt_cov.sv -----------------------------------------------------
f = "interrupt_cov.sv"
r("cg_interrupt", r"cp_(msip|mtip)_eligibility_scenario\..*_take_code\d+", "F C T I", "Interrupt taken.", f + ":44")
r("cg_interrupt", r"cp_external_irq_scenario\..*_take_[MS]_code\d+", "F C T I", "External interrupt taken.", f + ":57")
r("cg_interrupt", r"cp_irq_gating_delegation_scenario\.eligible_.*|cross_irq_source_scenario\..*_x_eligible_.*", "F C T I", "Interrupt taken.", f + ":66")
r("cg_interrupt", r"cp_irq_gating_delegation_scenario\.delegated_pending.*|cross_irq_source_scenario\..*_x_delegated_pending.*", "F G C I", "Committed sip or sie read.", f + ":68")
r("cg_interrupt", r"cp_irq_source\..*", "F G C T I", "Union of take, no-take and CSR visibility.", f + ":71")
r("cg_interrupt", r"cp_priority_pending_set\..*|cp_selected_irq\..*", "F C T I", "Pending set and winner at an interrupt trap.", f + ":81")
r("cg_interrupt", r".*", "F C I", "No-take over a 32-cycle hold (OBS_WINDOW).", f + ":41")

# ---- perf_cov.sv ----------------------------------------------------------
f = "perf_cov.sv"
r("cg_perf", r"cp_counter_scenario\..*_trap", "F C T", "Gate 0 traps.", f + ":43")
r("cg_perf", r"cp_counter_scenario\.(cycle|instret)_write_trap.*", "F T", "Write to a read-only counter.", f + ":53")
r("cg_perf", r"cp_counter_scenario\.(mcycle_read|mcountinhibit_CY.*|S_cycle_.*|U_cycle_.*)", "F C M", "Cycle value differs from Spike by construction.", f + ":35")
r("cg_perf", r"cp_counter_scenario\.(mcycle_write|minstret_write)", "F C", "Counter write.", f + ":36")
r("cg_perf", r"cp_counter_scenario\..*", "F G C", "Instret read is deterministic against Spike after the startup reset.", f + ":37")
HPM = r"hpm\[[0-5]\]"  # verilator ordinal: hpm[0..5] = counters 3..8, hpm[6..28] = 9..31
r("cg_perf", rf"cp_hpm_index\.{HPM}", "F C T M", "Implemented HPM counter (3..8).", f + ":58")
r("cg_perf", r"cp_hpm_index\..*", "F G C", "WARL no-op HPM (9..31) reads 0.", f + ":58")
r("cg_perf", r"cp_hpm_access\.(read_returns0|write_ignored_readback0)", "F G C", "WARL no-op readback.", f + ":66")
r("cg_perf", r"cp_hpm_access\.lower_priv_trap.*", "F C T", "Counter gate trap.", f + ":65")
r("cg_perf", r"cp_hpm_access\..*", "F C M", "HPM event values are implementation-defined.", f + ":61")
r("cg_perf", r"cp_hpm_scenario\..*_x_(read_returns0|write_ignored_readback0)", "F G C", "WARL no-op readback.", f + ":69")
r("cg_perf", r"cp_hpm_scenario\..*_x_lower_priv_trap.*", "F C T", "Counter gate trap.", f + ":69")
r("cg_perf", r"cp_hpm_scenario\..*", "F C M", "HPM event values are implementation-defined.", f + ":69")


def native(path):
    rows = {}
    for line in path.read_text().splitlines():
        match = re.match(r"C '(.*)' (\d+)$", line.strip())
        if match:
            fields = dict(item.split("\x02", 1) for item in match[1].split("\x01")[1:])
            rows[fields["h"]] = int(match[2])
    return rows


# SV-level ignore_bins that frozen_policy.tsv still marks "include".
SOURCE_IGNORED = [
    ("f_ext_cov.sv:130", r"cg_f_ext_conv\.cross_conv_opcode_boundary\.FMV_.*"),
    ("f_ext_cov.sv:131", r"cg_f_ext_conv\.cross_conv_opcode_boundary\.FCVT_S_(W|WU|L|LU)_x_just_below.*"),
    ("d_ext_cov.sv:115", r"cg_d_ext_conv\.cross_conv_opcode_boundary\.(FMV_X_D|FMV_D_X|FCVT_S_D|FCVT_D_S)_x_.*"),
    ("d_ext_cov.sv:116", r"cg_d_ext_conv\.cross_conv_opcode_boundary\.FCVT_D_(W|WU|L|LU)_x_just_below.*"),
    ("atomic_cov.sv:65", r"cg_atomic\.cross_atomic_kind_region\..*_x_BootROM.*"),
    ("atomic_cov.sv:70", r"cg_atomic\.cross_aq_rl_main_ram\..*_x_(cache|MMIO|BootROM).*"),
    ("compressed_cov.sv:48", r"cg_compressed\.cross_c_alu_imm\.c_(addi4spn|lui|addi16sp|slli|srli|srai)_x_zero"),
    ("compressed_cov.sv:50", r"cg_compressed\.cross_c_alu_imm\.c_nop_x_(min_legal|max_legal|non_corner_legal)"),
    ("compressed_cov.sv:54", r"cg_compressed\.cross_c_alu_reg\.c_(addi4spn|srli|srai|andi|sub|xor|or|and|subw|addw)_x_(SP_x2|other_legal_GPR)"),
    ("compressed_cov.sv:57", r"cg_compressed\.cross_c_alu_reg\.c_addi16sp_x_(compact_x8_to_x15|other_legal_GPR)"),
    ("compressed_cov.sv:59", r"cg_compressed\.cross_c_alu_reg\.c_nop_x_(compact_x8_to_x15|SP_x2)"),
    ("compressed_cov.sv:61", r"cg_compressed\.cross_c_alu_reg\.c_lui_x_SP_x2"),
    ("csr_cov.sv:64", r"cg_csr\.cross_csr_legality\.unimplemented_x_.*_x_commit"),
    ("csr_cov.sv:66", r"cg_csr\.cross_csr_legality\.WARL_noop_x_[SU]_x_commit"),
    ("csr_cov.sv:85", r"cg_csr\.cross_status_field_value\.MPP_x_value_2"),
    ("exception_cov.sv:75", r"cg_exception\.cross_ecall_source_target\.[SM]_x_S"),
    ("interrupt_cov.sv:76", r"cg_interrupt\.cross_irq_source_scenario\.(MSIP|MTIP|MEIP)_x_(eligible_delegated|delegated_pending).*"),
    ("privilege_cov.sv:46", r"cg_privilege\.cross_xret_mprv_clear\.MRET_to_M_x_.*"),
    ("trap_cov.sv:54", r"cg_trap_vector\.cross_vectored_csr_cause\.stvec_x_(MSIP_3|MTIP_7|MEIP_11)"),
]


# Groups where the class choice is a judgement call or the Spike compare cannot pass as-is.
AMBIGUOUS = [
    ("custom_isa", r"cg_fence_t\..*|cg_csr\.(cp_cache|cross_cache).*|cg_fp_ctrl\.(cp_ftran_pattern|cp_fp_csr\.ftran).*",
     "Custom opcode 0x0B and CSRs 0x7C0/1/3/4/0x800 are outside the Spike --isa string. Spike was not run; none of "
     "the 113 retained Spike logs executes them. Report BAO_CAO_BAN_GIAO_VI.md:20 counts 68+3 out of scope, source gives 69 fence.t bins."),
    ("reset_outside_window", r"cg_reset_boot\..*",
     "Sampled at the first retire in the bootrom. read_commits opens at pc 0x80000000, so 6 boot commits (0x10000-0x10014, "
     "including csrr mhartid) are never compared. Same gap for any native hit from those commits, for example cp_id_csr.mhartid."),
    ("platform_map", r"cg_memory_map\..*",
     "MICROARCH is a stretch for non-RAM regions: these are architectural accesses, but the bins use the matrix map and DUT and Spike "
     "platforms differ, so a platform model is needed rather than a microarchitectural probe. Only bins with MICROARCH apply."),
    ("speculative_sampling", r"cg_superscalar\.cp_branch_outcome\..*|cg_sv39\.(cp_sv39_translation_scenario\.L.*|cp_translation_access_type|cp_ad_access_scenario|cp_walker_update|cp_mapping_visibility).*",
     "Sampled at ex-stage or PTW/TLB events with no commit qualifier, so wrong-path activity can hit. An architectural outcome "
     "exists, but it is not what the sampler observed."),
    ("known_deviation", r"cg_atomic_permission\.cp_lrsc_permission_scenario\.LR_R_denied|cg_exception\.cp_load_exception_scenario\.LR_.*|cg_pmp\.cp_pmp_permission_scenario\.LR_Ronly.*|cg_privilege\.(cp_mprv_clear|cross_xret_mprv_clear).*|cg_exception\.cp_tval_contract_scenario\.(software_EBREAK_PC|ECALL_0|interrupt_0)|cg_sv39\.cp_sv39_translation_scenario\.noncanonical_VA_fault",
     "SPEC_STRICT is not defined in verilator_args.json, so these bins hit on the deviation itself (DEV_042/060/065/071/074). "
     "A correct Spike compare is expected to differ; each needs a reviewed waiver, not a looser compare."),
    ("counter_values", r"cg_perf\..*",
     "Cycle and HPM values differ from Spike by construction, and they reach rd, so write lockstep cannot pass on a read. Only bins with MICROARCH apply."),
    ("impl_defined_id", r"cg_csr\.cp_id_csr\..*",
     "ID CSR values are implementation-defined. Needs a reference constant, not Spike. Kept as GPR_RESULT+CSR_STATE."),
    ("constant_config", r"cg_core_config\.cp_xlen\..*",
     "Hit from constant isa_code on every retire, not from misa."),
    ("pmp_granularity", r"cg_pmp\.(cp_na4_attempt_outcome|cp_bit0_readback)\..*",
     "DUT drops NA4 writes (core/csr_regfile.sv:2578), comment says G=1. replay() passes no --pmpgranularity. Spike default was not verified."),
    ("hook_declared", r"cg_pmp\.(cp_fault_combination|cp_selected_fault)\..*|cg_exception\.cp_priority_scenario\.(data_misaligned_plus_page|data_page_plus_access|crafted_fetch|illegal_vs_lower).*",
     "tb_fault_setup_* has no writer in tests/, corev_apu/tb/ or work-ver-wt/. Observed 0. Consider an applicability decision."),
    ("aq_rl_encoding", r"cg_atomic(_permission)?\.cp_aq_rl\..*",
     "Encoding only. Ordering semantics of aq/rl are not validated by any listed class."),
]


def build():
    policy = dict(line.rstrip("\n").split("\t") for line in (STAGE / "frozen_policy.tsv").open())
    policy.pop("bin")
    applicable = sorted(b for b, decision in policy.items() if decision == "include")
    used = [0] * len(RULES)
    bins = {}
    for bin_id in applicable:
        group, rest = bin_id.split(".", 1)
        for index, rule in enumerate(RULES):
            if rule["group"] == group and re.fullmatch(rule["point_regex"], rest):
                bins[bin_id] = sorted(rule["classes"], key=ORDER.index)
                used[index] += 1
                break
        else:
            sys.exit(f"UNCLASSIFIED {bin_id}")
    dead = [(i, RULES[i]["group"], RULES[i]["point_regex"]) for i, n in enumerate(used) if not n]
    if dead:
        sys.exit(f"DEAD RULES {dead}")
    if len(bins) != 2020:
        sys.exit(f"COUNT {len(bins)}")
    return policy, bins, used


def validated_r6(applicable):
    """R5 inventory holds the 399 non-validated bins; R6 deterministic added 2."""
    holes = json.loads((ROOT / "evidence/r5/hole_inventory.json").read_text())["holes"]
    r6 = set()
    for path in sorted((ROOT / "evidence/r6/r6-deterministic").glob("round1wt_*/feedback.json")):
        r6.update(json.loads(path.read_text())["validated_delta"])
    result = (set(applicable) - set(holes)) | r6
    if len(result) != 1623:
        sys.exit(f"R6 validated size {len(result)}")
    return result


def notes(policy, bins):
    observed = native(STAGE / "observed.dat")
    stage_f = native(STAGE / "validated.dat")
    validated = validated_r6(bins)
    compared = {"COMMIT_FLOW", "GPR_RESULT", "FPR_RESULT"}
    table = {}
    for name in ORDER:
        members = [b for b, c in bins.items() if name in c]
        table[name] = dict(applicable=len(members),
                           observed=sum(observed[b] > 0 for b in members),
                           validated_r6=sum(b in validated for b in members))
    gate_only = [b for b, c in bins.items() if set(c) <= compared]
    beyond = [b for b in validated if not set(bins[b]) <= compared]
    missing = collections.Counter()
    for b in beyond:
        missing.update(set(bins[b]) - compared)
    ignored = {}
    for ref, pattern in SOURCE_IGNORED:
        for b in bins:
            if re.fullmatch(pattern, b):
                ignored[b] = ref
    groups = collections.defaultdict(lambda: collections.Counter())
    for b, c in bins.items():
        group = b.split(".")[0]
        groups[group]["applicable"] += 1
        groups[group]["validated_r6"] += b in validated
        groups[group]["validated_needs_uncompared"] += b in validated and not set(c) <= compared
    box = sorted(b for b, c in bins.items() if "FP_OPERAND_BOX" in c)
    no_false_path = [b for b in box if re.search(r"min_in_range|max_in_range|cp_fused_discriminator", b)]
    ambiguous = []
    for name, pattern, reason in AMBIGUOUS:
        members = [b for b in bins if re.fullmatch(pattern, b)]
        if name in ("platform_map", "counter_values"):
            members = [b for b in members if "MICROARCH" in bins[b]]
        ambiguous.append(dict(name=name, reason=reason, bins=len(members),
                              observed=sum(observed[b] > 0 for b in members),
                              validated_r6=sum(b in validated for b in members)))
    credit_path = HERE / "credit_provenance.json"
    credit = None
    if credit_path.is_file():
        rows = json.loads(credit_path.read_text())["bins"]
        kinds = collections.Counter("+".join(sorted(rows[b]["first_credit_kinds"])) for b in beyond)
        credit = dict(note=("First-credit kind of validated bins that need a class gate() does not compare. These bins were "
                            "mostly credited before gate() existed, so this is an audit queue, not a list of false credits."),
                      source="r7/provenance/credit_provenance.json", kinds=dict(kinds.most_common()))
    return dict(
        generated_by="r7/provenance/gen_oracle_classes.py",
        semantics=("Classes are the union over all sampler hit paths of a bin. A class whose event did not "
                   "occur in the crediting run is vacuous. MICROARCH and SAMPLER_ONLY bins cannot be validated by "
                   "RTL-vs-Spike compare alone. Source operands are checked transitively through write lockstep; "
                   "FP_OPERAND_BOX is listed because the sampler reads [31:0] and so does not inherit that check."),
        counts=dict(applicable=len(bins), observed=sum(observed[b] > 0 for b in bins),
                    validated_stage_f=sum(stage_f[b] > 0 for b in bins), validated_r6=len(validated)),
        per_class=table,
        per_group={k: dict(v) for k, v in sorted(groups.items())},
        gate=dict(
            sources=["tools/cva6_campaign_wt.py:334 read_commits", "tools/cva6_campaign_wt.py:358 gate",
                     "tools/cva6_campaign_wt.py:419 apply_feedback"],
            identical_to_r6_install="read_commits, gate, apply_feedback match /home/kiman/fusiondv-r6-20261106 byte for byte",
            compares=["pc", "opcode", "privilege", "x writes", "f writes", "first tohost"],
            run_level_withhold=["any trap/exception/interrupt word in either trace (:396)",
                                "deviation REVIEW_REQUIRED (:399)"],
            not_compared={
                "FFLAGS": "Spike logs c1_fflags; rvfi_tracer.sv emits none (0 in sampled RTL trace).",
                "CSR_STATE": "Spike logs cNNN_ writes; RTL trace has none. Only rd values of CSR reads are compared.",
                "STORE_MEM": "Both traces print 'mem addr data'; read_commits uses it only to find tohost.",
                "LOAD_MEM": "Both traces print 'mem addr'; address is dropped. Data is compared only through rd.",
                "TRAP": "Both traces print cause and pc, parsed by nobody; Spike has tval, RTL trace does not. replay() withholds instead.",
                "INTERRUPT": "No timing-aligned reference; Spike replay does not receive DUT interrupt timing.",
                "FP_OPERAND_BOX": "Nothing checks src[63:32] of a .S operand.",
                "MICROARCH": "No non-Spike oracle in the gate.",
                "SAMPLER_ONLY": "Cannot be compared.",
            },
            bins_gate_can_fully_cover=len(gate_only),
            bins_needing_uncompared_class=len(bins) - len(gate_only),
            validated_r6_needing_uncompared_class=len(beyond),
            validated_r6_missing_by_class=dict(missing.most_common()),
        ),
        credit_kinds_of_validated_beyond_gate=credit,
        ambiguous=ambiguous,
        fp_operand_box_bins=box,
        fp_operand_box_no_false_credit_path=sorted(no_false_path),
        source_ignored_policy_included=dict(
            count=len(ignored), observed=sum(observed[b] > 0 for b in ignored),
            validated_r6=sum(b in validated for b in ignored),
            observed_ids=sorted(b for b in ignored if observed[b] > 0),
            bins=dict(sorted(ignored.items()))),
    )


def main():
    policy, bins, _used = build()
    (HERE / "oracle_classes.json").write_text(json.dumps(dict(rules=RULES, bins=bins), indent=1) + "\n")
    (HERE / "oracle_classes_notes.json").write_text(json.dumps(notes(policy, bins), indent=1) + "\n")
    print(json.dumps({k: v for k, v in notes(policy, bins).items()
                      if k in ("counts", "per_class")}, indent=0))
    print("rules", len(RULES), "bins", len(bins))


if __name__ == "__main__":
    main()
