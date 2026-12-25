// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_atomic_cov__03a__03acg_atomic_permission__Vclpkg::__VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_atomic_cov__03a__03acg_atomic_permission__Vclpkg::__VnoInFunc_get_coverage\n"); );
    // Body
    get_coverage__Vfuncrtn = 0.0;
}

void Variane_testharness_atomic_cov__03a__03acg_atomic_permission::init(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_atomic_cov__03a__03acg_atomic_permission::new\n"); );
    // Body
    _ctor_var_reset(vlSymsp);
    this->__PVT____Vcp_cp_lrsc_permission_scenario.init("cg_atomic_permission.cp_lrsc_permission_scenario", 1, 6);
    this->__PVT____Vcp_cp_lrsc_permission_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "LR_R_allowed", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 88, 12);
    this->__PVT____Vcp_cp_lrsc_permission_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "LR_R_denied", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 89, 12);
    this->__PVT____Vcp_cp_lrsc_permission_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SC_W_allowed", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 90, 12);
    this->__PVT____Vcp_cp_lrsc_permission_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SC_W_denied", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 91, 12);
    this->__PVT____Vcp_cp_lrsc_permission_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "LRSC_region_allowed", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 92, 12);
    this->__PVT____Vcp_cp_lrsc_permission_scenario.addSingleNamer(VlCovBinKind::KIND_IGNORE, "LRSC_region_denied", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 93, 19);
    this->__PVT____Vcp_cp_lrsc_permission_scenario.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_atomic_permission");
    this->__PVT____Vcp_cp_amo_permission_scenario.init("cg_atomic_permission.cp_amo_permission_scenario", 1, 4);
    this->__PVT____Vcp_cp_amo_permission_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "AMO_W_allowed", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 96, 12);
    this->__PVT____Vcp_cp_amo_permission_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "AMO_W_denied", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 97, 12);
    this->__PVT____Vcp_cp_amo_permission_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "AMO_region_allowed", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 98, 12);
    this->__PVT____Vcp_cp_amo_permission_scenario.addSingleNamer(VlCovBinKind::KIND_IGNORE, "AMO_region_denied", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 99, 19);
    this->__PVT____Vcp_cp_amo_permission_scenario.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_atomic_permission");
    this->__PVT____Vcp_cp_aq_rl.init("cg_atomic_permission.cp_aq_rl", 1, 4);
    this->__PVT____Vcp_cp_aq_rl.addSingleNamer(VlCovBinKind::KIND_NORMAL, "aqrl_00", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 102, 12);
    this->__PVT____Vcp_cp_aq_rl.addSingleNamer(VlCovBinKind::KIND_NORMAL, "aqrl_01", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 102, 36);
    this->__PVT____Vcp_cp_aq_rl.addSingleNamer(VlCovBinKind::KIND_NORMAL, "aqrl_10", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 102, 60);
    this->__PVT____Vcp_cp_aq_rl.addSingleNamer(VlCovBinKind::KIND_NORMAL, "aqrl_11", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 102, 84);
    this->__PVT____Vcp_cp_aq_rl.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_atomic_permission");
    this->__PVT____Vcp_cp_atomic_class.init("cg_atomic_permission.cp_atomic_class", 1, 2);
    this->__PVT____Vcp_cp_atomic_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "LRSC", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 106, 12);
    this->__PVT____Vcp_cp_atomic_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "AMO", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 107, 12);
    this->__PVT____Vcp_cp_atomic_class.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_atomic_permission");
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_aq_rl, &this->__PVT____Vcp_cp_atomic_class}; this->__PVT____Vcx_cross_aq_rl_atomic_class.init("cg_atomic_permission.cross_aq_rl_atomic_class", 2, __Vcx_cps, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 109, 32); }
    this->__PVT____Vcx_cross_aq_rl_atomic_class.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_atomic_permission");
}

