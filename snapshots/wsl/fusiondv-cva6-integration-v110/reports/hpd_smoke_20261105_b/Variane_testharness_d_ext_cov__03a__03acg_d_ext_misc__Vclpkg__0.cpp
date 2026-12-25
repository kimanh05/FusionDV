// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_d_ext_cov__03a__03acg_d_ext_misc__Vclpkg::__VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_d_ext_cov__03a__03acg_d_ext_misc__Vclpkg::__VnoInFunc_get_coverage\n"); );
    // Body
    get_coverage__Vfuncrtn = 0.0;
}

void Variane_testharness_d_ext_cov__03a__03acg_d_ext_misc::init(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_d_ext_cov__03a__03acg_d_ext_misc::new\n"); );
    // Body
    _ctor_var_reset(vlSymsp);
    this->__PVT____Vcp_cp_d_misc_opcode.init("cg_d_ext_misc.cp_d_misc_opcode", 1, 9);
    this->__PVT____Vcp_cp_d_misc_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "FEQ_D", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 76, 12);
    this->__PVT____Vcp_cp_d_misc_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "FLT_D", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 76, 36);
    this->__PVT____Vcp_cp_d_misc_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "FLE_D", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 76, 60);
    this->__PVT____Vcp_cp_d_misc_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "FCLASS_D", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 77, 12);
    this->__PVT____Vcp_cp_d_misc_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "FMIN_D", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 77, 42);
    this->__PVT____Vcp_cp_d_misc_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "FMAX_D", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 77, 68);
    this->__PVT____Vcp_cp_d_misc_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "FSGNJ_D", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 78, 12);
    this->__PVT____Vcp_cp_d_misc_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "FSGNJN_D", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 78, 40);
    this->__PVT____Vcp_cp_d_misc_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "FSGNJX_D", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 78, 70);
    this->__PVT____Vcp_cp_d_misc_opcode.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_d_ext_misc");
    this->__PVT____Vcp_cp_f64_special_class.init("cg_d_ext_misc.cp_f64_special_class", 1, 7);
    this->__PVT____Vcp_cp_f64_special_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "pos_zero", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 81, 12);
    this->__PVT____Vcp_cp_f64_special_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "neg_zero", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 81, 43);
    this->__PVT____Vcp_cp_f64_special_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "pos_inf", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 82, 12);
    this->__PVT____Vcp_cp_f64_special_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "neg_inf", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 82, 43);
    this->__PVT____Vcp_cp_f64_special_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "qnan", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 83, 12);
    this->__PVT____Vcp_cp_f64_special_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "snan", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 83, 43);
    this->__PVT____Vcp_cp_f64_special_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "finite_nonzero", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 84, 12);
    this->__PVT____Vcp_cp_f64_special_class.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_d_ext_misc");
}

