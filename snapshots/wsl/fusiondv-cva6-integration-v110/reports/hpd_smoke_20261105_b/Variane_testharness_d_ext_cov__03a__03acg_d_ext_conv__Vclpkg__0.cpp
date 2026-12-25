// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_d_ext_cov__03a__03acg_d_ext_conv__Vclpkg::__VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_d_ext_cov__03a__03acg_d_ext_conv__Vclpkg::__VnoInFunc_get_coverage\n"); );
    // Body
    get_coverage__Vfuncrtn = 0.0;
}

void Variane_testharness_d_ext_cov__03a__03acg_d_ext_conv::init(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_d_ext_cov__03a__03acg_d_ext_conv::new\n"); );
    // Body
    _ctor_var_reset(vlSymsp);
    this->__PVT____Vcp_cp_d_conv_opcode.init("cg_d_ext_conv.cp_d_conv_opcode", 1, 12);
    this->__PVT____Vcp_cp_d_conv_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "FCVT_W_D", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 93, 12);
    this->__PVT____Vcp_cp_d_conv_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "FCVT_WU_D", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 93, 44);
    this->__PVT____Vcp_cp_d_conv_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "FCVT_L_D", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 94, 12);
    this->__PVT____Vcp_cp_d_conv_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "FCVT_LU_D", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 94, 44);
    this->__PVT____Vcp_cp_d_conv_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "FCVT_D_W", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 95, 12);
    this->__PVT____Vcp_cp_d_conv_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "FCVT_D_WU", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 95, 44);
    this->__PVT____Vcp_cp_d_conv_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "FCVT_D_L", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 96, 12);
    this->__PVT____Vcp_cp_d_conv_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "FCVT_D_LU", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 96, 44);
    this->__PVT____Vcp_cp_d_conv_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "FCVT_S_D", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 97, 12);
    this->__PVT____Vcp_cp_d_conv_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "FCVT_D_S", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 97, 44);
    this->__PVT____Vcp_cp_d_conv_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "FMV_X_D", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 98, 12);
    this->__PVT____Vcp_cp_d_conv_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "FMV_D_X", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 98, 44);
    this->__PVT____Vcp_cp_d_conv_opcode.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_d_ext_conv");
    this->__PVT____Vcp_cp_int_signedness.init("cg_d_ext_conv.cp_int_signedness", 1, 2);
    this->__PVT____Vcp_cp_int_signedness.addSingleNamer(VlCovBinKind::KIND_NORMAL, "signed_int", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 101, 12);
    this->__PVT____Vcp_cp_int_signedness.addSingleNamer(VlCovBinKind::KIND_NORMAL, "unsigned_int", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 102, 12);
    this->__PVT____Vcp_cp_int_signedness.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_d_ext_conv");
    this->__PVT____Vcp_cp_rounding_mode.init("cg_d_ext_conv.cp_rounding_mode", 1, 5);
    this->__PVT____Vcp_cp_rounding_mode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "RNE", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 106, 12);
    this->__PVT____Vcp_cp_rounding_mode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "RTZ", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 106, 31);
    this->__PVT____Vcp_cp_rounding_mode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "RDN", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 106, 50);
    this->__PVT____Vcp_cp_rounding_mode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "RUP", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 106, 69);
    this->__PVT____Vcp_cp_rounding_mode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "RMM", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 106, 88);
    this->__PVT____Vcp_cp_rounding_mode.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_d_ext_conv");
    this->__PVT____Vcp_cp_boundary_class.init("cg_d_ext_conv.cp_boundary_class", 1, 4);
    this->__PVT____Vcp_cp_boundary_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "zero", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 109, 12);
    this->__PVT____Vcp_cp_boundary_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "min_in_range", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 110, 12);
    this->__PVT____Vcp_cp_boundary_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "max_in_range", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 111, 12);
    this->__PVT____Vcp_cp_boundary_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "just_below_min_or_above_max", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 112, 12);
    this->__PVT____Vcp_cp_boundary_class.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_d_ext_conv");
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_d_conv_opcode, &this->__PVT____Vcp_cp_boundary_class}; this->__PVT____Vcx_cross_conv_opcode_boundary.init("cg_d_ext_conv.cross_conv_opcode_boundary", 2, __Vcx_cps, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 114, 34); }
    this->__PVT____Vcx_cross_conv_opcode_boundary.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_d_ext_conv");
}

