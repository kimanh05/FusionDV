// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_atomic_cov__03a__03acg_atomic__Vclpkg::__VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_atomic_cov__03a__03acg_atomic__Vclpkg::__VnoInFunc_get_coverage\n"); );
    // Body
    get_coverage__Vfuncrtn = 0.0;
}

void Variane_testharness_atomic_cov__03a__03acg_atomic::init(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_atomic_cov__03a__03acg_atomic::new\n"); );
    // Body
    _ctor_var_reset(vlSymsp);
    this->__PVT____Vcp_cp_lrsc_opcode.init("cg_atomic.cp_lrsc_opcode", 1, 4);
    this->__PVT____Vcp_cp_lrsc_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "LR_W", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 27, 12);
    this->__PVT____Vcp_cp_lrsc_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "LR_D", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 27, 34);
    this->__PVT____Vcp_cp_lrsc_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SC_W", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 27, 56);
    this->__PVT____Vcp_cp_lrsc_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SC_D", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 27, 78);
    this->__PVT____Vcp_cp_lrsc_opcode.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_atomic");
    this->__PVT____Vcp_cp_width.init("cg_atomic.cp_width", 1, 2);
    this->__PVT____Vcp_cp_width.addSingleNamer(VlCovBinKind::KIND_NORMAL, "W", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 30, 12);
    this->__PVT____Vcp_cp_width.addSingleNamer(VlCovBinKind::KIND_NORMAL, "D", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 31, 12);
    this->__PVT____Vcp_cp_width.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_atomic");
    this->__PVT____Vcp_cp_sc_outcome.init("cg_atomic.cp_sc_outcome", 1, 2);
    this->__PVT____Vcp_cp_sc_outcome.addSingleNamer(VlCovBinKind::KIND_NORMAL, "success", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 34, 12);
    this->__PVT____Vcp_cp_sc_outcome.addSingleNamer(VlCovBinKind::KIND_NORMAL, "failure", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 35, 12);
    this->__PVT____Vcp_cp_sc_outcome.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_atomic");
    this->__PVT____Vcp_cp_amo_opcode_width.init("cg_atomic.cp_amo_opcode_width", 1, 18);
    this->__PVT____Vcp_cp_amo_opcode_width.addSingleNamer(VlCovBinKind::KIND_NORMAL, "AMOSWAP_W", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 39, 12);
    this->__PVT____Vcp_cp_amo_opcode_width.addSingleNamer(VlCovBinKind::KIND_NORMAL, "AMOSWAP_D", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 39, 44);
    this->__PVT____Vcp_cp_amo_opcode_width.addSingleNamer(VlCovBinKind::KIND_NORMAL, "AMOADD_W", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 40, 12);
    this->__PVT____Vcp_cp_amo_opcode_width.addSingleNamer(VlCovBinKind::KIND_NORMAL, "AMOADD_D", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 40, 44);
    this->__PVT____Vcp_cp_amo_opcode_width.addSingleNamer(VlCovBinKind::KIND_NORMAL, "AMOXOR_W", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 41, 12);
    this->__PVT____Vcp_cp_amo_opcode_width.addSingleNamer(VlCovBinKind::KIND_NORMAL, "AMOXOR_D", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 41, 44);
    this->__PVT____Vcp_cp_amo_opcode_width.addSingleNamer(VlCovBinKind::KIND_NORMAL, "AMOAND_W", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 42, 12);
    this->__PVT____Vcp_cp_amo_opcode_width.addSingleNamer(VlCovBinKind::KIND_NORMAL, "AMOAND_D", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 42, 44);
    this->__PVT____Vcp_cp_amo_opcode_width.addSingleNamer(VlCovBinKind::KIND_NORMAL, "AMOOR_W", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 43, 12);
    this->__PVT____Vcp_cp_amo_opcode_width.addSingleNamer(VlCovBinKind::KIND_NORMAL, "AMOOR_D", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 43, 44);
    this->__PVT____Vcp_cp_amo_opcode_width.addSingleNamer(VlCovBinKind::KIND_NORMAL, "AMOMIN_W", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 44, 12);
    this->__PVT____Vcp_cp_amo_opcode_width.addSingleNamer(VlCovBinKind::KIND_NORMAL, "AMOMIN_D", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 44, 44);
    this->__PVT____Vcp_cp_amo_opcode_width.addSingleNamer(VlCovBinKind::KIND_NORMAL, "AMOMAX_W", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 45, 12);
    this->__PVT____Vcp_cp_amo_opcode_width.addSingleNamer(VlCovBinKind::KIND_NORMAL, "AMOMAX_D", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 45, 44);
    this->__PVT____Vcp_cp_amo_opcode_width.addSingleNamer(VlCovBinKind::KIND_NORMAL, "AMOMINU_W", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 46, 12);
    this->__PVT____Vcp_cp_amo_opcode_width.addSingleNamer(VlCovBinKind::KIND_NORMAL, "AMOMINU_D", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 46, 44);
    this->__PVT____Vcp_cp_amo_opcode_width.addSingleNamer(VlCovBinKind::KIND_NORMAL, "AMOMAXU_W", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 47, 12);
    this->__PVT____Vcp_cp_amo_opcode_width.addSingleNamer(VlCovBinKind::KIND_NORMAL, "AMOMAXU_D", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 47, 44);
    this->__PVT____Vcp_cp_amo_opcode_width.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_atomic");
    this->__PVT____Vcp_cp_atomic_kind.init("cg_atomic.cp_atomic_kind", 1, 3);
    this->__PVT____Vcp_cp_atomic_kind.addSingleNamer(VlCovBinKind::KIND_NORMAL, "LR", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 51, 12);
    this->__PVT____Vcp_cp_atomic_kind.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SC", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 51, 30);
    this->__PVT____Vcp_cp_atomic_kind.addSingleNamer(VlCovBinKind::KIND_NORMAL, "AMO", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 51, 48);
    this->__PVT____Vcp_cp_atomic_kind.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_atomic");
    this->__PVT____Vcp_cp_aq_rl.init("cg_atomic.cp_aq_rl", 1, 4);
    this->__PVT____Vcp_cp_aq_rl.addSingleNamer(VlCovBinKind::KIND_NORMAL, "aqrl_00", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 54, 12);
    this->__PVT____Vcp_cp_aq_rl.addSingleNamer(VlCovBinKind::KIND_NORMAL, "aqrl_01", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 54, 36);
    this->__PVT____Vcp_cp_aq_rl.addSingleNamer(VlCovBinKind::KIND_NORMAL, "aqrl_10", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 54, 60);
    this->__PVT____Vcp_cp_aq_rl.addSingleNamer(VlCovBinKind::KIND_NORMAL, "aqrl_11", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 54, 84);
    this->__PVT____Vcp_cp_aq_rl.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_atomic");
    this->__PVT____Vcp_cp_region_capability.init("cg_atomic.cp_region_capability", 1, 4);
    this->__PVT____Vcp_cp_region_capability.addSingleNamer(VlCovBinKind::KIND_NORMAL, "main_RAM_LRSC_AMO", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 57, 12);
    this->__PVT____Vcp_cp_region_capability.addSingleNamer(VlCovBinKind::KIND_NORMAL, "cache_controlled_LRSC_AMO", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 58, 12);
    this->__PVT____Vcp_cp_region_capability.addSingleNamer(VlCovBinKind::KIND_NORMAL, "MMIO_AMO_no_LRSC", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 59, 12);
    this->__PVT____Vcp_cp_region_capability.addSingleNamer(VlCovBinKind::KIND_NORMAL, "BootROM_no_AMO_no_LRSC", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 60, 12);
    this->__PVT____Vcp_cp_region_capability.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_atomic");
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_atomic_kind, &this->__PVT____Vcp_cp_region_capability}; this->__PVT____Vcx_cross_atomic_kind_region.init("cg_atomic.cross_atomic_kind_region", 2, __Vcx_cps, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 64, 32); }
    this->__PVT____Vcx_cross_atomic_kind_region.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_atomic");
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_aq_rl, &this->__PVT____Vcp_cp_region_capability}; this->__PVT____Vcx_cross_aq_rl_main_ram.init("cg_atomic.cross_aq_rl_main_ram", 2, __Vcx_cps, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 69, 28); }
    this->__PVT____Vcx_cross_aq_rl_main_ram.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_atomic");
}

