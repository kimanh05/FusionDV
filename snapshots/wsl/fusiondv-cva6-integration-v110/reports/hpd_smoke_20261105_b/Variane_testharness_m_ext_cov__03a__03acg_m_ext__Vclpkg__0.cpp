// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_m_ext_cov__03a__03acg_m_ext__Vclpkg::__VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_m_ext_cov__03a__03acg_m_ext__Vclpkg::__VnoInFunc_get_coverage\n"); );
    // Body
    get_coverage__Vfuncrtn = 0.0;
}

void Variane_testharness_m_ext_cov__03a__03acg_m_ext::init(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_m_ext_cov__03a__03acg_m_ext::new\n"); );
    // Body
    _ctor_var_reset(vlSymsp);
    this->__PVT____Vcp_cp_mul_opcode.init("cg_m_ext.cp_mul_opcode", 1, 5);
    this->__PVT____Vcp_cp_mul_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "MUL", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/m_ext_cov.sv", 19, 12);
    this->__PVT____Vcp_cp_mul_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "MULH", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/m_ext_cov.sv", 19, 32);
    this->__PVT____Vcp_cp_mul_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "MULHU", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/m_ext_cov.sv", 19, 54);
    this->__PVT____Vcp_cp_mul_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "MULHSU", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/m_ext_cov.sv", 20, 12);
    this->__PVT____Vcp_cp_mul_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "MULW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/m_ext_cov.sv", 20, 38);
    this->__PVT____Vcp_cp_mul_opcode.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_m_ext");
    this->__PVT____Vcp_cp_operand_corner.init("cg_m_ext.cp_operand_corner", 1, 6);
    this->__PVT____Vcp_cp_operand_corner.addSingleNamer(VlCovBinKind::KIND_NORMAL, "zero", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/m_ext_cov.sv", 23, 12);
    this->__PVT____Vcp_cp_operand_corner.addSingleNamer(VlCovBinKind::KIND_NORMAL, "one", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/m_ext_cov.sv", 24, 12);
    this->__PVT____Vcp_cp_operand_corner.addSingleNamer(VlCovBinKind::KIND_NORMAL, "all_ones", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/m_ext_cov.sv", 25, 12);
    this->__PVT____Vcp_cp_operand_corner.addSingleNamer(VlCovBinKind::KIND_NORMAL, "min_signed", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/m_ext_cov.sv", 26, 12);
    this->__PVT____Vcp_cp_operand_corner.addSingleNamer(VlCovBinKind::KIND_NORMAL, "max_signed", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/m_ext_cov.sv", 27, 12);
    this->__PVT____Vcp_cp_operand_corner.addSingleNamer(VlCovBinKind::KIND_NORMAL, "other_legal", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/m_ext_cov.sv", 28, 12);
    this->__PVT____Vcp_cp_operand_corner.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_m_ext");
    this->__PVT____Vcp_cp_div_opcode.init("cg_m_ext.cp_div_opcode", 1, 8);
    this->__PVT____Vcp_cp_div_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "DIV", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/m_ext_cov.sv", 32, 12);
    this->__PVT____Vcp_cp_div_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "DIVU", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/m_ext_cov.sv", 32, 34);
    this->__PVT____Vcp_cp_div_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "REM", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/m_ext_cov.sv", 32, 58);
    this->__PVT____Vcp_cp_div_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "REMU", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/m_ext_cov.sv", 32, 80);
    this->__PVT____Vcp_cp_div_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "DIVW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/m_ext_cov.sv", 33, 12);
    this->__PVT____Vcp_cp_div_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "DIVUW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/m_ext_cov.sv", 33, 34);
    this->__PVT____Vcp_cp_div_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "REMW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/m_ext_cov.sv", 33, 58);
    this->__PVT____Vcp_cp_div_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "REMUW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/m_ext_cov.sv", 33, 80);
    this->__PVT____Vcp_cp_div_opcode.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_m_ext");
    this->__PVT____Vcp_cp_divisor_zero.init("cg_m_ext.cp_divisor_zero", 1, 2);
    this->__PVT____Vcp_cp_divisor_zero.addSingleNamer(VlCovBinKind::KIND_NORMAL, "divisor_nonzero", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/m_ext_cov.sv", 36, 12);
    this->__PVT____Vcp_cp_divisor_zero.addSingleNamer(VlCovBinKind::KIND_NORMAL, "divisor_zero", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/m_ext_cov.sv", 37, 12);
    this->__PVT____Vcp_cp_divisor_zero.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_m_ext");
    this->__PVT____Vcp_cp_signed_overflow_case.init("cg_m_ext.cp_signed_overflow_case", 1, 2);
    this->__PVT____Vcp_cp_signed_overflow_case.addSingleNamer(VlCovBinKind::KIND_NORMAL, "no_overflow", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/m_ext_cov.sv", 40, 12);
    this->__PVT____Vcp_cp_signed_overflow_case.addSingleNamer(VlCovBinKind::KIND_NORMAL, "signed_overflow", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/m_ext_cov.sv", 41, 12);
    this->__PVT____Vcp_cp_signed_overflow_case.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_m_ext");
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_div_opcode, &this->__PVT____Vcp_cp_divisor_zero}; this->__PVT____Vcx_cross_div_opcode_divisor_zero.init("cg_m_ext.cross_div_opcode_divisor_zero", 2, __Vcx_cps, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/m_ext_cov.sv", 45, 37); }
    this->__PVT____Vcx_cross_div_opcode_divisor_zero.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_m_ext");
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_div_opcode, &this->__PVT____Vcp_cp_signed_overflow_case}; this->__PVT____Vcx_cross_div_opcode_signed_overflow.init("cg_m_ext.cross_div_opcode_signed_overflow", 2, __Vcx_cps, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/m_ext_cov.sv", 46, 40); }
    this->__PVT____Vcx_cross_div_opcode_signed_overflow.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_m_ext");
}

void Variane_testharness_m_ext_cov__03a__03acg_m_ext::__VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, SData/*8:0*/ mn, CData/*2:0*/ ocls, CData/*0:0*/ ocls_v, CData/*0:0*/ divz, CData/*0:0*/ ovf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_m_ext_cov__03a__03acg_m_ext::__VnoInFunc_sample\n"); );
    // Body
    this->__PVT__mn = mn;
    this->__PVT__ocls = ocls;
    this->__PVT__ocls_v = ocls_v;
    this->__PVT__divz = divz;
    this->__PVT__ovf = ovf;
    SData/*8:0*/ __VcpValue_cp_mul_opcode;
    __VcpValue_cp_mul_opcode = 0;
    __VcpValue_cp_mul_opcode = this->__PVT__mn;
    if ((0x0041U == (IData)(__VcpValue_cp_mul_opcode))) {
        this->__PVT____Vcp_cp_mul_opcode.incrementBin(0);
    }
    if ((0x0042U == (IData)(__VcpValue_cp_mul_opcode))) {
        this->__PVT____Vcp_cp_mul_opcode.incrementBin(1);
    }
    if ((0x0044U == (IData)(__VcpValue_cp_mul_opcode))) {
        this->__PVT____Vcp_cp_mul_opcode.incrementBin(2);
    }
    if ((0x0043U == (IData)(__VcpValue_cp_mul_opcode))) {
        this->__PVT____Vcp_cp_mul_opcode.incrementBin(3);
    }
    if ((0x0049U == (IData)(__VcpValue_cp_mul_opcode))) {
        this->__PVT____Vcp_cp_mul_opcode.incrementBin(4);
    }
    CData/*2:0*/ __VcpValue_cp_operand_corner;
    __VcpValue_cp_operand_corner = 0;
    __VcpValue_cp_operand_corner = this->__PVT__ocls;
    CData/*0:0*/ __VcpIff_cp_operand_corner;
    __VcpIff_cp_operand_corner = 0;
    __VcpIff_cp_operand_corner = this->__PVT__ocls_v;
    if (((IData)(__VcpIff_cp_operand_corner) & (0U 
                                                == (IData)(__VcpValue_cp_operand_corner)))) {
        this->__PVT____Vcp_cp_operand_corner.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_operand_corner) & (1U 
                                                == (IData)(__VcpValue_cp_operand_corner)))) {
        this->__PVT____Vcp_cp_operand_corner.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_operand_corner) & (2U 
                                                == (IData)(__VcpValue_cp_operand_corner)))) {
        this->__PVT____Vcp_cp_operand_corner.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_operand_corner) & (3U 
                                                == (IData)(__VcpValue_cp_operand_corner)))) {
        this->__PVT____Vcp_cp_operand_corner.incrementBin(3);
    }
    if (((IData)(__VcpIff_cp_operand_corner) & (4U 
                                                == (IData)(__VcpValue_cp_operand_corner)))) {
        this->__PVT____Vcp_cp_operand_corner.incrementBin(4);
    }
    if (((IData)(__VcpIff_cp_operand_corner) & (5U 
                                                == (IData)(__VcpValue_cp_operand_corner)))) {
        this->__PVT____Vcp_cp_operand_corner.incrementBin(5);
    }
    SData/*8:0*/ __VcpValue_cp_div_opcode;
    __VcpValue_cp_div_opcode = 0;
    __VcpValue_cp_div_opcode = this->__PVT__mn;
    this->__PVT____Vcp_cp_div_opcode.clearHitList();
    if ((0x0045U == (IData)(__VcpValue_cp_div_opcode))) {
        this->__PVT____Vcp_cp_div_opcode.incrementBin(0);
    }
    if ((0x0046U == (IData)(__VcpValue_cp_div_opcode))) {
        this->__PVT____Vcp_cp_div_opcode.incrementBin(1);
    }
    if ((0x0047U == (IData)(__VcpValue_cp_div_opcode))) {
        this->__PVT____Vcp_cp_div_opcode.incrementBin(2);
    }
    if ((0x0048U == (IData)(__VcpValue_cp_div_opcode))) {
        this->__PVT____Vcp_cp_div_opcode.incrementBin(3);
    }
    if ((0x004aU == (IData)(__VcpValue_cp_div_opcode))) {
        this->__PVT____Vcp_cp_div_opcode.incrementBin(4);
    }
    if ((0x004bU == (IData)(__VcpValue_cp_div_opcode))) {
        this->__PVT____Vcp_cp_div_opcode.incrementBin(5);
    }
    if ((0x004cU == (IData)(__VcpValue_cp_div_opcode))) {
        this->__PVT____Vcp_cp_div_opcode.incrementBin(6);
    }
    if ((0x004dU == (IData)(__VcpValue_cp_div_opcode))) {
        this->__PVT____Vcp_cp_div_opcode.incrementBin(7);
    }
    CData/*0:0*/ __VcpValue_cp_divisor_zero;
    __VcpValue_cp_divisor_zero = 0;
    __VcpValue_cp_divisor_zero = this->__PVT__divz;
    CData/*0:0*/ __VcpIff_cp_divisor_zero;
    __VcpIff_cp_divisor_zero = 0;
    __VcpIff_cp_divisor_zero = (((0x0045U <= (IData)(this->__PVT__mn)) 
                                 & (0x0048U >= (IData)(this->__PVT__mn))) 
                                | ((0x004aU <= (IData)(this->__PVT__mn)) 
                                   & (0x004dU >= (IData)(this->__PVT__mn))));
    this->__PVT____Vcp_cp_divisor_zero.clearHitList();
    if (((IData)(__VcpIff_cp_divisor_zero) & (~ (IData)(__VcpValue_cp_divisor_zero)))) {
        this->__PVT____Vcp_cp_divisor_zero.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_divisor_zero) & (IData)(__VcpValue_cp_divisor_zero))) {
        this->__PVT____Vcp_cp_divisor_zero.incrementBin(1);
    }
    CData/*0:0*/ __VcpValue_cp_signed_overflow_case;
    __VcpValue_cp_signed_overflow_case = 0;
    __VcpValue_cp_signed_overflow_case = this->__PVT__ovf;
    CData/*0:0*/ __VcpIff_cp_signed_overflow_case;
    __VcpIff_cp_signed_overflow_case = 0;
    __VcpIff_cp_signed_overflow_case = ((((0x0045U 
                                           == (IData)(this->__PVT__mn)) 
                                          | (0x0047U 
                                             == (IData)(this->__PVT__mn))) 
                                         | (0x004aU 
                                            == (IData)(this->__PVT__mn))) 
                                        | (0x004cU 
                                           == (IData)(this->__PVT__mn)));
    this->__PVT____Vcp_cp_signed_overflow_case.clearHitList();
    if (((IData)(__VcpIff_cp_signed_overflow_case) 
         & (~ (IData)(__VcpValue_cp_signed_overflow_case)))) {
        this->__PVT____Vcp_cp_signed_overflow_case.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_signed_overflow_case) 
         & (IData)(__VcpValue_cp_signed_overflow_case))) {
        this->__PVT____Vcp_cp_signed_overflow_case.incrementBin(1);
    }
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_div_opcode, &this->__PVT____Vcp_cp_divisor_zero}; this->__PVT____Vcx_cross_div_opcode_divisor_zero.sample(__Vcx_cps); }
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_div_opcode, &this->__PVT____Vcp_cp_signed_overflow_case}; this->__PVT____Vcx_cross_div_opcode_signed_overflow.sample(__Vcx_cps); }
}

