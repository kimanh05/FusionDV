// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_rv64i_mem_cov__03a__03acg_rv64i_mem__Vclpkg::__VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_rv64i_mem_cov__03a__03acg_rv64i_mem__Vclpkg::__VnoInFunc_get_coverage\n"); );
    // Body
    get_coverage__Vfuncrtn = 0.0;
}

void Variane_testharness_rv64i_mem_cov__03a__03acg_rv64i_mem::init(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_rv64i_mem_cov__03a__03acg_rv64i_mem::new\n"); );
    // Body
    _ctor_var_reset(vlSymsp);
    this->__PVT____Vcp_cp_load_opcode.init("cg_rv64i_mem.cp_load_opcode", 1, 7);
    this->__PVT____Vcp_cp_load_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "LB", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_mem_cov.sv", 19, 12);
    this->__PVT____Vcp_cp_load_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "LBU", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_mem_cov.sv", 19, 30);
    this->__PVT____Vcp_cp_load_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "LH", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_mem_cov.sv", 19, 50);
    this->__PVT____Vcp_cp_load_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "LHU", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_mem_cov.sv", 19, 68);
    this->__PVT____Vcp_cp_load_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "LW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_mem_cov.sv", 20, 12);
    this->__PVT____Vcp_cp_load_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "LWU", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_mem_cov.sv", 20, 30);
    this->__PVT____Vcp_cp_load_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "LD", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_mem_cov.sv", 20, 50);
    this->__PVT____Vcp_cp_load_opcode.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_rv64i_mem");
    this->__PVT____Vcp_cp_load_data_class.init("cg_rv64i_mem.cp_load_data_class", 1, 2);
    this->__PVT____Vcp_cp_load_data_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "msb0_data", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_mem_cov.sv", 23, 12);
    this->__PVT____Vcp_cp_load_data_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "msb1_data", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_mem_cov.sv", 24, 12);
    this->__PVT____Vcp_cp_load_data_class.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_rv64i_mem");
    this->__PVT____Vcp_cp_addr_offset_class.init("cg_rv64i_mem.cp_addr_offset_class", 1, 15);
    this->__PVT____Vcp_cp_addr_offset_class.addArrayNamer(VlCovBinKind::KIND_NORMAL, 8, "byte_off", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_mem_cov.sv", 27, 12);
    this->__PVT____Vcp_cp_addr_offset_class.addArrayNamer(VlCovBinKind::KIND_NORMAL, 4, "half_off", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_mem_cov.sv", 28, 12);
    this->__PVT____Vcp_cp_addr_offset_class.addArrayNamer(VlCovBinKind::KIND_NORMAL, 2, "word_off", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_mem_cov.sv", 29, 12);
    this->__PVT____Vcp_cp_addr_offset_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "dword_off0", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_mem_cov.sv", 30, 12);
    this->__PVT____Vcp_cp_addr_offset_class.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_rv64i_mem");
    this->__PVT____Vcp_cp_store_opcode.init("cg_rv64i_mem.cp_store_opcode", 1, 4);
    this->__PVT____Vcp_cp_store_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SB", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_mem_cov.sv", 34, 12);
    this->__PVT____Vcp_cp_store_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SH", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_mem_cov.sv", 34, 30);
    this->__PVT____Vcp_cp_store_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_mem_cov.sv", 34, 48);
    this->__PVT____Vcp_cp_store_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SD", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_mem_cov.sv", 34, 66);
    this->__PVT____Vcp_cp_store_opcode.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_rv64i_mem");
    this->__PVT____Vcp_cp_store_byte_lane.init("cg_rv64i_mem.cp_store_byte_lane", 1, 15);
    this->__PVT____Vcp_cp_store_byte_lane.addArrayNamer(VlCovBinKind::KIND_NORMAL, 8, "SB_lane", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_mem_cov.sv", 37, 12);
    this->__PVT____Vcp_cp_store_byte_lane.addArrayNamer(VlCovBinKind::KIND_NORMAL, 4, "SH_lane", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_mem_cov.sv", 38, 12);
    this->__PVT____Vcp_cp_store_byte_lane.addArrayNamer(VlCovBinKind::KIND_NORMAL, 2, "SW_lane", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_mem_cov.sv", 39, 12);
    this->__PVT____Vcp_cp_store_byte_lane.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SD_lane0", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_mem_cov.sv", 40, 12);
    this->__PVT____Vcp_cp_store_byte_lane.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_rv64i_mem");
}

void Variane_testharness_rv64i_mem_cov__03a__03acg_rv64i_mem::__VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, SData/*8:0*/ mn, CData/*0:0*/ is_ld, CData/*0:0*/ is_st, CData/*0:0*/ msb, CData/*4:0*/ so) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_rv64i_mem_cov__03a__03acg_rv64i_mem::__VnoInFunc_sample\n"); );
    // Body
    this->__PVT__mn = mn;
    this->__PVT__is_ld = is_ld;
    this->__PVT__is_st = is_st;
    this->__PVT__msb = msb;
    this->__PVT__so = so;
    SData/*8:0*/ __VcpValue_cp_load_opcode;
    __VcpValue_cp_load_opcode = 0;
    __VcpValue_cp_load_opcode = this->__PVT__mn;
    CData/*0:0*/ __VcpIff_cp_load_opcode;
    __VcpIff_cp_load_opcode = 0;
    __VcpIff_cp_load_opcode = this->__PVT__is_ld;
    if (((IData)(__VcpIff_cp_load_opcode) & (0x000bU 
                                             == (IData)(__VcpValue_cp_load_opcode)))) {
        this->__PVT____Vcp_cp_load_opcode.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_load_opcode) & (0x000fU 
                                             == (IData)(__VcpValue_cp_load_opcode)))) {
        this->__PVT____Vcp_cp_load_opcode.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_load_opcode) & (0x000cU 
                                             == (IData)(__VcpValue_cp_load_opcode)))) {
        this->__PVT____Vcp_cp_load_opcode.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_load_opcode) & (0x0010U 
                                             == (IData)(__VcpValue_cp_load_opcode)))) {
        this->__PVT____Vcp_cp_load_opcode.incrementBin(3);
    }
    if (((IData)(__VcpIff_cp_load_opcode) & (0x000dU 
                                             == (IData)(__VcpValue_cp_load_opcode)))) {
        this->__PVT____Vcp_cp_load_opcode.incrementBin(4);
    }
    if (((IData)(__VcpIff_cp_load_opcode) & (0x0011U 
                                             == (IData)(__VcpValue_cp_load_opcode)))) {
        this->__PVT____Vcp_cp_load_opcode.incrementBin(5);
    }
    if (((IData)(__VcpIff_cp_load_opcode) & (0x000eU 
                                             == (IData)(__VcpValue_cp_load_opcode)))) {
        this->__PVT____Vcp_cp_load_opcode.incrementBin(6);
    }
    CData/*0:0*/ __VcpValue_cp_load_data_class;
    __VcpValue_cp_load_data_class = 0;
    __VcpValue_cp_load_data_class = this->__PVT__msb;
    CData/*0:0*/ __VcpIff_cp_load_data_class;
    __VcpIff_cp_load_data_class = 0;
    __VcpIff_cp_load_data_class = this->__PVT__is_ld;
    if (((IData)(__VcpIff_cp_load_data_class) & (~ (IData)(__VcpValue_cp_load_data_class)))) {
        this->__PVT____Vcp_cp_load_data_class.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_load_data_class) & (IData)(__VcpValue_cp_load_data_class))) {
        this->__PVT____Vcp_cp_load_data_class.incrementBin(1);
    }
    CData/*4:0*/ __VcpValue_cp_addr_offset_class;
    __VcpValue_cp_addr_offset_class = 0;
    __VcpValue_cp_addr_offset_class = this->__PVT__so;
    CData/*0:0*/ __VcpIff_cp_addr_offset_class;
    __VcpIff_cp_addr_offset_class = 0;
    __VcpIff_cp_addr_offset_class = this->__PVT__is_ld;
    if (((IData)(__VcpIff_cp_addr_offset_class) & (0U 
                                                   == (IData)(__VcpValue_cp_addr_offset_class)))) {
        this->__PVT____Vcp_cp_addr_offset_class.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_addr_offset_class) & (1U 
                                                   == (IData)(__VcpValue_cp_addr_offset_class)))) {
        this->__PVT____Vcp_cp_addr_offset_class.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_addr_offset_class) & (2U 
                                                   == (IData)(__VcpValue_cp_addr_offset_class)))) {
        this->__PVT____Vcp_cp_addr_offset_class.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_addr_offset_class) & (3U 
                                                   == (IData)(__VcpValue_cp_addr_offset_class)))) {
        this->__PVT____Vcp_cp_addr_offset_class.incrementBin(3);
    }
    if (((IData)(__VcpIff_cp_addr_offset_class) & (4U 
                                                   == (IData)(__VcpValue_cp_addr_offset_class)))) {
        this->__PVT____Vcp_cp_addr_offset_class.incrementBin(4);
    }
    if (((IData)(__VcpIff_cp_addr_offset_class) & (5U 
                                                   == (IData)(__VcpValue_cp_addr_offset_class)))) {
        this->__PVT____Vcp_cp_addr_offset_class.incrementBin(5);
    }
    if (((IData)(__VcpIff_cp_addr_offset_class) & (6U 
                                                   == (IData)(__VcpValue_cp_addr_offset_class)))) {
        this->__PVT____Vcp_cp_addr_offset_class.incrementBin(6);
    }
    if (((IData)(__VcpIff_cp_addr_offset_class) & (7U 
                                                   == (IData)(__VcpValue_cp_addr_offset_class)))) {
        this->__PVT____Vcp_cp_addr_offset_class.incrementBin(7);
    }
    if (((IData)(__VcpIff_cp_addr_offset_class) & (8U 
                                                   == (IData)(__VcpValue_cp_addr_offset_class)))) {
        this->__PVT____Vcp_cp_addr_offset_class.incrementBin(8);
    }
    if (((IData)(__VcpIff_cp_addr_offset_class) & (0x0aU 
                                                   == (IData)(__VcpValue_cp_addr_offset_class)))) {
        this->__PVT____Vcp_cp_addr_offset_class.incrementBin(9);
    }
    if (((IData)(__VcpIff_cp_addr_offset_class) & (0x0cU 
                                                   == (IData)(__VcpValue_cp_addr_offset_class)))) {
        this->__PVT____Vcp_cp_addr_offset_class.incrementBin(10);
    }
    if (((IData)(__VcpIff_cp_addr_offset_class) & (0x0eU 
                                                   == (IData)(__VcpValue_cp_addr_offset_class)))) {
        this->__PVT____Vcp_cp_addr_offset_class.incrementBin(11);
    }
    if (((IData)(__VcpIff_cp_addr_offset_class) & (0x10U 
                                                   == (IData)(__VcpValue_cp_addr_offset_class)))) {
        this->__PVT____Vcp_cp_addr_offset_class.incrementBin(12);
    }
    if (((IData)(__VcpIff_cp_addr_offset_class) & (0x14U 
                                                   == (IData)(__VcpValue_cp_addr_offset_class)))) {
        this->__PVT____Vcp_cp_addr_offset_class.incrementBin(13);
    }
    if (((IData)(__VcpIff_cp_addr_offset_class) & (0x18U 
                                                   == (IData)(__VcpValue_cp_addr_offset_class)))) {
        this->__PVT____Vcp_cp_addr_offset_class.incrementBin(14);
    }
    SData/*8:0*/ __VcpValue_cp_store_opcode;
    __VcpValue_cp_store_opcode = 0;
    __VcpValue_cp_store_opcode = this->__PVT__mn;
    CData/*0:0*/ __VcpIff_cp_store_opcode;
    __VcpIff_cp_store_opcode = 0;
    __VcpIff_cp_store_opcode = this->__PVT__is_st;
    if (((IData)(__VcpIff_cp_store_opcode) & (0x0012U 
                                              == (IData)(__VcpValue_cp_store_opcode)))) {
        this->__PVT____Vcp_cp_store_opcode.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_store_opcode) & (0x0013U 
                                              == (IData)(__VcpValue_cp_store_opcode)))) {
        this->__PVT____Vcp_cp_store_opcode.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_store_opcode) & (0x0014U 
                                              == (IData)(__VcpValue_cp_store_opcode)))) {
        this->__PVT____Vcp_cp_store_opcode.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_store_opcode) & (0x0015U 
                                              == (IData)(__VcpValue_cp_store_opcode)))) {
        this->__PVT____Vcp_cp_store_opcode.incrementBin(3);
    }
    CData/*4:0*/ __VcpValue_cp_store_byte_lane;
    __VcpValue_cp_store_byte_lane = 0;
    __VcpValue_cp_store_byte_lane = this->__PVT__so;
    CData/*0:0*/ __VcpIff_cp_store_byte_lane;
    __VcpIff_cp_store_byte_lane = 0;
    __VcpIff_cp_store_byte_lane = this->__PVT__is_st;
    if (((IData)(__VcpIff_cp_store_byte_lane) & (0U 
                                                 == (IData)(__VcpValue_cp_store_byte_lane)))) {
        this->__PVT____Vcp_cp_store_byte_lane.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_store_byte_lane) & (1U 
                                                 == (IData)(__VcpValue_cp_store_byte_lane)))) {
        this->__PVT____Vcp_cp_store_byte_lane.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_store_byte_lane) & (2U 
                                                 == (IData)(__VcpValue_cp_store_byte_lane)))) {
        this->__PVT____Vcp_cp_store_byte_lane.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_store_byte_lane) & (3U 
                                                 == (IData)(__VcpValue_cp_store_byte_lane)))) {
        this->__PVT____Vcp_cp_store_byte_lane.incrementBin(3);
    }
    if (((IData)(__VcpIff_cp_store_byte_lane) & (4U 
                                                 == (IData)(__VcpValue_cp_store_byte_lane)))) {
        this->__PVT____Vcp_cp_store_byte_lane.incrementBin(4);
    }
    if (((IData)(__VcpIff_cp_store_byte_lane) & (5U 
                                                 == (IData)(__VcpValue_cp_store_byte_lane)))) {
        this->__PVT____Vcp_cp_store_byte_lane.incrementBin(5);
    }
    if (((IData)(__VcpIff_cp_store_byte_lane) & (6U 
                                                 == (IData)(__VcpValue_cp_store_byte_lane)))) {
        this->__PVT____Vcp_cp_store_byte_lane.incrementBin(6);
    }
    if (((IData)(__VcpIff_cp_store_byte_lane) & (7U 
                                                 == (IData)(__VcpValue_cp_store_byte_lane)))) {
        this->__PVT____Vcp_cp_store_byte_lane.incrementBin(7);
    }
    if (((IData)(__VcpIff_cp_store_byte_lane) & (8U 
                                                 == (IData)(__VcpValue_cp_store_byte_lane)))) {
        this->__PVT____Vcp_cp_store_byte_lane.incrementBin(8);
    }
    if (((IData)(__VcpIff_cp_store_byte_lane) & (0x0aU 
                                                 == (IData)(__VcpValue_cp_store_byte_lane)))) {
        this->__PVT____Vcp_cp_store_byte_lane.incrementBin(9);
    }
    if (((IData)(__VcpIff_cp_store_byte_lane) & (0x0cU 
                                                 == (IData)(__VcpValue_cp_store_byte_lane)))) {
        this->__PVT____Vcp_cp_store_byte_lane.incrementBin(10);
    }
    if (((IData)(__VcpIff_cp_store_byte_lane) & (0x0eU 
                                                 == (IData)(__VcpValue_cp_store_byte_lane)))) {
        this->__PVT____Vcp_cp_store_byte_lane.incrementBin(11);
    }
    if (((IData)(__VcpIff_cp_store_byte_lane) & (0x10U 
                                                 == (IData)(__VcpValue_cp_store_byte_lane)))) {
        this->__PVT____Vcp_cp_store_byte_lane.incrementBin(12);
    }
    if (((IData)(__VcpIff_cp_store_byte_lane) & (0x14U 
                                                 == (IData)(__VcpValue_cp_store_byte_lane)))) {
        this->__PVT____Vcp_cp_store_byte_lane.incrementBin(13);
    }
    if (((IData)(__VcpIff_cp_store_byte_lane) & (0x18U 
                                                 == (IData)(__VcpValue_cp_store_byte_lane)))) {
        this->__PVT____Vcp_cp_store_byte_lane.incrementBin(14);
    }
}

