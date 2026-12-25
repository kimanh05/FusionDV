// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_wfi_cov__03a__03acg_wfi__Vclpkg::__VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_wfi_cov__03a__03acg_wfi__Vclpkg::__VnoInFunc_get_coverage\n"); );
    // Body
    get_coverage__Vfuncrtn = 0.0;
}

void Variane_testharness_wfi_cov__03a__03acg_wfi::init(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_wfi_cov__03a__03acg_wfi::new\n"); );
    // Body
    _ctor_var_reset(vlSymsp);
    this->__PVT____Vcp_cp_wfi_scenario.init("cg_wfi.cp_wfi_scenario", 1, 5);
    this->__PVT____Vcp_cp_wfi_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "M_WFI_no_event", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/wfi_cov.sv", 23, 12);
    this->__PVT____Vcp_cp_wfi_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "M_WFI_event_pending_enabled", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/wfi_cov.sv", 24, 12);
    this->__PVT____Vcp_cp_wfi_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "S_WFI_TW0", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/wfi_cov.sv", 25, 12);
    this->__PVT____Vcp_cp_wfi_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "U_WFI_TW0", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/wfi_cov.sv", 26, 12);
    this->__PVT____Vcp_cp_wfi_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "lower_priv_WFI_TW1_project_allowed_outcome", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/wfi_cov.sv", 27, 12);
    this->__PVT____Vcp_cp_wfi_scenario.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_wfi");
    this->__PVT____Vcp_cp_tsr_sret_scenario.init("cg_wfi.cp_tsr_sret_scenario", 1, 2);
    this->__PVT____Vcp_cp_tsr_sret_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "TSR0_SRET_allowed", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/wfi_cov.sv", 31, 12);
    this->__PVT____Vcp_cp_tsr_sret_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "TSR1_SRET_IllegalInstruction", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/wfi_cov.sv", 32, 12);
    this->__PVT____Vcp_cp_tsr_sret_scenario.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_wfi");
    this->__PVT____Vcp_cp_tw_wfi_scenario.init("cg_wfi.cp_tw_wfi_scenario", 1, 4);
    this->__PVT____Vcp_cp_tw_wfi_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "M_WFI_TW0_allowed", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/wfi_cov.sv", 35, 12);
    this->__PVT____Vcp_cp_tw_wfi_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "M_WFI_TW1_not_gated", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/wfi_cov.sv", 36, 12);
    this->__PVT____Vcp_cp_tw_wfi_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "lower_priv_WFI_TW0_allowed", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/wfi_cov.sv", 37, 12);
    this->__PVT____Vcp_cp_tw_wfi_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "lower_priv_WFI_TW1_project_bounded_rule", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/wfi_cov.sv", 38, 12);
    this->__PVT____Vcp_cp_tw_wfi_scenario.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_wfi");
}

void Variane_testharness_wfi_cov__03a__03acg_wfi::__VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, CData/*2:0*/ ws, CData/*1:0*/ ts, CData/*2:0*/ tw) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_wfi_cov__03a__03acg_wfi::__VnoInFunc_sample\n"); );
    // Body
    this->__PVT__ws = ws;
    this->__PVT__ts = ts;
    this->__PVT__tw = tw;
    CData/*2:0*/ __VcpValue_cp_wfi_scenario;
    __VcpValue_cp_wfi_scenario = 0;
    __VcpValue_cp_wfi_scenario = this->__PVT__ws;
    if ((0U == (IData)(__VcpValue_cp_wfi_scenario))) {
        this->__PVT____Vcp_cp_wfi_scenario.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_wfi_scenario))) {
        this->__PVT____Vcp_cp_wfi_scenario.incrementBin(1);
    }
    if ((2U == (IData)(__VcpValue_cp_wfi_scenario))) {
        this->__PVT____Vcp_cp_wfi_scenario.incrementBin(2);
    }
    if ((3U == (IData)(__VcpValue_cp_wfi_scenario))) {
        this->__PVT____Vcp_cp_wfi_scenario.incrementBin(3);
    }
    if ((4U == (IData)(__VcpValue_cp_wfi_scenario))) {
        this->__PVT____Vcp_cp_wfi_scenario.incrementBin(4);
    }
    CData/*1:0*/ __VcpValue_cp_tsr_sret_scenario;
    __VcpValue_cp_tsr_sret_scenario = 0;
    __VcpValue_cp_tsr_sret_scenario = this->__PVT__ts;
    if ((0U == (IData)(__VcpValue_cp_tsr_sret_scenario))) {
        this->__PVT____Vcp_cp_tsr_sret_scenario.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_tsr_sret_scenario))) {
        this->__PVT____Vcp_cp_tsr_sret_scenario.incrementBin(1);
    }
    CData/*2:0*/ __VcpValue_cp_tw_wfi_scenario;
    __VcpValue_cp_tw_wfi_scenario = 0;
    __VcpValue_cp_tw_wfi_scenario = this->__PVT__tw;
    if ((0U == (IData)(__VcpValue_cp_tw_wfi_scenario))) {
        this->__PVT____Vcp_cp_tw_wfi_scenario.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_tw_wfi_scenario))) {
        this->__PVT____Vcp_cp_tw_wfi_scenario.incrementBin(1);
    }
    if ((2U == (IData)(__VcpValue_cp_tw_wfi_scenario))) {
        this->__PVT____Vcp_cp_tw_wfi_scenario.incrementBin(2);
    }
    if ((3U == (IData)(__VcpValue_cp_tw_wfi_scenario))) {
        this->__PVT____Vcp_cp_tw_wfi_scenario.incrementBin(3);
    }
}

void Variane_testharness_wfi_cov__03a__03acg_wfi::__VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_wfi_cov__03a__03acg_wfi::__VnoInFunc_get_inst_coverage\n"); );
    // Body
    get_inst_coverage__Vfuncrtn = 0.0;
    double __Vcov = 0.0; double __Vtot = 0.0;
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_wfi_scenario.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_tsr_sret_scenario.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_tw_wfi_scenario.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    get_inst_coverage__Vfuncrtn = (__Vtot != 0.0) ? (100.0 * __Vcov / __Vtot) : 100.0;
}

void Variane_testharness_wfi_cov__03a__03acg_wfi::__VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_wfi_cov__03a__03acg_wfi::__VnoInFunc_set_inst_name\n"); );
}

void Variane_testharness_wfi_cov__03a__03acg_wfi::_ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_wfi_cov__03a__03acg_wfi::_ctor_var_reset\n"); );
    // Body
    (void)vlSymsp;  // Prevent unused variable warning
    __PVT__ws = VL_SCOPED_RAND_RESET_I(3, 4066972187226189581ULL, 1549859279688062501ull);
    __PVT__ts = VL_SCOPED_RAND_RESET_I(2, 4066972187226189581ULL, 4950757572332304006ull);
    __PVT__tw = VL_SCOPED_RAND_RESET_I(3, 4066972187226189581ULL, 2936254988300618171ull);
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
