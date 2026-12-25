// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_core_config_cov__03a__03acg_core_config__Vclpkg::__VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_core_config_cov__03a__03acg_core_config__Vclpkg::__VnoInFunc_get_coverage\n"); );
    // Body
    get_coverage__Vfuncrtn = 0.0;
}

void Variane_testharness_core_config_cov__03a__03acg_core_config::init(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_core_config_cov__03a__03acg_core_config::new\n"); );
    // Body
    _ctor_var_reset(vlSymsp);
    this->__PVT____Vcp_cp_xlen.init("cg_core_config.cp_xlen", 1, 1);
    this->__PVT____Vcp_cp_xlen.addSingleNamer(VlCovBinKind::KIND_NORMAL, "XLEN_64", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/core_config_cov.sv", 17, 12);
    this->__PVT____Vcp_cp_xlen.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_core_config");
    this->__PVT____Vcp_cp_priv_support.init("cg_core_config.cp_priv_support", 1, 3);
    this->__PVT____Vcp_cp_priv_support.addSingleNamer(VlCovBinKind::KIND_NORMAL, "M", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/core_config_cov.sv", 20, 12);
    this->__PVT____Vcp_cp_priv_support.addSingleNamer(VlCovBinKind::KIND_NORMAL, "S", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/core_config_cov.sv", 21, 12);
    this->__PVT____Vcp_cp_priv_support.addSingleNamer(VlCovBinKind::KIND_NORMAL, "U", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/core_config_cov.sv", 22, 12);
    this->__PVT____Vcp_cp_priv_support.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_core_config");
    this->__PVT____Vcp_cp_translation_mode_support.init("cg_core_config.cp_translation_mode_support", 1, 2);
    this->__PVT____Vcp_cp_translation_mode_support.addSingleNamer(VlCovBinKind::KIND_NORMAL, "Bare", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/core_config_cov.sv", 25, 12);
    this->__PVT____Vcp_cp_translation_mode_support.addSingleNamer(VlCovBinKind::KIND_NORMAL, "Sv39", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/core_config_cov.sv", 26, 12);
    this->__PVT____Vcp_cp_translation_mode_support.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_core_config");
}

void Variane_testharness_core_config_cov__03a__03acg_core_config::__VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, CData/*1:0*/ mxl, CData/*1:0*/ priv, CData/*3:0*/ satp_mode) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_core_config_cov__03a__03acg_core_config::__VnoInFunc_sample\n"); );
    // Body
    this->__PVT__mxl = mxl;
    this->__PVT__priv = priv;
    this->__PVT__satp_mode = satp_mode;
    CData/*1:0*/ __VcpValue_cp_xlen;
    __VcpValue_cp_xlen = 0;
    __VcpValue_cp_xlen = this->__PVT__mxl;
    if ((2U == (IData)(__VcpValue_cp_xlen))) {
        this->__PVT____Vcp_cp_xlen.incrementBin(0);
    }
    CData/*1:0*/ __VcpValue_cp_priv_support;
    __VcpValue_cp_priv_support = 0;
    __VcpValue_cp_priv_support = this->__PVT__priv;
    if ((3U == (IData)(__VcpValue_cp_priv_support))) {
        this->__PVT____Vcp_cp_priv_support.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_priv_support))) {
        this->__PVT____Vcp_cp_priv_support.incrementBin(1);
    }
    if ((0U == (IData)(__VcpValue_cp_priv_support))) {
        this->__PVT____Vcp_cp_priv_support.incrementBin(2);
    }
    CData/*3:0*/ __VcpValue_cp_translation_mode_support;
    __VcpValue_cp_translation_mode_support = 0;
    __VcpValue_cp_translation_mode_support = this->__PVT__satp_mode;
    if ((0U == (IData)(__VcpValue_cp_translation_mode_support))) {
        this->__PVT____Vcp_cp_translation_mode_support.incrementBin(0);
    }
    if ((8U == (IData)(__VcpValue_cp_translation_mode_support))) {
        this->__PVT____Vcp_cp_translation_mode_support.incrementBin(1);
    }
}

void Variane_testharness_core_config_cov__03a__03acg_core_config::__VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_core_config_cov__03a__03acg_core_config::__VnoInFunc_get_inst_coverage\n"); );
    // Body
    get_inst_coverage__Vfuncrtn = 0.0;
    double __Vcov = 0.0; double __Vtot = 0.0;
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_xlen.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_priv_support.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_translation_mode_support.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    get_inst_coverage__Vfuncrtn = (__Vtot != 0.0) ? (100.0 * __Vcov / __Vtot) : 100.0;
}

void Variane_testharness_core_config_cov__03a__03acg_core_config::__VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_core_config_cov__03a__03acg_core_config::__VnoInFunc_set_inst_name\n"); );
}

void Variane_testharness_core_config_cov__03a__03acg_core_config::_ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_core_config_cov__03a__03acg_core_config::_ctor_var_reset\n"); );
    // Body
    (void)vlSymsp;  // Prevent unused variable warning
    __PVT__mxl = VL_SCOPED_RAND_RESET_I(2, 14575498504081886318ULL, 15412345047344259512ull);
    __PVT__priv = VL_SCOPED_RAND_RESET_I(2, 14575498504081886318ULL, 17847510486966093043ull);
    __PVT__satp_mode = VL_SCOPED_RAND_RESET_I(4, 14575498504081886318ULL, 17912273129555207747ull);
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
