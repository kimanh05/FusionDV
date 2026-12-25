// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_trap_cov__03a__03acg_trap_vector__Vclpkg::__VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_trap_cov__03a__03acg_trap_vector__Vclpkg::__VnoInFunc_get_coverage\n"); );
    // Body
    get_coverage__Vfuncrtn = 0.0;
}

void Variane_testharness_trap_cov__03a__03acg_trap_vector::init(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_trap_cov__03a__03acg_trap_vector::new\n"); );
    // Body
    _ctor_var_reset(vlSymsp);
    this->__PVT____Vcp_cp_vector_csr.init("cg_trap_vector.cp_vector_csr", 1, 2);
    this->__PVT____Vcp_cp_vector_csr.addSingleNamer(VlCovBinKind::KIND_NORMAL, "mtvec", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 30, 12);
    this->__PVT____Vcp_cp_vector_csr.addSingleNamer(VlCovBinKind::KIND_NORMAL, "stvec", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 31, 12);
    this->__PVT____Vcp_cp_vector_csr.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_trap_vector");
    this->__PVT____Vcp_cp_trap_kind.init("cg_trap_vector.cp_trap_kind", 1, 2);
    this->__PVT____Vcp_cp_trap_kind.addSingleNamer(VlCovBinKind::KIND_NORMAL, "exception", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 34, 12);
    this->__PVT____Vcp_cp_trap_kind.addSingleNamer(VlCovBinKind::KIND_NORMAL, "interrupt", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 35, 12);
    this->__PVT____Vcp_cp_trap_kind.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_trap_vector");
    this->__PVT____Vcp_cp_vector_mode.init("cg_trap_vector.cp_vector_mode", 1, 2);
    this->__PVT____Vcp_cp_vector_mode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "Direct", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 39, 12);
    this->__PVT____Vcp_cp_vector_mode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "Vectored", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 40, 12);
    this->__PVT____Vcp_cp_vector_mode.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_trap_vector");
    this->__PVT____Vcp_cp_cause.init("cg_trap_vector.cp_cause", 1, 6);
    this->__PVT____Vcp_cp_cause.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SSIP_1", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 43, 12);
    this->__PVT____Vcp_cp_cause.addSingleNamer(VlCovBinKind::KIND_NORMAL, "MSIP_3", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 43, 34);
    this->__PVT____Vcp_cp_cause.addSingleNamer(VlCovBinKind::KIND_NORMAL, "STIP_5", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 43, 56);
    this->__PVT____Vcp_cp_cause.addSingleNamer(VlCovBinKind::KIND_NORMAL, "MTIP_7", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 44, 12);
    this->__PVT____Vcp_cp_cause.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SEIP_9", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 44, 34);
    this->__PVT____Vcp_cp_cause.addSingleNamer(VlCovBinKind::KIND_NORMAL, "MEIP_11", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 44, 56);
    this->__PVT____Vcp_cp_cause.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_trap_vector");
    this->__PVT____Vcp_cp_target_check.init("cg_trap_vector.cp_target_check", 1, 3);
    this->__PVT____Vcp_cp_target_check.addSingleNamer(VlCovBinKind::KIND_NORMAL, "PC_equals_BASE", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 47, 19);
    this->__PVT____Vcp_cp_target_check.addSingleNamer(VlCovBinKind::KIND_NORMAL, "PC_equals_BASE_plus_4xcause", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 48, 19);
    this->__PVT____Vcp_cp_target_check.addSingleNamer(VlCovBinKind::KIND_IGNORE, "target_mismatch", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 49, 19);
    this->__PVT____Vcp_cp_target_check.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_trap_vector");
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_vector_mode, &this->__PVT____Vcp_cp_vector_csr, &this->__PVT____Vcp_cp_trap_kind}; this->__PVT____Vcx_cross_vector_mode_csr_kind.init("cg_trap_vector.cross_vector_mode_csr_kind", 3, __Vcx_cps, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 51, 34); }
    this->__PVT____Vcx_cross_vector_mode_csr_kind.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_trap_vector");
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_vector_csr, &this->__PVT____Vcp_cp_cause}; this->__PVT____Vcx_cross_vectored_csr_cause.init("cg_trap_vector.cross_vectored_csr_cause", 2, __Vcx_cps, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 52, 34); }
    this->__PVT____Vcx_cross_vectored_csr_cause.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_trap_vector");
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_vector_mode, &this->__PVT____Vcp_cp_target_check}; this->__PVT____Vcx_cross_mode_target_check.init("cg_trap_vector.cross_mode_target_check", 2, __Vcx_cps, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 56, 34); }
    this->__PVT____Vcx_cross_mode_target_check.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_trap_vector");
}

