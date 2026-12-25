// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_memory_map_cov__03a__03acg_memory_map__Vclpkg::__VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_memory_map_cov__03a__03acg_memory_map__Vclpkg::__VnoInFunc_get_coverage\n"); );
    // Body
    get_coverage__Vfuncrtn = 0.0;
}

void Variane_testharness_memory_map_cov__03a__03acg_memory_map::init(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_memory_map_cov__03a__03acg_memory_map::new\n"); );
    // Body
    _ctor_var_reset(vlSymsp);
    this->__PVT____Vcp_cp_boundary_address.init("cg_memory_map.cp_boundary_address", 1, 18);
    this->__PVT____Vcp_cp_boundary_address.addSingleNamer(VlCovBinKind::KIND_NORMAL, "RAM_start", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 33, 12);
    this->__PVT____Vcp_cp_boundary_address.addSingleNamer(VlCovBinKind::KIND_NORMAL, "RAM_middle", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 34, 12);
    this->__PVT____Vcp_cp_boundary_address.addSingleNamer(VlCovBinKind::KIND_NORMAL, "RAM_end_minus_1", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 35, 12);
    this->__PVT____Vcp_cp_boundary_address.addSingleNamer(VlCovBinKind::KIND_NORMAL, "CC_start", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 36, 12);
    this->__PVT____Vcp_cp_boundary_address.addSingleNamer(VlCovBinKind::KIND_NORMAL, "CC_middle", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 37, 12);
    this->__PVT____Vcp_cp_boundary_address.addSingleNamer(VlCovBinKind::KIND_NORMAL, "CC_end_minus_1", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 38, 12);
    this->__PVT____Vcp_cp_boundary_address.addSingleNamer(VlCovBinKind::KIND_NORMAL, "UART_start", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 39, 12);
    this->__PVT____Vcp_cp_boundary_address.addSingleNamer(VlCovBinKind::KIND_NORMAL, "UART_middle", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 40, 12);
    this->__PVT____Vcp_cp_boundary_address.addSingleNamer(VlCovBinKind::KIND_NORMAL, "UART_end_minus_1", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 41, 12);
    this->__PVT____Vcp_cp_boundary_address.addSingleNamer(VlCovBinKind::KIND_NORMAL, "PLIC_start", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 42, 12);
    this->__PVT____Vcp_cp_boundary_address.addSingleNamer(VlCovBinKind::KIND_NORMAL, "PLIC_middle", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 43, 12);
    this->__PVT____Vcp_cp_boundary_address.addSingleNamer(VlCovBinKind::KIND_NORMAL, "PLIC_end_minus_1", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 44, 12);
    this->__PVT____Vcp_cp_boundary_address.addSingleNamer(VlCovBinKind::KIND_NORMAL, "CLINT_start", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 45, 12);
    this->__PVT____Vcp_cp_boundary_address.addSingleNamer(VlCovBinKind::KIND_NORMAL, "CLINT_middle", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 46, 12);
    this->__PVT____Vcp_cp_boundary_address.addSingleNamer(VlCovBinKind::KIND_NORMAL, "CLINT_end_minus_1", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 47, 12);
    this->__PVT____Vcp_cp_boundary_address.addSingleNamer(VlCovBinKind::KIND_NORMAL, "BOOTROM_start", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 48, 12);
    this->__PVT____Vcp_cp_boundary_address.addSingleNamer(VlCovBinKind::KIND_NORMAL, "BOOTROM_middle", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 49, 12);
    this->__PVT____Vcp_cp_boundary_address.addSingleNamer(VlCovBinKind::KIND_NORMAL, "BOOTROM_end_minus_1", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 50, 12);
    this->__PVT____Vcp_cp_boundary_address.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_memory_map");
    this->__PVT____Vcp_cp_access_type.init("cg_memory_map.cp_access_type", 1, 5);
    this->__PVT____Vcp_cp_access_type.addSingleNamer(VlCovBinKind::KIND_NORMAL, "R", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 53, 12);
    this->__PVT____Vcp_cp_access_type.addSingleNamer(VlCovBinKind::KIND_NORMAL, "W", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 53, 28);
    this->__PVT____Vcp_cp_access_type.addSingleNamer(VlCovBinKind::KIND_NORMAL, "X", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 53, 44);
    this->__PVT____Vcp_cp_access_type.addSingleNamer(VlCovBinKind::KIND_NORMAL, "AMO", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 53, 60);
    this->__PVT____Vcp_cp_access_type.addSingleNamer(VlCovBinKind::KIND_NORMAL, "LRSC", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 53, 80);
    this->__PVT____Vcp_cp_access_type.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_memory_map");
    this->__PVT____Vcp_cp_outcome.init("cg_memory_map.cp_outcome", 1, 2);
    this->__PVT____Vcp_cp_outcome.addSingleNamer(VlCovBinKind::KIND_NORMAL, "allowed", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 56, 12);
    this->__PVT____Vcp_cp_outcome.addSingleNamer(VlCovBinKind::KIND_NORMAL, "access_fault", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 57, 12);
    this->__PVT____Vcp_cp_outcome.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_memory_map");
    this->__PVT____Vcp_cp_region.init("cg_memory_map.cp_region", 1, 2);
    this->__PVT____Vcp_cp_region.addSingleNamer(VlCovBinKind::KIND_NORMAL, "PLIC", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 64, 12);
    this->__PVT____Vcp_cp_region.addSingleNamer(VlCovBinKind::KIND_NORMAL, "CLINT", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 64, 34);
    this->__PVT____Vcp_cp_region.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_memory_map");
    this->__PVT____Vcp_cp_region_window.init("cg_memory_map.cp_region_window", 1, 4);
    this->__PVT____Vcp_cp_region_window.addSingleNamer(VlCovBinKind::KIND_NORMAL, "control_0x02010000", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 68, 12);
    this->__PVT____Vcp_cp_region_window.addSingleNamer(VlCovBinKind::KIND_NORMAL, "reset_0x00110000", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 69, 12);
    this->__PVT____Vcp_cp_region_window.addSingleNamer(VlCovBinKind::KIND_NORMAL, "clock_0x00100000", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 70, 12);
    this->__PVT____Vcp_cp_region_window.addSingleNamer(VlCovBinKind::KIND_NORMAL, "peripheral_0x00001000", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 71, 12);
    this->__PVT____Vcp_cp_region_window.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_memory_map");
    this->__PVT____Vcp_cp_boundary_class.init("cg_memory_map.cp_boundary_class", 1, 3);
    this->__PVT____Vcp_cp_boundary_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "start_base", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 74, 12);
    this->__PVT____Vcp_cp_boundary_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "middle", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 74, 41);
    this->__PVT____Vcp_cp_boundary_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "end_minus_1", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 74, 67);
    this->__PVT____Vcp_cp_boundary_class.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_memory_map");
    this->__PVT____Vcp_cp_special_region_scenario.init("cg_memory_map.cp_special_region_scenario", 1, 4);
    this->__PVT____Vcp_cp_special_region_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "normal_mode_debug_region_access_fault", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 79, 12);
    this->__PVT____Vcp_cp_special_region_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "Debug_mode_debug_region_access_allowed", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 80, 12);
    this->__PVT____Vcp_cp_special_region_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "unmapped_data_access_fault", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 81, 12);
    this->__PVT____Vcp_cp_special_region_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "beyond_RAM_fetch_bus_error_case", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 82, 12);
    this->__PVT____Vcp_cp_special_region_scenario.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_memory_map");
    this->__PVT____Vcp_cp_bus_response.init("cg_memory_map.cp_bus_response", 1, 1);
    this->__PVT____Vcp_cp_bus_response.addSingleNamer(VlCovBinKind::KIND_NORMAL, "error", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 85, 12);
    this->__PVT____Vcp_cp_bus_response.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_memory_map");
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_boundary_address, &this->__PVT____Vcp_cp_access_type}; this->__PVT____Vcx_cross_boundary_access.init("cg_memory_map.cross_boundary_access", 2, __Vcx_cps, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 61, 29); }
    this->__PVT____Vcx_cross_boundary_access.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_memory_map");
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_region_window, &this->__PVT____Vcp_cp_boundary_class, &this->__PVT____Vcp_cp_access_type}; this->__PVT____Vcx_cross_window_boundary_access.init("cg_memory_map.cross_window_boundary_access", 3, __Vcx_cps, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 76, 36); }
    this->__PVT____Vcx_cross_window_boundary_access.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_memory_map");
}

