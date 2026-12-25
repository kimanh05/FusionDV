// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_extra_isa_cov__03a__03acg_extra_isa__Vclpkg::__VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_extra_isa_cov__03a__03acg_extra_isa__Vclpkg::__VnoInFunc_get_coverage\n"); );
    // Body
    get_coverage__Vfuncrtn = 0.0;
}

void Variane_testharness_extra_isa_cov__03a__03acg_extra_isa::init(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_extra_isa_cov__03a__03acg_extra_isa::new\n"); );
    // Body
    _ctor_var_reset(vlSymsp);
    this->__PVT____Vcp_cp_zba_opcode.init("cg_extra_isa.cp_zba_opcode", 1, 8);
    this->__PVT____Vcp_cp_zba_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "ADD_UW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 27, 12);
    this->__PVT____Vcp_cp_zba_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SH1ADD", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 27, 38);
    this->__PVT____Vcp_cp_zba_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SH2ADD", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 27, 64);
    this->__PVT____Vcp_cp_zba_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SH3ADD", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 27, 90);
    this->__PVT____Vcp_cp_zba_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SH1ADD_UW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 28, 12);
    this->__PVT____Vcp_cp_zba_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SH2ADD_UW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 28, 44);
    this->__PVT____Vcp_cp_zba_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SH3ADD_UW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 28, 76);
    this->__PVT____Vcp_cp_zba_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SLLI_UW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 29, 12);
    this->__PVT____Vcp_cp_zba_opcode.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_extra_isa");
    this->__PVT____Vcp_cp_operand_corner.init("cg_extra_isa.cp_operand_corner", 1, 5);
    this->__PVT____Vcp_cp_operand_corner.addSingleNamer(VlCovBinKind::KIND_NORMAL, "zero", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 32, 12);
    this->__PVT____Vcp_cp_operand_corner.addSingleNamer(VlCovBinKind::KIND_NORMAL, "all_ones", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 32, 35);
    this->__PVT____Vcp_cp_operand_corner.addSingleNamer(VlCovBinKind::KIND_NORMAL, "min_signed", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 32, 66);
    this->__PVT____Vcp_cp_operand_corner.addSingleNamer(VlCovBinKind::KIND_NORMAL, "max_signed", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 33, 12);
    this->__PVT____Vcp_cp_operand_corner.addSingleNamer(VlCovBinKind::KIND_NORMAL, "non_corner_legal", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 33, 42);
    this->__PVT____Vcp_cp_operand_corner.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_extra_isa");
    this->__PVT____Vcp_cp_zbb_opcode.init("cg_extra_isa.cp_zbb_opcode", 1, 24);
    this->__PVT____Vcp_cp_zbb_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "ANDN", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 37, 12);
    this->__PVT____Vcp_cp_zbb_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "ORN", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 37, 34);
    this->__PVT____Vcp_cp_zbb_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "XNOR", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 37, 54);
    this->__PVT____Vcp_cp_zbb_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "CLZ", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 38, 12);
    this->__PVT____Vcp_cp_zbb_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "CLZW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 38, 32);
    this->__PVT____Vcp_cp_zbb_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "CTZ", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 38, 54);
    this->__PVT____Vcp_cp_zbb_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "CTZW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 38, 74);
    this->__PVT____Vcp_cp_zbb_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "CPOP", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 39, 12);
    this->__PVT____Vcp_cp_zbb_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "CPOPW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 39, 34);
    this->__PVT____Vcp_cp_zbb_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "MAX", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 40, 12);
    this->__PVT____Vcp_cp_zbb_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "MAXU", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 40, 32);
    this->__PVT____Vcp_cp_zbb_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "MIN", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 40, 54);
    this->__PVT____Vcp_cp_zbb_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "MINU", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 40, 74);
    this->__PVT____Vcp_cp_zbb_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SEXT_B", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 41, 12);
    this->__PVT____Vcp_cp_zbb_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SEXT_H", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 41, 38);
    this->__PVT____Vcp_cp_zbb_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "ZEXT_H", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 41, 64);
    this->__PVT____Vcp_cp_zbb_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "ROL", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 42, 12);
    this->__PVT____Vcp_cp_zbb_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "ROLW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 42, 32);
    this->__PVT____Vcp_cp_zbb_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "ROR", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 42, 54);
    this->__PVT____Vcp_cp_zbb_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "RORI", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 42, 74);
    this->__PVT____Vcp_cp_zbb_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "RORIW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 43, 12);
    this->__PVT____Vcp_cp_zbb_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "RORW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 43, 36);
    this->__PVT____Vcp_cp_zbb_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "ORC_B", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 43, 58);
    this->__PVT____Vcp_cp_zbb_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "REV8", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 43, 82);
    this->__PVT____Vcp_cp_zbb_opcode.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_extra_isa");
    this->__PVT____Vcp_cp_zbs_opcode.init("cg_extra_isa.cp_zbs_opcode", 1, 8);
    this->__PVT____Vcp_cp_zbs_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "BCLR", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 47, 12);
    this->__PVT____Vcp_cp_zbs_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "BCLRI", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 47, 34);
    this->__PVT____Vcp_cp_zbs_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "BEXT", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 47, 58);
    this->__PVT____Vcp_cp_zbs_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "BEXTI", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 47, 80);
    this->__PVT____Vcp_cp_zbs_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "BINV", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 48, 12);
    this->__PVT____Vcp_cp_zbs_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "BINVI", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 48, 34);
    this->__PVT____Vcp_cp_zbs_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "BSET", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 48, 58);
    this->__PVT____Vcp_cp_zbs_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "BSETI", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 48, 80);
    this->__PVT____Vcp_cp_zbs_opcode.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_extra_isa");
    this->__PVT____Vcp_cp_zbc_opcode.init("cg_extra_isa.cp_zbc_opcode", 1, 3);
    this->__PVT____Vcp_cp_zbc_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "CLMUL", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 51, 12);
    this->__PVT____Vcp_cp_zbc_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "CLMULH", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 51, 36);
    this->__PVT____Vcp_cp_zbc_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "CLMULR", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 51, 62);
    this->__PVT____Vcp_cp_zbc_opcode.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_extra_isa");
    this->__PVT____Vcp_cp_bitpattern_class.init("cg_extra_isa.cp_bitpattern_class", 1, 6);
    this->__PVT____Vcp_cp_bitpattern_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "zero", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 54, 12);
    this->__PVT____Vcp_cp_bitpattern_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "one", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 54, 35);
    this->__PVT____Vcp_cp_bitpattern_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "all_ones", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 54, 56);
    this->__PVT____Vcp_cp_bitpattern_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "sparse_single_bit_set", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 55, 12);
    this->__PVT____Vcp_cp_bitpattern_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "dense_single_bit_clear", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 55, 54);
    this->__PVT____Vcp_cp_bitpattern_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "non_corner_legal", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 56, 12);
    this->__PVT____Vcp_cp_bitpattern_class.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_extra_isa");
    this->__PVT____Vcp_cp_extension.init("cg_extra_isa.cp_extension", 1, 2);
    this->__PVT____Vcp_cp_extension.addSingleNamer(VlCovBinKind::KIND_NORMAL, "Zicond", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 60, 12);
    this->__PVT____Vcp_cp_extension.addSingleNamer(VlCovBinKind::KIND_NORMAL, "Zcb", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 61, 12);
    this->__PVT____Vcp_cp_extension.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_extra_isa");
    this->__PVT____Vcp_cp_exact_opcode.init("cg_extra_isa.cp_exact_opcode", 1, 14);
    this->__PVT____Vcp_cp_exact_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "CZERO_EQZ", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 64, 12);
    this->__PVT____Vcp_cp_exact_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "CZERO_NEZ", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 64, 45);
    this->__PVT____Vcp_cp_exact_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "C_LBU", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 65, 12);
    this->__PVT____Vcp_cp_exact_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "C_LHU", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 65, 37);
    this->__PVT____Vcp_cp_exact_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "C_LH", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 65, 62);
    this->__PVT____Vcp_cp_exact_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "C_SB", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 66, 12);
    this->__PVT____Vcp_cp_exact_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "C_SH", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 66, 35);
    this->__PVT____Vcp_cp_exact_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "C_ZEXT_B", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 67, 12);
    this->__PVT____Vcp_cp_exact_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "C_SEXT_B", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 67, 43);
    this->__PVT____Vcp_cp_exact_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "C_ZEXT_H", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 68, 12);
    this->__PVT____Vcp_cp_exact_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "C_SEXT_H", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 68, 43);
    this->__PVT____Vcp_cp_exact_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "C_ZEXT_W", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 69, 12);
    this->__PVT____Vcp_cp_exact_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "C_NOT", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 69, 43);
    this->__PVT____Vcp_cp_exact_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "C_MUL", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 69, 68);
    this->__PVT____Vcp_cp_exact_opcode.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_extra_isa");
    this->__PVT____Vcp_cp_operand_zero_class.init("cg_extra_isa.cp_operand_zero_class", 1, 2);
    this->__PVT____Vcp_cp_operand_zero_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "zero", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 72, 12);
    this->__PVT____Vcp_cp_operand_zero_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "nonzero", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 73, 12);
    this->__PVT____Vcp_cp_operand_zero_class.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_extra_isa");
}

