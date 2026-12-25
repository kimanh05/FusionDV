// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_core_config_cov__03a__03acg_rv64_width__Vclpkg::__VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_core_config_cov__03a__03acg_rv64_width__Vclpkg::__VnoInFunc_get_coverage\n"); );
    // Body
    get_coverage__Vfuncrtn = 0.0;
}

void Variane_testharness_core_config_cov__03a__03acg_rv64_width::init(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_core_config_cov__03a__03acg_rv64_width::new\n"); );
    // Body
    _ctor_var_reset(vlSymsp);
    this->__PVT____Vcp_cp_width_op.init("cg_rv64_width.cp_width_op", 1, 11);
    this->__PVT____Vcp_cp_width_op.addSingleNamer(VlCovBinKind::KIND_NORMAL, "LD", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/core_config_cov.sv", 57, 12);
    this->__PVT____Vcp_cp_width_op.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SD", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/core_config_cov.sv", 57, 36);
    this->__PVT____Vcp_cp_width_op.addSingleNamer(VlCovBinKind::KIND_NORMAL, "ADDIW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/core_config_cov.sv", 58, 12);
    this->__PVT____Vcp_cp_width_op.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SLLIW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/core_config_cov.sv", 58, 36);
    this->__PVT____Vcp_cp_width_op.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SRLIW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/core_config_cov.sv", 58, 60);
    this->__PVT____Vcp_cp_width_op.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SRAIW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/core_config_cov.sv", 58, 84);
    this->__PVT____Vcp_cp_width_op.addSingleNamer(VlCovBinKind::KIND_NORMAL, "ADDW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/core_config_cov.sv", 59, 12);
    this->__PVT____Vcp_cp_width_op.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SUBW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/core_config_cov.sv", 59, 36);
    this->__PVT____Vcp_cp_width_op.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SLLW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/core_config_cov.sv", 59, 60);
    this->__PVT____Vcp_cp_width_op.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SRLW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/core_config_cov.sv", 60, 12);
    this->__PVT____Vcp_cp_width_op.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SRAW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/core_config_cov.sv", 60, 36);
    this->__PVT____Vcp_cp_width_op.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_rv64_width");
    this->__PVT____Vcp_cp_w_result_bit31.init("cg_rv64_width.cp_w_result_bit31", 1, 2);
    this->__PVT____Vcp_cp_w_result_bit31.addSingleNamer(VlCovBinKind::KIND_NORMAL, "bit31_0", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/core_config_cov.sv", 63, 12);
    this->__PVT____Vcp_cp_w_result_bit31.addSingleNamer(VlCovBinKind::KIND_NORMAL, "bit31_1", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/core_config_cov.sv", 64, 12);
    this->__PVT____Vcp_cp_w_result_bit31.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_rv64_width");
    this->__PVT____Vcp_cp_w_signext_ok.init("cg_rv64_width.cp_w_signext_ok", 1, 1);
    this->__PVT____Vcp_cp_w_signext_ok.addSingleNamer(VlCovBinKind::KIND_NORMAL, "signext_ok", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/core_config_cov.sv", 67, 12);
    this->__PVT____Vcp_cp_w_signext_ok.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_rv64_width");
}

void Variane_testharness_core_config_cov__03a__03acg_rv64_width::__VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, SData/*8:0*/ mn, CData/*0:0*/ is_w, QData/*63:0*/ res) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_core_config_cov__03a__03acg_rv64_width::__VnoInFunc_sample\n"); );
    // Body
    this->__PVT__mn = mn;
    this->__PVT__is_w = is_w;
    this->__PVT__res = res;
    SData/*8:0*/ __VcpValue_cp_width_op;
    __VcpValue_cp_width_op = 0;
    __VcpValue_cp_width_op = this->__PVT__mn;
    if ((0x000eU == (IData)(__VcpValue_cp_width_op))) {
        this->__PVT____Vcp_cp_width_op.incrementBin(0);
    }
    if ((0x0015U == (IData)(__VcpValue_cp_width_op))) {
        this->__PVT____Vcp_cp_width_op.incrementBin(1);
    }
    if ((0x0029U == (IData)(__VcpValue_cp_width_op))) {
        this->__PVT____Vcp_cp_width_op.incrementBin(2);
    }
    if ((0x002aU == (IData)(__VcpValue_cp_width_op))) {
        this->__PVT____Vcp_cp_width_op.incrementBin(3);
    }
    if ((0x002bU == (IData)(__VcpValue_cp_width_op))) {
        this->__PVT____Vcp_cp_width_op.incrementBin(4);
    }
    if ((0x002cU == (IData)(__VcpValue_cp_width_op))) {
        this->__PVT____Vcp_cp_width_op.incrementBin(5);
    }
    if ((0x002dU == (IData)(__VcpValue_cp_width_op))) {
        this->__PVT____Vcp_cp_width_op.incrementBin(6);
    }
    if ((0x002eU == (IData)(__VcpValue_cp_width_op))) {
        this->__PVT____Vcp_cp_width_op.incrementBin(7);
    }
    if ((0x002fU == (IData)(__VcpValue_cp_width_op))) {
        this->__PVT____Vcp_cp_width_op.incrementBin(8);
    }
    if ((0x0030U == (IData)(__VcpValue_cp_width_op))) {
        this->__PVT____Vcp_cp_width_op.incrementBin(9);
    }
    if ((0x0031U == (IData)(__VcpValue_cp_width_op))) {
        this->__PVT____Vcp_cp_width_op.incrementBin(10);
    }
    CData/*0:0*/ __VcpValue_cp_w_result_bit31;
    __VcpValue_cp_w_result_bit31 = 0;
    __VcpValue_cp_w_result_bit31 = (1U & (IData)((this->__PVT__res 
                                                  >> 0x1fU)));
    CData/*0:0*/ __VcpIff_cp_w_result_bit31;
    __VcpIff_cp_w_result_bit31 = 0;
    __VcpIff_cp_w_result_bit31 = this->__PVT__is_w;
    if (((IData)(__VcpIff_cp_w_result_bit31) & (~ (IData)(__VcpValue_cp_w_result_bit31)))) {
        this->__PVT____Vcp_cp_w_result_bit31.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_w_result_bit31) & (IData)(__VcpValue_cp_w_result_bit31))) {
        this->__PVT____Vcp_cp_w_result_bit31.incrementBin(1);
    }
    CData/*0:0*/ __VcpValue_cp_w_signext_ok;
    __VcpValue_cp_w_signext_ok = 0;
    __VcpValue_cp_w_signext_ok = ((IData)((this->__PVT__res 
                                           >> 0x20U)) 
                                  == (- (IData)((1U 
                                                 & (IData)(
                                                           (this->__PVT__res 
                                                            >> 0x1fU))))));
    CData/*0:0*/ __VcpIff_cp_w_signext_ok;
    __VcpIff_cp_w_signext_ok = 0;
    __VcpIff_cp_w_signext_ok = this->__PVT__is_w;
    if (((IData)(__VcpIff_cp_w_signext_ok) & (IData)(__VcpValue_cp_w_signext_ok))) {
        this->__PVT____Vcp_cp_w_signext_ok.incrementBin(0);
    }
}