void Variane_testharness_trap_cov__03a__03acg_trap_vector::__VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, CData/*0:0*/ to_s, CData/*0:0*/ is_irq, CData/*0:0*/ is_vect, CData/*5:0*/ code, CData/*1:0*/ tc) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_trap_cov__03a__03acg_trap_vector::__VnoInFunc_sample\n"); );
    // Body
    this->__PVT__to_s = to_s;
    this->__PVT__is_irq = is_irq;
    this->__PVT__is_vect = is_vect;
    this->__PVT__code = code;
    this->__PVT__tc = tc;
    CData/*0:0*/ __VcpValue_cp_vector_csr;
    __VcpValue_cp_vector_csr = 0;
    __VcpValue_cp_vector_csr = this->__PVT__to_s;
    this->__PVT____Vcp_cp_vector_csr.clearHitList();
    if ((1U & (~ (IData)(__VcpValue_cp_vector_csr)))) {
        this->__PVT____Vcp_cp_vector_csr.incrementBin(0);
    }
    if (__VcpValue_cp_vector_csr) {
        this->__PVT____Vcp_cp_vector_csr.incrementBin(1);
    }
    CData/*0:0*/ __VcpValue_cp_trap_kind;
    __VcpValue_cp_trap_kind = 0;
    __VcpValue_cp_trap_kind = this->__PVT__is_irq;
    this->__PVT____Vcp_cp_trap_kind.clearHitList();
    if ((1U & (~ (IData)(__VcpValue_cp_trap_kind)))) {
        this->__PVT____Vcp_cp_trap_kind.incrementBin(0);
    }
    if (__VcpValue_cp_trap_kind) {
        this->__PVT____Vcp_cp_trap_kind.incrementBin(1);
    }
    CData/*0:0*/ __VcpValue_cp_vector_mode;
    __VcpValue_cp_vector_mode = 0;
    __VcpValue_cp_vector_mode = this->__PVT__is_vect;
    this->__PVT____Vcp_cp_vector_mode.clearHitList();
    if ((1U & (~ (IData)(__VcpValue_cp_vector_mode)))) {
        this->__PVT____Vcp_cp_vector_mode.incrementBin(0);
    }
    if (__VcpValue_cp_vector_mode) {
        this->__PVT____Vcp_cp_vector_mode.incrementBin(1);
    }
    CData/*5:0*/ __VcpValue_cp_cause;
    __VcpValue_cp_cause = 0;
    __VcpValue_cp_cause = this->__PVT__code;
    CData/*0:0*/ __VcpIff_cp_cause;
    __VcpIff_cp_cause = 0;
    __VcpIff_cp_cause = ((IData)(this->__PVT__is_vect) 
                         & (IData)(this->__PVT__is_irq));
    this->__PVT____Vcp_cp_cause.clearHitList();
    if (((IData)(__VcpIff_cp_cause) & (1U == (IData)(__VcpValue_cp_cause)))) {
        this->__PVT____Vcp_cp_cause.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_cause) & (3U == (IData)(__VcpValue_cp_cause)))) {
        this->__PVT____Vcp_cp_cause.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_cause) & (5U == (IData)(__VcpValue_cp_cause)))) {
        this->__PVT____Vcp_cp_cause.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_cause) & (7U == (IData)(__VcpValue_cp_cause)))) {
        this->__PVT____Vcp_cp_cause.incrementBin(3);
    }
    if (((IData)(__VcpIff_cp_cause) & (9U == (IData)(__VcpValue_cp_cause)))) {
        this->__PVT____Vcp_cp_cause.incrementBin(4);
    }
    if (((IData)(__VcpIff_cp_cause) & (0x0bU == (IData)(__VcpValue_cp_cause)))) {
        this->__PVT____Vcp_cp_cause.incrementBin(5);
    }
    CData/*1:0*/ __VcpValue_cp_target_check;
    __VcpValue_cp_target_check = 0;
    __VcpValue_cp_target_check = this->__PVT__tc;
    this->__PVT____Vcp_cp_target_check.clearHitList();
    if ((1U == (IData)(__VcpValue_cp_target_check))) {
        this->__PVT____Vcp_cp_target_check.incrementBin(0);
    }
    if ((2U == (IData)(__VcpValue_cp_target_check))) {
        this->__PVT____Vcp_cp_target_check.incrementBin(1);
    }
    if ((0U == (IData)(__VcpValue_cp_target_check))) {
        this->__PVT____Vcp_cp_target_check.recordHit(2);
    }
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_vector_mode, &this->__PVT____Vcp_cp_vector_csr, &this->__PVT____Vcp_cp_trap_kind}; this->__PVT____Vcx_cross_vector_mode_csr_kind.sample(__Vcx_cps); }
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_vector_csr, &this->__PVT____Vcp_cp_cause}; this->__PVT____Vcx_cross_vectored_csr_cause.sample(__Vcx_cps); }
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_vector_mode, &this->__PVT____Vcp_cp_target_check}; this->__PVT____Vcx_cross_mode_target_check.sample(__Vcx_cps); }
}

void Variane_testharness_trap_cov__03a__03acg_trap_vector::__VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_trap_cov__03a__03acg_trap_vector::__VnoInFunc_get_inst_coverage\n"); );
    // Body
    get_inst_coverage__Vfuncrtn = 0.0;
    double __Vcov = 0.0; double __Vtot = 0.0;
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_vector_csr.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_trap_kind.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_vector_mode.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_cause.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_target_check.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcx_cross_vector_mode_csr_kind.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcx_cross_vectored_csr_cause.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcx_cross_mode_target_check.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    get_inst_coverage__Vfuncrtn = (__Vtot != 0.0) ? (100.0 * __Vcov / __Vtot) : 100.0;
}

void Variane_testharness_trap_cov__03a__03acg_trap_vector::__VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_trap_cov__03a__03acg_trap_vector::__VnoInFunc_set_inst_name\n"); );
}

void Variane_testharness_trap_cov__03a__03acg_trap_vector::_ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_trap_cov__03a__03acg_trap_vector::_ctor_var_reset\n"); );
    // Body
    (void)vlSymsp;  // Prevent unused variable warning
    __PVT__to_s = 0;
    __PVT__is_irq = 0;
    __PVT__is_vect = 0;
    __PVT__code = VL_SCOPED_RAND_RESET_I(6, 4025585086485273629ULL, 16108666064662480658ull);
    __PVT__tc = VL_SCOPED_RAND_RESET_I(2, 4025585086485273629ULL, 11437618214103708755ull);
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
