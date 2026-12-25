// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_pmp_cov__03a__03acg_pmp__Vclpkg::__VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_pmp_cov__03a__03acg_pmp__Vclpkg::__VnoInFunc_get_coverage\n"); );
    // Body
    get_coverage__Vfuncrtn = 0.0;
}

void Variane_testharness_pmp_cov__03a__03acg_pmp::init(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_pmp_cov__03a__03acg_pmp::new\n"); );
    // Body
    _ctor_var_reset(vlSymsp);
    this->__PVT____Vcp_cp_pmp_entry.init("cg_pmp.cp_pmp_entry", 1, 8);
    this->__PVT____Vcp_cp_pmp_entry.addArrayNamer(VlCovBinKind::KIND_NORMAL, 8, "entry", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 42, 12);
    this->__PVT____Vcp_cp_pmp_entry.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_pmp");
    this->__PVT____Vcp_cp_cfg_register.init("cg_pmp.cp_cfg_register", 1, 2);
    this->__PVT____Vcp_cp_cfg_register.addSingleNamer(VlCovBinKind::KIND_NORMAL, "pmpcfg0_entries0_7", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 45, 12);
    this->__PVT____Vcp_cp_cfg_register.addSingleNamer(VlCovBinKind::KIND_NORMAL, "pmpcfg2_entries8_15", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 46, 12);
    this->__PVT____Vcp_cp_cfg_register.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_pmp");
    this->__PVT____Vcp_cp_addr_register.init("cg_pmp.cp_addr_register", 1, 8);
    this->__PVT____Vcp_cp_addr_register.addArrayNamer(VlCovBinKind::KIND_NORMAL, 8, "pmpaddr", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 49, 12);
    this->__PVT____Vcp_cp_addr_register.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_pmp");
    this->__PVT____Vcp_cp_pmp_mode.init("cg_pmp.cp_pmp_mode", 1, 3);
    this->__PVT____Vcp_cp_pmp_mode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "OFF", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 53, 12);
    this->__PVT____Vcp_cp_pmp_mode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "TOR", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 53, 31);
    this->__PVT____Vcp_cp_pmp_mode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "NAPOT", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 53, 50);
    this->__PVT____Vcp_cp_pmp_mode.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_pmp");
    this->__PVT____Vcp_cp_napot_size.init("cg_pmp.cp_napot_size", 1, 4);
    this->__PVT____Vcp_cp_napot_size.addSingleNamer(VlCovBinKind::KIND_NORMAL, "size_8B", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 56, 12);
    this->__PVT____Vcp_cp_napot_size.addSingleNamer(VlCovBinKind::KIND_NORMAL, "size_16B", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 56, 33);
    this->__PVT____Vcp_cp_napot_size.addSingleNamer(VlCovBinKind::KIND_NORMAL, "size_32B", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 56, 54);
    this->__PVT____Vcp_cp_napot_size.addSingleNamer(VlCovBinKind::KIND_NORMAL, "larger_than_32B", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 56, 75);
    this->__PVT____Vcp_cp_napot_size.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_pmp");
    this->__PVT____Vcp_cp_na4_attempt_outcome.init("cg_pmp.cp_na4_attempt_outcome", 1, 3);
    this->__PVT____Vcp_cp_na4_attempt_outcome.addSingleNamer(VlCovBinKind::KIND_NORMAL, "write_attempted", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 59, 21);
    this->__PVT____Vcp_cp_na4_attempt_outcome.addSingleNamer(VlCovBinKind::KIND_NORMAL, "A_field_unchanged", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 60, 21);
    this->__PVT____Vcp_cp_na4_attempt_outcome.addSingleNamer(VlCovBinKind::KIND_NORMAL, "no_trap", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 61, 21);
    this->__PVT____Vcp_cp_na4_attempt_outcome.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_pmp");
    this->__PVT____Vcp_cp_bit0_readback.init("cg_pmp.cp_bit0_readback", 1, 3);
    this->__PVT____Vcp_cp_bit0_readback.addSingleNamer(VlCovBinKind::KIND_NORMAL, "OFF_bit0_0", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 65, 12);
    this->__PVT____Vcp_cp_bit0_readback.addSingleNamer(VlCovBinKind::KIND_NORMAL, "TOR_bit0_0", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 65, 42);
    this->__PVT____Vcp_cp_bit0_readback.addSingleNamer(VlCovBinKind::KIND_NORMAL, "NAPOT_bit0_1", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 65, 72);
    this->__PVT____Vcp_cp_bit0_readback.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_pmp");
    this->__PVT____Vcp_cp_highbit_discard.init("cg_pmp.cp_highbit_discard", 1, 2);
    this->__PVT____Vcp_cp_highbit_discard.addSingleNamer(VlCovBinKind::KIND_NORMAL, "write_any_bit_above_PA55_then_read0", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 68, 12);
    this->__PVT____Vcp_cp_highbit_discard.addSingleNamer(VlCovBinKind::KIND_NORMAL, "write_PA55_then_readback_kept", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 69, 12);
    this->__PVT____Vcp_cp_highbit_discard.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_pmp");
    this->__PVT____Vcp_cp_pmp_permission_scenario.init("cg_pmp.cp_pmp_permission_scenario", 1, 12);
    this->__PVT____Vcp_cp_pmp_permission_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "M_no_match_allow", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 73, 12);
    this->__PVT____Vcp_cp_pmp_permission_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "S_no_match_deny", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 73, 59);
    this->__PVT____Vcp_cp_pmp_permission_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "U_no_match_deny", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 74, 12);
    this->__PVT____Vcp_cp_pmp_permission_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "R_allow_load", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 74, 59);
    this->__PVT____Vcp_cp_pmp_permission_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "R_deny_load", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 75, 12);
    this->__PVT____Vcp_cp_pmp_permission_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "X_allow_fetch", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 75, 59);
    this->__PVT____Vcp_cp_pmp_permission_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "X_deny_fetch", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 76, 12);
    this->__PVT____Vcp_cp_pmp_permission_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "W_allow_store", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 76, 59);
    this->__PVT____Vcp_cp_pmp_permission_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "W_deny_store", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 77, 12);
    this->__PVT____Vcp_cp_pmp_permission_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "LR_Ronly_allow", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 77, 59);
    this->__PVT____Vcp_cp_pmp_permission_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SC_Wdeny_fault", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 78, 12);
    this->__PVT____Vcp_cp_pmp_permission_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "AMO_Wdeny_fault", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 78, 59);
    this->__PVT____Vcp_cp_pmp_permission_scenario.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_pmp");
    this->__PVT____Vcp_cp_pmp_priority_lock_scenario.init("cg_pmp.cp_pmp_priority_lock_scenario", 1, 5);
    this->__PVT____Vcp_cp_pmp_priority_lock_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "overlap_lowest_index_wins", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 82, 12);
    this->__PVT____Vcp_cp_pmp_priority_lock_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "unlocked_entry_write_changes_state", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 83, 12);
    this->__PVT____Vcp_cp_pmp_priority_lock_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "locked_entry_write_ignored", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 84, 12);
    this->__PVT____Vcp_cp_pmp_priority_lock_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "locked_permission_applies_to_M", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 85, 12);
    this->__PVT____Vcp_cp_pmp_priority_lock_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "locked_TOR_protects_lower_bound", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 86, 12);
    this->__PVT____Vcp_cp_pmp_priority_lock_scenario.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_pmp");
    this->__PVT____Vcp_cp_fault_combination.init("cg_pmp.cp_fault_combination", 1, 4);
    this->__PVT____Vcp_cp_fault_combination.addSingleNamer(VlCovBinKind::KIND_NORMAL, "misaligned_plus_page_fault_selects_misaligned", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 90, 12);
    this->__PVT____Vcp_cp_fault_combination.addSingleNamer(VlCovBinKind::KIND_NORMAL, "page_fault_plus_access_fault_selects_page_fault", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 91, 12);
    this->__PVT____Vcp_cp_fault_combination.addSingleNamer(VlCovBinKind::KIND_NORMAL, "misaligned_plus_access_fault_selects_misaligned", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 92, 12);
    this->__PVT____Vcp_cp_fault_combination.addSingleNamer(VlCovBinKind::KIND_NORMAL, "PMP_deny_plus_memory_map_deny_selects_access_fault", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 93, 12);
    this->__PVT____Vcp_cp_fault_combination.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_pmp");
    this->__PVT____Vcp_cp_selected_fault.init("cg_pmp.cp_selected_fault", 1, 3);
    this->__PVT____Vcp_cp_selected_fault.addSingleNamer(VlCovBinKind::KIND_NORMAL, "misaligned", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 96, 12);
    this->__PVT____Vcp_cp_selected_fault.addSingleNamer(VlCovBinKind::KIND_NORMAL, "page_fault", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 96, 47);
    this->__PVT____Vcp_cp_selected_fault.addSingleNamer(VlCovBinKind::KIND_NORMAL, "access_fault", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 96, 82);
    this->__PVT____Vcp_cp_selected_fault.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_pmp");
}

