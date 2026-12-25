// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_compressed_cov__03a__03acg_compressed__Vclpkg::__VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_compressed_cov__03a__03acg_compressed__Vclpkg::__VnoInFunc_get_coverage\n"); );
    // Body
    get_coverage__Vfuncrtn = 0.0;
}

void Variane_testharness_compressed_cov__03a__03acg_compressed::init(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_compressed_cov__03a__03acg_compressed::new\n"); );
    // Body
    _ctor_var_reset(vlSymsp);
    this->__PVT____Vcp_cp_c_mem_opcode.init("cg_compressed.cp_c_mem_opcode", 1, 8);
    this->__PVT____Vcp_cp_c_mem_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "c_lw", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 22, 12);
    this->__PVT____Vcp_cp_c_mem_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "c_ld", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 22, 36);
    this->__PVT____Vcp_cp_c_mem_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "c_sw", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 22, 60);
    this->__PVT____Vcp_cp_c_mem_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "c_sd", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 22, 84);
    this->__PVT____Vcp_cp_c_mem_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "c_lwsp", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 23, 12);
    this->__PVT____Vcp_cp_c_mem_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "c_ldsp", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 23, 36);
    this->__PVT____Vcp_cp_c_mem_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "c_swsp", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 23, 60);
    this->__PVT____Vcp_cp_c_mem_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "c_sdsp", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 23, 84);
    this->__PVT____Vcp_cp_c_mem_opcode.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_compressed");
    this->__PVT____Vcp_cp_c_form.init("cg_compressed.cp_c_form", 1, 2);
    this->__PVT____Vcp_cp_c_form.addSingleNamer(VlCovBinKind::KIND_NORMAL, "compact_register", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 26, 12);
    this->__PVT____Vcp_cp_c_form.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SP_based", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 27, 12);
    this->__PVT____Vcp_cp_c_form.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_compressed");
    this->__PVT____Vcp_cp_c_alu_opcode.init("cg_compressed.cp_c_alu_opcode", 1, 19);
    this->__PVT____Vcp_cp_c_alu_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "c_nop", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 31, 12);
    this->__PVT____Vcp_cp_c_alu_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "c_addi", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 31, 34);
    this->__PVT____Vcp_cp_c_alu_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "c_addiw", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 31, 58);
    this->__PVT____Vcp_cp_c_alu_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "c_li", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 31, 84);
    this->__PVT____Vcp_cp_c_alu_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "c_lui", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 32, 12);
    this->__PVT____Vcp_cp_c_alu_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "c_addi16sp", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 32, 34);
    this->__PVT____Vcp_cp_c_alu_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "c_addi4spn", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 32, 66);
    this->__PVT____Vcp_cp_c_alu_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "c_slli", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 33, 12);
    this->__PVT____Vcp_cp_c_alu_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "c_srli", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 33, 36);
    this->__PVT____Vcp_cp_c_alu_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "c_srai", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 33, 60);
    this->__PVT____Vcp_cp_c_alu_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "c_andi", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 33, 84);
    this->__PVT____Vcp_cp_c_alu_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "c_mv", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 34, 12);
    this->__PVT____Vcp_cp_c_alu_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "c_add", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 34, 32);
    this->__PVT____Vcp_cp_c_alu_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "c_sub", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 34, 54);
    this->__PVT____Vcp_cp_c_alu_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "c_xor", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 34, 76);
    this->__PVT____Vcp_cp_c_alu_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "c_or", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 35, 12);
    this->__PVT____Vcp_cp_c_alu_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "c_and", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 35, 32);
    this->__PVT____Vcp_cp_c_alu_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "c_subw", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 35, 54);
    this->__PVT____Vcp_cp_c_alu_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "c_addw", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 35, 78);
    this->__PVT____Vcp_cp_c_alu_opcode.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_compressed");
    this->__PVT____Vcp_cp_c_imm_class.init("cg_compressed.cp_c_imm_class", 1, 4);
    this->__PVT____Vcp_cp_c_imm_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "zero", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 38, 12);
    this->__PVT____Vcp_cp_c_imm_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "min_legal", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 38, 35);
    this->__PVT____Vcp_cp_c_imm_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "max_legal", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 38, 62);
    this->__PVT____Vcp_cp_c_imm_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "non_corner_legal", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 38, 89);
    this->__PVT____Vcp_cp_c_imm_class.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_compressed");
    this->__PVT____Vcp_cp_c_reg_class.init("cg_compressed.cp_c_reg_class", 1, 3);
    this->__PVT____Vcp_cp_c_reg_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "compact_x8_to_x15", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 43, 12);
    this->__PVT____Vcp_cp_c_reg_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SP_x2", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 43, 51);
    this->__PVT____Vcp_cp_c_reg_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "other_legal_GPR", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 43, 73);
    this->__PVT____Vcp_cp_c_reg_class.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_compressed");
    this->__PVT____Vcp_cp_c_ctrl_opcode.init("cg_compressed.cp_c_ctrl_opcode", 1, 6);
    this->__PVT____Vcp_cp_c_ctrl_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "c_j", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 65, 12);
    this->__PVT____Vcp_cp_c_ctrl_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "c_jr", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 65, 30);
    this->__PVT____Vcp_cp_c_ctrl_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "c_jalr", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 65, 50);
    this->__PVT____Vcp_cp_c_ctrl_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "c_beqz", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 66, 12);
    this->__PVT____Vcp_cp_c_ctrl_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "c_bnez", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 66, 36);
    this->__PVT____Vcp_cp_c_ctrl_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "c_ebreak", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 66, 60);
    this->__PVT____Vcp_cp_c_ctrl_opcode.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_compressed");
    this->__PVT____Vcp_cp_branch_outcome.init("cg_compressed.cp_branch_outcome", 1, 2);
    this->__PVT____Vcp_cp_branch_outcome.addSingleNamer(VlCovBinKind::KIND_NORMAL, "taken", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 69, 12);
    this->__PVT____Vcp_cp_branch_outcome.addSingleNamer(VlCovBinKind::KIND_NORMAL, "not_taken", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 69, 33);
    this->__PVT____Vcp_cp_branch_outcome.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_compressed");
    this->__PVT____Vcp_cp_instr_len_transition.init("cg_compressed.cp_instr_len_transition", 1, 3);
    this->__PVT____Vcp_cp_instr_len_transition.addSingleNamer(VlCovBinKind::KIND_NORMAL, "len16_to_16", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 72, 12);
    this->__PVT____Vcp_cp_instr_len_transition.addSingleNamer(VlCovBinKind::KIND_NORMAL, "len16_to_32", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 73, 12);
    this->__PVT____Vcp_cp_instr_len_transition.addSingleNamer(VlCovBinKind::KIND_NORMAL, "len32_to_16", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 74, 12);
    this->__PVT____Vcp_cp_instr_len_transition.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_compressed");
    this->__PVT____Vcp_cp_halfword_pc.init("cg_compressed.cp_halfword_pc", 1, 2);
    this->__PVT____Vcp_cp_halfword_pc.addSingleNamer(VlCovBinKind::KIND_NORMAL, "PC1_0", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 77, 12);
    this->__PVT____Vcp_cp_halfword_pc.addSingleNamer(VlCovBinKind::KIND_NORMAL, "PC1_1", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 78, 12);
    this->__PVT____Vcp_cp_halfword_pc.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_compressed");
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_c_alu_opcode, &this->__PVT____Vcp_cp_c_imm_class}; this->__PVT____Vcx_cross_c_alu_imm.init("cg_compressed.cross_c_alu_imm", 2, __Vcx_cps, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 46, 23); }
    this->__PVT____Vcx_cross_c_alu_imm.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_compressed");
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_c_alu_opcode, &this->__PVT____Vcp_cp_c_reg_class}; this->__PVT____Vcx_cross_c_alu_reg.init("cg_compressed.cross_c_alu_reg", 2, __Vcx_cps, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 53, 23); }
    this->__PVT____Vcx_cross_c_alu_reg.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_compressed");
}

