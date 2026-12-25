// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_reset_boot_cov__03a__03acg_reset_boot__Vclpkg::__VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_reset_boot_cov__03a__03acg_reset_boot__Vclpkg::__VnoInFunc_get_coverage\n"); );
    // Body
    get_coverage__Vfuncrtn = 0.0;
}

void Variane_testharness_reset_boot_cov__03a__03acg_reset_boot::init(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_reset_boot_cov__03a__03acg_reset_boot::new\n"); );
    // Body
    _ctor_var_reset(vlSymsp);
    this->__PVT____Vcp_cp_first_pc.init("cg_reset_boot.cp_first_pc", 1, 1);
    this->__PVT____Vcp_cp_first_pc.addSingleNamer(VlCovBinKind::KIND_NORMAL, "boot_addr", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/reset_boot_cov.sv", 18, 12);
    this->__PVT____Vcp_cp_first_pc.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_reset_boot");
    this->__PVT____Vcp_cp_reset_priv.init("cg_reset_boot.cp_reset_priv", 1, 1);
    this->__PVT____Vcp_cp_reset_priv.addSingleNamer(VlCovBinKind::KIND_NORMAL, "M", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/reset_boot_cov.sv", 21, 12);
    this->__PVT____Vcp_cp_reset_priv.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_reset_boot");
    this->__PVT____Vcp_cp_reset_satp.init("cg_reset_boot.cp_reset_satp", 1, 1);
    this->__PVT____Vcp_cp_reset_satp.addSingleNamer(VlCovBinKind::KIND_NORMAL, "Bare", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/reset_boot_cov.sv", 24, 12);
    this->__PVT____Vcp_cp_reset_satp.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_reset_boot");
    this->__PVT____Vcp_cp_reset_mtvec.init("cg_reset_boot.cp_reset_mtvec", 1, 1);
    this->__PVT____Vcp_cp_reset_mtvec.addSingleNamer(VlCovBinKind::KIND_NORMAL, "boot_addr_plus_0x40", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/reset_boot_cov.sv", 27, 12);
    this->__PVT____Vcp_cp_reset_mtvec.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_reset_boot");
}

void Variane_testharness_reset_boot_cov__03a__03acg_reset_boot::__VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, CData/*0:0*/ pc_is_boot, CData/*1:0*/ priv, QData/*63:0*/ satp, CData/*0:0*/ mtvec_ok) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_reset_boot_cov__03a__03acg_reset_boot::__VnoInFunc_sample\n"); );
    // Body
    this->__PVT__pc_is_boot = pc_is_boot;
    this->__PVT__priv = priv;
    this->__PVT__satp = satp;
    this->__PVT__mtvec_ok = mtvec_ok;
    CData/*0:0*/ __VcpValue_cp_first_pc;
    __VcpValue_cp_first_pc = 0;
    __VcpValue_cp_first_pc = this->__PVT__pc_is_boot;
    if (__VcpValue_cp_first_pc) {
        this->__PVT____Vcp_cp_first_pc.incrementBin(0);
    }
    CData/*1:0*/ __VcpValue_cp_reset_priv;
    __VcpValue_cp_reset_priv = 0;
    __VcpValue_cp_reset_priv = this->__PVT__priv;
    if ((3U == (IData)(__VcpValue_cp_reset_priv))) {
        this->__PVT____Vcp_cp_reset_priv.incrementBin(0);
    }
    CData/*0:0*/ __VcpValue_cp_reset_satp;
    __VcpValue_cp_reset_satp = 0;
    __VcpValue_cp_reset_satp = (0ULL == this->__PVT__satp);
    if (__VcpValue_cp_reset_satp) {
        this->__PVT____Vcp_cp_reset_satp.incrementBin(0);
    }
    CData/*0:0*/ __VcpValue_cp_reset_mtvec;
    __VcpValue_cp_reset_mtvec = 0;
    __VcpValue_cp_reset_mtvec = this->__PVT__mtvec_ok;
    if (__VcpValue_cp_reset_mtvec) {
        this->__PVT____Vcp_cp_reset_mtvec.incrementBin(0);
    }
}

void Variane_testharness_reset_boot_cov__03a__03acg_reset_boot::__VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_reset_boot_cov__03a__03acg_reset_boot::__VnoInFunc_get_inst_coverage\n"); );
    // Body
    get_inst_coverage__Vfuncrtn = 0.0;
    double __Vcov = 0.0; double __Vtot = 0.0;
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_first_pc.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_reset_priv.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_reset_satp.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_reset_mtvec.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    get_inst_coverage__Vfuncrtn = (__Vtot != 0.0) ? (100.0 * __Vcov / __Vtot) : 100.0;
}

void Variane_testharness_reset_boot_cov__03a__03acg_reset_boot::__VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_reset_boot_cov__03a__03acg_reset_boot::__VnoInFunc_set_inst_name\n"); );
}

void Variane_testharness_reset_boot_cov__03a__03acg_reset_boot::_ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_reset_boot_cov__03a__03acg_reset_boot::_ctor_var_reset\n"); );
    // Body
    (void)vlSymsp;  // Prevent unused variable warning
    __PVT__pc_is_boot = 0;
    __PVT__priv = VL_SCOPED_RAND_RESET_I(2, 9495650694531748153ULL, 17847510486966093043ull);
    __PVT__satp = VL_SCOPED_RAND_RESET_Q(64, 9495650694531748153ULL, 4999509015736440144ull);
    __PVT__mtvec_ok = 0;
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