void Variane_testharness_extra_isa_cov__03a__03acg_extra_isa::__VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, SData/*8:0*/ mn, CData/*2:0*/ ocls, CData/*0:0*/ ocls_v, CData/*2:0*/ bp, CData/*0:0*/ bp_v, CData/*0:0*/ is_zcb, CData/*3:0*/ eo, CData/*0:0*/ zz, CData/*0:0*/ zz_v) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_extra_isa_cov__03a__03acg_extra_isa::__VnoInFunc_sample\n"); );
    // Body
    this->__PVT__mn = mn;
    this->__PVT__ocls = ocls;
    this->__PVT__ocls_v = ocls_v;
    this->__PVT__bp = bp;
    this->__PVT__bp_v = bp_v;
    this->__PVT__is_zcb = is_zcb;
    this->__PVT__eo = eo;
    this->__PVT__zz = zz;
    this->__PVT__zz_v = zz_v;
    SData/*8:0*/ __VcpValue_cp_zba_opcode;
    __VcpValue_cp_zba_opcode = 0;
    __VcpValue_cp_zba_opcode = this->__PVT__mn;
    if ((0x00a2U == (IData)(__VcpValue_cp_zba_opcode))) {
        this->__PVT____Vcp_cp_zba_opcode.incrementBin(0);
    }
    if ((0x00a3U == (IData)(__VcpValue_cp_zba_opcode))) {
        this->__PVT____Vcp_cp_zba_opcode.incrementBin(1);
    }
    if ((0x00a4U == (IData)(__VcpValue_cp_zba_opcode))) {
        this->__PVT____Vcp_cp_zba_opcode.incrementBin(2);
    }
    if ((0x00a5U == (IData)(__VcpValue_cp_zba_opcode))) {
        this->__PVT____Vcp_cp_zba_opcode.incrementBin(3);
    }
    if ((0x00a6U == (IData)(__VcpValue_cp_zba_opcode))) {
        this->__PVT____Vcp_cp_zba_opcode.incrementBin(4);
    }
    if ((0x00a7U == (IData)(__VcpValue_cp_zba_opcode))) {
        this->__PVT____Vcp_cp_zba_opcode.incrementBin(5);
    }
    if ((0x00a8U == (IData)(__VcpValue_cp_zba_opcode))) {
        this->__PVT____Vcp_cp_zba_opcode.incrementBin(6);
    }
    if ((0x00a9U == (IData)(__VcpValue_cp_zba_opcode))) {
        this->__PVT____Vcp_cp_zba_opcode.incrementBin(7);
    }
    CData/*2:0*/ __VcpValue_cp_operand_corner;
    __VcpValue_cp_operand_corner = 0;
    __VcpValue_cp_operand_corner = this->__PVT__ocls;
    CData/*0:0*/ __VcpIff_cp_operand_corner;
    __VcpIff_cp_operand_corner = 0;
    __VcpIff_cp_operand_corner = this->__PVT__ocls_v;
    if (((IData)(__VcpIff_cp_operand_corner) & (0U 
                                                == (IData)(__VcpValue_cp_operand_corner)))) {
        this->__PVT____Vcp_cp_operand_corner.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_operand_corner) & (2U 
                                                == (IData)(__VcpValue_cp_operand_corner)))) {
        this->__PVT____Vcp_cp_operand_corner.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_operand_corner) & (3U 
                                                == (IData)(__VcpValue_cp_operand_corner)))) {
        this->__PVT____Vcp_cp_operand_corner.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_operand_corner) & (4U 
                                                == (IData)(__VcpValue_cp_operand_corner)))) {
        this->__PVT____Vcp_cp_operand_corner.incrementBin(3);
    }
    if (((IData)(__VcpIff_cp_operand_corner) & ((1U 
                                                 == (IData)(__VcpValue_cp_operand_corner)) 
                                                | (5U 
                                                   == (IData)(__VcpValue_cp_operand_corner))))) {
        this->__PVT____Vcp_cp_operand_corner.incrementBin(4);
    }
    SData/*8:0*/ __VcpValue_cp_zbb_opcode;
    __VcpValue_cp_zbb_opcode = 0;
    __VcpValue_cp_zbb_opcode = this->__PVT__mn;
    if ((0x00aaU == (IData)(__VcpValue_cp_zbb_opcode))) {
        this->__PVT____Vcp_cp_zbb_opcode.incrementBin(0);
    }
    if ((0x00abU == (IData)(__VcpValue_cp_zbb_opcode))) {
        this->__PVT____Vcp_cp_zbb_opcode.incrementBin(1);
    }
    if ((0x00acU == (IData)(__VcpValue_cp_zbb_opcode))) {
        this->__PVT____Vcp_cp_zbb_opcode.incrementBin(2);
    }
    if ((0x00adU == (IData)(__VcpValue_cp_zbb_opcode))) {
        this->__PVT____Vcp_cp_zbb_opcode.incrementBin(3);
    }
    if ((0x00aeU == (IData)(__VcpValue_cp_zbb_opcode))) {
        this->__PVT____Vcp_cp_zbb_opcode.incrementBin(4);
    }
    if ((0x00afU == (IData)(__VcpValue_cp_zbb_opcode))) {
        this->__PVT____Vcp_cp_zbb_opcode.incrementBin(5);
    }
    if ((0x00b0U == (IData)(__VcpValue_cp_zbb_opcode))) {
        this->__PVT____Vcp_cp_zbb_opcode.incrementBin(6);
    }
    if ((0x00b1U == (IData)(__VcpValue_cp_zbb_opcode))) {
        this->__PVT____Vcp_cp_zbb_opcode.incrementBin(7);
    }
    if ((0x00b2U == (IData)(__VcpValue_cp_zbb_opcode))) {
        this->__PVT____Vcp_cp_zbb_opcode.incrementBin(8);
    }
    if ((0x00b3U == (IData)(__VcpValue_cp_zbb_opcode))) {
        this->__PVT____Vcp_cp_zbb_opcode.incrementBin(9);
    }
    if ((0x00b4U == (IData)(__VcpValue_cp_zbb_opcode))) {
        this->__PVT____Vcp_cp_zbb_opcode.incrementBin(10);
    }
    if ((0x00b5U == (IData)(__VcpValue_cp_zbb_opcode))) {
        this->__PVT____Vcp_cp_zbb_opcode.incrementBin(11);
    }
    if ((0x00b6U == (IData)(__VcpValue_cp_zbb_opcode))) {
        this->__PVT____Vcp_cp_zbb_opcode.incrementBin(12);
    }
    if ((0x00b7U == (IData)(__VcpValue_cp_zbb_opcode))) {
        this->__PVT____Vcp_cp_zbb_opcode.incrementBin(13);
    }
    if ((0x00b8U == (IData)(__VcpValue_cp_zbb_opcode))) {
        this->__PVT____Vcp_cp_zbb_opcode.incrementBin(14);
    }
    if ((0x00b9U == (IData)(__VcpValue_cp_zbb_opcode))) {
        this->__PVT____Vcp_cp_zbb_opcode.incrementBin(15);
    }
    if ((0x00baU == (IData)(__VcpValue_cp_zbb_opcode))) {
        this->__PVT____Vcp_cp_zbb_opcode.incrementBin(16);
    }
    if ((0x00bbU == (IData)(__VcpValue_cp_zbb_opcode))) {
        this->__PVT____Vcp_cp_zbb_opcode.incrementBin(17);
    }
    if ((0x00bcU == (IData)(__VcpValue_cp_zbb_opcode))) {
        this->__PVT____Vcp_cp_zbb_opcode.incrementBin(18);
    }
    if ((0x00bdU == (IData)(__VcpValue_cp_zbb_opcode))) {
        this->__PVT____Vcp_cp_zbb_opcode.incrementBin(19);
    }
    if ((0x00beU == (IData)(__VcpValue_cp_zbb_opcode))) {
        this->__PVT____Vcp_cp_zbb_opcode.incrementBin(20);
    }
    if ((0x00bfU == (IData)(__VcpValue_cp_zbb_opcode))) {
        this->__PVT____Vcp_cp_zbb_opcode.incrementBin(21);
    }
    if ((0x00c0U == (IData)(__VcpValue_cp_zbb_opcode))) {
        this->__PVT____Vcp_cp_zbb_opcode.incrementBin(22);
    }
    if ((0x00c1U == (IData)(__VcpValue_cp_zbb_opcode))) {
        this->__PVT____Vcp_cp_zbb_opcode.incrementBin(23);
    }
    SData/*8:0*/ __VcpValue_cp_zbs_opcode;
    __VcpValue_cp_zbs_opcode = 0;
    __VcpValue_cp_zbs_opcode = this->__PVT__mn;
    if ((0x00c2U == (IData)(__VcpValue_cp_zbs_opcode))) {
        this->__PVT____Vcp_cp_zbs_opcode.incrementBin(0);
    }
    if ((0x00c3U == (IData)(__VcpValue_cp_zbs_opcode))) {
        this->__PVT____Vcp_cp_zbs_opcode.incrementBin(1);
    }
    if ((0x00c4U == (IData)(__VcpValue_cp_zbs_opcode))) {
        this->__PVT____Vcp_cp_zbs_opcode.incrementBin(2);
    }
    if ((0x00c5U == (IData)(__VcpValue_cp_zbs_opcode))) {
        this->__PVT____Vcp_cp_zbs_opcode.incrementBin(3);
    }
    if ((0x00c6U == (IData)(__VcpValue_cp_zbs_opcode))) {
        this->__PVT____Vcp_cp_zbs_opcode.incrementBin(4);
    }
    if ((0x00c7U == (IData)(__VcpValue_cp_zbs_opcode))) {
        this->__PVT____Vcp_cp_zbs_opcode.incrementBin(5);
    }
    if ((0x00c8U == (IData)(__VcpValue_cp_zbs_opcode))) {
        this->__PVT____Vcp_cp_zbs_opcode.incrementBin(6);
    }
    if ((0x00c9U == (IData)(__VcpValue_cp_zbs_opcode))) {
        this->__PVT____Vcp_cp_zbs_opcode.incrementBin(7);
    }
    SData/*8:0*/ __VcpValue_cp_zbc_opcode;
    __VcpValue_cp_zbc_opcode = 0;
    __VcpValue_cp_zbc_opcode = this->__PVT__mn;
    if ((0x00caU == (IData)(__VcpValue_cp_zbc_opcode))) {
        this->__PVT____Vcp_cp_zbc_opcode.incrementBin(0);
    }
    if ((0x00cbU == (IData)(__VcpValue_cp_zbc_opcode))) {
        this->__PVT____Vcp_cp_zbc_opcode.incrementBin(1);
    }
    if ((0x00ccU == (IData)(__VcpValue_cp_zbc_opcode))) {
        this->__PVT____Vcp_cp_zbc_opcode.incrementBin(2);
    }
    CData/*2:0*/ __VcpValue_cp_bitpattern_class;
    __VcpValue_cp_bitpattern_class = 0;
    __VcpValue_cp_bitpattern_class = this->__PVT__bp;
    CData/*0:0*/ __VcpIff_cp_bitpattern_class;
    __VcpIff_cp_bitpattern_class = 0;
    __VcpIff_cp_bitpattern_class = this->__PVT__bp_v;
    if (((IData)(__VcpIff_cp_bitpattern_class) & (0U 
                                                  == (IData)(__VcpValue_cp_bitpattern_class)))) {
        this->__PVT____Vcp_cp_bitpattern_class.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_bitpattern_class) & (1U 
                                                  == (IData)(__VcpValue_cp_bitpattern_class)))) {
        this->__PVT____Vcp_cp_bitpattern_class.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_bitpattern_class) & (2U 
                                                  == (IData)(__VcpValue_cp_bitpattern_class)))) {
        this->__PVT____Vcp_cp_bitpattern_class.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_bitpattern_class) & (3U 
                                                  == (IData)(__VcpValue_cp_bitpattern_class)))) {
        this->__PVT____Vcp_cp_bitpattern_class.incrementBin(3);
    }
    if (((IData)(__VcpIff_cp_bitpattern_class) & (4U 
                                                  == (IData)(__VcpValue_cp_bitpattern_class)))) {
        this->__PVT____Vcp_cp_bitpattern_class.incrementBin(4);
    }
    if (((IData)(__VcpIff_cp_bitpattern_class) & (5U 
                                                  == (IData)(__VcpValue_cp_bitpattern_class)))) {
        this->__PVT____Vcp_cp_bitpattern_class.incrementBin(5);
    }
    CData/*0:0*/ __VcpValue_cp_extension;
    __VcpValue_cp_extension = 0;
    __VcpValue_cp_extension = this->__PVT__is_zcb;
    CData/*0:0*/ __VcpIff_cp_extension;
    __VcpIff_cp_extension = 0;
    __VcpIff_cp_extension = (0U != (IData)(this->__PVT__eo));
    if (((IData)(__VcpIff_cp_extension) & (~ (IData)(__VcpValue_cp_extension)))) {
        this->__PVT____Vcp_cp_extension.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_extension) & (IData)(__VcpValue_cp_extension))) {
        this->__PVT____Vcp_cp_extension.incrementBin(1);
    }
    CData/*3:0*/ __VcpValue_cp_exact_opcode;
    __VcpValue_cp_exact_opcode = 0;
    __VcpValue_cp_exact_opcode = this->__PVT__eo;
    if ((1U == (IData)(__VcpValue_cp_exact_opcode))) {
        this->__PVT____Vcp_cp_exact_opcode.incrementBin(0);
    }
    if ((2U == (IData)(__VcpValue_cp_exact_opcode))) {
        this->__PVT____Vcp_cp_exact_opcode.incrementBin(1);
    }
    if ((3U == (IData)(__VcpValue_cp_exact_opcode))) {
        this->__PVT____Vcp_cp_exact_opcode.incrementBin(2);
    }
    if ((4U == (IData)(__VcpValue_cp_exact_opcode))) {
        this->__PVT____Vcp_cp_exact_opcode.incrementBin(3);
    }
    if ((5U == (IData)(__VcpValue_cp_exact_opcode))) {
        this->__PVT____Vcp_cp_exact_opcode.incrementBin(4);
    }
    if ((6U == (IData)(__VcpValue_cp_exact_opcode))) {
        this->__PVT____Vcp_cp_exact_opcode.incrementBin(5);
    }
    if ((7U == (IData)(__VcpValue_cp_exact_opcode))) {
        this->__PVT____Vcp_cp_exact_opcode.incrementBin(6);
    }
    if ((8U == (IData)(__VcpValue_cp_exact_opcode))) {
        this->__PVT____Vcp_cp_exact_opcode.incrementBin(7);
    }
    if ((9U == (IData)(__VcpValue_cp_exact_opcode))) {
        this->__PVT____Vcp_cp_exact_opcode.incrementBin(8);
    }
    if ((0x0aU == (IData)(__VcpValue_cp_exact_opcode))) {
        this->__PVT____Vcp_cp_exact_opcode.incrementBin(9);
    }
    if ((0x0bU == (IData)(__VcpValue_cp_exact_opcode))) {
        this->__PVT____Vcp_cp_exact_opcode.incrementBin(10);
    }
    if ((0x0cU == (IData)(__VcpValue_cp_exact_opcode))) {
        this->__PVT____Vcp_cp_exact_opcode.incrementBin(11);
    }
    if ((0x0dU == (IData)(__VcpValue_cp_exact_opcode))) {
        this->__PVT____Vcp_cp_exact_opcode.incrementBin(12);
    }
    if ((0x0eU == (IData)(__VcpValue_cp_exact_opcode))) {
        this->__PVT____Vcp_cp_exact_opcode.incrementBin(13);
    }
    CData/*0:0*/ __VcpValue_cp_operand_zero_class;
    __VcpValue_cp_operand_zero_class = 0;
    __VcpValue_cp_operand_zero_class = this->__PVT__zz;
    CData/*0:0*/ __VcpIff_cp_operand_zero_class;
    __VcpIff_cp_operand_zero_class = 0;
    __VcpIff_cp_operand_zero_class = this->__PVT__zz_v;
    if (((IData)(__VcpIff_cp_operand_zero_class) & (IData)(__VcpValue_cp_operand_zero_class))) {
        this->__PVT____Vcp_cp_operand_zero_class.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_operand_zero_class) & 
         (~ (IData)(__VcpValue_cp_operand_zero_class)))) {
        this->__PVT____Vcp_cp_operand_zero_class.incrementBin(1);
    }
}