void Variane_testharness_core_config_cov__03a__03acg_rv64_width::__VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_core_config_cov__03a__03acg_rv64_width::__VnoInFunc_get_inst_coverage\n"); );
    // Body
    get_inst_coverage__Vfuncrtn = 0.0;
    double __Vcov = 0.0; double __Vtot = 0.0;
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_width_op.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_w_result_bit31.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_w_signext_ok.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    get_inst_coverage__Vfuncrtn = (__Vtot != 0.0) ? (100.0 * __Vcov / __Vtot) : 100.0;
}

void Variane_testharness_core_config_cov__03a__03acg_rv64_width::__VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_core_config_cov__03a__03acg_rv64_width::__VnoInFunc_set_inst_name\n"); );
}

void Variane_testharness_core_config_cov__03a__03acg_rv64_width::_ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_core_config_cov__03a__03acg_rv64_width::_ctor_var_reset\n"); );
    // Body
    (void)vlSymsp;  // Prevent unused variable warning
    __PVT__mn = VL_SCOPED_RAND_RESET_I(9, 12484755880705132647ULL, 7565872920418908903ull);
    __PVT__is_w = VL_SCOPED_RAND_RESET_I(1, 12484755880705132647ULL, 5665295198785886057ull);
    __PVT__res = VL_SCOPED_RAND_RESET_Q(64, 12484755880705132647ULL, 1588056499098558155ull);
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
