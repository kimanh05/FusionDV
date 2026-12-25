// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_d_ext_cov__03a__03acg_d_ext_fma__Vclpkg::__VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_d_ext_cov__03a__03acg_d_ext_fma__Vclpkg::__VnoInFunc_get_coverage\n"); );
    // Body
    get_coverage__Vfuncrtn = 0.0;
}

void Variane_testharness_d_ext_cov__03a__03acg_d_ext_fma::init(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_d_ext_cov__03a__03acg_d_ext_fma::new\n"); );
    // Body
    _ctor_var_reset(vlSymsp);
    this->__PVT____Vcp_cp_d_fma_opcode.init("cg_d_ext_fma.cp_d_fma_opcode", 1, 4);
    this->__PVT____Vcp_cp_d_fma_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "FMADD_D", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 61, 12);
    this->__PVT____Vcp_cp_d_fma_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "FMSUB_D", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 61, 40);
    this->__PVT____Vcp_cp_d_fma_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "FNMSUB_D", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 62, 12);
    this->__PVT____Vcp_cp_d_fma_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "FNMADD_D", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 62, 42);
    this->__PVT____Vcp_cp_d_fma_opcode.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_d_ext_fma");
    this->__PVT____Vcp_cp_rounding_mode.init("cg_d_ext_fma.cp_rounding_mode", 1, 5);
    this->__PVT____Vcp_cp_rounding_mode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "RNE", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 65, 12);
    this->__PVT____Vcp_cp_rounding_mode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "RTZ", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 65, 31);
    this->__PVT____Vcp_cp_rounding_mode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "RDN", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 65, 50);
    this->__PVT____Vcp_cp_rounding_mode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "RUP", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 65, 69);
    this->__PVT____Vcp_cp_rounding_mode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "RMM", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 65, 88);
    this->__PVT____Vcp_cp_rounding_mode.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_d_ext_fma");
    this->__PVT____Vcp_cp_fused_discriminator.init("cg_d_ext_fma.cp_fused_discriminator", 1, 1);
    this->__PVT____Vcp_cp_fused_discriminator.addSingleNamer(VlCovBinKind::KIND_NORMAL, "case_where_fused_result_differs_from_mul_then_add", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 68, 12);
    this->__PVT____Vcp_cp_fused_discriminator.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_d_ext_fma");
}

void Variane_testharness_d_ext_cov__03a__03acg_d_ext_fma::__VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, SData/*8:0*/ mn, CData/*2:0*/ rm, CData/*0:0*/ disc) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_d_ext_cov__03a__03acg_d_ext_fma::__VnoInFunc_sample\n"); );
    // Body
    this->__PVT__mn = mn;
    this->__PVT__rm = rm;
    this->__PVT__disc = disc;
    SData/*8:0*/ __VcpValue_cp_d_fma_opcode;
    __VcpValue_cp_d_fma_opcode = 0;
    __VcpValue_cp_d_fma_opcode = this->__PVT__mn;
    if ((0x0084U == (IData)(__VcpValue_cp_d_fma_opcode))) {
        this->__PVT____Vcp_cp_d_fma_opcode.incrementBin(0);
    }
    if ((0x0085U == (IData)(__VcpValue_cp_d_fma_opcode))) {
        this->__PVT____Vcp_cp_d_fma_opcode.incrementBin(1);
    }
    if ((0x0086U == (IData)(__VcpValue_cp_d_fma_opcode))) {
        this->__PVT____Vcp_cp_d_fma_opcode.incrementBin(2);
    }
    if ((0x0087U == (IData)(__VcpValue_cp_d_fma_opcode))) {
        this->__PVT____Vcp_cp_d_fma_opcode.incrementBin(3);
    }
    CData/*2:0*/ __VcpValue_cp_rounding_mode;
    __VcpValue_cp_rounding_mode = 0;
    __VcpValue_cp_rounding_mode = this->__PVT__rm;
    CData/*0:0*/ __VcpIff_cp_rounding_mode;
    __VcpIff_cp_rounding_mode = 0;
    __VcpIff_cp_rounding_mode = ((0x0084U <= (IData)(this->__PVT__mn)) 
                                 & (0x0087U >= (IData)(this->__PVT__mn)));
    if (((IData)(__VcpIff_cp_rounding_mode) & (0U == (IData)(__VcpValue_cp_rounding_mode)))) {
        this->__PVT____Vcp_cp_rounding_mode.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_rounding_mode) & (1U == (IData)(__VcpValue_cp_rounding_mode)))) {
        this->__PVT____Vcp_cp_rounding_mode.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_rounding_mode) & (2U == (IData)(__VcpValue_cp_rounding_mode)))) {
        this->__PVT____Vcp_cp_rounding_mode.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_rounding_mode) & (3U == (IData)(__VcpValue_cp_rounding_mode)))) {
        this->__PVT____Vcp_cp_rounding_mode.incrementBin(3);
    }
    if (((IData)(__VcpIff_cp_rounding_mode) & (4U == (IData)(__VcpValue_cp_rounding_mode)))) {
        this->__PVT____Vcp_cp_rounding_mode.incrementBin(4);
    }
    CData/*0:0*/ __VcpValue_cp_fused_discriminator;
    __VcpValue_cp_fused_discriminator = 0;
    __VcpValue_cp_fused_discriminator = this->__PVT__disc;
    CData/*0:0*/ __VcpIff_cp_fused_discriminator;
    __VcpIff_cp_fused_discriminator = 0;
    __VcpIff_cp_fused_discriminator = ((0x0084U <= (IData)(this->__PVT__mn)) 
                                       & (0x0087U >= (IData)(this->__PVT__mn)));
    if (((IData)(__VcpIff_cp_fused_discriminator) & (IData)(__VcpValue_cp_fused_discriminator))) {
        this->__PVT____Vcp_cp_fused_discriminator.incrementBin(0);
    }
}

void Variane_testharness_d_ext_cov__03a__03acg_d_ext_fma::__VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_d_ext_cov__03a__03acg_d_ext_fma::__VnoInFunc_get_inst_coverage\n"); );
    // Body
    get_inst_coverage__Vfuncrtn = 0.0;
    double __Vcov = 0.0; double __Vtot = 0.0;
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_d_fma_opcode.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_rounding_mode.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_fused_discriminator.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    get_inst_coverage__Vfuncrtn = (__Vtot != 0.0) ? (100.0 * __Vcov / __Vtot) : 100.0;
}

void Variane_testharness_d_ext_cov__03a__03acg_d_ext_fma::__VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_d_ext_cov__03a__03acg_d_ext_fma::__VnoInFunc_set_inst_name\n"); );
}

void Variane_testharness_d_ext_cov__03a__03acg_d_ext_fma::_ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_d_ext_cov__03a__03acg_d_ext_fma::_ctor_var_reset\n"); );
    // Body
    (void)vlSymsp;  // Prevent unused variable warning
    __PVT__mn = VL_SCOPED_RAND_RESET_I(9, 11515276746835706682ULL, 7565872920418908903ull);
    __PVT__rm = VL_SCOPED_RAND_RESET_I(3, 11515276746835706682ULL, 15743700483485107ull);
    __PVT__disc = 0;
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
