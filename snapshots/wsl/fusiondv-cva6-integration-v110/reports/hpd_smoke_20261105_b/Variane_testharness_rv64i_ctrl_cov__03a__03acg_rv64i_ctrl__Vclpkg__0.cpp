// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_rv64i_ctrl_cov__03a__03acg_rv64i_ctrl__Vclpkg::__VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_rv64i_ctrl_cov__03a__03acg_rv64i_ctrl__Vclpkg::__VnoInFunc_get_coverage\n"); );
    // Body
    get_coverage__Vfuncrtn = 0.0;
}

void Variane_testharness_rv64i_ctrl_cov__03a__03acg_rv64i_ctrl::init(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_rv64i_ctrl_cov__03a__03acg_rv64i_ctrl::new\n"); );
    // Body
    _ctor_var_reset(vlSymsp);
    this->__PVT____Vcp_cp_branch_opcode.init("cg_rv64i_ctrl.cp_branch_opcode", 1, 6);
    this->__PVT____Vcp_cp_branch_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "BEQ", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_ctrl_cov.sv", 21, 12);
    this->__PVT____Vcp_cp_branch_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "BNE", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_ctrl_cov.sv", 21, 32);
    this->__PVT____Vcp_cp_branch_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "BLT", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_ctrl_cov.sv", 21, 54);
    this->__PVT____Vcp_cp_branch_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "BGE", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_ctrl_cov.sv", 22, 12);
    this->__PVT____Vcp_cp_branch_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "BLTU", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_ctrl_cov.sv", 22, 32);
    this->__PVT____Vcp_cp_branch_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "BGEU", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_ctrl_cov.sv", 22, 54);
    this->__PVT____Vcp_cp_branch_opcode.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_rv64i_ctrl");
    this->__PVT____Vcp_cp_taken.init("cg_rv64i_ctrl.cp_taken", 1, 2);
    this->__PVT____Vcp_cp_taken.addSingleNamer(VlCovBinKind::KIND_NORMAL, "taken", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_ctrl_cov.sv", 25, 12);
    this->__PVT____Vcp_cp_taken.addSingleNamer(VlCovBinKind::KIND_NORMAL, "not_taken", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_ctrl_cov.sv", 26, 12);
    this->__PVT____Vcp_cp_taken.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_rv64i_ctrl");
    this->__PVT____Vcp_cp_target_direction.init("cg_rv64i_ctrl.cp_target_direction", 1, 2);
    this->__PVT____Vcp_cp_target_direction.addSingleNamer(VlCovBinKind::KIND_NORMAL, "forward", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_ctrl_cov.sv", 29, 12);
    this->__PVT____Vcp_cp_target_direction.addSingleNamer(VlCovBinKind::KIND_NORMAL, "backward", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_ctrl_cov.sv", 30, 12);
    this->__PVT____Vcp_cp_target_direction.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_rv64i_ctrl");
    this->__PVT____Vcp_cp_jump_opcode.init("cg_rv64i_ctrl.cp_jump_opcode", 1, 2);
    this->__PVT____Vcp_cp_jump_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "JAL", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_ctrl_cov.sv", 36, 12);
    this->__PVT____Vcp_cp_jump_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "JALR", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_ctrl_cov.sv", 37, 12);
    this->__PVT____Vcp_cp_jump_opcode.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_rv64i_ctrl");
    this->__PVT____Vcp_cp_rd_class.init("cg_rv64i_ctrl.cp_rd_class", 1, 3);
    this->__PVT____Vcp_cp_rd_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "x0", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_ctrl_cov.sv", 40, 12);
    this->__PVT____Vcp_cp_rd_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "x1", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_ctrl_cov.sv", 41, 12);
    this->__PVT____Vcp_cp_rd_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "other_x2_to_x31", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_ctrl_cov.sv", 42, 12);
    this->__PVT____Vcp_cp_rd_class.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_rv64i_ctrl");
    this->__PVT____Vcp_cp_jalr_preclear_bit0.init("cg_rv64i_ctrl.cp_jalr_preclear_bit0", 1, 2);
    this->__PVT____Vcp_cp_jalr_preclear_bit0.addSingleNamer(VlCovBinKind::KIND_NORMAL, "preclear_bit0_0", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_ctrl_cov.sv", 45, 12);
    this->__PVT____Vcp_cp_jalr_preclear_bit0.addSingleNamer(VlCovBinKind::KIND_NORMAL, "preclear_bit0_1", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_ctrl_cov.sv", 46, 12);
    this->__PVT____Vcp_cp_jalr_preclear_bit0.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_rv64i_ctrl");
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_branch_opcode, &this->__PVT____Vcp_cp_taken}; this->__PVT____Vcx_cross_branch_opcode_taken.init("cg_rv64i_ctrl.cross_branch_opcode_taken", 2, __Vcx_cps, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_ctrl_cov.sv", 32, 37); }
    this->__PVT____Vcx_cross_branch_opcode_taken.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_rv64i_ctrl");
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_branch_opcode, &this->__PVT____Vcp_cp_target_direction}; this->__PVT____Vcx_cross_branch_opcode_direction.init("cg_rv64i_ctrl.cross_branch_opcode_direction", 2, __Vcx_cps, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_ctrl_cov.sv", 33, 37); }
    this->__PVT____Vcx_cross_branch_opcode_direction.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_rv64i_ctrl");
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_jump_opcode, &this->__PVT____Vcp_cp_rd_class}; this->__PVT____Vcx_cross_jump_opcode_rd_class.init("cg_rv64i_ctrl.cross_jump_opcode_rd_class", 2, __Vcx_cps, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_ctrl_cov.sv", 49, 34); }
    this->__PVT____Vcx_cross_jump_opcode_rd_class.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_rv64i_ctrl");
}

void Variane_testharness_rv64i_ctrl_cov__03a__03acg_rv64i_ctrl::__VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, SData/*8:0*/ mn, CData/*0:0*/ taken, CData/*1:0*/ dir, CData/*4:0*/ rd, CData/*0:0*/ jalr_b0) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_rv64i_ctrl_cov__03a__03acg_rv64i_ctrl::__VnoInFunc_sample\n"); );
    // Body
    this->__PVT__mn = mn;
    this->__PVT__taken = taken;
    this->__PVT__dir = dir;
    this->__PVT__rd = rd;
    this->__PVT__jalr_b0 = jalr_b0;
    SData/*8:0*/ __VcpValue_cp_branch_opcode;
    __VcpValue_cp_branch_opcode = 0;
    __VcpValue_cp_branch_opcode = this->__PVT__mn;
    this->__PVT____Vcp_cp_branch_opcode.clearHitList();
    if ((5U == (IData)(__VcpValue_cp_branch_opcode))) {
        this->__PVT____Vcp_cp_branch_opcode.incrementBin(0);
    }
    if ((6U == (IData)(__VcpValue_cp_branch_opcode))) {
        this->__PVT____Vcp_cp_branch_opcode.incrementBin(1);
    }
    if ((7U == (IData)(__VcpValue_cp_branch_opcode))) {
        this->__PVT____Vcp_cp_branch_opcode.incrementBin(2);
    }
    if ((8U == (IData)(__VcpValue_cp_branch_opcode))) {
        this->__PVT____Vcp_cp_branch_opcode.incrementBin(3);
    }
    if ((9U == (IData)(__VcpValue_cp_branch_opcode))) {
        this->__PVT____Vcp_cp_branch_opcode.incrementBin(4);
    }
    if ((0x000aU == (IData)(__VcpValue_cp_branch_opcode))) {
        this->__PVT____Vcp_cp_branch_opcode.incrementBin(5);
    }
    CData/*0:0*/ __VcpValue_cp_taken;
    __VcpValue_cp_taken = 0;
    __VcpValue_cp_taken = this->__PVT__taken;
    CData/*0:0*/ __VcpIff_cp_taken;
    __VcpIff_cp_taken = 0;
    __VcpIff_cp_taken = ((5U <= (IData)(this->__PVT__mn)) 
                         & (0x000aU >= (IData)(this->__PVT__mn)));
    this->__PVT____Vcp_cp_taken.clearHitList();
    if (((IData)(__VcpIff_cp_taken) & (IData)(__VcpValue_cp_taken))) {
        this->__PVT____Vcp_cp_taken.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_taken) & (~ (IData)(__VcpValue_cp_taken)))) {
        this->__PVT____Vcp_cp_taken.incrementBin(1);
    }
    CData/*1:0*/ __VcpValue_cp_target_direction;
    __VcpValue_cp_target_direction = 0;
    __VcpValue_cp_target_direction = this->__PVT__dir;
    CData/*0:0*/ __VcpIff_cp_target_direction;
    __VcpIff_cp_target_direction = 0;
    __VcpIff_cp_target_direction = ((5U <= (IData)(this->__PVT__mn)) 
                                    & (0x000aU >= (IData)(this->__PVT__mn)));
    this->__PVT____Vcp_cp_target_direction.clearHitList();
    if (((IData)(__VcpIff_cp_target_direction) & (2U 
                                                  == (IData)(__VcpValue_cp_target_direction)))) {
        this->__PVT____Vcp_cp_target_direction.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_target_direction) & (1U 
                                                  == (IData)(__VcpValue_cp_target_direction)))) {
        this->__PVT____Vcp_cp_target_direction.incrementBin(1);
    }
    SData/*8:0*/ __VcpValue_cp_jump_opcode;
    __VcpValue_cp_jump_opcode = 0;
    __VcpValue_cp_jump_opcode = this->__PVT__mn;
    this->__PVT____Vcp_cp_jump_opcode.clearHitList();
    if ((3U == (IData)(__VcpValue_cp_jump_opcode))) {
        this->__PVT____Vcp_cp_jump_opcode.incrementBin(0);
    }
    if ((4U == (IData)(__VcpValue_cp_jump_opcode))) {
        this->__PVT____Vcp_cp_jump_opcode.incrementBin(1);
    }
    CData/*4:0*/ __VcpValue_cp_rd_class;
    __VcpValue_cp_rd_class = 0;
    __VcpValue_cp_rd_class = this->__PVT__rd;
    CData/*0:0*/ __VcpIff_cp_rd_class;
    __VcpIff_cp_rd_class = 0;
    __VcpIff_cp_rd_class = ((3U == (IData)(this->__PVT__mn)) 
                            | (4U == (IData)(this->__PVT__mn)));
    this->__PVT____Vcp_cp_rd_class.clearHitList();
    if (((IData)(__VcpIff_cp_rd_class) & (0U == (IData)(__VcpValue_cp_rd_class)))) {
        this->__PVT____Vcp_cp_rd_class.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_rd_class) & (1U == (IData)(__VcpValue_cp_rd_class)))) {
        this->__PVT____Vcp_cp_rd_class.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_rd_class) & (2U <= (IData)(__VcpValue_cp_rd_class)))) {
        this->__PVT____Vcp_cp_rd_class.incrementBin(2);
    }
    CData/*0:0*/ __VcpValue_cp_jalr_preclear_bit0;
    __VcpValue_cp_jalr_preclear_bit0 = 0;
    __VcpValue_cp_jalr_preclear_bit0 = this->__PVT__jalr_b0;
    CData/*0:0*/ __VcpIff_cp_jalr_preclear_bit0;
    __VcpIff_cp_jalr_preclear_bit0 = 0;
    __VcpIff_cp_jalr_preclear_bit0 = (4U == (IData)(this->__PVT__mn));
    if (((IData)(__VcpIff_cp_jalr_preclear_bit0) & 
         (~ (IData)(__VcpValue_cp_jalr_preclear_bit0)))) {
        this->__PVT____Vcp_cp_jalr_preclear_bit0.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_jalr_preclear_bit0) & (IData)(__VcpValue_cp_jalr_preclear_bit0))) {
        this->__PVT____Vcp_cp_jalr_preclear_bit0.incrementBin(1);
    }
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_branch_opcode, &this->__PVT____Vcp_cp_taken}; this->__PVT____Vcx_cross_branch_opcode_taken.sample(__Vcx_cps); }
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_branch_opcode, &this->__PVT____Vcp_cp_target_direction}; this->__PVT____Vcx_cross_branch_opcode_direction.sample(__Vcx_cps); }
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_jump_opcode, &this->__PVT____Vcp_cp_rd_class}; this->__PVT____Vcx_cross_jump_opcode_rd_class.sample(__Vcx_cps); }
}

