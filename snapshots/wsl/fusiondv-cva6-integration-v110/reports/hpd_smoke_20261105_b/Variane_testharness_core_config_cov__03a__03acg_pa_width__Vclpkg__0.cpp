// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_core_config_cov__03a__03acg_pa_width__Vclpkg::__VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_core_config_cov__03a__03acg_pa_width__Vclpkg::__VnoInFunc_get_coverage\n"); );
    // Body
    get_coverage__Vfuncrtn = 0.0;
}

void Variane_testharness_core_config_cov__03a__03acg_pa_width::init(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_core_config_cov__03a__03acg_pa_width::new\n"); );
    // Body
    _ctor_var_reset(vlSymsp);
    this->__PVT____Vcp_cp_pmpaddr_write_class.init("cg_pa_width.cp_pmpaddr_write_class", 1, 3);
    this->__PVT____Vcp_cp_pmpaddr_write_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "low_supported_bit", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/core_config_cov.sv", 40, 21);
    this->__PVT____Vcp_cp_pmpaddr_write_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "high_supported_bit", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/core_config_cov.sv", 41, 21);
    this->__PVT____Vcp_cp_pmpaddr_write_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "unsupported_high_bit", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/core_config_cov.sv", 42, 21);
    this->__PVT____Vcp_cp_pmpaddr_write_class.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_pa_width");
    this->__PVT____Vcp_cp_pmpaddr_readback_class.init("cg_pa_width.cp_pmpaddr_readback_class", 1, 2);
    this->__PVT____Vcp_cp_pmpaddr_readback_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "supported_bit_kept", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/core_config_cov.sv", 45, 21);
    this->__PVT____Vcp_cp_pmpaddr_readback_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "unsupported_bit_discarded", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/core_config_cov.sv", 46, 21);
    this->__PVT____Vcp_cp_pmpaddr_readback_class.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_pa_width");
}

void Variane_testharness_core_config_cov__03a__03acg_pa_width::__VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, CData/*2:0*/ wcls, CData/*0:0*/ wcls_v, CData/*1:0*/ rbcls, CData/*0:0*/ rb_v) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_core_config_cov__03a__03acg_pa_width::__VnoInFunc_sample\n"); );
    // Body
    this->__PVT__wcls = wcls;
    this->__PVT__wcls_v = wcls_v;
    this->__PVT__rbcls = rbcls;
    this->__PVT__rb_v = rb_v;
    CData/*2:0*/ __VcpValue_cp_pmpaddr_write_class;
    __VcpValue_cp_pmpaddr_write_class = 0;
    __VcpValue_cp_pmpaddr_write_class = this->__PVT__wcls;
    CData/*0:0*/ __VcpIff_cp_pmpaddr_write_class;
    __VcpIff_cp_pmpaddr_write_class = 0;
    __VcpIff_cp_pmpaddr_write_class = this->__PVT__wcls_v;
    if (((IData)(__VcpIff_cp_pmpaddr_write_class) & (IData)(__VcpValue_cp_pmpaddr_write_class))) {
        this->__PVT____Vcp_cp_pmpaddr_write_class.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_pmpaddr_write_class) & 
         ((IData)(__VcpValue_cp_pmpaddr_write_class) 
          >> 1U))) {
        this->__PVT____Vcp_cp_pmpaddr_write_class.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_pmpaddr_write_class) & 
         ((IData)(__VcpValue_cp_pmpaddr_write_class) 
          >> 2U))) {
        this->__PVT____Vcp_cp_pmpaddr_write_class.incrementBin(2);
    }
    CData/*1:0*/ __VcpValue_cp_pmpaddr_readback_class;
    __VcpValue_cp_pmpaddr_readback_class = 0;
    __VcpValue_cp_pmpaddr_readback_class = this->__PVT__rbcls;
    CData/*0:0*/ __VcpIff_cp_pmpaddr_readback_class;
    __VcpIff_cp_pmpaddr_readback_class = 0;
    __VcpIff_cp_pmpaddr_readback_class = this->__PVT__rb_v;
    if (((IData)(__VcpIff_cp_pmpaddr_readback_class) 
         & (IData)(__VcpValue_cp_pmpaddr_readback_class))) {
        this->__PVT____Vcp_cp_pmpaddr_readback_class.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_pmpaddr_readback_class) 
         & ((IData)(__VcpValue_cp_pmpaddr_readback_class) 
            >> 1U))) {
        this->__PVT____Vcp_cp_pmpaddr_readback_class.incrementBin(1);
    }
}

void Variane_testharness_core_config_cov__03a__03acg_pa_width::__VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_core_config_cov__03a__03acg_pa_width::__VnoInFunc_get_inst_coverage\n"); );
    // Body
    get_inst_coverage__Vfuncrtn = 0.0;
    double __Vcov = 0.0; double __Vtot = 0.0;
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_pmpaddr_write_class.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_pmpaddr_readback_class.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    get_inst_coverage__Vfuncrtn = (__Vtot != 0.0) ? (100.0 * __Vcov / __Vtot) : 100.0;
}

void Variane_testharness_core_config_cov__03a__03acg_pa_width::__VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_core_config_cov__03a__03acg_pa_width::__VnoInFunc_set_inst_name\n"); );
}

void Variane_testharness_core_config_cov__03a__03acg_pa_width::_ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_core_config_cov__03a__03acg_pa_width::_ctor_var_reset\n"); );
    // Body
    (void)vlSymsp;  // Prevent unused variable warning
    __PVT__wcls = VL_SCOPED_RAND_RESET_I(3, 15839247318970452429ULL, 7699589818728219784ull);
    __PVT__wcls_v = VL_SCOPED_RAND_RESET_I(1, 15839247318970452429ULL, 16790861769279177189ull);
    __PVT__rbcls = VL_SCOPED_RAND_RESET_I(2, 15839247318970452429ULL, 13310009837750764897ull);
    __PVT__rb_v = VL_SCOPED_RAND_RESET_I(1, 15839247318970452429ULL, 14462865090878161592ull);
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
