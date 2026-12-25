// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_fp_ctrl_cov__03a__03acg_fp_ctrl__Vclpkg::__VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_fp_ctrl_cov__03a__03acg_fp_ctrl__Vclpkg::__VnoInFunc_get_coverage\n"); );
    // Body
    get_coverage__Vfuncrtn = 0.0;
}

void Variane_testharness_fp_ctrl_cov__03a__03acg_fp_ctrl::init(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_fp_ctrl_cov__03a__03acg_fp_ctrl::new\n"); );
    // Body
    _ctor_var_reset(vlSymsp);
    this->__PVT____Vcp_cp_fs_state.init("cg_fp_ctrl.cp_fs_state", 1, 4);
    this->__PVT____Vcp_cp_fs_state.addSingleNamer(VlCovBinKind::KIND_NORMAL, "Off", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv", 28, 12);
    this->__PVT____Vcp_cp_fs_state.addSingleNamer(VlCovBinKind::KIND_NORMAL, "Initial", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv", 28, 37);
    this->__PVT____Vcp_cp_fs_state.addSingleNamer(VlCovBinKind::KIND_NORMAL, "Clean", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv", 29, 12);
    this->__PVT____Vcp_cp_fs_state.addSingleNamer(VlCovBinKind::KIND_NORMAL, "Dirty", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv", 29, 41);
    this->__PVT____Vcp_cp_fs_state.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_fp_ctrl");
    this->__PVT____Vcp_cp_fp_csr.init("cg_fp_ctrl.cp_fp_csr", 1, 4);
    this->__PVT____Vcp_cp_fp_csr.addSingleNamer(VlCovBinKind::KIND_NORMAL, "fflags", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv", 32, 12);
    this->__PVT____Vcp_cp_fp_csr.addSingleNamer(VlCovBinKind::KIND_NORMAL, "frm", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv", 32, 37);
    this->__PVT____Vcp_cp_fp_csr.addSingleNamer(VlCovBinKind::KIND_NORMAL, "fcsr", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv", 32, 59);
    this->__PVT____Vcp_cp_fp_csr.addSingleNamer(VlCovBinKind::KIND_NORMAL, "ftran", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv", 32, 82);
    this->__PVT____Vcp_cp_fp_csr.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_fp_ctrl");
    this->__PVT____Vcp_cp_alias_direction.init("cg_fp_ctrl.cp_alias_direction", 1, 4);
    this->__PVT____Vcp_cp_alias_direction.addSingleNamer(VlCovBinKind::KIND_NORMAL, "fflags_to_fcsr", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv", 35, 12);
    this->__PVT____Vcp_cp_alias_direction.addSingleNamer(VlCovBinKind::KIND_NORMAL, "frm_to_fcsr", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv", 36, 12);
    this->__PVT____Vcp_cp_alias_direction.addSingleNamer(VlCovBinKind::KIND_NORMAL, "fcsr_to_fflags", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv", 37, 12);
    this->__PVT____Vcp_cp_alias_direction.addSingleNamer(VlCovBinKind::KIND_NORMAL, "fcsr_to_frm", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv", 38, 12);
    this->__PVT____Vcp_cp_alias_direction.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_fp_ctrl");
    this->__PVT____Vcp_cp_rm.init("cg_fp_ctrl.cp_rm", 1, 5);
    this->__PVT____Vcp_cp_rm.addSingleNamer(VlCovBinKind::KIND_NORMAL, "RNE", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv", 41, 12);
    this->__PVT____Vcp_cp_rm.addSingleNamer(VlCovBinKind::KIND_NORMAL, "RTZ", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv", 41, 31);
    this->__PVT____Vcp_cp_rm.addSingleNamer(VlCovBinKind::KIND_NORMAL, "RDN", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv", 41, 50);
    this->__PVT____Vcp_cp_rm.addSingleNamer(VlCovBinKind::KIND_NORMAL, "RUP", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv", 41, 69);
    this->__PVT____Vcp_cp_rm.addSingleNamer(VlCovBinKind::KIND_NORMAL, "RMM", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv", 41, 88);
    this->__PVT____Vcp_cp_rm.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_fp_ctrl");
    this->__PVT____Vcp_cp_fflags.init("cg_fp_ctrl.cp_fflags", 1, 6);
    this->__PVT____Vcp_cp_fflags.addSingleNamer(VlCovBinKind::KIND_NORMAL, "NV", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv", 44, 21);
    this->__PVT____Vcp_cp_fflags.addSingleNamer(VlCovBinKind::KIND_NORMAL, "DZ", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv", 45, 21);
    this->__PVT____Vcp_cp_fflags.addSingleNamer(VlCovBinKind::KIND_NORMAL, "OF", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv", 46, 21);
    this->__PVT____Vcp_cp_fflags.addSingleNamer(VlCovBinKind::KIND_NORMAL, "UF", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv", 47, 21);
    this->__PVT____Vcp_cp_fflags.addSingleNamer(VlCovBinKind::KIND_NORMAL, "NX", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv", 48, 21);
    this->__PVT____Vcp_cp_fflags.addSingleNamer(VlCovBinKind::KIND_NORMAL, "none", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv", 49, 21);
    this->__PVT____Vcp_cp_fflags.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_fp_ctrl");
    this->__PVT____Vcp_cp_ftran_pattern.init("cg_fp_ctrl.cp_ftran_pattern", 1, 9);
    this->__PVT____Vcp_cp_ftran_pattern.addSingleNamer(VlCovBinKind::KIND_NORMAL, "pattern_0x00", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv", 52, 12);
    this->__PVT____Vcp_cp_ftran_pattern.addSingleNamer(VlCovBinKind::KIND_NORMAL, "pattern_0x7F", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv", 53, 12);
    this->__PVT____Vcp_cp_ftran_pattern.addArrayNamer(VlCovBinKind::KIND_NORMAL, 7, "walking_1_over_bits0_to6", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv", 54, 12);
    this->__PVT____Vcp_cp_ftran_pattern.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_fp_ctrl");
    this->__PVT____Vcp_cp_fs_off_access.init("cg_fp_ctrl.cp_fs_off_access", 1, 1);
    this->__PVT____Vcp_cp_fs_off_access.addSingleNamer(VlCovBinKind::KIND_NORMAL, "FS_Off_access_IllegalInstruction", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv", 58, 12);
    this->__PVT____Vcp_cp_fs_off_access.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_fp_ctrl");
}

void Variane_testharness_fp_ctrl_cov__03a__03acg_fp_ctrl::__VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, CData/*1:0*/ fs, CData/*0:0*/ fs_v, SData/*11:0*/ csr, CData/*0:0*/ csr_v, CData/*2:0*/ al, CData/*2:0*/ rm, CData/*0:0*/ rm_v, CData/*4:0*/ ff, CData/*0:0*/ ff_v, IData/*31:0*/ ftc, CData/*0:0*/ ft_v, CData/*0:0*/ off_illegal) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_fp_ctrl_cov__03a__03acg_fp_ctrl::__VnoInFunc_sample\n"); );
    // Body
    this->__PVT__fs = fs;
    this->__PVT__fs_v = fs_v;
    this->__PVT__csr = csr;
    this->__PVT__csr_v = csr_v;
    this->__PVT__al = al;
    this->__PVT__rm = rm;
    this->__PVT__rm_v = rm_v;
    this->__PVT__ff = ff;
    this->__PVT__ff_v = ff_v;
    this->__PVT__ftc = ftc;
    this->__PVT__ft_v = ft_v;
    this->__PVT__off_illegal = off_illegal;
    CData/*1:0*/ __VcpValue_cp_fs_state;
    __VcpValue_cp_fs_state = 0;
    __VcpValue_cp_fs_state = this->__PVT__fs;
    CData/*0:0*/ __VcpIff_cp_fs_state;
    __VcpIff_cp_fs_state = 0;
    __VcpIff_cp_fs_state = this->__PVT__fs_v;
    if (((IData)(__VcpIff_cp_fs_state) & (0U == (IData)(__VcpValue_cp_fs_state)))) {
        this->__PVT____Vcp_cp_fs_state.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_fs_state) & (1U == (IData)(__VcpValue_cp_fs_state)))) {
        this->__PVT____Vcp_cp_fs_state.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_fs_state) & (2U == (IData)(__VcpValue_cp_fs_state)))) {
        this->__PVT____Vcp_cp_fs_state.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_fs_state) & (3U == (IData)(__VcpValue_cp_fs_state)))) {
        this->__PVT____Vcp_cp_fs_state.incrementBin(3);
    }
    SData/*11:0*/ __VcpValue_cp_fp_csr;
    __VcpValue_cp_fp_csr = 0;
    __VcpValue_cp_fp_csr = this->__PVT__csr;
    CData/*0:0*/ __VcpIff_cp_fp_csr;
    __VcpIff_cp_fp_csr = 0;
    __VcpIff_cp_fp_csr = this->__PVT__csr_v;
    if (((IData)(__VcpIff_cp_fp_csr) & (1U == (IData)(__VcpValue_cp_fp_csr)))) {
        this->__PVT____Vcp_cp_fp_csr.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_fp_csr) & (2U == (IData)(__VcpValue_cp_fp_csr)))) {
        this->__PVT____Vcp_cp_fp_csr.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_fp_csr) & (3U == (IData)(__VcpValue_cp_fp_csr)))) {
        this->__PVT____Vcp_cp_fp_csr.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_fp_csr) & (0x0800U == (IData)(__VcpValue_cp_fp_csr)))) {
        this->__PVT____Vcp_cp_fp_csr.incrementBin(3);
    }
    CData/*2:0*/ __VcpValue_cp_alias_direction;
    __VcpValue_cp_alias_direction = 0;
    __VcpValue_cp_alias_direction = this->__PVT__al;
    if ((0U == (IData)(__VcpValue_cp_alias_direction))) {
        this->__PVT____Vcp_cp_alias_direction.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_alias_direction))) {
        this->__PVT____Vcp_cp_alias_direction.incrementBin(1);
    }
    if ((2U == (IData)(__VcpValue_cp_alias_direction))) {
        this->__PVT____Vcp_cp_alias_direction.incrementBin(2);
    }
    if ((3U == (IData)(__VcpValue_cp_alias_direction))) {
        this->__PVT____Vcp_cp_alias_direction.incrementBin(3);
    }
    CData/*2:0*/ __VcpValue_cp_rm;
    __VcpValue_cp_rm = 0;
    __VcpValue_cp_rm = this->__PVT__rm;
    CData/*0:0*/ __VcpIff_cp_rm;
    __VcpIff_cp_rm = 0;
    __VcpIff_cp_rm = this->__PVT__rm_v;
    if (((IData)(__VcpIff_cp_rm) & (0U == (IData)(__VcpValue_cp_rm)))) {
        this->__PVT____Vcp_cp_rm.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_rm) & (1U == (IData)(__VcpValue_cp_rm)))) {
        this->__PVT____Vcp_cp_rm.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_rm) & (2U == (IData)(__VcpValue_cp_rm)))) {
        this->__PVT____Vcp_cp_rm.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_rm) & (3U == (IData)(__VcpValue_cp_rm)))) {
        this->__PVT____Vcp_cp_rm.incrementBin(3);
    }
    if (((IData)(__VcpIff_cp_rm) & (4U == (IData)(__VcpValue_cp_rm)))) {
        this->__PVT____Vcp_cp_rm.incrementBin(4);
    }
    CData/*4:0*/ __VcpValue_cp_fflags;
    __VcpValue_cp_fflags = 0;
    __VcpValue_cp_fflags = this->__PVT__ff;
    CData/*0:0*/ __VcpIff_cp_fflags;
    __VcpIff_cp_fflags = 0;
    __VcpIff_cp_fflags = this->__PVT__ff_v;
    if (((IData)(__VcpIff_cp_fflags) & ((IData)(__VcpValue_cp_fflags) 
                                        >> 4U))) {
        this->__PVT____Vcp_cp_fflags.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_fflags) & ((IData)(__VcpValue_cp_fflags) 
                                        >> 3U))) {
        this->__PVT____Vcp_cp_fflags.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_fflags) & ((IData)(__VcpValue_cp_fflags) 
                                        >> 2U))) {
        this->__PVT____Vcp_cp_fflags.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_fflags) & ((IData)(__VcpValue_cp_fflags) 
                                        >> 1U))) {
        this->__PVT____Vcp_cp_fflags.incrementBin(3);
    }
    if (((IData)(__VcpIff_cp_fflags) & (IData)(__VcpValue_cp_fflags))) {
        this->__PVT____Vcp_cp_fflags.incrementBin(4);
    }
    if (((IData)(__VcpIff_cp_fflags) & (0U == (IData)(__VcpValue_cp_fflags)))) {
        this->__PVT____Vcp_cp_fflags.incrementBin(5);
    }
    IData/*31:0*/ __VcpValue_cp_ftran_pattern;
    __VcpValue_cp_ftran_pattern = 0;
    __VcpValue_cp_ftran_pattern = this->__PVT__ftc;
    CData/*0:0*/ __VcpIff_cp_ftran_pattern;
    __VcpIff_cp_ftran_pattern = 0;
    __VcpIff_cp_ftran_pattern = this->__PVT__ft_v;
    if (((IData)(__VcpIff_cp_ftran_pattern) & (0U == __VcpValue_cp_ftran_pattern))) {
        this->__PVT____Vcp_cp_ftran_pattern.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_ftran_pattern) & (1U == __VcpValue_cp_ftran_pattern))) {
        this->__PVT____Vcp_cp_ftran_pattern.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_ftran_pattern) & (2U == __VcpValue_cp_ftran_pattern))) {
        this->__PVT____Vcp_cp_ftran_pattern.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_ftran_pattern) & (3U == __VcpValue_cp_ftran_pattern))) {
        this->__PVT____Vcp_cp_ftran_pattern.incrementBin(3);
    }
    if (((IData)(__VcpIff_cp_ftran_pattern) & (4U == __VcpValue_cp_ftran_pattern))) {
        this->__PVT____Vcp_cp_ftran_pattern.incrementBin(4);
    }
    if (((IData)(__VcpIff_cp_ftran_pattern) & (5U == __VcpValue_cp_ftran_pattern))) {
        this->__PVT____Vcp_cp_ftran_pattern.incrementBin(5);
    }
    if (((IData)(__VcpIff_cp_ftran_pattern) & (6U == __VcpValue_cp_ftran_pattern))) {
        this->__PVT____Vcp_cp_ftran_pattern.incrementBin(6);
    }
    if (((IData)(__VcpIff_cp_ftran_pattern) & (7U == __VcpValue_cp_ftran_pattern))) {
        this->__PVT____Vcp_cp_ftran_pattern.incrementBin(7);
    }
    if (((IData)(__VcpIff_cp_ftran_pattern) & (8U == __VcpValue_cp_ftran_pattern))) {
        this->__PVT____Vcp_cp_ftran_pattern.incrementBin(8);
    }
    CData/*0:0*/ __VcpValue_cp_fs_off_access;
    __VcpValue_cp_fs_off_access = 0;
    __VcpValue_cp_fs_off_access = this->__PVT__off_illegal;
    if (__VcpValue_cp_fs_off_access) {
        this->__PVT____Vcp_cp_fs_off_access.incrementBin(0);
    }
}

