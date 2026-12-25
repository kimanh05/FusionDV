// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_superscalar_cov__03a__03acg_superscalar__Vclpkg::__VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_superscalar_cov__03a__03acg_superscalar__Vclpkg::__VnoInFunc_get_coverage\n"); );
    // Body
    get_coverage__Vfuncrtn = 0.0;
}

void Variane_testharness_superscalar_cov__03a__03acg_superscalar::init(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_superscalar_cov__03a__03acg_superscalar::new\n"); );
    // Body
    _ctor_var_reset(vlSymsp);
    this->__PVT____Vcp_cp_issue_count.init("cg_superscalar.cp_issue_count", 1, 3);
    this->__PVT____Vcp_cp_issue_count.addSingleNamer(VlCovBinKind::KIND_NORMAL, "issue_0", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/superscalar_cov.sv", 19, 12);
    this->__PVT____Vcp_cp_issue_count.addSingleNamer(VlCovBinKind::KIND_NORMAL, "issue_1", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/superscalar_cov.sv", 20, 12);
    this->__PVT____Vcp_cp_issue_count.addSingleNamer(VlCovBinKind::KIND_IGNORE, "issue_2", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/superscalar_cov.sv", 21, 19);
    this->__PVT____Vcp_cp_issue_count.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_superscalar");
    this->__PVT____Vcp_cp_retire_count.init("cg_superscalar.cp_retire_count", 1, 3);
    this->__PVT____Vcp_cp_retire_count.addSingleNamer(VlCovBinKind::KIND_NORMAL, "retire_0", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/superscalar_cov.sv", 24, 12);
    this->__PVT____Vcp_cp_retire_count.addSingleNamer(VlCovBinKind::KIND_NORMAL, "retire_1", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/superscalar_cov.sv", 25, 12);
    this->__PVT____Vcp_cp_retire_count.addSingleNamer(VlCovBinKind::KIND_NORMAL, "retire_2", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/superscalar_cov.sv", 26, 12);
    this->__PVT____Vcp_cp_retire_count.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_superscalar");
    this->__PVT____Vcp_cp_branch_outcome.init("cg_superscalar.cp_branch_outcome", 1, 2);
    this->__PVT____Vcp_cp_branch_outcome.addSingleNamer(VlCovBinKind::KIND_NORMAL, "taken", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/superscalar_cov.sv", 29, 12);
    this->__PVT____Vcp_cp_branch_outcome.addSingleNamer(VlCovBinKind::KIND_NORMAL, "not_taken", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/superscalar_cov.sv", 30, 12);
    this->__PVT____Vcp_cp_branch_outcome.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_superscalar");
    this->__PVT____Vcp_cp_mispredict.init("cg_superscalar.cp_mispredict", 1, 2);
    this->__PVT____Vcp_cp_mispredict.addSingleNamer(VlCovBinKind::KIND_NORMAL, "mispredict_0", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/superscalar_cov.sv", 33, 12);
    this->__PVT____Vcp_cp_mispredict.addSingleNamer(VlCovBinKind::KIND_NORMAL, "mispredict_1", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/superscalar_cov.sv", 34, 12);
    this->__PVT____Vcp_cp_mispredict.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_superscalar");
}

void Variane_testharness_superscalar_cov__03a__03acg_superscalar::__VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, CData/*1:0*/ icnt, CData/*1:0*/ rcnt, CData/*0:0*/ brv, CData/*0:0*/ is_cond, CData/*0:0*/ taken, CData/*0:0*/ mis) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_superscalar_cov__03a__03acg_superscalar::__VnoInFunc_sample\n"); );
    // Body
    this->__PVT__icnt = icnt;
    this->__PVT__rcnt = rcnt;
    this->__PVT__brv = brv;
    this->__PVT__is_cond = is_cond;
    this->__PVT__taken = taken;
    this->__PVT__mis = mis;
    CData/*1:0*/ __VcpValue_cp_issue_count;
    __VcpValue_cp_issue_count = 0;
    __VcpValue_cp_issue_count = this->__PVT__icnt;
    if ((0U == (IData)(__VcpValue_cp_issue_count))) {
        this->__PVT____Vcp_cp_issue_count.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_issue_count))) {
        this->__PVT____Vcp_cp_issue_count.incrementBin(1);
    }
    if ((2U == (IData)(__VcpValue_cp_issue_count))) {
        this->__PVT____Vcp_cp_issue_count.recordHit(2);
    }
    CData/*1:0*/ __VcpValue_cp_retire_count;
    __VcpValue_cp_retire_count = 0;
    __VcpValue_cp_retire_count = this->__PVT__rcnt;
    if ((0U == (IData)(__VcpValue_cp_retire_count))) {
        this->__PVT____Vcp_cp_retire_count.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_retire_count))) {
        this->__PVT____Vcp_cp_retire_count.incrementBin(1);
    }
    if ((2U == (IData)(__VcpValue_cp_retire_count))) {
        this->__PVT____Vcp_cp_retire_count.incrementBin(2);
    }
    CData/*0:0*/ __VcpValue_cp_branch_outcome;
    __VcpValue_cp_branch_outcome = 0;
    __VcpValue_cp_branch_outcome = this->__PVT__taken;
    CData/*0:0*/ __VcpIff_cp_branch_outcome;
    __VcpIff_cp_branch_outcome = 0;
    __VcpIff_cp_branch_outcome = ((IData)(this->__PVT__brv) 
                                  & (IData)(this->__PVT__is_cond));
    if (((IData)(__VcpIff_cp_branch_outcome) & (IData)(__VcpValue_cp_branch_outcome))) {
        this->__PVT____Vcp_cp_branch_outcome.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_branch_outcome) & (~ (IData)(__VcpValue_cp_branch_outcome)))) {
        this->__PVT____Vcp_cp_branch_outcome.incrementBin(1);
    }
    CData/*0:0*/ __VcpValue_cp_mispredict;
    __VcpValue_cp_mispredict = 0;
    __VcpValue_cp_mispredict = this->__PVT__mis;
    CData/*0:0*/ __VcpIff_cp_mispredict;
    __VcpIff_cp_mispredict = 0;
    __VcpIff_cp_mispredict = this->__PVT__brv;
    if (((IData)(__VcpIff_cp_mispredict) & (~ (IData)(__VcpValue_cp_mispredict)))) {
        this->__PVT____Vcp_cp_mispredict.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_mispredict) & (IData)(__VcpValue_cp_mispredict))) {
        this->__PVT____Vcp_cp_mispredict.incrementBin(1);
    }
}

