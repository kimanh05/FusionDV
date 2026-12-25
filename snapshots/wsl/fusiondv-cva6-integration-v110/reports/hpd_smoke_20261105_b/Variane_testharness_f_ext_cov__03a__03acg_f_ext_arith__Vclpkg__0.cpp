// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_f_ext_cov__03a__03acg_f_ext_arith__Vclpkg::__VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_f_ext_cov__03a__03acg_f_ext_arith__Vclpkg::__VnoInFunc_get_coverage\n"); );
    // Body
    get_coverage__Vfuncrtn = 0.0;
}

void Variane_testharness_f_ext_cov__03a__03acg_f_ext_arith::init(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_f_ext_cov__03a__03acg_f_ext_arith::new\n"); );
    // Body
    _ctor_var_reset(vlSymsp);
    this->__PVT____Vcp_cp_f_arith_opcode.init("cg_f_ext_arith.cp_f_arith_opcode", 1, 5);
    this->__PVT____Vcp_cp_f_arith_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "FADD_S", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv", 46, 12);
    this->__PVT____Vcp_cp_f_arith_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "FSUB_S", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv", 46, 38);
    this->__PVT____Vcp_cp_f_arith_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "FMUL_S", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv", 46, 64);
    this->__PVT____Vcp_cp_f_arith_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "FDIV_S", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv", 47, 12);
    this->__PVT____Vcp_cp_f_arith_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "FSQRT_S", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv", 47, 38);
    this->__PVT____Vcp_cp_f_arith_opcode.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_f_ext_arith");
    this->__PVT____Vcp_cp_rounding_mode.init("cg_f_ext_arith.cp_rounding_mode", 1, 5);
    this->__PVT____Vcp_cp_rounding_mode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "RNE", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv", 50, 12);
    this->__PVT____Vcp_cp_rounding_mode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "RTZ", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv", 50, 31);
    this->__PVT____Vcp_cp_rounding_mode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "RDN", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv", 50, 50);
    this->__PVT____Vcp_cp_rounding_mode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "RUP", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv", 50, 69);
    this->__PVT____Vcp_cp_rounding_mode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "RMM", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv", 50, 88);
    this->__PVT____Vcp_cp_rounding_mode.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_f_ext_arith");
    this->__PVT____Vcp_cp_f32_value_class.init("cg_f_ext_arith.cp_f32_value_class", 1, 9);
    this->__PVT____Vcp_cp_f32_value_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "pos_zero", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv", 53, 12);
    this->__PVT____Vcp_cp_f32_value_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "neg_zero", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv", 53, 43);
    this->__PVT____Vcp_cp_f32_value_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "pos_one", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv", 54, 12);
    this->__PVT____Vcp_cp_f32_value_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "neg_one", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv", 54, 43);
    this->__PVT____Vcp_cp_f32_value_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "pos_inf", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv", 55, 12);
    this->__PVT____Vcp_cp_f32_value_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "neg_inf", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv", 55, 43);
    this->__PVT____Vcp_cp_f32_value_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "qnan", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv", 56, 12);
    this->__PVT____Vcp_cp_f32_value_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "snan", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv", 56, 43);
    this->__PVT____Vcp_cp_f32_value_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "smallest_subnormal", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv", 57, 12);
    this->__PVT____Vcp_cp_f32_value_class.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_f_ext_arith");
    this->__PVT____Vcp_cp_fflag.init("cg_f_ext_arith.cp_fflag", 1, 6);
    this->__PVT____Vcp_cp_fflag.addSingleNamer(VlCovBinKind::KIND_NORMAL, "NV", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv", 60, 21);
    this->__PVT____Vcp_cp_fflag.addSingleNamer(VlCovBinKind::KIND_NORMAL, "DZ", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv", 61, 21);
    this->__PVT____Vcp_cp_fflag.addSingleNamer(VlCovBinKind::KIND_NORMAL, "OF", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv", 62, 21);
    this->__PVT____Vcp_cp_fflag.addSingleNamer(VlCovBinKind::KIND_NORMAL, "UF", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv", 63, 21);
    this->__PVT____Vcp_cp_fflag.addSingleNamer(VlCovBinKind::KIND_NORMAL, "NX", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv", 64, 21);
    this->__PVT____Vcp_cp_fflag.addSingleNamer(VlCovBinKind::KIND_NORMAL, "none", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/f_ext_cov.sv", 65, 21);
    this->__PVT____Vcp_cp_fflag.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_f_ext_arith");
}

void Variane_testharness_f_ext_cov__03a__03acg_f_ext_arith::__VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, SData/*8:0*/ mn, CData/*2:0*/ rm, CData/*3:0*/ cls, CData/*0:0*/ cls_v, CData/*4:0*/ ff) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_f_ext_cov__03a__03acg_f_ext_arith::__VnoInFunc_sample\n"); );
    // Body
    this->__PVT__mn = mn;
    this->__PVT__rm = rm;
    this->__PVT__cls = cls;
    this->__PVT__cls_v = cls_v;
    this->__PVT__ff = ff;
    SData/*8:0*/ __VcpValue_cp_f_arith_opcode;
    __VcpValue_cp_f_arith_opcode = 0;
    __VcpValue_cp_f_arith_opcode = this->__PVT__mn;
    if ((0x006aU == (IData)(__VcpValue_cp_f_arith_opcode))) {
        this->__PVT____Vcp_cp_f_arith_opcode.incrementBin(0);
    }
    if ((0x006bU == (IData)(__VcpValue_cp_f_arith_opcode))) {
        this->__PVT____Vcp_cp_f_arith_opcode.incrementBin(1);
    }
    if ((0x006cU == (IData)(__VcpValue_cp_f_arith_opcode))) {
        this->__PVT____Vcp_cp_f_arith_opcode.incrementBin(2);
    }
    if ((0x006dU == (IData)(__VcpValue_cp_f_arith_opcode))) {
        this->__PVT____Vcp_cp_f_arith_opcode.incrementBin(3);
    }
    if ((0x006eU == (IData)(__VcpValue_cp_f_arith_opcode))) {
        this->__PVT____Vcp_cp_f_arith_opcode.incrementBin(4);
    }
    CData/*2:0*/ __VcpValue_cp_rounding_mode;
    __VcpValue_cp_rounding_mode = 0;
    __VcpValue_cp_rounding_mode = this->__PVT__rm;
    CData/*0:0*/ __VcpIff_cp_rounding_mode;
    __VcpIff_cp_rounding_mode = 0;
    __VcpIff_cp_rounding_mode = ((0x006aU <= (IData)(this->__PVT__mn)) 
                                 & (0x006eU >= (IData)(this->__PVT__mn)));
    if (((IData)(__VcpIff_cp_rounding_mode) & (0U == (IData)(__VcpValue_cp_rounding_mode)))) {
        this->__PVT____Vcp_cp_rounding_mode.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_rounding_mode) & (1U == (IData)(__VcpValue_cp_rounding_mode)))) {
        this->__PVT____Vcp_cp_rounding_mode.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_rounding_mode) & (2U == (IData)(__VcpValue_cp_rounding_mode)))) {
        this->__PVT____Vcp_cp_rounding_mode.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_rounding_mode) & (3U == (IData)(__VcpValue_cp_rounding_mode)))) {
        this->__PVT____Vcp_cp_rounding_mode.incrementBin(3);
    }
    if (((IData)(__VcpIff_cp_rounding_mode) & (4U == (IData)(__VcpValue_cp_rounding_mode)))) {
        this->__PVT____Vcp_cp_rounding_mode.incrementBin(4);
    }
    CData/*3:0*/ __VcpValue_cp_f32_value_class;
    __VcpValue_cp_f32_value_class = 0;
    __VcpValue_cp_f32_value_class = this->__PVT__cls;
    CData/*0:0*/ __VcpIff_cp_f32_value_class;
    __VcpIff_cp_f32_value_class = 0;
    __VcpIff_cp_f32_value_class = this->__PVT__cls_v;
    if (((IData)(__VcpIff_cp_f32_value_class) & (0U 
                                                 == (IData)(__VcpValue_cp_f32_value_class)))) {
        this->__PVT____Vcp_cp_f32_value_class.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_f32_value_class) & (1U 
                                                 == (IData)(__VcpValue_cp_f32_value_class)))) {
        this->__PVT____Vcp_cp_f32_value_class.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_f32_value_class) & (2U 
                                                 == (IData)(__VcpValue_cp_f32_value_class)))) {
        this->__PVT____Vcp_cp_f32_value_class.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_f32_value_class) & (3U 
                                                 == (IData)(__VcpValue_cp_f32_value_class)))) {
        this->__PVT____Vcp_cp_f32_value_class.incrementBin(3);
    }
    if (((IData)(__VcpIff_cp_f32_value_class) & (4U 
                                                 == (IData)(__VcpValue_cp_f32_value_class)))) {
        this->__PVT____Vcp_cp_f32_value_class.incrementBin(4);
    }
    if (((IData)(__VcpIff_cp_f32_value_class) & (5U 
                                                 == (IData)(__VcpValue_cp_f32_value_class)))) {
        this->__PVT____Vcp_cp_f32_value_class.incrementBin(5);
    }
    if (((IData)(__VcpIff_cp_f32_value_class) & (6U 
                                                 == (IData)(__VcpValue_cp_f32_value_class)))) {
        this->__PVT____Vcp_cp_f32_value_class.incrementBin(6);
    }
    if (((IData)(__VcpIff_cp_f32_value_class) & (7U 
                                                 == (IData)(__VcpValue_cp_f32_value_class)))) {
        this->__PVT____Vcp_cp_f32_value_class.incrementBin(7);
    }
    if (((IData)(__VcpIff_cp_f32_value_class) & (8U 
                                                 == (IData)(__VcpValue_cp_f32_value_class)))) {
        this->__PVT____Vcp_cp_f32_value_class.incrementBin(8);
    }
    CData/*4:0*/ __VcpValue_cp_fflag;
    __VcpValue_cp_fflag = 0;
    __VcpValue_cp_fflag = this->__PVT__ff;
    CData/*0:0*/ __VcpIff_cp_fflag;
    __VcpIff_cp_fflag = 0;
    __VcpIff_cp_fflag = ((0x006aU <= (IData)(this->__PVT__mn)) 
                         & (0x006eU >= (IData)(this->__PVT__mn)));
    if (((IData)(__VcpIff_cp_fflag) & ((IData)(__VcpValue_cp_fflag) 
                                       >> 4U))) {
        this->__PVT____Vcp_cp_fflag.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_fflag) & ((IData)(__VcpValue_cp_fflag) 
                                       >> 3U))) {
        this->__PVT____Vcp_cp_fflag.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_fflag) & ((IData)(__VcpValue_cp_fflag) 
                                       >> 2U))) {
        this->__PVT____Vcp_cp_fflag.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_fflag) & ((IData)(__VcpValue_cp_fflag) 
                                       >> 1U))) {
        this->__PVT____Vcp_cp_fflag.incrementBin(3);
    }
    if (((IData)(__VcpIff_cp_fflag) & (IData)(__VcpValue_cp_fflag))) {
        this->__PVT____Vcp_cp_fflag.incrementBin(4);
    }
    if (((IData)(__VcpIff_cp_fflag) & (0U == (IData)(__VcpValue_cp_fflag)))) {
        this->__PVT____Vcp_cp_fflag.incrementBin(5);
    }
}

