// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_perf_cov__03a__03acg_perf__Vclpkg::__VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_perf_cov__03a__03acg_perf__Vclpkg::__VnoInFunc_get_coverage\n"); );
    // Body
    get_coverage__Vfuncrtn = 0.0;
}

void Variane_testharness_perf_cov__03a__03acg_perf::init(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_perf_cov__03a__03acg_perf::new\n"); );
    // Body
    _ctor_var_reset(vlSymsp);
    this->__PVT____Vcp_cp_counter_scenario.init("cg_perf.cp_counter_scenario", 1, 20);
    this->__PVT____Vcp_cp_counter_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "mcycle_read", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv", 35, 12);
    this->__PVT____Vcp_cp_counter_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "mcycle_write", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv", 36, 12);
    this->__PVT____Vcp_cp_counter_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "minstret_read", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv", 37, 12);
    this->__PVT____Vcp_cp_counter_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "minstret_write", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv", 38, 12);
    this->__PVT____Vcp_cp_counter_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "mcountinhibit_CY0_counts", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv", 39, 12);
    this->__PVT____Vcp_cp_counter_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "mcountinhibit_CY1_stops_cycle", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv", 40, 12);
    this->__PVT____Vcp_cp_counter_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "mcountinhibit_IR0_counts", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv", 41, 12);
    this->__PVT____Vcp_cp_counter_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "mcountinhibit_IR1_stops_instret", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv", 42, 12);
    this->__PVT____Vcp_cp_counter_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "S_cycle_mcounteren0_trap", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv", 43, 12);
    this->__PVT____Vcp_cp_counter_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "S_cycle_mcounteren1_allow", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv", 44, 12);
    this->__PVT____Vcp_cp_counter_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "S_instret_mcounteren0_trap", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv", 45, 12);
    this->__PVT____Vcp_cp_counter_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "S_instret_mcounteren1_allow", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv", 46, 12);
    this->__PVT____Vcp_cp_counter_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "U_cycle_both_gates1_allow", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv", 47, 12);
    this->__PVT____Vcp_cp_counter_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "U_cycle_mcounteren0_trap", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv", 48, 12);
    this->__PVT____Vcp_cp_counter_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "U_cycle_scounteren0_trap", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv", 49, 12);
    this->__PVT____Vcp_cp_counter_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "U_instret_both_gates1_allow", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv", 50, 12);
    this->__PVT____Vcp_cp_counter_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "U_instret_mcounteren0_trap", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv", 51, 12);
    this->__PVT____Vcp_cp_counter_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "U_instret_scounteren0_trap", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv", 52, 12);
    this->__PVT____Vcp_cp_counter_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "cycle_write_trap_or_spec_defined_illegal", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv", 53, 12);
    this->__PVT____Vcp_cp_counter_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "instret_write_trap_or_spec_defined_illegal", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv", 54, 12);
    this->__PVT____Vcp_cp_counter_scenario.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_perf");
    this->__PVT____Vcp_cp_hpm_index.init("cg_perf.cp_hpm_index", 1, 29);
    this->__PVT____Vcp_cp_hpm_index.addArrayNamer(VlCovBinKind::KIND_NORMAL, 29, "hpm", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv", 58, 12);
    this->__PVT____Vcp_cp_hpm_index.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_perf");
    this->__PVT____Vcp_cp_hpm_access.init("cg_perf.cp_hpm_access", 1, 7);
    this->__PVT____Vcp_cp_hpm_access.addSingleNamer(VlCovBinKind::KIND_NORMAL, "machine_read", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv", 61, 12);
    this->__PVT____Vcp_cp_hpm_access.addSingleNamer(VlCovBinKind::KIND_NORMAL, "machine_write", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv", 62, 12);
    this->__PVT____Vcp_cp_hpm_access.addSingleNamer(VlCovBinKind::KIND_NORMAL, "event_select_if_defined", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv", 63, 12);
    this->__PVT____Vcp_cp_hpm_access.addSingleNamer(VlCovBinKind::KIND_NORMAL, "lower_priv_allow_when_gates1", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv", 64, 12);
    this->__PVT____Vcp_cp_hpm_access.addSingleNamer(VlCovBinKind::KIND_NORMAL, "lower_priv_trap_when_required_gate0", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv", 65, 12);
    this->__PVT____Vcp_cp_hpm_access.addSingleNamer(VlCovBinKind::KIND_NORMAL, "read_returns0", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv", 66, 12);
    this->__PVT____Vcp_cp_hpm_access.addSingleNamer(VlCovBinKind::KIND_NORMAL, "write_ignored_readback0", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv", 67, 12);
    this->__PVT____Vcp_cp_hpm_access.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_perf");
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_hpm_index, &this->__PVT____Vcp_cp_hpm_access}; this->__PVT____Vcx_cp_hpm_scenario.init("cg_perf.cp_hpm_scenario", 2, __Vcx_cps, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/perf_cov.sv", 69, 23); }
    this->__PVT____Vcx_cp_hpm_scenario.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_perf");
}

void Variane_testharness_perf_cov__03a__03acg_perf::__VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, CData/*4:0*/ cs, IData/*31:0*/ hidx, CData/*2:0*/ ha) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_perf_cov__03a__03acg_perf::__VnoInFunc_sample\n"); );
    // Body
    this->__PVT__cs = cs;
    this->__PVT__hidx = hidx;
    this->__PVT__ha = ha;
    CData/*4:0*/ __VcpValue_cp_counter_scenario;
    __VcpValue_cp_counter_scenario = 0;
    __VcpValue_cp_counter_scenario = this->__PVT__cs;
    if ((0U == (IData)(__VcpValue_cp_counter_scenario))) {
        this->__PVT____Vcp_cp_counter_scenario.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_counter_scenario))) {
        this->__PVT____Vcp_cp_counter_scenario.incrementBin(1);
    }
    if ((2U == (IData)(__VcpValue_cp_counter_scenario))) {
        this->__PVT____Vcp_cp_counter_scenario.incrementBin(2);
    }
    if ((3U == (IData)(__VcpValue_cp_counter_scenario))) {
        this->__PVT____Vcp_cp_counter_scenario.incrementBin(3);
    }
    if ((4U == (IData)(__VcpValue_cp_counter_scenario))) {
        this->__PVT____Vcp_cp_counter_scenario.incrementBin(4);
    }
    if ((5U == (IData)(__VcpValue_cp_counter_scenario))) {
        this->__PVT____Vcp_cp_counter_scenario.incrementBin(5);
    }
    if ((6U == (IData)(__VcpValue_cp_counter_scenario))) {
        this->__PVT____Vcp_cp_counter_scenario.incrementBin(6);
    }
    if ((7U == (IData)(__VcpValue_cp_counter_scenario))) {
        this->__PVT____Vcp_cp_counter_scenario.incrementBin(7);
    }
    if ((8U == (IData)(__VcpValue_cp_counter_scenario))) {
        this->__PVT____Vcp_cp_counter_scenario.incrementBin(8);
    }
    if ((9U == (IData)(__VcpValue_cp_counter_scenario))) {
        this->__PVT____Vcp_cp_counter_scenario.incrementBin(9);
    }
    if ((0x0aU == (IData)(__VcpValue_cp_counter_scenario))) {
        this->__PVT____Vcp_cp_counter_scenario.incrementBin(10);
    }
    if ((0x0bU == (IData)(__VcpValue_cp_counter_scenario))) {
        this->__PVT____Vcp_cp_counter_scenario.incrementBin(11);
    }
    if ((0x0cU == (IData)(__VcpValue_cp_counter_scenario))) {
        this->__PVT____Vcp_cp_counter_scenario.incrementBin(12);
    }
    if ((0x0dU == (IData)(__VcpValue_cp_counter_scenario))) {
        this->__PVT____Vcp_cp_counter_scenario.incrementBin(13);
    }
    if ((0x0eU == (IData)(__VcpValue_cp_counter_scenario))) {
        this->__PVT____Vcp_cp_counter_scenario.incrementBin(14);
    }
    if ((0x0fU == (IData)(__VcpValue_cp_counter_scenario))) {
        this->__PVT____Vcp_cp_counter_scenario.incrementBin(15);
    }
    if ((0x10U == (IData)(__VcpValue_cp_counter_scenario))) {
        this->__PVT____Vcp_cp_counter_scenario.incrementBin(16);
    }
    if ((0x11U == (IData)(__VcpValue_cp_counter_scenario))) {
        this->__PVT____Vcp_cp_counter_scenario.incrementBin(17);
    }
    if ((0x12U == (IData)(__VcpValue_cp_counter_scenario))) {
        this->__PVT____Vcp_cp_counter_scenario.incrementBin(18);
    }
    if ((0x13U == (IData)(__VcpValue_cp_counter_scenario))) {
        this->__PVT____Vcp_cp_counter_scenario.incrementBin(19);
    }
    IData/*31:0*/ __VcpValue_cp_hpm_index;
    __VcpValue_cp_hpm_index = 0;
    __VcpValue_cp_hpm_index = this->__PVT__hidx;
    CData/*0:0*/ __VcpIff_cp_hpm_index;
    __VcpIff_cp_hpm_index = 0;
    __VcpIff_cp_hpm_index = (7U != (IData)(this->__PVT__ha));
    this->__PVT____Vcp_cp_hpm_index.clearHitList();
    if (((IData)(__VcpIff_cp_hpm_index) & (3U == __VcpValue_cp_hpm_index))) {
        this->__PVT____Vcp_cp_hpm_index.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_hpm_index) & (4U == __VcpValue_cp_hpm_index))) {
        this->__PVT____Vcp_cp_hpm_index.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_hpm_index) & (5U == __VcpValue_cp_hpm_index))) {
        this->__PVT____Vcp_cp_hpm_index.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_hpm_index) & (6U == __VcpValue_cp_hpm_index))) {
        this->__PVT____Vcp_cp_hpm_index.incrementBin(3);
    }
    if (((IData)(__VcpIff_cp_hpm_index) & (7U == __VcpValue_cp_hpm_index))) {
        this->__PVT____Vcp_cp_hpm_index.incrementBin(4);
    }
    if (((IData)(__VcpIff_cp_hpm_index) & (8U == __VcpValue_cp_hpm_index))) {
        this->__PVT____Vcp_cp_hpm_index.incrementBin(5);
    }
    if (((IData)(__VcpIff_cp_hpm_index) & (9U == __VcpValue_cp_hpm_index))) {
        this->__PVT____Vcp_cp_hpm_index.incrementBin(6);
    }
    if (((IData)(__VcpIff_cp_hpm_index) & (0x0000000aU 
                                           == __VcpValue_cp_hpm_index))) {
        this->__PVT____Vcp_cp_hpm_index.incrementBin(7);
    }
    if (((IData)(__VcpIff_cp_hpm_index) & (0x0000000bU 
                                           == __VcpValue_cp_hpm_index))) {
        this->__PVT____Vcp_cp_hpm_index.incrementBin(8);
    }
    if (((IData)(__VcpIff_cp_hpm_index) & (0x0000000cU 
                                           == __VcpValue_cp_hpm_index))) {
        this->__PVT____Vcp_cp_hpm_index.incrementBin(9);
    }
    if (((IData)(__VcpIff_cp_hpm_index) & (0x0000000dU 
                                           == __VcpValue_cp_hpm_index))) {
        this->__PVT____Vcp_cp_hpm_index.incrementBin(10);
    }
    if (((IData)(__VcpIff_cp_hpm_index) & (0x0000000eU 
                                           == __VcpValue_cp_hpm_index))) {
        this->__PVT____Vcp_cp_hpm_index.incrementBin(11);
    }
    if (((IData)(__VcpIff_cp_hpm_index) & (0x0000000fU 
                                           == __VcpValue_cp_hpm_index))) {
        this->__PVT____Vcp_cp_hpm_index.incrementBin(12);
    }
    if (((IData)(__VcpIff_cp_hpm_index) & (0x00000010U 
                                           == __VcpValue_cp_hpm_index))) {
        this->__PVT____Vcp_cp_hpm_index.incrementBin(13);
    }
    if (((IData)(__VcpIff_cp_hpm_index) & (0x00000011U 
                                           == __VcpValue_cp_hpm_index))) {
        this->__PVT____Vcp_cp_hpm_index.incrementBin(14);
    }
    if (((IData)(__VcpIff_cp_hpm_index) & (0x00000012U 
                                           == __VcpValue_cp_hpm_index))) {
        this->__PVT____Vcp_cp_hpm_index.incrementBin(15);
    }
    if (((IData)(__VcpIff_cp_hpm_index) & (0x00000013U 
                                           == __VcpValue_cp_hpm_index))) {
        this->__PVT____Vcp_cp_hpm_index.incrementBin(16);
    }
    if (((IData)(__VcpIff_cp_hpm_index) & (0x00000014U 
                                           == __VcpValue_cp_hpm_index))) {
        this->__PVT____Vcp_cp_hpm_index.incrementBin(17);
    }
    if (((IData)(__VcpIff_cp_hpm_index) & (0x00000015U 
                                           == __VcpValue_cp_hpm_index))) {
        this->__PVT____Vcp_cp_hpm_index.incrementBin(18);
    }
    if (((IData)(__VcpIff_cp_hpm_index) & (0x00000016U 
                                           == __VcpValue_cp_hpm_index))) {
        this->__PVT____Vcp_cp_hpm_index.incrementBin(19);
    }
    if (((IData)(__VcpIff_cp_hpm_index) & (0x00000017U 
                                           == __VcpValue_cp_hpm_index))) {
        this->__PVT____Vcp_cp_hpm_index.incrementBin(20);
    }
    if (((IData)(__VcpIff_cp_hpm_index) & (0x00000018U 
                                           == __VcpValue_cp_hpm_index))) {
        this->__PVT____Vcp_cp_hpm_index.incrementBin(21);
    }
    if (((IData)(__VcpIff_cp_hpm_index) & (0x00000019U 
                                           == __VcpValue_cp_hpm_index))) {
        this->__PVT____Vcp_cp_hpm_index.incrementBin(22);
    }
    if (((IData)(__VcpIff_cp_hpm_index) & (0x0000001aU 
                                           == __VcpValue_cp_hpm_index))) {
        this->__PVT____Vcp_cp_hpm_index.incrementBin(23);
    }
    if (((IData)(__VcpIff_cp_hpm_index) & (0x0000001bU 
                                           == __VcpValue_cp_hpm_index))) {
        this->__PVT____Vcp_cp_hpm_index.incrementBin(24);
    }
    if (((IData)(__VcpIff_cp_hpm_index) & (0x0000001cU 
                                           == __VcpValue_cp_hpm_index))) {
        this->__PVT____Vcp_cp_hpm_index.incrementBin(25);
    }
    if (((IData)(__VcpIff_cp_hpm_index) & (0x0000001dU 
                                           == __VcpValue_cp_hpm_index))) {
        this->__PVT____Vcp_cp_hpm_index.incrementBin(26);
    }
    if (((IData)(__VcpIff_cp_hpm_index) & (0x0000001eU 
                                           == __VcpValue_cp_hpm_index))) {
        this->__PVT____Vcp_cp_hpm_index.incrementBin(27);
    }
    if (((IData)(__VcpIff_cp_hpm_index) & (0x0000001fU 
                                           == __VcpValue_cp_hpm_index))) {
        this->__PVT____Vcp_cp_hpm_index.incrementBin(28);
    }
    CData/*2:0*/ __VcpValue_cp_hpm_access;
    __VcpValue_cp_hpm_access = 0;
    __VcpValue_cp_hpm_access = this->__PVT__ha;
    this->__PVT____Vcp_cp_hpm_access.clearHitList();
    if ((0U == (IData)(__VcpValue_cp_hpm_access))) {
        this->__PVT____Vcp_cp_hpm_access.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_hpm_access))) {
        this->__PVT____Vcp_cp_hpm_access.incrementBin(1);
    }
    if ((2U == (IData)(__VcpValue_cp_hpm_access))) {
        this->__PVT____Vcp_cp_hpm_access.incrementBin(2);
    }
    if ((3U == (IData)(__VcpValue_cp_hpm_access))) {
        this->__PVT____Vcp_cp_hpm_access.incrementBin(3);
    }
    if ((4U == (IData)(__VcpValue_cp_hpm_access))) {
        this->__PVT____Vcp_cp_hpm_access.incrementBin(4);
    }
    if ((5U == (IData)(__VcpValue_cp_hpm_access))) {
        this->__PVT____Vcp_cp_hpm_access.incrementBin(5);
    }
    if ((6U == (IData)(__VcpValue_cp_hpm_access))) {
        this->__PVT____Vcp_cp_hpm_access.incrementBin(6);
    }
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_hpm_index, &this->__PVT____Vcp_cp_hpm_access}; this->__PVT____Vcx_cp_hpm_scenario.sample(__Vcx_cps); }
}

void Variane_testharness_perf_cov__03a__03acg_perf::__VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_perf_cov__03a__03acg_perf::__VnoInFunc_get_inst_coverage\n"); );
    // Body
    get_inst_coverage__Vfuncrtn = 0.0;
    double __Vcov = 0.0; double __Vtot = 0.0;
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_counter_scenario.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_hpm_index.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_hpm_access.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcx_cp_hpm_scenario.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    get_inst_coverage__Vfuncrtn = (__Vtot != 0.0) ? (100.0 * __Vcov / __Vtot) : 100.0;
}

void Variane_testharness_perf_cov__03a__03acg_perf::__VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_perf_cov__03a__03acg_perf::__VnoInFunc_set_inst_name\n"); );
}

void Variane_testharness_perf_cov__03a__03acg_perf::_ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_perf_cov__03a__03acg_perf::_ctor_var_reset\n"); );
    // Body
    (void)vlSymsp;  // Prevent unused variable warning
    __PVT__cs = VL_SCOPED_RAND_RESET_I(5, 3112623928773189263ULL, 14708086533280315920ull);
    __PVT__hidx = 0;
    __PVT__ha = VL_SCOPED_RAND_RESET_I(3, 3112623928773189263ULL, 6110613252105153741ull);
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