void Variane_testharness_d_ext_cov__03a__03acg_d_ext_misc::__VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, SData/*8:0*/ mn, CData/*3:0*/ cls, CData/*0:0*/ cls_v) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_d_ext_cov__03a__03acg_d_ext_misc::__VnoInFunc_sample\n"); );
    // Body
    this->__PVT__mn = mn;
    this->__PVT__cls = cls;
    this->__PVT__cls_v = cls_v;
    SData/*8:0*/ __VcpValue_cp_d_misc_opcode;
    __VcpValue_cp_d_misc_opcode = 0;
    __VcpValue_cp_d_misc_opcode = this->__PVT__mn;
    if ((0x0094U == (IData)(__VcpValue_cp_d_misc_opcode))) {
        this->__PVT____Vcp_cp_d_misc_opcode.incrementBin(0);
    }
    if ((0x0095U == (IData)(__VcpValue_cp_d_misc_opcode))) {
        this->__PVT____Vcp_cp_d_misc_opcode.incrementBin(1);
    }
    if ((0x0096U == (IData)(__VcpValue_cp_d_misc_opcode))) {
        this->__PVT____Vcp_cp_d_misc_opcode.incrementBin(2);
    }
    if ((0x0097U == (IData)(__VcpValue_cp_d_misc_opcode))) {
        this->__PVT____Vcp_cp_d_misc_opcode.incrementBin(3);
    }
    if ((0x0090U == (IData)(__VcpValue_cp_d_misc_opcode))) {
        this->__PVT____Vcp_cp_d_misc_opcode.incrementBin(4);
    }
    if ((0x0091U == (IData)(__VcpValue_cp_d_misc_opcode))) {
        this->__PVT____Vcp_cp_d_misc_opcode.incrementBin(5);
    }
    if ((0x008dU == (IData)(__VcpValue_cp_d_misc_opcode))) {
        this->__PVT____Vcp_cp_d_misc_opcode.incrementBin(6);
    }
    if ((0x008eU == (IData)(__VcpValue_cp_d_misc_opcode))) {
        this->__PVT____Vcp_cp_d_misc_opcode.incrementBin(7);
    }
    if ((0x008fU == (IData)(__VcpValue_cp_d_misc_opcode))) {
        this->__PVT____Vcp_cp_d_misc_opcode.incrementBin(8);
    }
    CData/*3:0*/ __VcpValue_cp_f64_special_class;
    __VcpValue_cp_f64_special_class = 0;
    __VcpValue_cp_f64_special_class = this->__PVT__cls;
    CData/*0:0*/ __VcpIff_cp_f64_special_class;
    __VcpIff_cp_f64_special_class = 0;
    __VcpIff_cp_f64_special_class = this->__PVT__cls_v;
    if (((IData)(__VcpIff_cp_f64_special_class) & (0U 
                                                   == (IData)(__VcpValue_cp_f64_special_class)))) {
        this->__PVT____Vcp_cp_f64_special_class.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_f64_special_class) & (1U 
                                                   == (IData)(__VcpValue_cp_f64_special_class)))) {
        this->__PVT____Vcp_cp_f64_special_class.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_f64_special_class) & (4U 
                                                   == (IData)(__VcpValue_cp_f64_special_class)))) {
        this->__PVT____Vcp_cp_f64_special_class.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_f64_special_class) & (5U 
                                                   == (IData)(__VcpValue_cp_f64_special_class)))) {
        this->__PVT____Vcp_cp_f64_special_class.incrementBin(3);
    }
    if (((IData)(__VcpIff_cp_f64_special_class) & (6U 
                                                   == (IData)(__VcpValue_cp_f64_special_class)))) {
        this->__PVT____Vcp_cp_f64_special_class.incrementBin(4);
    }
    if (((IData)(__VcpIff_cp_f64_special_class) & (7U 
                                                   == (IData)(__VcpValue_cp_f64_special_class)))) {
        this->__PVT____Vcp_cp_f64_special_class.incrementBin(5);
    }
    if (((IData)(__VcpIff_cp_f64_special_class) & (
                                                   ((((2U 
                                                       == (IData)(__VcpValue_cp_f64_special_class)) 
                                                      | (3U 
                                                         == (IData)(__VcpValue_cp_f64_special_class))) 
                                                     | (8U 
                                                        == (IData)(__VcpValue_cp_f64_special_class))) 
                                                    | (9U 
                                                       == (IData)(__VcpValue_cp_f64_special_class))) 
                                                   | (0x0aU 
                                                      == (IData)(__VcpValue_cp_f64_special_class))))) {
        this->__PVT____Vcp_cp_f64_special_class.incrementBin(6);
    }
}

void Variane_testharness_d_ext_cov__03a__03acg_d_ext_misc::__VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_d_ext_cov__03a__03acg_d_ext_misc::__VnoInFunc_get_inst_coverage\n"); );
    // Body
    get_inst_coverage__Vfuncrtn = 0.0;
    double __Vcov = 0.0; double __Vtot = 0.0;
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_d_misc_opcode.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_f64_special_class.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    get_inst_coverage__Vfuncrtn = (__Vtot != 0.0) ? (100.0 * __Vcov / __Vtot) : 100.0;
}

void Variane_testharness_d_ext_cov__03a__03acg_d_ext_misc::__VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_d_ext_cov__03a__03acg_d_ext_misc::__VnoInFunc_set_inst_name\n"); );
}

void Variane_testharness_d_ext_cov__03a__03acg_d_ext_misc::_ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_d_ext_cov__03a__03acg_d_ext_misc::_ctor_var_reset\n"); );
    // Body
    (void)vlSymsp;  // Prevent unused variable warning
    __PVT__mn = VL_SCOPED_RAND_RESET_I(9, 13510689757132126726ULL, 7565872920418908903ull);
    __PVT__cls = VL_SCOPED_RAND_RESET_I(4, 13510689757132126726ULL, 10649989214444378040ull);
    __PVT__cls_v = 0;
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