void Variane_testharness_m_ext_cov__03a__03acg_m_ext::__VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_m_ext_cov__03a__03acg_m_ext::__VnoInFunc_get_inst_coverage\n"); );
    // Body
    get_inst_coverage__Vfuncrtn = 0.0;
    double __Vcov = 0.0; double __Vtot = 0.0;
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_mul_opcode.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_operand_corner.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_div_opcode.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_divisor_zero.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_signed_overflow_case.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcx_cross_div_opcode_divisor_zero.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcx_cross_div_opcode_signed_overflow.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    get_inst_coverage__Vfuncrtn = (__Vtot != 0.0) ? (100.0 * __Vcov / __Vtot) : 100.0;
}

void Variane_testharness_m_ext_cov__03a__03acg_m_ext::__VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_m_ext_cov__03a__03acg_m_ext::__VnoInFunc_set_inst_name\n"); );
}

void Variane_testharness_m_ext_cov__03a__03acg_m_ext::_ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_m_ext_cov__03a__03acg_m_ext::_ctor_var_reset\n"); );
    // Body
    (void)vlSymsp;  // Prevent unused variable warning
    __PVT__mn = VL_SCOPED_RAND_RESET_I(9, 5117367233750067139ULL, 7565872920418908903ull);
    __PVT__ocls = VL_SCOPED_RAND_RESET_I(3, 5117367233750067139ULL, 16575908834384146534ull);
    __PVT__ocls_v = 0;
    __PVT__divz = 0;
    __PVT__ovf = 0;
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
