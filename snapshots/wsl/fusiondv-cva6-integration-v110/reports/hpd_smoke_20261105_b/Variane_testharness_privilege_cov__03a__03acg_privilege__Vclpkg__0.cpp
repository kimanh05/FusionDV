// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_privilege_cov__03a__03acg_privilege__Vclpkg::__VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_privilege_cov__03a__03acg_privilege__Vclpkg::__VnoInFunc_get_coverage\n"); );
    // Body
    get_coverage__Vfuncrtn = 0.0;
}

void Variane_testharness_privilege_cov__03a__03acg_privilege::init(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_privilege_cov__03a__03acg_privilege::new\n"); );
    // Body
    _ctor_var_reset(vlSymsp);
    this->__PVT____Vcp_cp_transition_scenario.init("cg_privilege.cp_transition_scenario", 1, 7);
    this->__PVT____Vcp_cp_transition_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "M_to_S_via_MRET", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/privilege_cov.sv", 28, 12);
    this->__PVT____Vcp_cp_transition_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "M_to_U_via_MRET", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/privilege_cov.sv", 29, 12);
    this->__PVT____Vcp_cp_transition_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "S_to_U_via_SRET", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/privilege_cov.sv", 30, 12);
    this->__PVT____Vcp_cp_transition_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "U_trap_to_M", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/privilege_cov.sv", 31, 12);
    this->__PVT____Vcp_cp_transition_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "U_trap_to_S_when_delegated", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/privilege_cov.sv", 32, 12);
    this->__PVT____Vcp_cp_transition_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "S_trap_to_M", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/privilege_cov.sv", 33, 12);
    this->__PVT____Vcp_cp_transition_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "S_trap_to_S_when_delegated_or_allowed", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/privilege_cov.sv", 34, 12);
    this->__PVT____Vcp_cp_transition_scenario.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_privilege");
    this->__PVT____Vcp_cp_xret_scenario.init("cg_privilege.cp_xret_scenario", 1, 5);
    this->__PVT____Vcp_cp_xret_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "MRET_to_M", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/privilege_cov.sv", 38, 12);
    this->__PVT____Vcp_cp_xret_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "MRET_to_S", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/privilege_cov.sv", 38, 42);
    this->__PVT____Vcp_cp_xret_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "MRET_to_U", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/privilege_cov.sv", 38, 72);
    this->__PVT____Vcp_cp_xret_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SRET_to_S", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/privilege_cov.sv", 39, 12);
    this->__PVT____Vcp_cp_xret_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SRET_to_U", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/privilege_cov.sv", 39, 42);
    this->__PVT____Vcp_cp_xret_scenario.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_privilege");
    this->__PVT____Vcp_cp_mprv_clear.init("cg_privilege.cp_mprv_clear", 1, 2);
    this->__PVT____Vcp_cp_mprv_clear.addSingleNamer(VlCovBinKind::KIND_NORMAL, "required_and_observed", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/privilege_cov.sv", 42, 19);
    this->__PVT____Vcp_cp_mprv_clear.addSingleNamer(VlCovBinKind::KIND_IGNORE, "required_but_not_cleared", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/privilege_cov.sv", 43, 19);
    this->__PVT____Vcp_cp_mprv_clear.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_privilege");
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_xret_scenario, &this->__PVT____Vcp_cp_mprv_clear}; this->__PVT____Vcx_cross_xret_mprv_clear.init("cg_privilege.cross_xret_mprv_clear", 2, __Vcx_cps, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/privilege_cov.sv", 45, 29); }
    this->__PVT____Vcx_cross_xret_mprv_clear.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_privilege");
}

void Variane_testharness_privilege_cov__03a__03acg_privilege::__VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, CData/*2:0*/ ts, CData/*2:0*/ xr, CData/*0:0*/ mprv_cleared, CData/*0:0*/ mprv_v) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_privilege_cov__03a__03acg_privilege::__VnoInFunc_sample\n"); );
    // Body
    this->__PVT__ts = ts;
    this->__PVT__xr = xr;
    this->__PVT__mprv_cleared = mprv_cleared;
    this->__PVT__mprv_v = mprv_v;
    CData/*2:0*/ __VcpValue_cp_transition_scenario;
    __VcpValue_cp_transition_scenario = 0;
    __VcpValue_cp_transition_scenario = this->__PVT__ts;
    if ((0U == (IData)(__VcpValue_cp_transition_scenario))) {
        this->__PVT____Vcp_cp_transition_scenario.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_transition_scenario))) {
        this->__PVT____Vcp_cp_transition_scenario.incrementBin(1);
    }
    if ((2U == (IData)(__VcpValue_cp_transition_scenario))) {
        this->__PVT____Vcp_cp_transition_scenario.incrementBin(2);
    }
    if ((3U == (IData)(__VcpValue_cp_transition_scenario))) {
        this->__PVT____Vcp_cp_transition_scenario.incrementBin(3);
    }
    if ((4U == (IData)(__VcpValue_cp_transition_scenario))) {
        this->__PVT____Vcp_cp_transition_scenario.incrementBin(4);
    }
    if ((5U == (IData)(__VcpValue_cp_transition_scenario))) {
        this->__PVT____Vcp_cp_transition_scenario.incrementBin(5);
    }
    if ((6U == (IData)(__VcpValue_cp_transition_scenario))) {
        this->__PVT____Vcp_cp_transition_scenario.incrementBin(6);
    }
    CData/*2:0*/ __VcpValue_cp_xret_scenario;
    __VcpValue_cp_xret_scenario = 0;
    __VcpValue_cp_xret_scenario = this->__PVT__xr;
    this->__PVT____Vcp_cp_xret_scenario.clearHitList();
    if ((0U == (IData)(__VcpValue_cp_xret_scenario))) {
        this->__PVT____Vcp_cp_xret_scenario.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_xret_scenario))) {
        this->__PVT____Vcp_cp_xret_scenario.incrementBin(1);
    }
    if ((2U == (IData)(__VcpValue_cp_xret_scenario))) {
        this->__PVT____Vcp_cp_xret_scenario.incrementBin(2);
    }
    if ((3U == (IData)(__VcpValue_cp_xret_scenario))) {
        this->__PVT____Vcp_cp_xret_scenario.incrementBin(3);
    }
    if ((4U == (IData)(__VcpValue_cp_xret_scenario))) {
        this->__PVT____Vcp_cp_xret_scenario.incrementBin(4);
    }
    CData/*0:0*/ __VcpValue_cp_mprv_clear;
    __VcpValue_cp_mprv_clear = 0;
    __VcpValue_cp_mprv_clear = this->__PVT__mprv_cleared;
    CData/*0:0*/ __VcpIff_cp_mprv_clear;
    __VcpIff_cp_mprv_clear = 0;
    __VcpIff_cp_mprv_clear = this->__PVT__mprv_v;
    this->__PVT____Vcp_cp_mprv_clear.clearHitList();
    if (((IData)(__VcpIff_cp_mprv_clear) & (IData)(__VcpValue_cp_mprv_clear))) {
        this->__PVT____Vcp_cp_mprv_clear.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_mprv_clear) & (~ (IData)(__VcpValue_cp_mprv_clear)))) {
        this->__PVT____Vcp_cp_mprv_clear.recordHit(1);
    }
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_xret_scenario, &this->__PVT____Vcp_cp_mprv_clear}; this->__PVT____Vcx_cross_xret_mprv_clear.sample(__Vcx_cps); }
}