void Variane_testharness_extra_isa_cov__03a__03acg_extra_isa::__VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_extra_isa_cov__03a__03acg_extra_isa::__VnoInFunc_get_inst_coverage\n"); );
    // Body
    get_inst_coverage__Vfuncrtn = 0.0;
    double __Vcov = 0.0; double __Vtot = 0.0;
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_zba_opcode.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_operand_corner.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_zbb_opcode.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_zbs_opcode.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_zbc_opcode.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_bitpattern_class.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_extension.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_exact_opcode.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_operand_zero_class.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    get_inst_coverage__Vfuncrtn = (__Vtot != 0.0) ? (100.0 * __Vcov / __Vtot) : 100.0;
}

void Variane_testharness_extra_isa_cov__03a__03acg_extra_isa::__VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_extra_isa_cov__03a__03acg_extra_isa::__VnoInFunc_set_inst_name\n"); );
}

void Variane_testharness_extra_isa_cov__03a__03acg_extra_isa::_ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_extra_isa_cov__03a__03acg_extra_isa::_ctor_var_reset\n"); );
    // Body
    (void)vlSymsp;  // Prevent unused variable warning
    __PVT__mn = VL_SCOPED_RAND_RESET_I(9, 4931400711606960234ULL, 7565872920418908903ull);
    __PVT__ocls = VL_SCOPED_RAND_RESET_I(3, 4931400711606960234ULL, 16575908834384146534ull);
    __PVT__ocls_v = 0;
    __PVT__bp = VL_SCOPED_RAND_RESET_I(3, 4931400711606960234ULL, 7995452773025129293ull);
    __PVT__bp_v = 0;
    __PVT__is_zcb = 0;
    __PVT__eo = VL_SCOPED_RAND_RESET_I(4, 4931400711606960234ULL, 2158845516055552166ull);
    __PVT__zz = 0;
    __PVT__zz_v = 0;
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
