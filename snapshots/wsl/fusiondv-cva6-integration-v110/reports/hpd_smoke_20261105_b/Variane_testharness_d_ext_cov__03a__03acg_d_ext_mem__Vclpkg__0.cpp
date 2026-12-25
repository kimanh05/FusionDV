// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_d_ext_cov__03a__03acg_d_ext_mem__Vclpkg::__VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_d_ext_cov__03a__03acg_d_ext_mem__Vclpkg::__VnoInFunc_get_coverage\n"); );
    // Body
    get_coverage__Vfuncrtn = 0.0;
}

void Variane_testharness_d_ext_cov__03a__03acg_d_ext_mem::init(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_d_ext_cov__03a__03acg_d_ext_mem::new\n"); );
    // Body
    _ctor_var_reset(vlSymsp);
    this->__PVT____Vcp_cp_d_mem_opcode.init("cg_d_ext_mem.cp_d_mem_opcode", 1, 2);
    this->__PVT____Vcp_cp_d_mem_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "FLD", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 15, 12);
    this->__PVT____Vcp_cp_d_mem_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "FSD", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 16, 12);
    this->__PVT____Vcp_cp_d_mem_opcode.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_d_ext_mem");
    this->__PVT____Vcp_cp_f64_value_class.init("cg_d_ext_mem.cp_f64_value_class", 1, 8);
    this->__PVT____Vcp_cp_f64_value_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "pos_zero", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 19, 12);
    this->__PVT____Vcp_cp_f64_value_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "neg_zero", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 20, 12);
    this->__PVT____Vcp_cp_f64_value_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "pos_one", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 21, 12);
    this->__PVT____Vcp_cp_f64_value_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "neg_one", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 22, 12);
    this->__PVT____Vcp_cp_f64_value_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "pos_inf", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 23, 12);
    this->__PVT____Vcp_cp_f64_value_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "neg_inf", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 24, 12);
    this->__PVT____Vcp_cp_f64_value_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "qnan", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 25, 12);
    this->__PVT____Vcp_cp_f64_value_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "snan", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 26, 12);
    this->__PVT____Vcp_cp_f64_value_class.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_d_ext_mem");
}

void Variane_testharness_d_ext_cov__03a__03acg_d_ext_mem::__VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, SData/*8:0*/ mn, QData/*63:0*/ v) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_d_ext_cov__03a__03acg_d_ext_mem::__VnoInFunc_sample\n"); );
    // Body
    this->__PVT__mn = mn;
    this->__PVT__v = v;
    SData/*8:0*/ __VcpValue_cp_d_mem_opcode;
    __VcpValue_cp_d_mem_opcode = 0;
    __VcpValue_cp_d_mem_opcode = this->__PVT__mn;
    if ((0x0082U == (IData)(__VcpValue_cp_d_mem_opcode))) {
        this->__PVT____Vcp_cp_d_mem_opcode.incrementBin(0);
    }
    if ((0x0083U == (IData)(__VcpValue_cp_d_mem_opcode))) {
        this->__PVT____Vcp_cp_d_mem_opcode.incrementBin(1);
    }
    QData/*63:0*/ __VcpValue_cp_f64_value_class;
    __VcpValue_cp_f64_value_class = 0;
    __VcpValue_cp_f64_value_class = this->__PVT__v;
    CData/*0:0*/ __VcpIff_cp_f64_value_class;
    __VcpIff_cp_f64_value_class = 0;
    __VcpIff_cp_f64_value_class = ((0x0082U == (IData)(this->__PVT__mn)) 
                                   | (0x0083U == (IData)(this->__PVT__mn)));
    if (((IData)(__VcpIff_cp_f64_value_class) & (0ULL 
                                                 == __VcpValue_cp_f64_value_class))) {
        this->__PVT____Vcp_cp_f64_value_class.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_f64_value_class) & (0x8000000000000000ULL 
                                                 == __VcpValue_cp_f64_value_class))) {
        this->__PVT____Vcp_cp_f64_value_class.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_f64_value_class) & (0x3ff0000000000000ULL 
                                                 == __VcpValue_cp_f64_value_class))) {
        this->__PVT____Vcp_cp_f64_value_class.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_f64_value_class) & (0xbff0000000000000ULL 
                                                 == __VcpValue_cp_f64_value_class))) {
        this->__PVT____Vcp_cp_f64_value_class.incrementBin(3);
    }
    if (((IData)(__VcpIff_cp_f64_value_class) & (0x7ff0000000000000ULL 
                                                 == __VcpValue_cp_f64_value_class))) {
        this->__PVT____Vcp_cp_f64_value_class.incrementBin(4);
    }
    if (((IData)(__VcpIff_cp_f64_value_class) & (0xfff0000000000000ULL 
                                                 == __VcpValue_cp_f64_value_class))) {
        this->__PVT____Vcp_cp_f64_value_class.incrementBin(5);
    }
    if (((IData)(__VcpIff_cp_f64_value_class) & (0x7ff8000000000001ULL 
                                                 == __VcpValue_cp_f64_value_class))) {
        this->__PVT____Vcp_cp_f64_value_class.incrementBin(6);
    }
    if (((IData)(__VcpIff_cp_f64_value_class) & (0x7ff0000000000001ULL 
                                                 == __VcpValue_cp_f64_value_class))) {
        this->__PVT____Vcp_cp_f64_value_class.incrementBin(7);
    }
}

void Variane_testharness_d_ext_cov__03a__03acg_d_ext_mem::__VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_d_ext_cov__03a__03acg_d_ext_mem::__VnoInFunc_get_inst_coverage\n"); );
    // Body
    get_inst_coverage__Vfuncrtn = 0.0;
    double __Vcov = 0.0; double __Vtot = 0.0;
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_d_mem_opcode.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_f64_value_class.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    get_inst_coverage__Vfuncrtn = (__Vtot != 0.0) ? (100.0 * __Vcov / __Vtot) : 100.0;
}

void Variane_testharness_d_ext_cov__03a__03acg_d_ext_mem::__VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_d_ext_cov__03a__03acg_d_ext_mem::__VnoInFunc_set_inst_name\n"); );
}

void Variane_testharness_d_ext_cov__03a__03acg_d_ext_mem::_ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_d_ext_cov__03a__03acg_d_ext_mem::_ctor_var_reset\n"); );
    // Body
    (void)vlSymsp;  // Prevent unused variable warning
    __PVT__mn = VL_SCOPED_RAND_RESET_I(9, 17672376261278157328ULL, 7565872920418908903ull);
    __PVT__v = VL_SCOPED_RAND_RESET_Q(64, 17672376261278157328ULL, 260667111241363922ull);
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