void Variane_testharness_atomic_cov__03a__03acg_atomic::__VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, SData/*8:0*/ mn, CData/*1:0*/ kind, CData/*0:0*/ retired, QData/*63:0*/ res, CData/*1:0*/ aqrl, CData/*2:0*/ cap) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_atomic_cov__03a__03acg_atomic::__VnoInFunc_sample\n"); );
    // Body
    this->__PVT__mn = mn;
    this->__PVT__kind = kind;
    this->__PVT__retired = retired;
    this->__PVT__res = res;
    this->__PVT__aqrl = aqrl;
    this->__PVT__cap = cap;
    SData/*8:0*/ __VcpValue_cp_lrsc_opcode;
    __VcpValue_cp_lrsc_opcode = 0;
    __VcpValue_cp_lrsc_opcode = this->__PVT__mn;
    CData/*0:0*/ __VcpIff_cp_lrsc_opcode;
    __VcpIff_cp_lrsc_opcode = 0;
    __VcpIff_cp_lrsc_opcode = this->__PVT__retired;
    if (((IData)(__VcpIff_cp_lrsc_opcode) & (0x004eU 
                                             == (IData)(__VcpValue_cp_lrsc_opcode)))) {
        this->__PVT____Vcp_cp_lrsc_opcode.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_lrsc_opcode) & (0x0059U 
                                             == (IData)(__VcpValue_cp_lrsc_opcode)))) {
        this->__PVT____Vcp_cp_lrsc_opcode.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_lrsc_opcode) & (0x004fU 
                                             == (IData)(__VcpValue_cp_lrsc_opcode)))) {
        this->__PVT____Vcp_cp_lrsc_opcode.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_lrsc_opcode) & (0x005aU 
                                             == (IData)(__VcpValue_cp_lrsc_opcode)))) {
        this->__PVT____Vcp_cp_lrsc_opcode.incrementBin(3);
    }
    CData/*0:0*/ __VcpValue_cp_width;
    __VcpValue_cp_width = 0;
    __VcpValue_cp_width = ((0x0059U == (IData)(this->__PVT__mn)) 
                           | (0x005aU == (IData)(this->__PVT__mn)));
    CData/*0:0*/ __VcpIff_cp_width;
    __VcpIff_cp_width = 0;
    __VcpIff_cp_width = ((IData)(this->__PVT__retired) 
                         & ((0U == (IData)(this->__PVT__kind)) 
                            | (1U == (IData)(this->__PVT__kind))));
    if (((IData)(__VcpIff_cp_width) & (~ (IData)(__VcpValue_cp_width)))) {
        this->__PVT____Vcp_cp_width.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_width) & (IData)(__VcpValue_cp_width))) {
        this->__PVT____Vcp_cp_width.incrementBin(1);
    }
    CData/*0:0*/ __VcpValue_cp_sc_outcome;
    __VcpValue_cp_sc_outcome = 0;
    __VcpValue_cp_sc_outcome = (0ULL == this->__PVT__res);
    CData/*0:0*/ __VcpIff_cp_sc_outcome;
    __VcpIff_cp_sc_outcome = 0;
    __VcpIff_cp_sc_outcome = ((1U == (IData)(this->__PVT__kind)) 
                              & (IData)(this->__PVT__retired));
    if (((IData)(__VcpIff_cp_sc_outcome) & (IData)(__VcpValue_cp_sc_outcome))) {
        this->__PVT____Vcp_cp_sc_outcome.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_sc_outcome) & (~ (IData)(__VcpValue_cp_sc_outcome)))) {
        this->__PVT____Vcp_cp_sc_outcome.incrementBin(1);
    }
    SData/*8:0*/ __VcpValue_cp_amo_opcode_width;
    __VcpValue_cp_amo_opcode_width = 0;
    __VcpValue_cp_amo_opcode_width = this->__PVT__mn;
    CData/*0:0*/ __VcpIff_cp_amo_opcode_width;
    __VcpIff_cp_amo_opcode_width = 0;
    __VcpIff_cp_amo_opcode_width = this->__PVT__retired;
    if (((IData)(__VcpIff_cp_amo_opcode_width) & (0x0050U 
                                                  == (IData)(__VcpValue_cp_amo_opcode_width)))) {
        this->__PVT____Vcp_cp_amo_opcode_width.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_amo_opcode_width) & (0x005bU 
                                                  == (IData)(__VcpValue_cp_amo_opcode_width)))) {
        this->__PVT____Vcp_cp_amo_opcode_width.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_amo_opcode_width) & (0x0051U 
                                                  == (IData)(__VcpValue_cp_amo_opcode_width)))) {
        this->__PVT____Vcp_cp_amo_opcode_width.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_amo_opcode_width) & (0x005cU 
                                                  == (IData)(__VcpValue_cp_amo_opcode_width)))) {
        this->__PVT____Vcp_cp_amo_opcode_width.incrementBin(3);
    }
    if (((IData)(__VcpIff_cp_amo_opcode_width) & (0x0052U 
                                                  == (IData)(__VcpValue_cp_amo_opcode_width)))) {
        this->__PVT____Vcp_cp_amo_opcode_width.incrementBin(4);
    }
    if (((IData)(__VcpIff_cp_amo_opcode_width) & (0x005dU 
                                                  == (IData)(__VcpValue_cp_amo_opcode_width)))) {
        this->__PVT____Vcp_cp_amo_opcode_width.incrementBin(5);
    }
    if (((IData)(__VcpIff_cp_amo_opcode_width) & (0x0053U 
                                                  == (IData)(__VcpValue_cp_amo_opcode_width)))) {
        this->__PVT____Vcp_cp_amo_opcode_width.incrementBin(6);
    }
    if (((IData)(__VcpIff_cp_amo_opcode_width) & (0x005eU 
                                                  == (IData)(__VcpValue_cp_amo_opcode_width)))) {
        this->__PVT____Vcp_cp_amo_opcode_width.incrementBin(7);
    }
    if (((IData)(__VcpIff_cp_amo_opcode_width) & (0x0054U 
                                                  == (IData)(__VcpValue_cp_amo_opcode_width)))) {
        this->__PVT____Vcp_cp_amo_opcode_width.incrementBin(8);
    }
    if (((IData)(__VcpIff_cp_amo_opcode_width) & (0x005fU 
                                                  == (IData)(__VcpValue_cp_amo_opcode_width)))) {
        this->__PVT____Vcp_cp_amo_opcode_width.incrementBin(9);
    }
    if (((IData)(__VcpIff_cp_amo_opcode_width) & (0x0055U 
                                                  == (IData)(__VcpValue_cp_amo_opcode_width)))) {
        this->__PVT____Vcp_cp_amo_opcode_width.incrementBin(10);
    }
    if (((IData)(__VcpIff_cp_amo_opcode_width) & (0x0060U 
                                                  == (IData)(__VcpValue_cp_amo_opcode_width)))) {
        this->__PVT____Vcp_cp_amo_opcode_width.incrementBin(11);
    }
    if (((IData)(__VcpIff_cp_amo_opcode_width) & (0x0056U 
                                                  == (IData)(__VcpValue_cp_amo_opcode_width)))) {
        this->__PVT____Vcp_cp_amo_opcode_width.incrementBin(12);
    }
    if (((IData)(__VcpIff_cp_amo_opcode_width) & (0x0061U 
                                                  == (IData)(__VcpValue_cp_amo_opcode_width)))) {
        this->__PVT____Vcp_cp_amo_opcode_width.incrementBin(13);
    }
    if (((IData)(__VcpIff_cp_amo_opcode_width) & (0x0057U 
                                                  == (IData)(__VcpValue_cp_amo_opcode_width)))) {
        this->__PVT____Vcp_cp_amo_opcode_width.incrementBin(14);
    }
    if (((IData)(__VcpIff_cp_amo_opcode_width) & (0x0062U 
                                                  == (IData)(__VcpValue_cp_amo_opcode_width)))) {
        this->__PVT____Vcp_cp_amo_opcode_width.incrementBin(15);
    }
    if (((IData)(__VcpIff_cp_amo_opcode_width) & (0x0058U 
                                                  == (IData)(__VcpValue_cp_amo_opcode_width)))) {
        this->__PVT____Vcp_cp_amo_opcode_width.incrementBin(16);
    }
    if (((IData)(__VcpIff_cp_amo_opcode_width) & (0x0063U 
                                                  == (IData)(__VcpValue_cp_amo_opcode_width)))) {
        this->__PVT____Vcp_cp_amo_opcode_width.incrementBin(17);
    }
    CData/*1:0*/ __VcpValue_cp_atomic_kind;
    __VcpValue_cp_atomic_kind = 0;
    __VcpValue_cp_atomic_kind = this->__PVT__kind;
    this->__PVT____Vcp_cp_atomic_kind.clearHitList();
    if ((0U == (IData)(__VcpValue_cp_atomic_kind))) {
        this->__PVT____Vcp_cp_atomic_kind.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_atomic_kind))) {
        this->__PVT____Vcp_cp_atomic_kind.incrementBin(1);
    }
    if ((2U == (IData)(__VcpValue_cp_atomic_kind))) {
        this->__PVT____Vcp_cp_atomic_kind.incrementBin(2);
    }
    CData/*1:0*/ __VcpValue_cp_aq_rl;
    __VcpValue_cp_aq_rl = 0;
    __VcpValue_cp_aq_rl = this->__PVT__aqrl;
    CData/*0:0*/ __VcpIff_cp_aq_rl;
    __VcpIff_cp_aq_rl = 0;
    __VcpIff_cp_aq_rl = (3U != (IData)(this->__PVT__kind));
    this->__PVT____Vcp_cp_aq_rl.clearHitList();
    if (((IData)(__VcpIff_cp_aq_rl) & (0U == (IData)(__VcpValue_cp_aq_rl)))) {
        this->__PVT____Vcp_cp_aq_rl.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_aq_rl) & (1U == (IData)(__VcpValue_cp_aq_rl)))) {
        this->__PVT____Vcp_cp_aq_rl.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_aq_rl) & (2U == (IData)(__VcpValue_cp_aq_rl)))) {
        this->__PVT____Vcp_cp_aq_rl.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_aq_rl) & (3U == (IData)(__VcpValue_cp_aq_rl)))) {
        this->__PVT____Vcp_cp_aq_rl.incrementBin(3);
    }
    CData/*2:0*/ __VcpValue_cp_region_capability;
    __VcpValue_cp_region_capability = 0;
    __VcpValue_cp_region_capability = this->__PVT__cap;
    CData/*0:0*/ __VcpIff_cp_region_capability;
    __VcpIff_cp_region_capability = 0;
    __VcpIff_cp_region_capability = (3U != (IData)(this->__PVT__kind));
    this->__PVT____Vcp_cp_region_capability.clearHitList();
    if (((IData)(__VcpIff_cp_region_capability) & (0U 
                                                   == (IData)(__VcpValue_cp_region_capability)))) {
        this->__PVT____Vcp_cp_region_capability.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_region_capability) & (1U 
                                                   == (IData)(__VcpValue_cp_region_capability)))) {
        this->__PVT____Vcp_cp_region_capability.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_region_capability) & (2U 
                                                   == (IData)(__VcpValue_cp_region_capability)))) {
        this->__PVT____Vcp_cp_region_capability.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_region_capability) & (3U 
                                                   == (IData)(__VcpValue_cp_region_capability)))) {
        this->__PVT____Vcp_cp_region_capability.incrementBin(3);
    }
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_atomic_kind, &this->__PVT____Vcp_cp_region_capability}; this->__PVT____Vcx_cross_atomic_kind_region.sample(__Vcx_cps); }
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_aq_rl, &this->__PVT____Vcp_cp_region_capability}; this->__PVT____Vcx_cross_aq_rl_main_ram.sample(__Vcx_cps); }
}