void Variane_testharness_compressed_cov__03a__03acg_compressed::__VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, CData/*6:0*/ c, CData/*1:0*/ ic, CData/*0:0*/ ic_v, CData/*1:0*/ rc, CData/*0:0*/ taken, CData/*1:0*/ trans, CData/*0:0*/ trans_v, CData/*0:0*/ pc1) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_compressed_cov__03a__03acg_compressed::__VnoInFunc_sample\n"); );
    // Body
    this->__PVT__c = c;
    this->__PVT__ic = ic;
    this->__PVT__ic_v = ic_v;
    this->__PVT__rc = rc;
    this->__PVT__taken = taken;
    this->__PVT__trans = trans;
    this->__PVT__trans_v = trans_v;
    this->__PVT__pc1 = pc1;
    CData/*6:0*/ __VcpValue_cp_c_mem_opcode;
    __VcpValue_cp_c_mem_opcode = 0;
    __VcpValue_cp_c_mem_opcode = this->__PVT__c;
    if ((4U == (IData)(__VcpValue_cp_c_mem_opcode))) {
        this->__PVT____Vcp_cp_c_mem_opcode.incrementBin(0);
    }
    if ((5U == (IData)(__VcpValue_cp_c_mem_opcode))) {
        this->__PVT____Vcp_cp_c_mem_opcode.incrementBin(1);
    }
    if ((7U == (IData)(__VcpValue_cp_c_mem_opcode))) {
        this->__PVT____Vcp_cp_c_mem_opcode.incrementBin(2);
    }
    if ((8U == (IData)(__VcpValue_cp_c_mem_opcode))) {
        this->__PVT____Vcp_cp_c_mem_opcode.incrementBin(3);
    }
    if ((0x1dU == (IData)(__VcpValue_cp_c_mem_opcode))) {
        this->__PVT____Vcp_cp_c_mem_opcode.incrementBin(4);
    }
    if ((0x1eU == (IData)(__VcpValue_cp_c_mem_opcode))) {
        this->__PVT____Vcp_cp_c_mem_opcode.incrementBin(5);
    }
    if ((0x25U == (IData)(__VcpValue_cp_c_mem_opcode))) {
        this->__PVT____Vcp_cp_c_mem_opcode.incrementBin(6);
    }
    if ((0x26U == (IData)(__VcpValue_cp_c_mem_opcode))) {
        this->__PVT____Vcp_cp_c_mem_opcode.incrementBin(7);
    }
    CData/*6:0*/ __VcpValue_cp_c_form;
    __VcpValue_cp_c_form = 0;
    __VcpValue_cp_c_form = this->__PVT__c;
    if (((((4U == (IData)(__VcpValue_cp_c_form)) | 
           (5U == (IData)(__VcpValue_cp_c_form))) | 
          (7U == (IData)(__VcpValue_cp_c_form))) | 
         (8U == (IData)(__VcpValue_cp_c_form)))) {
        this->__PVT____Vcp_cp_c_form.incrementBin(0);
    }
    if (((((0x1dU == (IData)(__VcpValue_cp_c_form)) 
           | (0x1eU == (IData)(__VcpValue_cp_c_form))) 
          | (0x25U == (IData)(__VcpValue_cp_c_form))) 
         | (0x26U == (IData)(__VcpValue_cp_c_form)))) {
        this->__PVT____Vcp_cp_c_form.incrementBin(1);
    }
    CData/*6:0*/ __VcpValue_cp_c_alu_opcode;
    __VcpValue_cp_c_alu_opcode = 0;
    __VcpValue_cp_c_alu_opcode = this->__PVT__c;
    this->__PVT____Vcp_cp_c_alu_opcode.clearHitList();
    if ((9U == (IData)(__VcpValue_cp_c_alu_opcode))) {
        this->__PVT____Vcp_cp_c_alu_opcode.incrementBin(0);
    }
    if ((0x0aU == (IData)(__VcpValue_cp_c_alu_opcode))) {
        this->__PVT____Vcp_cp_c_alu_opcode.incrementBin(1);
    }
    if ((0x0bU == (IData)(__VcpValue_cp_c_alu_opcode))) {
        this->__PVT____Vcp_cp_c_alu_opcode.incrementBin(2);
    }
    if ((0x0cU == (IData)(__VcpValue_cp_c_alu_opcode))) {
        this->__PVT____Vcp_cp_c_alu_opcode.incrementBin(3);
    }
    if ((0x0eU == (IData)(__VcpValue_cp_c_alu_opcode))) {
        this->__PVT____Vcp_cp_c_alu_opcode.incrementBin(4);
    }
    if ((0x0dU == (IData)(__VcpValue_cp_c_alu_opcode))) {
        this->__PVT____Vcp_cp_c_alu_opcode.incrementBin(5);
    }
    if ((2U == (IData)(__VcpValue_cp_c_alu_opcode))) {
        this->__PVT____Vcp_cp_c_alu_opcode.incrementBin(6);
    }
    if ((0x1bU == (IData)(__VcpValue_cp_c_alu_opcode))) {
        this->__PVT____Vcp_cp_c_alu_opcode.incrementBin(7);
    }
    if ((0x0fU == (IData)(__VcpValue_cp_c_alu_opcode))) {
        this->__PVT____Vcp_cp_c_alu_opcode.incrementBin(8);
    }
    if ((0x10U == (IData)(__VcpValue_cp_c_alu_opcode))) {
        this->__PVT____Vcp_cp_c_alu_opcode.incrementBin(9);
    }
    if ((0x11U == (IData)(__VcpValue_cp_c_alu_opcode))) {
        this->__PVT____Vcp_cp_c_alu_opcode.incrementBin(10);
    }
    if ((0x20U == (IData)(__VcpValue_cp_c_alu_opcode))) {
        this->__PVT____Vcp_cp_c_alu_opcode.incrementBin(11);
    }
    if ((0x23U == (IData)(__VcpValue_cp_c_alu_opcode))) {
        this->__PVT____Vcp_cp_c_alu_opcode.incrementBin(12);
    }
    if ((0x12U == (IData)(__VcpValue_cp_c_alu_opcode))) {
        this->__PVT____Vcp_cp_c_alu_opcode.incrementBin(13);
    }
    if ((0x13U == (IData)(__VcpValue_cp_c_alu_opcode))) {
        this->__PVT____Vcp_cp_c_alu_opcode.incrementBin(14);
    }
    if ((0x14U == (IData)(__VcpValue_cp_c_alu_opcode))) {
        this->__PVT____Vcp_cp_c_alu_opcode.incrementBin(15);
    }
    if ((0x15U == (IData)(__VcpValue_cp_c_alu_opcode))) {
        this->__PVT____Vcp_cp_c_alu_opcode.incrementBin(16);
    }
    if ((0x16U == (IData)(__VcpValue_cp_c_alu_opcode))) {
        this->__PVT____Vcp_cp_c_alu_opcode.incrementBin(17);
    }
    if ((0x17U == (IData)(__VcpValue_cp_c_alu_opcode))) {
        this->__PVT____Vcp_cp_c_alu_opcode.incrementBin(18);
    }
    CData/*1:0*/ __VcpValue_cp_c_imm_class;
    __VcpValue_cp_c_imm_class = 0;
    __VcpValue_cp_c_imm_class = this->__PVT__ic;
    CData/*0:0*/ __VcpIff_cp_c_imm_class;
    __VcpIff_cp_c_imm_class = 0;
    __VcpIff_cp_c_imm_class = this->__PVT__ic_v;
    this->__PVT____Vcp_cp_c_imm_class.clearHitList();
    if (((IData)(__VcpIff_cp_c_imm_class) & (0U == (IData)(__VcpValue_cp_c_imm_class)))) {
        this->__PVT____Vcp_cp_c_imm_class.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_c_imm_class) & (1U == (IData)(__VcpValue_cp_c_imm_class)))) {
        this->__PVT____Vcp_cp_c_imm_class.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_c_imm_class) & (2U == (IData)(__VcpValue_cp_c_imm_class)))) {
        this->__PVT____Vcp_cp_c_imm_class.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_c_imm_class) & (3U == (IData)(__VcpValue_cp_c_imm_class)))) {
        this->__PVT____Vcp_cp_c_imm_class.incrementBin(3);
    }
    CData/*1:0*/ __VcpValue_cp_c_reg_class;
    __VcpValue_cp_c_reg_class = 0;
    __VcpValue_cp_c_reg_class = this->__PVT__rc;
    CData/*0:0*/ __VcpIff_cp_c_reg_class;
    __VcpIff_cp_c_reg_class = 0;
    __VcpIff_cp_c_reg_class = (((((((((((((((((((9U 
                                                 == (IData)(this->__PVT__c)) 
                                                | (0x0aU 
                                                   == (IData)(this->__PVT__c))) 
                                               | (0x0bU 
                                                  == (IData)(this->__PVT__c))) 
                                              | (0x0cU 
                                                 == (IData)(this->__PVT__c))) 
                                             | (0x0eU 
                                                == (IData)(this->__PVT__c))) 
                                            | (0x0dU 
                                               == (IData)(this->__PVT__c))) 
                                           | (2U == (IData)(this->__PVT__c))) 
                                          | (0x1bU 
                                             == (IData)(this->__PVT__c))) 
                                         | (0x0fU == (IData)(this->__PVT__c))) 
                                        | (0x10U == (IData)(this->__PVT__c))) 
                                       | (0x11U == (IData)(this->__PVT__c))) 
                                      | (0x20U == (IData)(this->__PVT__c))) 
                                     | (0x23U == (IData)(this->__PVT__c))) 
                                    | (0x12U == (IData)(this->__PVT__c))) 
                                   | (0x13U == (IData)(this->__PVT__c))) 
                                  | (0x14U == (IData)(this->__PVT__c))) 
                                 | (0x15U == (IData)(this->__PVT__c))) 
                                | (0x16U == (IData)(this->__PVT__c))) 
                               | (0x17U == (IData)(this->__PVT__c)));
    this->__PVT____Vcp_cp_c_reg_class.clearHitList();
    if (((IData)(__VcpIff_cp_c_reg_class) & (0U == (IData)(__VcpValue_cp_c_reg_class)))) {
        this->__PVT____Vcp_cp_c_reg_class.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_c_reg_class) & (1U == (IData)(__VcpValue_cp_c_reg_class)))) {
        this->__PVT____Vcp_cp_c_reg_class.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_c_reg_class) & (2U == (IData)(__VcpValue_cp_c_reg_class)))) {
        this->__PVT____Vcp_cp_c_reg_class.incrementBin(2);
    }
    CData/*6:0*/ __VcpValue_cp_c_ctrl_opcode;
    __VcpValue_cp_c_ctrl_opcode = 0;
    __VcpValue_cp_c_ctrl_opcode = this->__PVT__c;
    if ((0x18U == (IData)(__VcpValue_cp_c_ctrl_opcode))) {
        this->__PVT____Vcp_cp_c_ctrl_opcode.incrementBin(0);
    }
    if ((0x1fU == (IData)(__VcpValue_cp_c_ctrl_opcode))) {
        this->__PVT____Vcp_cp_c_ctrl_opcode.incrementBin(1);
    }
    if ((0x22U == (IData)(__VcpValue_cp_c_ctrl_opcode))) {
        this->__PVT____Vcp_cp_c_ctrl_opcode.incrementBin(2);
    }
    if ((0x19U == (IData)(__VcpValue_cp_c_ctrl_opcode))) {
        this->__PVT____Vcp_cp_c_ctrl_opcode.incrementBin(3);
    }
    if ((0x1aU == (IData)(__VcpValue_cp_c_ctrl_opcode))) {
        this->__PVT____Vcp_cp_c_ctrl_opcode.incrementBin(4);
    }
    if ((0x21U == (IData)(__VcpValue_cp_c_ctrl_opcode))) {
        this->__PVT____Vcp_cp_c_ctrl_opcode.incrementBin(5);
    }
    CData/*0:0*/ __VcpValue_cp_branch_outcome;
    __VcpValue_cp_branch_outcome = 0;
    __VcpValue_cp_branch_outcome = this->__PVT__taken;
    CData/*0:0*/ __VcpIff_cp_branch_outcome;
    __VcpIff_cp_branch_outcome = 0;
    __VcpIff_cp_branch_outcome = ((0x19U == (IData)(this->__PVT__c)) 
                                  | (0x1aU == (IData)(this->__PVT__c)));
    if (((IData)(__VcpIff_cp_branch_outcome) & (IData)(__VcpValue_cp_branch_outcome))) {
        this->__PVT____Vcp_cp_branch_outcome.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_branch_outcome) & (~ (IData)(__VcpValue_cp_branch_outcome)))) {
        this->__PVT____Vcp_cp_branch_outcome.incrementBin(1);
    }
    CData/*1:0*/ __VcpValue_cp_instr_len_transition;
    __VcpValue_cp_instr_len_transition = 0;
    __VcpValue_cp_instr_len_transition = this->__PVT__trans;
    CData/*0:0*/ __VcpIff_cp_instr_len_transition;
    __VcpIff_cp_instr_len_transition = 0;
    __VcpIff_cp_instr_len_transition = this->__PVT__trans_v;
    if (((IData)(__VcpIff_cp_instr_len_transition) 
         & (3U == (IData)(__VcpValue_cp_instr_len_transition)))) {
        this->__PVT____Vcp_cp_instr_len_transition.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_instr_len_transition) 
         & (2U == (IData)(__VcpValue_cp_instr_len_transition)))) {
        this->__PVT____Vcp_cp_instr_len_transition.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_instr_len_transition) 
         & (1U == (IData)(__VcpValue_cp_instr_len_transition)))) {
        this->__PVT____Vcp_cp_instr_len_transition.incrementBin(2);
    }
    CData/*0:0*/ __VcpValue_cp_halfword_pc;
    __VcpValue_cp_halfword_pc = 0;
    __VcpValue_cp_halfword_pc = this->__PVT__pc1;
    CData/*0:0*/ __VcpIff_cp_halfword_pc;
    __VcpIff_cp_halfword_pc = 0;
    __VcpIff_cp_halfword_pc = ((((((0x18U == (IData)(this->__PVT__c)) 
                                   | (0x1fU == (IData)(this->__PVT__c))) 
                                  | (0x22U == (IData)(this->__PVT__c))) 
                                 | (0x19U == (IData)(this->__PVT__c))) 
                                | (0x1aU == (IData)(this->__PVT__c))) 
                               | (0x21U == (IData)(this->__PVT__c)));
    if (((IData)(__VcpIff_cp_halfword_pc) & (~ (IData)(__VcpValue_cp_halfword_pc)))) {
        this->__PVT____Vcp_cp_halfword_pc.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_halfword_pc) & (IData)(__VcpValue_cp_halfword_pc))) {
        this->__PVT____Vcp_cp_halfword_pc.incrementBin(1);
    }
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_c_alu_opcode, &this->__PVT____Vcp_cp_c_imm_class}; this->__PVT____Vcx_cross_c_alu_imm.sample(__Vcx_cps); }
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_c_alu_opcode, &this->__PVT____Vcp_cp_c_reg_class}; this->__PVT____Vcx_cross_c_alu_reg.sample(__Vcx_cps); }
}