void Variane_testharness_pmp_cov__03a__03acg_pmp::__VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, IData/*31:0*/ ent, CData/*0:0*/ ent_v, IData/*31:0*/ cfgr, CData/*0:0*/ cfg_v, IData/*31:0*/ ar, CData/*0:0*/ ar_v, CData/*1:0*/ mode, CData/*0:0*/ mode_v, IData/*31:0*/ nsz, CData/*0:0*/ nsz_v, CData/*1:0*/ na4, CData/*0:0*/ na4_v, CData/*1:0*/ b0, CData/*1:0*/ hb, CData/*3:0*/ ps, CData/*2:0*/ pl, CData/*2:0*/ fc, CData/*1:0*/ sf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_pmp_cov__03a__03acg_pmp::__VnoInFunc_sample\n"); );
    // Body
    this->__PVT__ent = ent;
    this->__PVT__ent_v = ent_v;
    this->__PVT__cfgr = cfgr;
    this->__PVT__cfg_v = cfg_v;
    this->__PVT__ar = ar;
    this->__PVT__ar_v = ar_v;
    this->__PVT__mode = mode;
    this->__PVT__mode_v = mode_v;
    this->__PVT__nsz = nsz;
    this->__PVT__nsz_v = nsz_v;
    this->__PVT__na4 = na4;
    this->__PVT__na4_v = na4_v;
    this->__PVT__b0 = b0;
    this->__PVT__hb = hb;
    this->__PVT__ps = ps;
    this->__PVT__pl = pl;
    this->__PVT__fc = fc;
    this->__PVT__sf = sf;
    IData/*31:0*/ __VcpValue_cp_pmp_entry;
    __VcpValue_cp_pmp_entry = 0;
    __VcpValue_cp_pmp_entry = this->__PVT__ent;
    CData/*0:0*/ __VcpIff_cp_pmp_entry;
    __VcpIff_cp_pmp_entry = 0;
    __VcpIff_cp_pmp_entry = this->__PVT__ent_v;
    if (((IData)(__VcpIff_cp_pmp_entry) & (0U == __VcpValue_cp_pmp_entry))) {
        this->__PVT____Vcp_cp_pmp_entry.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_pmp_entry) & (1U == __VcpValue_cp_pmp_entry))) {
        this->__PVT____Vcp_cp_pmp_entry.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_pmp_entry) & (2U == __VcpValue_cp_pmp_entry))) {
        this->__PVT____Vcp_cp_pmp_entry.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_pmp_entry) & (3U == __VcpValue_cp_pmp_entry))) {
        this->__PVT____Vcp_cp_pmp_entry.incrementBin(3);
    }
    if (((IData)(__VcpIff_cp_pmp_entry) & (4U == __VcpValue_cp_pmp_entry))) {
        this->__PVT____Vcp_cp_pmp_entry.incrementBin(4);
    }
    if (((IData)(__VcpIff_cp_pmp_entry) & (5U == __VcpValue_cp_pmp_entry))) {
        this->__PVT____Vcp_cp_pmp_entry.incrementBin(5);
    }
    if (((IData)(__VcpIff_cp_pmp_entry) & (6U == __VcpValue_cp_pmp_entry))) {
        this->__PVT____Vcp_cp_pmp_entry.incrementBin(6);
    }
    if (((IData)(__VcpIff_cp_pmp_entry) & (7U == __VcpValue_cp_pmp_entry))) {
        this->__PVT____Vcp_cp_pmp_entry.incrementBin(7);
    }
    IData/*31:0*/ __VcpValue_cp_cfg_register;
    __VcpValue_cp_cfg_register = 0;
    __VcpValue_cp_cfg_register = this->__PVT__cfgr;
    CData/*0:0*/ __VcpIff_cp_cfg_register;
    __VcpIff_cp_cfg_register = 0;
    __VcpIff_cp_cfg_register = this->__PVT__cfg_v;
    if (((IData)(__VcpIff_cp_cfg_register) & (0U == __VcpValue_cp_cfg_register))) {
        this->__PVT____Vcp_cp_cfg_register.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_cfg_register) & (2U == __VcpValue_cp_cfg_register))) {
        this->__PVT____Vcp_cp_cfg_register.incrementBin(1);
    }
    IData/*31:0*/ __VcpValue_cp_addr_register;
    __VcpValue_cp_addr_register = 0;
    __VcpValue_cp_addr_register = this->__PVT__ar;
    CData/*0:0*/ __VcpIff_cp_addr_register;
    __VcpIff_cp_addr_register = 0;
    __VcpIff_cp_addr_register = this->__PVT__ar_v;
    if (((IData)(__VcpIff_cp_addr_register) & (0U == __VcpValue_cp_addr_register))) {
        this->__PVT____Vcp_cp_addr_register.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_addr_register) & (1U == __VcpValue_cp_addr_register))) {
        this->__PVT____Vcp_cp_addr_register.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_addr_register) & (2U == __VcpValue_cp_addr_register))) {
        this->__PVT____Vcp_cp_addr_register.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_addr_register) & (3U == __VcpValue_cp_addr_register))) {
        this->__PVT____Vcp_cp_addr_register.incrementBin(3);
    }
    if (((IData)(__VcpIff_cp_addr_register) & (4U == __VcpValue_cp_addr_register))) {
        this->__PVT____Vcp_cp_addr_register.incrementBin(4);
    }
    if (((IData)(__VcpIff_cp_addr_register) & (5U == __VcpValue_cp_addr_register))) {
        this->__PVT____Vcp_cp_addr_register.incrementBin(5);
    }
    if (((IData)(__VcpIff_cp_addr_register) & (6U == __VcpValue_cp_addr_register))) {
        this->__PVT____Vcp_cp_addr_register.incrementBin(6);
    }
    if (((IData)(__VcpIff_cp_addr_register) & (7U == __VcpValue_cp_addr_register))) {
        this->__PVT____Vcp_cp_addr_register.incrementBin(7);
    }
    CData/*1:0*/ __VcpValue_cp_pmp_mode;
    __VcpValue_cp_pmp_mode = 0;
    __VcpValue_cp_pmp_mode = this->__PVT__mode;
    CData/*0:0*/ __VcpIff_cp_pmp_mode;
    __VcpIff_cp_pmp_mode = 0;
    __VcpIff_cp_pmp_mode = this->__PVT__mode_v;
    if (((IData)(__VcpIff_cp_pmp_mode) & (0U == (IData)(__VcpValue_cp_pmp_mode)))) {
        this->__PVT____Vcp_cp_pmp_mode.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_pmp_mode) & (1U == (IData)(__VcpValue_cp_pmp_mode)))) {
        this->__PVT____Vcp_cp_pmp_mode.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_pmp_mode) & (3U == (IData)(__VcpValue_cp_pmp_mode)))) {
        this->__PVT____Vcp_cp_pmp_mode.incrementBin(2);
    }
    IData/*31:0*/ __VcpValue_cp_napot_size;
    __VcpValue_cp_napot_size = 0;
    __VcpValue_cp_napot_size = this->__PVT__nsz;
    CData/*0:0*/ __VcpIff_cp_napot_size;
    __VcpIff_cp_napot_size = 0;
    __VcpIff_cp_napot_size = this->__PVT__nsz_v;
    if (((IData)(__VcpIff_cp_napot_size) & (3U == __VcpValue_cp_napot_size))) {
        this->__PVT____Vcp_cp_napot_size.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_napot_size) & (4U == __VcpValue_cp_napot_size))) {
        this->__PVT____Vcp_cp_napot_size.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_napot_size) & (5U == __VcpValue_cp_napot_size))) {
        this->__PVT____Vcp_cp_napot_size.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_napot_size) & (VL_LTES_III(32, 6U, __VcpValue_cp_napot_size) 
                                            & VL_GTES_III(32, 0x00000040U, __VcpValue_cp_napot_size)))) {
        this->__PVT____Vcp_cp_napot_size.incrementBin(3);
    }
    CData/*1:0*/ __VcpValue_cp_na4_attempt_outcome;
    __VcpValue_cp_na4_attempt_outcome = 0;
    __VcpValue_cp_na4_attempt_outcome = this->__PVT__na4;
    CData/*0:0*/ __VcpIff_cp_na4_attempt_outcome;
    __VcpIff_cp_na4_attempt_outcome = 0;
    __VcpIff_cp_na4_attempt_outcome = this->__PVT__na4_v;
    if (__VcpIff_cp_na4_attempt_outcome) {
        this->__PVT____Vcp_cp_na4_attempt_outcome.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_na4_attempt_outcome) & 
         ((IData)(__VcpValue_cp_na4_attempt_outcome) 
          >> 1U))) {
        this->__PVT____Vcp_cp_na4_attempt_outcome.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_na4_attempt_outcome) & (IData)(__VcpValue_cp_na4_attempt_outcome))) {
        this->__PVT____Vcp_cp_na4_attempt_outcome.incrementBin(2);
    }
    CData/*1:0*/ __VcpValue_cp_bit0_readback;
    __VcpValue_cp_bit0_readback = 0;
    __VcpValue_cp_bit0_readback = this->__PVT__b0;
    if ((0U == (IData)(__VcpValue_cp_bit0_readback))) {
        this->__PVT____Vcp_cp_bit0_readback.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_bit0_readback))) {
        this->__PVT____Vcp_cp_bit0_readback.incrementBin(1);
    }
    if ((2U == (IData)(__VcpValue_cp_bit0_readback))) {
        this->__PVT____Vcp_cp_bit0_readback.incrementBin(2);
    }
    CData/*1:0*/ __VcpValue_cp_highbit_discard;
    __VcpValue_cp_highbit_discard = 0;
    __VcpValue_cp_highbit_discard = this->__PVT__hb;
    if ((0U == (IData)(__VcpValue_cp_highbit_discard))) {
        this->__PVT____Vcp_cp_highbit_discard.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_highbit_discard))) {
        this->__PVT____Vcp_cp_highbit_discard.incrementBin(1);
    }
    CData/*3:0*/ __VcpValue_cp_pmp_permission_scenario;
    __VcpValue_cp_pmp_permission_scenario = 0;
    __VcpValue_cp_pmp_permission_scenario = this->__PVT__ps;
    if ((0U == (IData)(__VcpValue_cp_pmp_permission_scenario))) {
        this->__PVT____Vcp_cp_pmp_permission_scenario.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_pmp_permission_scenario))) {
        this->__PVT____Vcp_cp_pmp_permission_scenario.incrementBin(1);
    }
    if ((2U == (IData)(__VcpValue_cp_pmp_permission_scenario))) {
        this->__PVT____Vcp_cp_pmp_permission_scenario.incrementBin(2);
    }
    if ((3U == (IData)(__VcpValue_cp_pmp_permission_scenario))) {
        this->__PVT____Vcp_cp_pmp_permission_scenario.incrementBin(3);
    }
    if ((4U == (IData)(__VcpValue_cp_pmp_permission_scenario))) {
        this->__PVT____Vcp_cp_pmp_permission_scenario.incrementBin(4);
    }
    if ((5U == (IData)(__VcpValue_cp_pmp_permission_scenario))) {
        this->__PVT____Vcp_cp_pmp_permission_scenario.incrementBin(5);
    }
    if ((6U == (IData)(__VcpValue_cp_pmp_permission_scenario))) {
        this->__PVT____Vcp_cp_pmp_permission_scenario.incrementBin(6);
    }
    if ((7U == (IData)(__VcpValue_cp_pmp_permission_scenario))) {
        this->__PVT____Vcp_cp_pmp_permission_scenario.incrementBin(7);
    }
    if ((8U == (IData)(__VcpValue_cp_pmp_permission_scenario))) {
        this->__PVT____Vcp_cp_pmp_permission_scenario.incrementBin(8);
    }
    if ((9U == (IData)(__VcpValue_cp_pmp_permission_scenario))) {
        this->__PVT____Vcp_cp_pmp_permission_scenario.incrementBin(9);
    }
    if ((0x0aU == (IData)(__VcpValue_cp_pmp_permission_scenario))) {
        this->__PVT____Vcp_cp_pmp_permission_scenario.incrementBin(10);
    }
    if ((0x0bU == (IData)(__VcpValue_cp_pmp_permission_scenario))) {
        this->__PVT____Vcp_cp_pmp_permission_scenario.incrementBin(11);
    }
    CData/*2:0*/ __VcpValue_cp_pmp_priority_lock_scenario;
    __VcpValue_cp_pmp_priority_lock_scenario = 0;
    __VcpValue_cp_pmp_priority_lock_scenario = this->__PVT__pl;
    if ((0U == (IData)(__VcpValue_cp_pmp_priority_lock_scenario))) {
        this->__PVT____Vcp_cp_pmp_priority_lock_scenario.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_pmp_priority_lock_scenario))) {
        this->__PVT____Vcp_cp_pmp_priority_lock_scenario.incrementBin(1);
    }
    if ((2U == (IData)(__VcpValue_cp_pmp_priority_lock_scenario))) {
        this->__PVT____Vcp_cp_pmp_priority_lock_scenario.incrementBin(2);
    }
    if ((3U == (IData)(__VcpValue_cp_pmp_priority_lock_scenario))) {
        this->__PVT____Vcp_cp_pmp_priority_lock_scenario.incrementBin(3);
    }
    if ((4U == (IData)(__VcpValue_cp_pmp_priority_lock_scenario))) {
        this->__PVT____Vcp_cp_pmp_priority_lock_scenario.incrementBin(4);
    }
    CData/*2:0*/ __VcpValue_cp_fault_combination;
    __VcpValue_cp_fault_combination = 0;
    __VcpValue_cp_fault_combination = this->__PVT__fc;
    if ((0U == (IData)(__VcpValue_cp_fault_combination))) {
        this->__PVT____Vcp_cp_fault_combination.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_fault_combination))) {
        this->__PVT____Vcp_cp_fault_combination.incrementBin(1);
    }
    if ((2U == (IData)(__VcpValue_cp_fault_combination))) {
        this->__PVT____Vcp_cp_fault_combination.incrementBin(2);
    }
    if ((3U == (IData)(__VcpValue_cp_fault_combination))) {
        this->__PVT____Vcp_cp_fault_combination.incrementBin(3);
    }
    CData/*1:0*/ __VcpValue_cp_selected_fault;
    __VcpValue_cp_selected_fault = 0;
    __VcpValue_cp_selected_fault = this->__PVT__sf;
    CData/*0:0*/ __VcpIff_cp_selected_fault;
    __VcpIff_cp_selected_fault = 0;
    __VcpIff_cp_selected_fault = (4U != (IData)(this->__PVT__fc));
    if (((IData)(__VcpIff_cp_selected_fault) & (0U 
                                                == (IData)(__VcpValue_cp_selected_fault)))) {
        this->__PVT____Vcp_cp_selected_fault.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_selected_fault) & (1U 
                                                == (IData)(__VcpValue_cp_selected_fault)))) {
        this->__PVT____Vcp_cp_selected_fault.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_selected_fault) & (2U 
                                                == (IData)(__VcpValue_cp_selected_fault)))) {
        this->__PVT____Vcp_cp_selected_fault.incrementBin(2);
    }
}