void Variane_testharness_rv64i_mem_cov__03a__03acg_rv64i_mem::__VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_rv64i_mem_cov__03a__03acg_rv64i_mem::__VnoInFunc_get_inst_coverage\n"); );
    // Body
    get_inst_coverage__Vfuncrtn = 0.0;
    double __Vcov = 0.0; double __Vtot = 0.0;
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_load_opcode.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_load_data_class.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_addr_offset_class.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_store_opcode.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_store_byte_lane.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    get_inst_coverage__Vfuncrtn = (__Vtot != 0.0) ? (100.0 * __Vcov / __Vtot) : 100.0;
}

void Variane_testharness_rv64i_mem_cov__03a__03acg_rv64i_mem::__VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_rv64i_mem_cov__03a__03acg_rv64i_mem::__VnoInFunc_set_inst_name\n"); );
}

void Variane_testharness_rv64i_mem_cov__03a__03acg_rv64i_mem::_ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_rv64i_mem_cov__03a__03acg_rv64i_mem::_ctor_var_reset\n"); );
    // Body
    (void)vlSymsp;  // Prevent unused variable warning
    __PVT__mn = VL_SCOPED_RAND_RESET_I(9, 10711108394084752207ULL, 7565872920418908903ull);
    __PVT__is_ld = 0;
    __PVT__is_st = 0;
    __PVT__msb = 0;
    __PVT__so = VL_SCOPED_RAND_RESET_I(5, 10711108394084752207ULL, 1100368490888262032ull);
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