void Variane_testharness_fp_ctrl_cov__03a__03acg_fp_ctrl::__VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_fp_ctrl_cov__03a__03acg_fp_ctrl::__VnoInFunc_get_inst_coverage\n"); );
    // Body
    get_inst_coverage__Vfuncrtn = 0.0;
    double __Vcov = 0.0; double __Vtot = 0.0;
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_fs_state.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_fp_csr.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_alias_direction.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_rm.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_fflags.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_ftran_pattern.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_fs_off_access.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    get_inst_coverage__Vfuncrtn = (__Vtot != 0.0) ? (100.0 * __Vcov / __Vtot) : 100.0;
}

void Variane_testharness_fp_ctrl_cov__03a__03acg_fp_ctrl::__VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_fp_ctrl_cov__03a__03acg_fp_ctrl::__VnoInFunc_set_inst_name\n"); );
}

void Variane_testharness_fp_ctrl_cov__03a__03acg_fp_ctrl::_ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_fp_ctrl_cov__03a__03acg_fp_ctrl::_ctor_var_reset\n"); );
    // Body
    (void)vlSymsp;  // Prevent unused variable warning
    __PVT__fs = VL_SCOPED_RAND_RESET_I(2, 15044206760315187726ULL, 9079339539643735882ull);
    __PVT__fs_v = 0;
    __PVT__csr = VL_SCOPED_RAND_RESET_I(12, 15044206760315187726ULL, 11524182327264160500ull);
    __PVT__csr_v = 0;
    __PVT__al = VL_SCOPED_RAND_RESET_I(3, 15044206760315187726ULL, 18424198207506585486ull);
    __PVT__rm = VL_SCOPED_RAND_RESET_I(3, 15044206760315187726ULL, 15743700483485107ull);
    __PVT__rm_v = 0;
    __PVT__ff = VL_SCOPED_RAND_RESET_I(5, 15044206760315187726ULL, 15357608222492485346ull);
    __PVT__ff_v = 0;
    __PVT__ftc = 0;
    __PVT__ft_v = 0;
    __PVT__off_illegal = 0;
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