void Variane_testharness_pmp_cov__03a__03acg_pmp::__VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_pmp_cov__03a__03acg_pmp::__VnoInFunc_get_inst_coverage\n"); );
    // Body
    get_inst_coverage__Vfuncrtn = 0.0;
    double __Vcov = 0.0; double __Vtot = 0.0;
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_pmp_entry.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_cfg_register.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_addr_register.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_pmp_mode.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_napot_size.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_na4_attempt_outcome.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_bit0_readback.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_highbit_discard.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_pmp_permission_scenario.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_pmp_priority_lock_scenario.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_fault_combination.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_selected_fault.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    get_inst_coverage__Vfuncrtn = (__Vtot != 0.0) ? (100.0 * __Vcov / __Vtot) : 100.0;
}

void Variane_testharness_pmp_cov__03a__03acg_pmp::__VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_pmp_cov__03a__03acg_pmp::__VnoInFunc_set_inst_name\n"); );
}

void Variane_testharness_pmp_cov__03a__03acg_pmp::_ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_pmp_cov__03a__03acg_pmp::_ctor_var_reset\n"); );
    // Body
    (void)vlSymsp;  // Prevent unused variable warning
    __PVT__ent = 0;
    __PVT__ent_v = 0;
    __PVT__cfgr = 0;
    __PVT__cfg_v = 0;
    __PVT__ar = 0;
    __PVT__ar_v = 0;
    __PVT__mode = VL_SCOPED_RAND_RESET_I(2, 1821030538115775800ULL, 2288075164703132177ull);
    __PVT__mode_v = 0;
    __PVT__nsz = 0;
    __PVT__nsz_v = 0;
    __PVT__na4 = VL_SCOPED_RAND_RESET_I(2, 1821030538115775800ULL, 11769026217319357853ull);
    __PVT__na4_v = 0;
    __PVT__b0 = VL_SCOPED_RAND_RESET_I(2, 1821030538115775800ULL, 15891990269507976644ull);
    __PVT__hb = VL_SCOPED_RAND_RESET_I(2, 1821030538115775800ULL, 885496571754840091ull);
    __PVT__ps = VL_SCOPED_RAND_RESET_I(4, 1821030538115775800ULL, 7100011031478227194ull);
    __PVT__pl = VL_SCOPED_RAND_RESET_I(3, 1821030538115775800ULL, 1119240896485158132ull);
    __PVT__fc = VL_SCOPED_RAND_RESET_I(3, 1821030538115775800ULL, 7238190810380416250ull);
    __PVT__sf = VL_SCOPED_RAND_RESET_I(2, 1821030538115775800ULL, 7225492000434612084ull);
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
