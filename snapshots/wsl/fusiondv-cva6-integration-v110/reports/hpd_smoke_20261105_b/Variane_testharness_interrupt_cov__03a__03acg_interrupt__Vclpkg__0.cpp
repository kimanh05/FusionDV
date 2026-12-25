// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_interrupt_cov__03a__03acg_interrupt__Vclpkg::__VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_interrupt_cov__03a__03acg_interrupt__Vclpkg::__VnoInFunc_get_coverage\n"); );
    // Body
    get_coverage__Vfuncrtn = 0.0;
}

void Variane_testharness_interrupt_cov__03a__03acg_interrupt::init(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_interrupt_cov__03a__03acg_interrupt::new\n"); );
    // Body
    _ctor_var_reset(vlSymsp);
    this->__PVT____Vcp_cp_msip_eligibility_scenario.init("cg_interrupt.cp_msip_eligibility_scenario", 1, 5);
    this->__PVT____Vcp_cp_msip_eligibility_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "pending0_no_take", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 41, 12);
    this->__PVT____Vcp_cp_msip_eligibility_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "pending1_MSIE0_no_take", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 42, 12);
    this->__PVT____Vcp_cp_msip_eligibility_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "pending1_MSIE1_globalMIE0_no_take", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 43, 12);
    this->__PVT____Vcp_cp_msip_eligibility_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "pending1_MSIE1_globalMIE1_take_code3", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 44, 12);
    this->__PVT____Vcp_cp_msip_eligibility_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "source_cleared_no_retrigger", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 45, 12);
    this->__PVT____Vcp_cp_msip_eligibility_scenario.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_interrupt");
    this->__PVT____Vcp_cp_mtip_eligibility_scenario.init("cg_interrupt.cp_mtip_eligibility_scenario", 1, 5);
    this->__PVT____Vcp_cp_mtip_eligibility_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "pending0_no_take", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 49, 12);
    this->__PVT____Vcp_cp_mtip_eligibility_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "pending1_MTIE0_no_take", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 50, 12);
    this->__PVT____Vcp_cp_mtip_eligibility_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "pending1_MTIE1_globalMIE0_no_take", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 51, 12);
    this->__PVT____Vcp_cp_mtip_eligibility_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "pending1_MTIE1_globalMIE1_take_code7", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 52, 12);
    this->__PVT____Vcp_cp_mtip_eligibility_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "source_cleared_or_advanced_no_retrigger", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 53, 12);
    this->__PVT____Vcp_cp_mtip_eligibility_scenario.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_interrupt");
    this->__PVT____Vcp_cp_external_irq_scenario.init("cg_interrupt.cp_external_irq_scenario", 1, 3);
    this->__PVT____Vcp_cp_external_irq_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "nondelegated_MEIP_take_M_code11", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 57, 12);
    this->__PVT____Vcp_cp_external_irq_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "delegated_SEIP_take_S_code9", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 58, 12);
    this->__PVT____Vcp_cp_external_irq_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "disabled_or_not_pending_no_take", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 59, 12);
    this->__PVT____Vcp_cp_external_irq_scenario.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_interrupt");
    this->__PVT____Vcp_cp_irq_gating_delegation_scenario.init("cg_interrupt.cp_irq_gating_delegation_scenario", 1, 6);
    this->__PVT____Vcp_cp_irq_gating_delegation_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "pending0_no_take", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 63, 12);
    this->__PVT____Vcp_cp_irq_gating_delegation_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "source_enable0_no_take", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 64, 12);
    this->__PVT____Vcp_cp_irq_gating_delegation_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "global_enable0_no_take", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 65, 12);
    this->__PVT____Vcp_cp_irq_gating_delegation_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "eligible_nondelegated_take_M", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 66, 12);
    this->__PVT____Vcp_cp_irq_gating_delegation_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "eligible_delegated_take_S", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 67, 12);
    this->__PVT____Vcp_cp_irq_gating_delegation_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "delegated_pending_visible_via_sip_sie", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 68, 12);
    this->__PVT____Vcp_cp_irq_gating_delegation_scenario.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_interrupt");
    this->__PVT____Vcp_cp_irq_source.init("cg_interrupt.cp_irq_source", 1, 6);
    this->__PVT____Vcp_cp_irq_source.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SSIP", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 72, 12);
    this->__PVT____Vcp_cp_irq_source.addSingleNamer(VlCovBinKind::KIND_NORMAL, "MSIP", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 72, 29);
    this->__PVT____Vcp_cp_irq_source.addSingleNamer(VlCovBinKind::KIND_NORMAL, "STIP", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 72, 46);
    this->__PVT____Vcp_cp_irq_source.addSingleNamer(VlCovBinKind::KIND_NORMAL, "MTIP", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 72, 63);
    this->__PVT____Vcp_cp_irq_source.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SEIP", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 72, 80);
    this->__PVT____Vcp_cp_irq_source.addSingleNamer(VlCovBinKind::KIND_NORMAL, "MEIP", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 72, 97);
    this->__PVT____Vcp_cp_irq_source.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_interrupt");
    this->__PVT____Vcp_cp_priority_pending_set.init("cg_interrupt.cp_priority_pending_set", 1, 6);
    this->__PVT____Vcp_cp_priority_pending_set.addSingleNamer(VlCovBinKind::KIND_NORMAL, "MEIP_MSIP_MTIP_selects_MEIP", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 82, 12);
    this->__PVT____Vcp_cp_priority_pending_set.addSingleNamer(VlCovBinKind::KIND_NORMAL, "after_MEIP_clear_MSIP_MTIP_selects_MSIP", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 83, 12);
    this->__PVT____Vcp_cp_priority_pending_set.addSingleNamer(VlCovBinKind::KIND_NORMAL, "after_MSIP_clear_MTIP_selects_MTIP", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 84, 12);
    this->__PVT____Vcp_cp_priority_pending_set.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SEIP_SSIP_STIP_selects_SEIP", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 85, 12);
    this->__PVT____Vcp_cp_priority_pending_set.addSingleNamer(VlCovBinKind::KIND_NORMAL, "after_SEIP_clear_SSIP_STIP_selects_SSIP", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 86, 12);
    this->__PVT____Vcp_cp_priority_pending_set.addSingleNamer(VlCovBinKind::KIND_NORMAL, "after_SSIP_clear_STIP_selects_STIP", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 87, 12);
    this->__PVT____Vcp_cp_priority_pending_set.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_interrupt");
    this->__PVT____Vcp_cp_selected_irq.init("cg_interrupt.cp_selected_irq", 1, 6);
    this->__PVT____Vcp_cp_selected_irq.addSingleNamer(VlCovBinKind::KIND_NORMAL, "MEIP", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 90, 12);
    this->__PVT____Vcp_cp_selected_irq.addSingleNamer(VlCovBinKind::KIND_NORMAL, "MSIP", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 90, 33);
    this->__PVT____Vcp_cp_selected_irq.addSingleNamer(VlCovBinKind::KIND_NORMAL, "MTIP", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 90, 53);
    this->__PVT____Vcp_cp_selected_irq.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SEIP", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 91, 12);
    this->__PVT____Vcp_cp_selected_irq.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SSIP", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 91, 33);
    this->__PVT____Vcp_cp_selected_irq.addSingleNamer(VlCovBinKind::KIND_NORMAL, "STIP", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 91, 53);
    this->__PVT____Vcp_cp_selected_irq.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_interrupt");
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_irq_source, &this->__PVT____Vcp_cp_irq_gating_delegation_scenario}; this->__PVT____Vcx_cross_irq_source_scenario.init("cg_interrupt.cross_irq_source_scenario", 2, __Vcx_cps, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 74, 33); }
    this->__PVT____Vcx_cross_irq_source_scenario.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_interrupt");
}