void Variane_testharness_atomic_cov__03a__03acg_atomic::__VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_atomic_cov__03a__03acg_atomic::__VnoInFunc_get_inst_coverage\n"); );
    // Body
    get_inst_coverage__Vfuncrtn = 0.0;
    double __Vcov = 0.0; double __Vtot = 0.0;
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_lrsc_opcode.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_width.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_sc_outcome.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_amo_opcode_width.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_atomic_kind.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_aq_rl.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_region_capability.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcx_cross_atomic_kind_region.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcx_cross_aq_rl_main_ram.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    get_inst_coverage__Vfuncrtn = (__Vtot != 0.0) ? (100.0 * __Vcov / __Vtot) : 100.0;
}

void Variane_testharness_atomic_cov__03a__03acg_atomic::__VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_atomic_cov__03a__03acg_atomic::__VnoInFunc_set_inst_name\n"); );
}

void Variane_testharness_atomic_cov__03a__03acg_atomic::_ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_atomic_cov__03a__03acg_atomic::_ctor_var_reset\n"); );
    // Body
    (void)vlSymsp;  // Prevent unused variable warning
    __PVT__mn = VL_SCOPED_RAND_RESET_I(9, 424844315756578189ULL, 7565872920418908903ull);
    __PVT__kind = VL_SCOPED_RAND_RESET_I(2, 424844315756578189ULL, 4032729253989168729ull);
    __PVT__retired = 0;
    __PVT__res = VL_SCOPED_RAND_RESET_Q(64, 424844315756578189ULL, 1588056499098558155ull);
    __PVT__aqrl = VL_SCOPED_RAND_RESET_I(2, 424844315756578189ULL, 5902620680544894585ull);
    __PVT__cap = VL_SCOPED_RAND_RESET_I(3, 424844315756578189ULL, 16747522661239814952ull);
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