void Variane_testharness_superscalar_cov__03a__03acg_superscalar::__VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_superscalar_cov__03a__03acg_superscalar::__VnoInFunc_get_inst_coverage\n"); );
    // Body
    get_inst_coverage__Vfuncrtn = 0.0;
    double __Vcov = 0.0; double __Vtot = 0.0;
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_issue_count.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_retire_count.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_branch_outcome.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_mispredict.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    get_inst_coverage__Vfuncrtn = (__Vtot != 0.0) ? (100.0 * __Vcov / __Vtot) : 100.0;
}

void Variane_testharness_superscalar_cov__03a__03acg_superscalar::__VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_superscalar_cov__03a__03acg_superscalar::__VnoInFunc_set_inst_name\n"); );
}

void Variane_testharness_superscalar_cov__03a__03acg_superscalar::_ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_superscalar_cov__03a__03acg_superscalar::_ctor_var_reset\n"); );
    // Body
    (void)vlSymsp;  // Prevent unused variable warning
    __PVT__icnt = VL_SCOPED_RAND_RESET_I(2, 17290450059747160165ULL, 13580177006687494521ull);
    __PVT__rcnt = VL_SCOPED_RAND_RESET_I(2, 17290450059747160165ULL, 11803498099136914328ull);
    __PVT__brv = VL_SCOPED_RAND_RESET_I(1, 17290450059747160165ULL, 17227367501883062605ull);
    __PVT__is_cond = VL_SCOPED_RAND_RESET_I(1, 17290450059747160165ULL, 10918944066149729814ull);
    __PVT__taken = VL_SCOPED_RAND_RESET_I(1, 17290450059747160165ULL, 337230714877897787ull);
    __PVT__mis = VL_SCOPED_RAND_RESET_I(1, 17290450059747160165ULL, 18376276814437252990ull);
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