void Variane_testharness_f_ext_cov__03a__03acg_f_ext_arith::__VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_f_ext_cov__03a__03acg_f_ext_arith::__VnoInFunc_get_inst_coverage\n"); );
    // Body
    get_inst_coverage__Vfuncrtn = 0.0;
    double __Vcov = 0.0; double __Vtot = 0.0;
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_f_arith_opcode.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_rounding_mode.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_f32_value_class.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_fflag.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    get_inst_coverage__Vfuncrtn = (__Vtot != 0.0) ? (100.0 * __Vcov / __Vtot) : 100.0;
}

void Variane_testharness_f_ext_cov__03a__03acg_f_ext_arith::__VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_f_ext_cov__03a__03acg_f_ext_arith::__VnoInFunc_set_inst_name\n"); );
}

void Variane_testharness_f_ext_cov__03a__03acg_f_ext_arith::_ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_f_ext_cov__03a__03acg_f_ext_arith::_ctor_var_reset\n"); );
    // Body
    (void)vlSymsp;  // Prevent unused variable warning
    __PVT__mn = VL_SCOPED_RAND_RESET_I(9, 18175956497927995081ULL, 7565872920418908903ull);
    __PVT__rm = VL_SCOPED_RAND_RESET_I(3, 18175956497927995081ULL, 15743700483485107ull);
    __PVT__cls = VL_SCOPED_RAND_RESET_I(4, 18175956497927995081ULL, 10649989214444378040ull);
    __PVT__cls_v = 0;
    __PVT__ff = VL_SCOPED_RAND_RESET_I(5, 18175956497927995081ULL, 15357608222492485346ull);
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