void Variane_testharness_rv64i_ctrl_cov__03a__03acg_rv64i_ctrl::__VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_rv64i_ctrl_cov__03a__03acg_rv64i_ctrl::__VnoInFunc_get_inst_coverage\n"); );
    // Body
    get_inst_coverage__Vfuncrtn = 0.0;
    double __Vcov = 0.0; double __Vtot = 0.0;
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_branch_opcode.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_taken.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_target_direction.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_jump_opcode.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_rd_class.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_jalr_preclear_bit0.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcx_cross_branch_opcode_taken.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcx_cross_branch_opcode_direction.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcx_cross_jump_opcode_rd_class.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    get_inst_coverage__Vfuncrtn = (__Vtot != 0.0) ? (100.0 * __Vcov / __Vtot) : 100.0;
}

void Variane_testharness_rv64i_ctrl_cov__03a__03acg_rv64i_ctrl::__VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_rv64i_ctrl_cov__03a__03acg_rv64i_ctrl::__VnoInFunc_set_inst_name\n"); );
}

void Variane_testharness_rv64i_ctrl_cov__03a__03acg_rv64i_ctrl::_ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_rv64i_ctrl_cov__03a__03acg_rv64i_ctrl::_ctor_var_reset\n"); );
    // Body
    (void)vlSymsp;  // Prevent unused variable warning
    __PVT__mn = VL_SCOPED_RAND_RESET_I(9, 11249827604092576667ULL, 7565872920418908903ull);
    __PVT__taken = 0;
    __PVT__dir = VL_SCOPED_RAND_RESET_I(2, 11249827604092576667ULL, 5391756592262503340ull);
    __PVT__rd = VL_SCOPED_RAND_RESET_I(5, 11249827604092576667ULL, 10303652599525973633ull);
    __PVT__jalr_b0 = 0;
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