void Variane_testharness_d_ext_cov__03a__03acg_d_ext_conv::__VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, SData/*8:0*/ mn, CData/*0:0*/ sgn, CData/*0:0*/ sgn_v, CData/*2:0*/ rm, CData/*0:0*/ rm_v, IData/*31:0*/ bnd, CData/*0:0*/ bnd_v) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_d_ext_cov__03a__03acg_d_ext_conv::__VnoInFunc_sample\n"); );
    // Body
    this->__PVT__mn = mn;
    this->__PVT__sgn = sgn;
    this->__PVT__sgn_v = sgn_v;
    this->__PVT__rm = rm;
    this->__PVT__rm_v = rm_v;
    this->__PVT__bnd = bnd;
    this->__PVT__bnd_v = bnd_v;
    SData/*8:0*/ __VcpValue_cp_d_conv_opcode;
    __VcpValue_cp_d_conv_opcode = 0;
    __VcpValue_cp_d_conv_opcode = this->__PVT__mn;
    this->__PVT____Vcp_cp_d_conv_opcode.clearHitList();
    if ((0x0098U == (IData)(__VcpValue_cp_d_conv_opcode))) {
        this->__PVT____Vcp_cp_d_conv_opcode.incrementBin(0);
    }
    if ((0x0099U == (IData)(__VcpValue_cp_d_conv_opcode))) {
        this->__PVT____Vcp_cp_d_conv_opcode.incrementBin(1);
    }
    if ((0x009aU == (IData)(__VcpValue_cp_d_conv_opcode))) {
        this->__PVT____Vcp_cp_d_conv_opcode.incrementBin(2);
    }
    if ((0x009bU == (IData)(__VcpValue_cp_d_conv_opcode))) {
        this->__PVT____Vcp_cp_d_conv_opcode.incrementBin(3);
    }
    if ((0x009cU == (IData)(__VcpValue_cp_d_conv_opcode))) {
        this->__PVT____Vcp_cp_d_conv_opcode.incrementBin(4);
    }
    if ((0x009dU == (IData)(__VcpValue_cp_d_conv_opcode))) {
        this->__PVT____Vcp_cp_d_conv_opcode.incrementBin(5);
    }
    if ((0x009eU == (IData)(__VcpValue_cp_d_conv_opcode))) {
        this->__PVT____Vcp_cp_d_conv_opcode.incrementBin(6);
    }
    if ((0x009fU == (IData)(__VcpValue_cp_d_conv_opcode))) {
        this->__PVT____Vcp_cp_d_conv_opcode.incrementBin(7);
    }
    if ((0x0092U == (IData)(__VcpValue_cp_d_conv_opcode))) {
        this->__PVT____Vcp_cp_d_conv_opcode.incrementBin(8);
    }
    if ((0x0093U == (IData)(__VcpValue_cp_d_conv_opcode))) {
        this->__PVT____Vcp_cp_d_conv_opcode.incrementBin(9);
    }
    if ((0x00a0U == (IData)(__VcpValue_cp_d_conv_opcode))) {
        this->__PVT____Vcp_cp_d_conv_opcode.incrementBin(10);
    }
    if ((0x00a1U == (IData)(__VcpValue_cp_d_conv_opcode))) {
        this->__PVT____Vcp_cp_d_conv_opcode.incrementBin(11);
    }
    CData/*0:0*/ __VcpValue_cp_int_signedness;
    __VcpValue_cp_int_signedness = 0;
    __VcpValue_cp_int_signedness = this->__PVT__sgn;
    CData/*0:0*/ __VcpIff_cp_int_signedness;
    __VcpIff_cp_int_signedness = 0;
    __VcpIff_cp_int_signedness = this->__PVT__sgn_v;
    if (((IData)(__VcpIff_cp_int_signedness) & (IData)(__VcpValue_cp_int_signedness))) {
        this->__PVT____Vcp_cp_int_signedness.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_int_signedness) & (~ (IData)(__VcpValue_cp_int_signedness)))) {
        this->__PVT____Vcp_cp_int_signedness.incrementBin(1);
    }
    CData/*2:0*/ __VcpValue_cp_rounding_mode;
    __VcpValue_cp_rounding_mode = 0;
    __VcpValue_cp_rounding_mode = this->__PVT__rm;
    CData/*0:0*/ __VcpIff_cp_rounding_mode;
    __VcpIff_cp_rounding_mode = 0;
    __VcpIff_cp_rounding_mode = this->__PVT__rm_v;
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
    IData/*31:0*/ __VcpValue_cp_boundary_class;
    __VcpValue_cp_boundary_class = 0;
    __VcpValue_cp_boundary_class = this->__PVT__bnd;
    CData/*0:0*/ __VcpIff_cp_boundary_class;
    __VcpIff_cp_boundary_class = 0;
    __VcpIff_cp_boundary_class = this->__PVT__bnd_v;
    this->__PVT____Vcp_cp_boundary_class.clearHitList();
    if (((IData)(__VcpIff_cp_boundary_class) & (0U 
                                                == __VcpValue_cp_boundary_class))) {
        this->__PVT____Vcp_cp_boundary_class.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_boundary_class) & (1U 
                                                == __VcpValue_cp_boundary_class))) {
        this->__PVT____Vcp_cp_boundary_class.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_boundary_class) & (2U 
                                                == __VcpValue_cp_boundary_class))) {
        this->__PVT____Vcp_cp_boundary_class.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_boundary_class) & (3U 
                                                == __VcpValue_cp_boundary_class))) {
        this->__PVT____Vcp_cp_boundary_class.incrementBin(3);
    }
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_d_conv_opcode, &this->__PVT____Vcp_cp_boundary_class}; this->__PVT____Vcx_cross_conv_opcode_boundary.sample(__Vcx_cps); }
}