void Variane_testharness_privilege_cov__03a__03acg_privilege::__VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_privilege_cov__03a__03acg_privilege::__VnoInFunc_get_inst_coverage\n"); );
    // Body
    get_inst_coverage__Vfuncrtn = 0.0;
    double __Vcov = 0.0; double __Vtot = 0.0;
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_transition_scenario.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_xret_scenario.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_mprv_clear.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcx_cross_xret_mprv_clear.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    get_inst_coverage__Vfuncrtn = (__Vtot != 0.0) ? (100.0 * __Vcov / __Vtot) : 100.0;
}

void Variane_testharness_privilege_cov__03a__03acg_privilege::__VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_privilege_cov__03a__03acg_privilege::__VnoInFunc_set_inst_name\n"); );
}

void Variane_testharness_privilege_cov__03a__03acg_privilege::_ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_privilege_cov__03a__03acg_privilege::_ctor_var_reset\n"); );
    // Body
    (void)vlSymsp;  // Prevent unused variable warning
    __PVT__ts = VL_SCOPED_RAND_RESET_I(3, 12515865663001365173ULL, 4950757572332304006ull);
    __PVT__xr = VL_SCOPED_RAND_RESET_I(3, 12515865663001365173ULL, 2011584425220147422ull);
    __PVT__mprv_cleared = 0;
    __PVT__mprv_v = 0;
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