void Variane_testharness_interrupt_cov__03a__03acg_interrupt::__VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, CData/*2:0*/ msip, CData/*2:0*/ mtip, CData/*1:0*/ ext, IData/*31:0*/ src, CData/*2:0*/ gd, CData/*5:0*/ pset, CData/*0:0*/ pset_v, CData/*5:0*/ sel) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_interrupt_cov__03a__03acg_interrupt::__VnoInFunc_sample\n"); );
    // Body
    this->__PVT__msip = msip;
    this->__PVT__mtip = mtip;
    this->__PVT__ext = ext;
    this->__PVT__src = src;
    this->__PVT__gd = gd;
    this->__PVT__pset = pset;
    this->__PVT__pset_v = pset_v;
    this->__PVT__sel = sel;
    CData/*2:0*/ __VcpValue_cp_msip_eligibility_scenario;
    __VcpValue_cp_msip_eligibility_scenario = 0;
    __VcpValue_cp_msip_eligibility_scenario = this->__PVT__msip;
    if ((0U == (IData)(__VcpValue_cp_msip_eligibility_scenario))) {
        this->__PVT____Vcp_cp_msip_eligibility_scenario.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_msip_eligibility_scenario))) {
        this->__PVT____Vcp_cp_msip_eligibility_scenario.incrementBin(1);
    }
    if ((2U == (IData)(__VcpValue_cp_msip_eligibility_scenario))) {
        this->__PVT____Vcp_cp_msip_eligibility_scenario.incrementBin(2);
    }
    if ((3U == (IData)(__VcpValue_cp_msip_eligibility_scenario))) {
        this->__PVT____Vcp_cp_msip_eligibility_scenario.incrementBin(3);
    }
    if ((4U == (IData)(__VcpValue_cp_msip_eligibility_scenario))) {
        this->__PVT____Vcp_cp_msip_eligibility_scenario.incrementBin(4);
    }
    CData/*2:0*/ __VcpValue_cp_mtip_eligibility_scenario;
    __VcpValue_cp_mtip_eligibility_scenario = 0;
    __VcpValue_cp_mtip_eligibility_scenario = this->__PVT__mtip;
    if ((0U == (IData)(__VcpValue_cp_mtip_eligibility_scenario))) {
        this->__PVT____Vcp_cp_mtip_eligibility_scenario.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_mtip_eligibility_scenario))) {
        this->__PVT____Vcp_cp_mtip_eligibility_scenario.incrementBin(1);
    }
    if ((2U == (IData)(__VcpValue_cp_mtip_eligibility_scenario))) {
        this->__PVT____Vcp_cp_mtip_eligibility_scenario.incrementBin(2);
    }
    if ((3U == (IData)(__VcpValue_cp_mtip_eligibility_scenario))) {
        this->__PVT____Vcp_cp_mtip_eligibility_scenario.incrementBin(3);
    }
    if ((4U == (IData)(__VcpValue_cp_mtip_eligibility_scenario))) {
        this->__PVT____Vcp_cp_mtip_eligibility_scenario.incrementBin(4);
    }
    CData/*1:0*/ __VcpValue_cp_external_irq_scenario;
    __VcpValue_cp_external_irq_scenario = 0;
    __VcpValue_cp_external_irq_scenario = this->__PVT__ext;
    if ((0U == (IData)(__VcpValue_cp_external_irq_scenario))) {
        this->__PVT____Vcp_cp_external_irq_scenario.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_external_irq_scenario))) {
        this->__PVT____Vcp_cp_external_irq_scenario.incrementBin(1);
    }
    if ((2U == (IData)(__VcpValue_cp_external_irq_scenario))) {
        this->__PVT____Vcp_cp_external_irq_scenario.incrementBin(2);
    }
    CData/*2:0*/ __VcpValue_cp_irq_gating_delegation_scenario;
    __VcpValue_cp_irq_gating_delegation_scenario = 0;
    __VcpValue_cp_irq_gating_delegation_scenario = this->__PVT__gd;
    this->__PVT____Vcp_cp_irq_gating_delegation_scenario.clearHitList();
    if ((0U == (IData)(__VcpValue_cp_irq_gating_delegation_scenario))) {
        this->__PVT____Vcp_cp_irq_gating_delegation_scenario.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_irq_gating_delegation_scenario))) {
        this->__PVT____Vcp_cp_irq_gating_delegation_scenario.incrementBin(1);
    }
    if ((2U == (IData)(__VcpValue_cp_irq_gating_delegation_scenario))) {
        this->__PVT____Vcp_cp_irq_gating_delegation_scenario.incrementBin(2);
    }
    if ((3U == (IData)(__VcpValue_cp_irq_gating_delegation_scenario))) {
        this->__PVT____Vcp_cp_irq_gating_delegation_scenario.incrementBin(3);
    }
    if ((4U == (IData)(__VcpValue_cp_irq_gating_delegation_scenario))) {
        this->__PVT____Vcp_cp_irq_gating_delegation_scenario.incrementBin(4);
    }
    if ((5U == (IData)(__VcpValue_cp_irq_gating_delegation_scenario))) {
        this->__PVT____Vcp_cp_irq_gating_delegation_scenario.incrementBin(5);
    }
    IData/*31:0*/ __VcpValue_cp_irq_source;
    __VcpValue_cp_irq_source = 0;
    __VcpValue_cp_irq_source = this->__PVT__src;
    CData/*0:0*/ __VcpIff_cp_irq_source;
    __VcpIff_cp_irq_source = 0;
    __VcpIff_cp_irq_source = (6U != (IData)(this->__PVT__gd));
    this->__PVT____Vcp_cp_irq_source.clearHitList();
    if (((IData)(__VcpIff_cp_irq_source) & (0U == __VcpValue_cp_irq_source))) {
        this->__PVT____Vcp_cp_irq_source.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_irq_source) & (1U == __VcpValue_cp_irq_source))) {
        this->__PVT____Vcp_cp_irq_source.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_irq_source) & (2U == __VcpValue_cp_irq_source))) {
        this->__PVT____Vcp_cp_irq_source.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_irq_source) & (3U == __VcpValue_cp_irq_source))) {
        this->__PVT____Vcp_cp_irq_source.incrementBin(3);
    }
    if (((IData)(__VcpIff_cp_irq_source) & (4U == __VcpValue_cp_irq_source))) {
        this->__PVT____Vcp_cp_irq_source.incrementBin(4);
    }
    if (((IData)(__VcpIff_cp_irq_source) & (5U == __VcpValue_cp_irq_source))) {
        this->__PVT____Vcp_cp_irq_source.incrementBin(5);
    }
    CData/*5:0*/ __VcpValue_cp_priority_pending_set;
    __VcpValue_cp_priority_pending_set = 0;
    __VcpValue_cp_priority_pending_set = this->__PVT__pset;
    CData/*0:0*/ __VcpIff_cp_priority_pending_set;
    __VcpIff_cp_priority_pending_set = 0;
    __VcpIff_cp_priority_pending_set = this->__PVT__pset_v;
    if (((IData)(__VcpIff_cp_priority_pending_set) 
         & (0x38U == (IData)(__VcpValue_cp_priority_pending_set)))) {
        this->__PVT____Vcp_cp_priority_pending_set.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_priority_pending_set) 
         & (0x18U == (IData)(__VcpValue_cp_priority_pending_set)))) {
        this->__PVT____Vcp_cp_priority_pending_set.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_priority_pending_set) 
         & (8U == (IData)(__VcpValue_cp_priority_pending_set)))) {
        this->__PVT____Vcp_cp_priority_pending_set.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_priority_pending_set) 
         & (7U == (IData)(__VcpValue_cp_priority_pending_set)))) {
        this->__PVT____Vcp_cp_priority_pending_set.incrementBin(3);
    }
    if (((IData)(__VcpIff_cp_priority_pending_set) 
         & (3U == (IData)(__VcpValue_cp_priority_pending_set)))) {
        this->__PVT____Vcp_cp_priority_pending_set.incrementBin(4);
    }
    if (((IData)(__VcpIff_cp_priority_pending_set) 
         & (1U == (IData)(__VcpValue_cp_priority_pending_set)))) {
        this->__PVT____Vcp_cp_priority_pending_set.incrementBin(5);
    }
    CData/*5:0*/ __VcpValue_cp_selected_irq;
    __VcpValue_cp_selected_irq = 0;
    __VcpValue_cp_selected_irq = this->__PVT__sel;
    CData/*0:0*/ __VcpIff_cp_selected_irq;
    __VcpIff_cp_selected_irq = 0;
    __VcpIff_cp_selected_irq = this->__PVT__pset_v;
    if (((IData)(__VcpIff_cp_selected_irq) & (0x0bU 
                                              == (IData)(__VcpValue_cp_selected_irq)))) {
        this->__PVT____Vcp_cp_selected_irq.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_selected_irq) & (3U == (IData)(__VcpValue_cp_selected_irq)))) {
        this->__PVT____Vcp_cp_selected_irq.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_selected_irq) & (7U == (IData)(__VcpValue_cp_selected_irq)))) {
        this->__PVT____Vcp_cp_selected_irq.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_selected_irq) & (9U == (IData)(__VcpValue_cp_selected_irq)))) {
        this->__PVT____Vcp_cp_selected_irq.incrementBin(3);
    }
    if (((IData)(__VcpIff_cp_selected_irq) & (1U == (IData)(__VcpValue_cp_selected_irq)))) {
        this->__PVT____Vcp_cp_selected_irq.incrementBin(4);
    }
    if (((IData)(__VcpIff_cp_selected_irq) & (5U == (IData)(__VcpValue_cp_selected_irq)))) {
        this->__PVT____Vcp_cp_selected_irq.incrementBin(5);
    }
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_irq_source, &this->__PVT____Vcp_cp_irq_gating_delegation_scenario}; this->__PVT____Vcx_cross_irq_source_scenario.sample(__Vcx_cps); }
}