void Variane_testharness_memory_map_cov__03a__03acg_memory_map::__VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, IData/*31:0*/ bcode, CData/*0:0*/ bnd_v, CData/*2:0*/ acc, CData/*0:0*/ fault, CData/*3:0*/ rg, CData/*1:0*/ bc, CData/*0:0*/ win_v, CData/*2:0*/ sp, CData/*0:0*/ buserr, CData/*0:0*/ bus_v) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_memory_map_cov__03a__03acg_memory_map::__VnoInFunc_sample\n"); );
    // Body
    this->__PVT__bcode = bcode;
    this->__PVT__bnd_v = bnd_v;
    this->__PVT__acc = acc;
    this->__PVT__fault = fault;
    this->__PVT__rg = rg;
    this->__PVT__bc = bc;
    this->__PVT__win_v = win_v;
    this->__PVT__sp = sp;
    this->__PVT__buserr = buserr;
    this->__PVT__bus_v = bus_v;
    IData/*31:0*/ __VcpValue_cp_boundary_address;
    __VcpValue_cp_boundary_address = 0;
    __VcpValue_cp_boundary_address = this->__PVT__bcode;
    CData/*0:0*/ __VcpIff_cp_boundary_address;
    __VcpIff_cp_boundary_address = 0;
    __VcpIff_cp_boundary_address = this->__PVT__bnd_v;
    this->__PVT____Vcp_cp_boundary_address.clearHitList();
    if (((IData)(__VcpIff_cp_boundary_address) & (0U 
                                                  == __VcpValue_cp_boundary_address))) {
        this->__PVT____Vcp_cp_boundary_address.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_boundary_address) & (1U 
                                                  == __VcpValue_cp_boundary_address))) {
        this->__PVT____Vcp_cp_boundary_address.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_boundary_address) & (2U 
                                                  == __VcpValue_cp_boundary_address))) {
        this->__PVT____Vcp_cp_boundary_address.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_boundary_address) & (4U 
                                                  == __VcpValue_cp_boundary_address))) {
        this->__PVT____Vcp_cp_boundary_address.incrementBin(3);
    }
    if (((IData)(__VcpIff_cp_boundary_address) & (5U 
                                                  == __VcpValue_cp_boundary_address))) {
        this->__PVT____Vcp_cp_boundary_address.incrementBin(4);
    }
    if (((IData)(__VcpIff_cp_boundary_address) & (6U 
                                                  == __VcpValue_cp_boundary_address))) {
        this->__PVT____Vcp_cp_boundary_address.incrementBin(5);
    }
    if (((IData)(__VcpIff_cp_boundary_address) & (8U 
                                                  == __VcpValue_cp_boundary_address))) {
        this->__PVT____Vcp_cp_boundary_address.incrementBin(6);
    }
    if (((IData)(__VcpIff_cp_boundary_address) & (9U 
                                                  == __VcpValue_cp_boundary_address))) {
        this->__PVT____Vcp_cp_boundary_address.incrementBin(7);
    }
    if (((IData)(__VcpIff_cp_boundary_address) & (0x0000000aU 
                                                  == __VcpValue_cp_boundary_address))) {
        this->__PVT____Vcp_cp_boundary_address.incrementBin(8);
    }
    if (((IData)(__VcpIff_cp_boundary_address) & (0x0000000cU 
                                                  == __VcpValue_cp_boundary_address))) {
        this->__PVT____Vcp_cp_boundary_address.incrementBin(9);
    }
    if (((IData)(__VcpIff_cp_boundary_address) & (0x0000000dU 
                                                  == __VcpValue_cp_boundary_address))) {
        this->__PVT____Vcp_cp_boundary_address.incrementBin(10);
    }
    if (((IData)(__VcpIff_cp_boundary_address) & (0x0000000eU 
                                                  == __VcpValue_cp_boundary_address))) {
        this->__PVT____Vcp_cp_boundary_address.incrementBin(11);
    }
    if (((IData)(__VcpIff_cp_boundary_address) & (0x00000010U 
                                                  == __VcpValue_cp_boundary_address))) {
        this->__PVT____Vcp_cp_boundary_address.incrementBin(12);
    }
    if (((IData)(__VcpIff_cp_boundary_address) & (0x00000011U 
                                                  == __VcpValue_cp_boundary_address))) {
        this->__PVT____Vcp_cp_boundary_address.incrementBin(13);
    }
    if (((IData)(__VcpIff_cp_boundary_address) & (0x00000012U 
                                                  == __VcpValue_cp_boundary_address))) {
        this->__PVT____Vcp_cp_boundary_address.incrementBin(14);
    }
    if (((IData)(__VcpIff_cp_boundary_address) & (0x00000024U 
                                                  == __VcpValue_cp_boundary_address))) {
        this->__PVT____Vcp_cp_boundary_address.incrementBin(15);
    }
    if (((IData)(__VcpIff_cp_boundary_address) & (0x00000025U 
                                                  == __VcpValue_cp_boundary_address))) {
        this->__PVT____Vcp_cp_boundary_address.incrementBin(16);
    }
    if (((IData)(__VcpIff_cp_boundary_address) & (0x00000026U 
                                                  == __VcpValue_cp_boundary_address))) {
        this->__PVT____Vcp_cp_boundary_address.incrementBin(17);
    }
    CData/*2:0*/ __VcpValue_cp_access_type;
    __VcpValue_cp_access_type = 0;
    __VcpValue_cp_access_type = this->__PVT__acc;
    CData/*0:0*/ __VcpIff_cp_access_type;
    __VcpIff_cp_access_type = 0;
    __VcpIff_cp_access_type = ((IData)(this->__PVT__bnd_v) 
                               | (IData)(this->__PVT__win_v));
    this->__PVT____Vcp_cp_access_type.clearHitList();
    if (((IData)(__VcpIff_cp_access_type) & (0U == (IData)(__VcpValue_cp_access_type)))) {
        this->__PVT____Vcp_cp_access_type.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_access_type) & (1U == (IData)(__VcpValue_cp_access_type)))) {
        this->__PVT____Vcp_cp_access_type.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_access_type) & (2U == (IData)(__VcpValue_cp_access_type)))) {
        this->__PVT____Vcp_cp_access_type.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_access_type) & (3U == (IData)(__VcpValue_cp_access_type)))) {
        this->__PVT____Vcp_cp_access_type.incrementBin(3);
    }
    if (((IData)(__VcpIff_cp_access_type) & (4U == (IData)(__VcpValue_cp_access_type)))) {
        this->__PVT____Vcp_cp_access_type.incrementBin(4);
    }
    CData/*0:0*/ __VcpValue_cp_outcome;
    __VcpValue_cp_outcome = 0;
    __VcpValue_cp_outcome = this->__PVT__fault;
    CData/*0:0*/ __VcpIff_cp_outcome;
    __VcpIff_cp_outcome = 0;
    __VcpIff_cp_outcome = ((IData)(this->__PVT__bnd_v) 
                           | (IData)(this->__PVT__win_v));
    if (((IData)(__VcpIff_cp_outcome) & (~ (IData)(__VcpValue_cp_outcome)))) {
        this->__PVT____Vcp_cp_outcome.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_outcome) & (IData)(__VcpValue_cp_outcome))) {
        this->__PVT____Vcp_cp_outcome.incrementBin(1);
    }
    CData/*3:0*/ __VcpValue_cp_region;
    __VcpValue_cp_region = 0;
    __VcpValue_cp_region = this->__PVT__rg;
    CData/*0:0*/ __VcpIff_cp_region;
    __VcpIff_cp_region = 0;
    __VcpIff_cp_region = ((IData)(this->__PVT__bnd_v) 
                          & ((3U == (IData)(this->__PVT__rg)) 
                             | (4U == (IData)(this->__PVT__rg))));
    if (((IData)(__VcpIff_cp_region) & (3U == (IData)(__VcpValue_cp_region)))) {
        this->__PVT____Vcp_cp_region.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_region) & (4U == (IData)(__VcpValue_cp_region)))) {
        this->__PVT____Vcp_cp_region.incrementBin(1);
    }
    CData/*3:0*/ __VcpValue_cp_region_window;
    __VcpValue_cp_region_window = 0;
    __VcpValue_cp_region_window = this->__PVT__rg;
    CData/*0:0*/ __VcpIff_cp_region_window;
    __VcpIff_cp_region_window = 0;
    __VcpIff_cp_region_window = this->__PVT__win_v;
    this->__PVT____Vcp_cp_region_window.clearHitList();
    if (((IData)(__VcpIff_cp_region_window) & (5U == (IData)(__VcpValue_cp_region_window)))) {
        this->__PVT____Vcp_cp_region_window.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_region_window) & (6U == (IData)(__VcpValue_cp_region_window)))) {
        this->__PVT____Vcp_cp_region_window.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_region_window) & (7U == (IData)(__VcpValue_cp_region_window)))) {
        this->__PVT____Vcp_cp_region_window.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_region_window) & (8U == (IData)(__VcpValue_cp_region_window)))) {
        this->__PVT____Vcp_cp_region_window.incrementBin(3);
    }
    CData/*1:0*/ __VcpValue_cp_boundary_class;
    __VcpValue_cp_boundary_class = 0;
    __VcpValue_cp_boundary_class = this->__PVT__bc;
    CData/*0:0*/ __VcpIff_cp_boundary_class;
    __VcpIff_cp_boundary_class = 0;
    __VcpIff_cp_boundary_class = this->__PVT__win_v;
    this->__PVT____Vcp_cp_boundary_class.clearHitList();
    if (((IData)(__VcpIff_cp_boundary_class) & (0U 
                                                == (IData)(__VcpValue_cp_boundary_class)))) {
        this->__PVT____Vcp_cp_boundary_class.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_boundary_class) & (1U 
                                                == (IData)(__VcpValue_cp_boundary_class)))) {
        this->__PVT____Vcp_cp_boundary_class.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_boundary_class) & (2U 
                                                == (IData)(__VcpValue_cp_boundary_class)))) {
        this->__PVT____Vcp_cp_boundary_class.incrementBin(2);
    }
    CData/*2:0*/ __VcpValue_cp_special_region_scenario;
    __VcpValue_cp_special_region_scenario = 0;
    __VcpValue_cp_special_region_scenario = this->__PVT__sp;
    if ((0U == (IData)(__VcpValue_cp_special_region_scenario))) {
        this->__PVT____Vcp_cp_special_region_scenario.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_special_region_scenario))) {
        this->__PVT____Vcp_cp_special_region_scenario.incrementBin(1);
    }
    if ((2U == (IData)(__VcpValue_cp_special_region_scenario))) {
        this->__PVT____Vcp_cp_special_region_scenario.incrementBin(2);
    }
    if ((3U == (IData)(__VcpValue_cp_special_region_scenario))) {
        this->__PVT____Vcp_cp_special_region_scenario.incrementBin(3);
    }
    CData/*0:0*/ __VcpValue_cp_bus_response;
    __VcpValue_cp_bus_response = 0;
    __VcpValue_cp_bus_response = this->__PVT__buserr;
    CData/*0:0*/ __VcpIff_cp_bus_response;
    __VcpIff_cp_bus_response = 0;
    __VcpIff_cp_bus_response = this->__PVT__bus_v;
    if (((IData)(__VcpIff_cp_bus_response) & (IData)(__VcpValue_cp_bus_response))) {
        this->__PVT____Vcp_cp_bus_response.incrementBin(0);
    }
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_boundary_address, &this->__PVT____Vcp_cp_access_type}; this->__PVT____Vcx_cross_boundary_access.sample(__Vcx_cps); }
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_region_window, &this->__PVT____Vcp_cp_boundary_class, &this->__PVT____Vcp_cp_access_type}; this->__PVT____Vcx_cross_window_boundary_access.sample(__Vcx_cps); }
}