void Variane_testharness_atomic_cov__03a__03acg_atomic_permission::__VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, CData/*3:0*/ scn, CData/*0:0*/ is_amo, CData/*1:0*/ aqrl) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_atomic_cov__03a__03acg_atomic_permission::__VnoInFunc_sample\n"); );
    // Body
    this->__PVT__scn = scn;
    this->__PVT__is_amo = is_amo;
    this->__PVT__aqrl = aqrl;
    CData/*3:0*/ __VcpValue_cp_lrsc_permission_scenario;
    __VcpValue_cp_lrsc_permission_scenario = 0;
    __VcpValue_cp_lrsc_permission_scenario = this->__PVT__scn;
    CData/*0:0*/ __VcpIff_cp_lrsc_permission_scenario;
    __VcpIff_cp_lrsc_permission_scenario = 0;
    __VcpIff_cp_lrsc_permission_scenario = (1U & (~ (IData)(this->__PVT__is_amo)));
    if (((IData)(__VcpIff_cp_lrsc_permission_scenario) 
         & (0U == (IData)(__VcpValue_cp_lrsc_permission_scenario)))) {
        this->__PVT____Vcp_cp_lrsc_permission_scenario.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_lrsc_permission_scenario) 
         & (1U == (IData)(__VcpValue_cp_lrsc_permission_scenario)))) {
        this->__PVT____Vcp_cp_lrsc_permission_scenario.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_lrsc_permission_scenario) 
         & (2U == (IData)(__VcpValue_cp_lrsc_permission_scenario)))) {
        this->__PVT____Vcp_cp_lrsc_permission_scenario.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_lrsc_permission_scenario) 
         & (3U == (IData)(__VcpValue_cp_lrsc_permission_scenario)))) {
        this->__PVT____Vcp_cp_lrsc_permission_scenario.incrementBin(3);
    }
    if (((IData)(__VcpIff_cp_lrsc_permission_scenario) 
         & (4U == (IData)(__VcpValue_cp_lrsc_permission_scenario)))) {
        this->__PVT____Vcp_cp_lrsc_permission_scenario.incrementBin(4);
    }
    if (((IData)(__VcpIff_cp_lrsc_permission_scenario) 
         & (5U == (IData)(__VcpValue_cp_lrsc_permission_scenario)))) {
        this->__PVT____Vcp_cp_lrsc_permission_scenario.recordHit(5);
    }
    CData/*3:0*/ __VcpValue_cp_amo_permission_scenario;
    __VcpValue_cp_amo_permission_scenario = 0;
    __VcpValue_cp_amo_permission_scenario = this->__PVT__scn;
    CData/*0:0*/ __VcpIff_cp_amo_permission_scenario;
    __VcpIff_cp_amo_permission_scenario = 0;
    __VcpIff_cp_amo_permission_scenario = this->__PVT__is_amo;
    if (((IData)(__VcpIff_cp_amo_permission_scenario) 
         & (6U == (IData)(__VcpValue_cp_amo_permission_scenario)))) {
        this->__PVT____Vcp_cp_amo_permission_scenario.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_amo_permission_scenario) 
         & (7U == (IData)(__VcpValue_cp_amo_permission_scenario)))) {
        this->__PVT____Vcp_cp_amo_permission_scenario.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_amo_permission_scenario) 
         & (8U == (IData)(__VcpValue_cp_amo_permission_scenario)))) {
        this->__PVT____Vcp_cp_amo_permission_scenario.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_amo_permission_scenario) 
         & (9U == (IData)(__VcpValue_cp_amo_permission_scenario)))) {
        this->__PVT____Vcp_cp_amo_permission_scenario.recordHit(3);
    }
    CData/*1:0*/ __VcpValue_cp_aq_rl;
    __VcpValue_cp_aq_rl = 0;
    __VcpValue_cp_aq_rl = this->__PVT__aqrl;
    this->__PVT____Vcp_cp_aq_rl.clearHitList();
    if ((0U == (IData)(__VcpValue_cp_aq_rl))) {
        this->__PVT____Vcp_cp_aq_rl.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_aq_rl))) {
        this->__PVT____Vcp_cp_aq_rl.incrementBin(1);
    }
    if ((2U == (IData)(__VcpValue_cp_aq_rl))) {
        this->__PVT____Vcp_cp_aq_rl.incrementBin(2);
    }
    if ((3U == (IData)(__VcpValue_cp_aq_rl))) {
        this->__PVT____Vcp_cp_aq_rl.incrementBin(3);
    }
    CData/*0:0*/ __VcpValue_cp_atomic_class;
    __VcpValue_cp_atomic_class = 0;
    __VcpValue_cp_atomic_class = this->__PVT__is_amo;
    this->__PVT____Vcp_cp_atomic_class.clearHitList();
    if ((1U & (~ (IData)(__VcpValue_cp_atomic_class)))) {
        this->__PVT____Vcp_cp_atomic_class.incrementBin(0);
    }
    if (__VcpValue_cp_atomic_class) {
        this->__PVT____Vcp_cp_atomic_class.incrementBin(1);
    }
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_aq_rl, &this->__PVT____Vcp_cp_atomic_class}; this->__PVT____Vcx_cross_aq_rl_atomic_class.sample(__Vcx_cps); }
}

void Variane_testharness_atomic_cov__03a__03acg_atomic_permission::__VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_atomic_cov__03a__03acg_atomic_permission::__VnoInFunc_get_inst_coverage\n"); );
    // Body
    get_inst_coverage__Vfuncrtn = 0.0;
    double __Vcov = 0.0; double __Vtot = 0.0;
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_lrsc_permission_scenario.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_amo_permission_scenario.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_aq_rl.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_atomic_class.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcx_cross_aq_rl_atomic_class.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    get_inst_coverage__Vfuncrtn = (__Vtot != 0.0) ? (100.0 * __Vcov / __Vtot) : 100.0;
}

void Variane_testharness_atomic_cov__03a__03acg_atomic_permission::__VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_atomic_cov__03a__03acg_atomic_permission::__VnoInFunc_set_inst_name\n"); );
}

void Variane_testharness_atomic_cov__03a__03acg_atomic_permission::_ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_atomic_cov__03a__03acg_atomic_permission::_ctor_var_reset\n"); );
    // Body
    (void)vlSymsp;  // Prevent unused variable warning
    __PVT__scn = VL_SCOPED_RAND_RESET_I(4, 2518723854387168532ULL, 7870412900873777046ull);
    __PVT__is_amo = 0;
    __PVT__aqrl = VL_SCOPED_RAND_RESET_I(2, 2518723854387168532ULL, 5902620680544894585ull);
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