void Variane_testharness_interrupt_cov__03a__03acg_interrupt::__VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_interrupt_cov__03a__03acg_interrupt::__VnoInFunc_get_inst_coverage\n"); );
    // Body
    get_inst_coverage__Vfuncrtn = 0.0;
    double __Vcov = 0.0; double __Vtot = 0.0;
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_msip_eligibility_scenario.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_mtip_eligibility_scenario.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_external_irq_scenario.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_irq_gating_delegation_scenario.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_irq_source.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_priority_pending_set.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_selected_irq.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcx_cross_irq_source_scenario.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    get_inst_coverage__Vfuncrtn = (__Vtot != 0.0) ? (100.0 * __Vcov / __Vtot) : 100.0;
}

void Variane_testharness_interrupt_cov__03a__03acg_interrupt::__VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_interrupt_cov__03a__03acg_interrupt::__VnoInFunc_set_inst_name\n"); );
}

void Variane_testharness_interrupt_cov__03a__03acg_interrupt::_ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_interrupt_cov__03a__03acg_interrupt::_ctor_var_reset\n"); );
    // Body
    (void)vlSymsp;  // Prevent unused variable warning
    __PVT__msip = VL_SCOPED_RAND_RESET_I(3, 3490448032546644904ULL, 168639327052348625ull);
    __PVT__mtip = VL_SCOPED_RAND_RESET_I(3, 3490448032546644904ULL, 6290822174612836779ull);
    __PVT__ext = VL_SCOPED_RAND_RESET_I(2, 3490448032546644904ULL, 11541902777814598170ull);
    __PVT__src = 0;
    __PVT__gd = VL_SCOPED_RAND_RESET_I(3, 3490448032546644904ULL, 7902461840926037100ull);
    __PVT__pset = VL_SCOPED_RAND_RESET_I(6, 3490448032546644904ULL, 207662926563574200ull);
    __PVT__pset_v = 0;
    __PVT__sel = VL_SCOPED_RAND_RESET_I(6, 3490448032546644904ULL, 14660815779230110548ull);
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