void Variane_testharness_d_ext_cov__03a__03acg_d_ext_conv::__VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_d_ext_cov__03a__03acg_d_ext_conv::__VnoInFunc_get_inst_coverage\n"); );
    // Body
    get_inst_coverage__Vfuncrtn = 0.0;
    double __Vcov = 0.0; double __Vtot = 0.0;
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_d_conv_opcode.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_int_signedness.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_rounding_mode.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_boundary_class.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcx_cross_conv_opcode_boundary.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    get_inst_coverage__Vfuncrtn = (__Vtot != 0.0) ? (100.0 * __Vcov / __Vtot) : 100.0;
}

void Variane_testharness_d_ext_cov__03a__03acg_d_ext_conv::__VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_d_ext_cov__03a__03acg_d_ext_conv::__VnoInFunc_set_inst_name\n"); );
}

void Variane_testharness_d_ext_cov__03a__03acg_d_ext_conv::_ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_d_ext_cov__03a__03acg_d_ext_conv::_ctor_var_reset\n"); );
    // Body
    (void)vlSymsp;  // Prevent unused variable warning
    __PVT__mn = VL_SCOPED_RAND_RESET_I(9, 5136744449917984772ULL, 7565872920418908903ull);
    __PVT__sgn = 0;
    __PVT__sgn_v = 0;
    __PVT__rm = VL_SCOPED_RAND_RESET_I(3, 5136744449917984772ULL, 15743700483485107ull);
    __PVT__rm_v = 0;
    __PVT__bnd = 0;
    __PVT__bnd_v = 0;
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