void Variane_testharness_memory_map_cov__03a__03acg_memory_map::__VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_memory_map_cov__03a__03acg_memory_map::__VnoInFunc_get_inst_coverage\n"); );
    // Body
    get_inst_coverage__Vfuncrtn = 0.0;
    double __Vcov = 0.0; double __Vtot = 0.0;
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_boundary_address.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_access_type.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_outcome.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_region.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_region_window.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_boundary_class.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_special_region_scenario.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_bus_response.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcx_cross_boundary_access.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcx_cross_window_boundary_access.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    get_inst_coverage__Vfuncrtn = (__Vtot != 0.0) ? (100.0 * __Vcov / __Vtot) : 100.0;
}

void Variane_testharness_memory_map_cov__03a__03acg_memory_map::__VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_memory_map_cov__03a__03acg_memory_map::__VnoInFunc_set_inst_name\n"); );
}

void Variane_testharness_memory_map_cov__03a__03acg_memory_map::_ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_memory_map_cov__03a__03acg_memory_map::_ctor_var_reset\n"); );
    // Body
    (void)vlSymsp;  // Prevent unused variable warning
    __PVT__bcode = 0;
    __PVT__bnd_v = 0;
    __PVT__acc = VL_SCOPED_RAND_RESET_I(3, 10711589457646033045ULL, 14651699267163694450ull);
    __PVT__fault = 0;
    __PVT__rg = VL_SCOPED_RAND_RESET_I(4, 10711589457646033045ULL, 7949930029546432755ull);
    __PVT__bc = VL_SCOPED_RAND_RESET_I(2, 10711589457646033045ULL, 10259270839825187327ull);
    __PVT__win_v = 0;
    __PVT__sp = VL_SCOPED_RAND_RESET_I(3, 10711589457646033045ULL, 8210490988071179358ull);
    __PVT__buserr = 0;
    __PVT__bus_v = 0;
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