void Variane_testharness_compressed_cov__03a__03acg_compressed::__VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_compressed_cov__03a__03acg_compressed::__VnoInFunc_get_inst_coverage\n"); );
    // Body
    get_inst_coverage__Vfuncrtn = 0.0;
    double __Vcov = 0.0; double __Vtot = 0.0;
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_c_mem_opcode.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_c_form.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_c_alu_opcode.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_c_imm_class.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_c_reg_class.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_c_ctrl_opcode.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_branch_outcome.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_instr_len_transition.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_halfword_pc.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcx_cross_c_alu_imm.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcx_cross_c_alu_reg.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    get_inst_coverage__Vfuncrtn = (__Vtot != 0.0) ? (100.0 * __Vcov / __Vtot) : 100.0;
}

void Variane_testharness_compressed_cov__03a__03acg_compressed::__VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_compressed_cov__03a__03acg_compressed::__VnoInFunc_set_inst_name\n"); );
}

void Variane_testharness_compressed_cov__03a__03acg_compressed::_ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_compressed_cov__03a__03acg_compressed::_ctor_var_reset\n"); );
    // Body
    (void)vlSymsp;  // Prevent unused variable warning
    __PVT__c = VL_SCOPED_RAND_RESET_I(7, 15401003536085653993ULL, 15598372446745583797ull);
    __PVT__ic = VL_SCOPED_RAND_RESET_I(2, 15401003536085653993ULL, 11504753491966587629ull);
    __PVT__ic_v = 0;
    __PVT__rc = VL_SCOPED_RAND_RESET_I(2, 15401003536085653993ULL, 9416492980273960644ull);
    __PVT__taken = 0;
    __PVT__trans = VL_SCOPED_RAND_RESET_I(2, 15401003536085653993ULL, 1909746036518947576ull);
    __PVT__trans_v = 0;
    __PVT__pc1 = 0;
    __PVT__option.__PVT__weight = 0;
    __PVT__option.__PVT__goal = 0;
    __PVT__option.__PVT__at_least = 0;
    __PVT__option.__PVT__auto_bin_max = 0;
    __PVT__option.__PVT__cross_num_print_missing = 0;
    __PVT__option.__PVT__cross_retain_auto_bins = 0;
    __PVT__option.__PVT__detect_overlap = 0;
    __PVT__option.__PVT__per_instance = 0;
    __PVT__option.__PVT__get_inst_coverage = 0;
    __PVT__type_option.__PVT__weight = 0;
    __PVT__type_option.__PVT__goal = 0;
    __PVT__type_option.__PVT__strobe = 0;
    __PVT__type_option.__PVT__merge_instances = 0;
    __PVT__type_option.__PVT__distribute_first = 0;
    __PVT__type_option.__PVT__real_interval = 0;
}
