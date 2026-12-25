// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_fence_cov__03a__03acg_fence__Vclpkg::__VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_fence_cov__03a__03acg_fence__Vclpkg::__VnoInFunc_get_coverage\n"); );
    // Body
    get_coverage__Vfuncrtn = 0.0;
}

void Variane_testharness_fence_cov__03a__03acg_fence::init(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_fence_cov__03a__03acg_fence::new\n"); );
    // Body
    _ctor_var_reset(vlSymsp);
    this->__PVT____Vcp_cp_fence_pred_set.init("cg_fence.cp_fence_pred_set", 1, 6);
    this->__PVT____Vcp_cp_fence_pred_set.addSingleNamer(VlCovBinKind::KIND_NORMAL, "R", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_cov.sv", 25, 12);
    this->__PVT____Vcp_cp_fence_pred_set.addSingleNamer(VlCovBinKind::KIND_NORMAL, "W", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_cov.sv", 25, 32);
    this->__PVT____Vcp_cp_fence_pred_set.addSingleNamer(VlCovBinKind::KIND_NORMAL, "RW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_cov.sv", 25, 52);
    this->__PVT____Vcp_cp_fence_pred_set.addSingleNamer(VlCovBinKind::KIND_NORMAL, "I", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_cov.sv", 26, 12);
    this->__PVT____Vcp_cp_fence_pred_set.addSingleNamer(VlCovBinKind::KIND_NORMAL, "O", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_cov.sv", 26, 32);
    this->__PVT____Vcp_cp_fence_pred_set.addSingleNamer(VlCovBinKind::KIND_NORMAL, "IORW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_cov.sv", 26, 52);
    this->__PVT____Vcp_cp_fence_pred_set.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_fence");
    this->__PVT____Vcp_cp_fence_succ_set.init("cg_fence.cp_fence_succ_set", 1, 6);
    this->__PVT____Vcp_cp_fence_succ_set.addSingleNamer(VlCovBinKind::KIND_NORMAL, "R", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_cov.sv", 29, 12);
    this->__PVT____Vcp_cp_fence_succ_set.addSingleNamer(VlCovBinKind::KIND_NORMAL, "W", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_cov.sv", 29, 32);
    this->__PVT____Vcp_cp_fence_succ_set.addSingleNamer(VlCovBinKind::KIND_NORMAL, "RW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_cov.sv", 29, 52);
    this->__PVT____Vcp_cp_fence_succ_set.addSingleNamer(VlCovBinKind::KIND_NORMAL, "I", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_cov.sv", 30, 12);
    this->__PVT____Vcp_cp_fence_succ_set.addSingleNamer(VlCovBinKind::KIND_NORMAL, "O", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_cov.sv", 30, 32);
    this->__PVT____Vcp_cp_fence_succ_set.addSingleNamer(VlCovBinKind::KIND_NORMAL, "IORW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_cov.sv", 30, 52);
    this->__PVT____Vcp_cp_fence_succ_set.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_fence");
    this->__PVT____Vcp_cp_fencei_visibility.init("cg_fence.cp_fencei_visibility", 1, 2);
    this->__PVT____Vcp_cp_fencei_visibility.addSingleNamer(VlCovBinKind::KIND_NORMAL, "old_instruction_observed_before_fence", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_cov.sv", 33, 12);
    this->__PVT____Vcp_cp_fencei_visibility.addSingleNamer(VlCovBinKind::KIND_NORMAL, "new_instruction_observed_after_fence", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_cov.sv", 34, 12);
    this->__PVT____Vcp_cp_fencei_visibility.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_fence");
}

void Variane_testharness_fence_cov__03a__03acg_fence::__VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, CData/*0:0*/ is_fence, CData/*3:0*/ pred, CData/*3:0*/ succ, IData/*31:0*/ vis) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_fence_cov__03a__03acg_fence::__VnoInFunc_sample\n"); );
    // Body
    this->__PVT__is_fence = is_fence;
    this->__PVT__pred = pred;
    this->__PVT__succ = succ;
    this->__PVT__vis = vis;
    CData/*3:0*/ __VcpValue_cp_fence_pred_set;
    __VcpValue_cp_fence_pred_set = 0;
    __VcpValue_cp_fence_pred_set = this->__PVT__pred;
    CData/*0:0*/ __VcpIff_cp_fence_pred_set;
    __VcpIff_cp_fence_pred_set = 0;
    __VcpIff_cp_fence_pred_set = this->__PVT__is_fence;
    if (((IData)(__VcpIff_cp_fence_pred_set) & (2U 
                                                == (IData)(__VcpValue_cp_fence_pred_set)))) {
        this->__PVT____Vcp_cp_fence_pred_set.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_fence_pred_set) & (1U 
                                                == (IData)(__VcpValue_cp_fence_pred_set)))) {
        this->__PVT____Vcp_cp_fence_pred_set.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_fence_pred_set) & (3U 
                                                == (IData)(__VcpValue_cp_fence_pred_set)))) {
        this->__PVT____Vcp_cp_fence_pred_set.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_fence_pred_set) & (8U 
                                                == (IData)(__VcpValue_cp_fence_pred_set)))) {
        this->__PVT____Vcp_cp_fence_pred_set.incrementBin(3);
    }
    if (((IData)(__VcpIff_cp_fence_pred_set) & (4U 
                                                == (IData)(__VcpValue_cp_fence_pred_set)))) {
        this->__PVT____Vcp_cp_fence_pred_set.incrementBin(4);
    }
    if (((IData)(__VcpIff_cp_fence_pred_set) & (0x0fU 
                                                == (IData)(__VcpValue_cp_fence_pred_set)))) {
        this->__PVT____Vcp_cp_fence_pred_set.incrementBin(5);
    }
    CData/*3:0*/ __VcpValue_cp_fence_succ_set;
    __VcpValue_cp_fence_succ_set = 0;
    __VcpValue_cp_fence_succ_set = this->__PVT__succ;
    CData/*0:0*/ __VcpIff_cp_fence_succ_set;
    __VcpIff_cp_fence_succ_set = 0;
    __VcpIff_cp_fence_succ_set = this->__PVT__is_fence;
    if (((IData)(__VcpIff_cp_fence_succ_set) & (2U 
                                                == (IData)(__VcpValue_cp_fence_succ_set)))) {
        this->__PVT____Vcp_cp_fence_succ_set.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_fence_succ_set) & (1U 
                                                == (IData)(__VcpValue_cp_fence_succ_set)))) {
        this->__PVT____Vcp_cp_fence_succ_set.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_fence_succ_set) & (3U 
                                                == (IData)(__VcpValue_cp_fence_succ_set)))) {
        this->__PVT____Vcp_cp_fence_succ_set.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_fence_succ_set) & (8U 
                                                == (IData)(__VcpValue_cp_fence_succ_set)))) {
        this->__PVT____Vcp_cp_fence_succ_set.incrementBin(3);
    }
    if (((IData)(__VcpIff_cp_fence_succ_set) & (4U 
                                                == (IData)(__VcpValue_cp_fence_succ_set)))) {
        this->__PVT____Vcp_cp_fence_succ_set.incrementBin(4);
    }
    if (((IData)(__VcpIff_cp_fence_succ_set) & (0x0fU 
                                                == (IData)(__VcpValue_cp_fence_succ_set)))) {
        this->__PVT____Vcp_cp_fence_succ_set.incrementBin(5);
    }
    IData/*31:0*/ __VcpValue_cp_fencei_visibility;
    __VcpValue_cp_fencei_visibility = 0;
    __VcpValue_cp_fencei_visibility = this->__PVT__vis;
    if ((1U == __VcpValue_cp_fencei_visibility)) {
        this->__PVT____Vcp_cp_fencei_visibility.incrementBin(0);
    }
    if ((2U == __VcpValue_cp_fencei_visibility)) {
        this->__PVT____Vcp_cp_fencei_visibility.incrementBin(1);
    }
}

void Variane_testharness_fence_cov__03a__03acg_fence::__VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_fence_cov__03a__03acg_fence::__VnoInFunc_get_inst_coverage\n"); );
    // Body
    get_inst_coverage__Vfuncrtn = 0.0;
    double __Vcov = 0.0; double __Vtot = 0.0;
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_fence_pred_set.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_fence_succ_set.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_fencei_visibility.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    get_inst_coverage__Vfuncrtn = (__Vtot != 0.0) ? (100.0 * __Vcov / __Vtot) : 100.0;
}

void Variane_testharness_fence_cov__03a__03acg_fence::__VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_fence_cov__03a__03acg_fence::__VnoInFunc_set_inst_name\n"); );
}

void Variane_testharness_fence_cov__03a__03acg_fence::_ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_fence_cov__03a__03acg_fence::_ctor_var_reset\n"); );
    // Body
    (void)vlSymsp;  // Prevent unused variable warning
    __PVT__is_fence = 0;
    __PVT__pred = VL_SCOPED_RAND_RESET_I(4, 5301889438961647581ULL, 8938052166696173290ull);
    __PVT__succ = VL_SCOPED_RAND_RESET_I(4, 5301889438961647581ULL, 6682964232759002125ull);
    __PVT__vis = 0;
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
