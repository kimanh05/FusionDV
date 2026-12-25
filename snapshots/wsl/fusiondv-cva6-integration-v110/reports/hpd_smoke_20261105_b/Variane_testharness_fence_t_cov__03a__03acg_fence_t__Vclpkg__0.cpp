// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_fence_t_cov__03a__03acg_fence_t__Vclpkg::__VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_fence_t_cov__03a__03acg_fence_t__Vclpkg::__VnoInFunc_get_coverage\n"); );
    // Body
    get_coverage__Vfuncrtn = 0.0;
}

void Variane_testharness_fence_t_cov__03a__03acg_fence_t::init(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_fence_t_cov__03a__03acg_fence_t::new\n"); );
    // Body
    _ctor_var_reset(vlSymsp);
    this->__PVT____Vcp_cp_opcode0b.init("cg_fence_t.cp_opcode0b", 1, 1);
    this->__PVT____Vcp_cp_opcode0b.addSingleNamer(VlCovBinKind::KIND_NORMAL, "opcode_0x0B", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv", 37, 12);
    this->__PVT____Vcp_cp_opcode0b.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_fence_t");
    this->__PVT____Vcp_cp_field_pattern.init("cg_fence_t.cp_field_pattern", 1, 20);
    this->__PVT____Vcp_cp_field_pattern.addSingleNamer(VlCovBinKind::KIND_NORMAL, "all_nonopcode_fields_zero", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv", 40, 12);
    this->__PVT____Vcp_cp_field_pattern.addSingleNamer(VlCovBinKind::KIND_NORMAL, "all_nonopcode_fields_one", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv", 41, 12);
    this->__PVT____Vcp_cp_field_pattern.addArrayNamer(VlCovBinKind::KIND_NORMAL, 8, "funct3_each_0_to_7", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv", 42, 12);
    this->__PVT____Vcp_cp_field_pattern.addSingleNamer(VlCovBinKind::KIND_NORMAL, "rd_x0", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv", 43, 12);
    this->__PVT____Vcp_cp_field_pattern.addSingleNamer(VlCovBinKind::KIND_NORMAL, "rd_x1", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv", 43, 39);
    this->__PVT____Vcp_cp_field_pattern.addSingleNamer(VlCovBinKind::KIND_NORMAL, "rd_other", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv", 43, 66);
    this->__PVT____Vcp_cp_field_pattern.addSingleNamer(VlCovBinKind::KIND_NORMAL, "rs1_x0", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv", 44, 12);
    this->__PVT____Vcp_cp_field_pattern.addSingleNamer(VlCovBinKind::KIND_NORMAL, "rs1_x1", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv", 44, 39);
    this->__PVT____Vcp_cp_field_pattern.addSingleNamer(VlCovBinKind::KIND_NORMAL, "rs1_other", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv", 44, 66);
    this->__PVT____Vcp_cp_field_pattern.addSingleNamer(VlCovBinKind::KIND_NORMAL, "rs2_x0", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv", 45, 12);
    this->__PVT____Vcp_cp_field_pattern.addSingleNamer(VlCovBinKind::KIND_NORMAL, "rs2_x1", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv", 45, 39);
    this->__PVT____Vcp_cp_field_pattern.addSingleNamer(VlCovBinKind::KIND_NORMAL, "rs2_other", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv", 45, 66);
    this->__PVT____Vcp_cp_field_pattern.addSingleNamer(VlCovBinKind::KIND_NORMAL, "at_least_16_random_nonopcode_patterns", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv", 46, 12);
    this->__PVT____Vcp_cp_field_pattern.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_fence_t");
    this->__PVT____Vcp_cp_pad_class.init("cg_fence_t.cp_pad_class", 1, 2);
    this->__PVT____Vcp_cp_pad_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "pad_0", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv", 50, 12);
    this->__PVT____Vcp_cp_pad_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "pad_nonzero", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv", 51, 12);
    this->__PVT____Vcp_cp_pad_class.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_fence_t");
    this->__PVT____Vcp_cp_prefence_activity.init("cg_fence_t.cp_prefence_activity", 1, 3);
    this->__PVT____Vcp_cp_prefence_activity.addSingleNamer(VlCovBinKind::KIND_NORMAL, "none", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv", 54, 12);
    this->__PVT____Vcp_cp_prefence_activity.addSingleNamer(VlCovBinKind::KIND_NORMAL, "outstanding_load_or_store", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv", 55, 12);
    this->__PVT____Vcp_cp_prefence_activity.addSingleNamer(VlCovBinKind::KIND_NORMAL, "cache_activity_if_observable", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv", 56, 12);
    this->__PVT____Vcp_cp_prefence_activity.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_fence_t");
    this->__PVT____Vcp_cp_observed_effect.init("cg_fence_t.cp_observed_effect", 1, 3);
    this->__PVT____Vcp_cp_observed_effect.addSingleNamer(VlCovBinKind::KIND_NORMAL, "pipeline_drain_seen", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv", 59, 12);
    this->__PVT____Vcp_cp_observed_effect.addSingleNamer(VlCovBinKind::KIND_NORMAL, "required_flush_seen", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv", 60, 12);
    this->__PVT____Vcp_cp_observed_effect.addSingleNamer(VlCovBinKind::KIND_NORMAL, "completion_seen", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv", 61, 12);
    this->__PVT____Vcp_cp_observed_effect.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_fence_t");
    this->__PVT____Vcp_cp_pad_pattern.init("cg_fence_t.cp_pad_pattern", 1, 35);
    this->__PVT____Vcp_cp_pad_pattern.addSingleNamer(VlCovBinKind::KIND_NORMAL, "pattern_0x00000000", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv", 65, 12);
    this->__PVT____Vcp_cp_pad_pattern.addSingleNamer(VlCovBinKind::KIND_NORMAL, "pattern_0xFFFFFFFF", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv", 66, 12);
    this->__PVT____Vcp_cp_pad_pattern.addSingleNamer(VlCovBinKind::KIND_NORMAL, "pattern_0x00000001", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv", 67, 12);
    this->__PVT____Vcp_cp_pad_pattern.addArrayNamer(VlCovBinKind::KIND_NORMAL, 32, "walking_1_each_of_32_bits", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv", 68, 12);
    this->__PVT____Vcp_cp_pad_pattern.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_fence_t");
    this->__PVT____Vcp_cp_ceil_trigger.init("cg_fence_t.cp_ceil_trigger", 1, 2);
    this->__PVT____Vcp_cp_ceil_trigger.addSingleNamer(VlCovBinKind::KIND_NORMAL, "MTIP_edge", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv", 71, 12);
    this->__PVT____Vcp_cp_ceil_trigger.addSingleNamer(VlCovBinKind::KIND_NORMAL, "U_mode_exit", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv", 72, 12);
    this->__PVT____Vcp_cp_ceil_trigger.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_fence_t");
    this->__PVT____Vcp_cp_ceil_high_zero.init("cg_fence_t.cp_ceil_high_zero", 1, 1);
    this->__PVT____Vcp_cp_ceil_high_zero.addSingleNamer(VlCovBinKind::KIND_NORMAL, "bits63_33_all_zero", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv", 75, 12);
    this->__PVT____Vcp_cp_ceil_high_zero.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_fence_t");
    this->__PVT____Vcp_cp_ceil_relation.init("cg_fence_t.cp_ceil_relation", 1, 2);
    this->__PVT____Vcp_cp_ceil_relation.addSingleNamer(VlCovBinKind::KIND_NORMAL, "same_when_new_measurement_not_larger", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv", 78, 12);
    this->__PVT____Vcp_cp_ceil_relation.addSingleNamer(VlCovBinKind::KIND_NORMAL, "increase_when_new_measurement_larger", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_t_cov.sv", 79, 12);
    this->__PVT____Vcp_cp_ceil_relation.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_fence_t");
}

void Variane_testharness_fence_t_cov__03a__03acg_fence_t::__VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, CData/*0:0*/ op_v, CData/*4:0*/ fp, CData/*0:0*/ pad_nz, CData/*0:0*/ pad_v, CData/*1:0*/ pa, CData/*1:0*/ oe, IData/*31:0*/ padc, CData/*0:0*/ padc_v, CData/*1:0*/ ct, CData/*0:0*/ hz, CData/*0:0*/ hz_v, CData/*1:0*/ cr) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_fence_t_cov__03a__03acg_fence_t::__VnoInFunc_sample\n"); );
    // Body
    this->__PVT__op_v = op_v;
    this->__PVT__fp = fp;
    this->__PVT__pad_nz = pad_nz;
    this->__PVT__pad_v = pad_v;
    this->__PVT__pa = pa;
    this->__PVT__oe = oe;
    this->__PVT__padc = padc;
    this->__PVT__padc_v = padc_v;
    this->__PVT__ct = ct;
    this->__PVT__hz = hz;
    this->__PVT__hz_v = hz_v;
    this->__PVT__cr = cr;
    CData/*0:0*/ __VcpValue_cp_opcode0b;
    __VcpValue_cp_opcode0b = 0;
    __VcpValue_cp_opcode0b = this->__PVT__op_v;
    if (__VcpValue_cp_opcode0b) {
        this->__PVT____Vcp_cp_opcode0b.incrementBin(0);
    }
    CData/*4:0*/ __VcpValue_cp_field_pattern;
    __VcpValue_cp_field_pattern = 0;
    __VcpValue_cp_field_pattern = this->__PVT__fp;
    if ((0U == (IData)(__VcpValue_cp_field_pattern))) {
        this->__PVT____Vcp_cp_field_pattern.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_field_pattern))) {
        this->__PVT____Vcp_cp_field_pattern.incrementBin(1);
    }
    if ((2U == (IData)(__VcpValue_cp_field_pattern))) {
        this->__PVT____Vcp_cp_field_pattern.incrementBin(2);
    }
    if ((3U == (IData)(__VcpValue_cp_field_pattern))) {
        this->__PVT____Vcp_cp_field_pattern.incrementBin(3);
    }
    if ((4U == (IData)(__VcpValue_cp_field_pattern))) {
        this->__PVT____Vcp_cp_field_pattern.incrementBin(4);
    }
    if ((5U == (IData)(__VcpValue_cp_field_pattern))) {
        this->__PVT____Vcp_cp_field_pattern.incrementBin(5);
    }
    if ((6U == (IData)(__VcpValue_cp_field_pattern))) {
        this->__PVT____Vcp_cp_field_pattern.incrementBin(6);
    }
    if ((7U == (IData)(__VcpValue_cp_field_pattern))) {
        this->__PVT____Vcp_cp_field_pattern.incrementBin(7);
    }
    if ((8U == (IData)(__VcpValue_cp_field_pattern))) {
        this->__PVT____Vcp_cp_field_pattern.incrementBin(8);
    }
    if ((9U == (IData)(__VcpValue_cp_field_pattern))) {
        this->__PVT____Vcp_cp_field_pattern.incrementBin(9);
    }
    if ((0x0aU == (IData)(__VcpValue_cp_field_pattern))) {
        this->__PVT____Vcp_cp_field_pattern.incrementBin(10);
    }
    if ((0x0bU == (IData)(__VcpValue_cp_field_pattern))) {
        this->__PVT____Vcp_cp_field_pattern.incrementBin(11);
    }
    if ((0x0cU == (IData)(__VcpValue_cp_field_pattern))) {
        this->__PVT____Vcp_cp_field_pattern.incrementBin(12);
    }
    if ((0x0dU == (IData)(__VcpValue_cp_field_pattern))) {
        this->__PVT____Vcp_cp_field_pattern.incrementBin(13);
    }
    if ((0x0eU == (IData)(__VcpValue_cp_field_pattern))) {
        this->__PVT____Vcp_cp_field_pattern.incrementBin(14);
    }
    if ((0x0fU == (IData)(__VcpValue_cp_field_pattern))) {
        this->__PVT____Vcp_cp_field_pattern.incrementBin(15);
    }
    if ((0x10U == (IData)(__VcpValue_cp_field_pattern))) {
        this->__PVT____Vcp_cp_field_pattern.incrementBin(16);
    }
    if ((0x11U == (IData)(__VcpValue_cp_field_pattern))) {
        this->__PVT____Vcp_cp_field_pattern.incrementBin(17);
    }
    if ((0x12U == (IData)(__VcpValue_cp_field_pattern))) {
        this->__PVT____Vcp_cp_field_pattern.incrementBin(18);
    }
    if ((0x13U == (IData)(__VcpValue_cp_field_pattern))) {
        this->__PVT____Vcp_cp_field_pattern.incrementBin(19);
    }
    CData/*0:0*/ __VcpValue_cp_pad_class;
    __VcpValue_cp_pad_class = 0;
    __VcpValue_cp_pad_class = this->__PVT__pad_nz;
    CData/*0:0*/ __VcpIff_cp_pad_class;
    __VcpIff_cp_pad_class = 0;
    __VcpIff_cp_pad_class = this->__PVT__pad_v;
    if (((IData)(__VcpIff_cp_pad_class) & (~ (IData)(__VcpValue_cp_pad_class)))) {
        this->__PVT____Vcp_cp_pad_class.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_pad_class) & (IData)(__VcpValue_cp_pad_class))) {
        this->__PVT____Vcp_cp_pad_class.incrementBin(1);
    }
    CData/*1:0*/ __VcpValue_cp_prefence_activity;
    __VcpValue_cp_prefence_activity = 0;
    __VcpValue_cp_prefence_activity = this->__PVT__pa;
    if ((0U == (IData)(__VcpValue_cp_prefence_activity))) {
        this->__PVT____Vcp_cp_prefence_activity.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_prefence_activity))) {
        this->__PVT____Vcp_cp_prefence_activity.incrementBin(1);
    }
    if ((2U == (IData)(__VcpValue_cp_prefence_activity))) {
        this->__PVT____Vcp_cp_prefence_activity.incrementBin(2);
    }
    CData/*1:0*/ __VcpValue_cp_observed_effect;
    __VcpValue_cp_observed_effect = 0;
    __VcpValue_cp_observed_effect = this->__PVT__oe;
    if ((0U == (IData)(__VcpValue_cp_observed_effect))) {
        this->__PVT____Vcp_cp_observed_effect.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_observed_effect))) {
        this->__PVT____Vcp_cp_observed_effect.incrementBin(1);
    }
    if ((2U == (IData)(__VcpValue_cp_observed_effect))) {
        this->__PVT____Vcp_cp_observed_effect.incrementBin(2);
    }
    IData/*31:0*/ __VcpValue_cp_pad_pattern;
    __VcpValue_cp_pad_pattern = 0;
    __VcpValue_cp_pad_pattern = this->__PVT__padc;
    CData/*0:0*/ __VcpIff_cp_pad_pattern;
    __VcpIff_cp_pad_pattern = 0;
    __VcpIff_cp_pad_pattern = this->__PVT__padc_v;
    if (((IData)(__VcpIff_cp_pad_pattern) & (0U == __VcpValue_cp_pad_pattern))) {
        this->__PVT____Vcp_cp_pad_pattern.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_pad_pattern) & (1U == __VcpValue_cp_pad_pattern))) {
        this->__PVT____Vcp_cp_pad_pattern.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_pad_pattern) & (2U == __VcpValue_cp_pad_pattern))) {
        this->__PVT____Vcp_cp_pad_pattern.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_pad_pattern) & (2U == __VcpValue_cp_pad_pattern))) {
        this->__PVT____Vcp_cp_pad_pattern.incrementBin(3);
    }
    if (((IData)(__VcpIff_cp_pad_pattern) & (3U == __VcpValue_cp_pad_pattern))) {
        this->__PVT____Vcp_cp_pad_pattern.incrementBin(4);
    }
    if (((IData)(__VcpIff_cp_pad_pattern) & (4U == __VcpValue_cp_pad_pattern))) {
        this->__PVT____Vcp_cp_pad_pattern.incrementBin(5);
    }
    if (((IData)(__VcpIff_cp_pad_pattern) & (5U == __VcpValue_cp_pad_pattern))) {
        this->__PVT____Vcp_cp_pad_pattern.incrementBin(6);
    }
    if (((IData)(__VcpIff_cp_pad_pattern) & (6U == __VcpValue_cp_pad_pattern))) {
        this->__PVT____Vcp_cp_pad_pattern.incrementBin(7);
    }
    if (((IData)(__VcpIff_cp_pad_pattern) & (7U == __VcpValue_cp_pad_pattern))) {
        this->__PVT____Vcp_cp_pad_pattern.incrementBin(8);
    }
    if (((IData)(__VcpIff_cp_pad_pattern) & (8U == __VcpValue_cp_pad_pattern))) {
        this->__PVT____Vcp_cp_pad_pattern.incrementBin(9);
    }
    if (((IData)(__VcpIff_cp_pad_pattern) & (9U == __VcpValue_cp_pad_pattern))) {
        this->__PVT____Vcp_cp_pad_pattern.incrementBin(10);
    }
    if (((IData)(__VcpIff_cp_pad_pattern) & (0x0000000aU 
                                             == __VcpValue_cp_pad_pattern))) {
        this->__PVT____Vcp_cp_pad_pattern.incrementBin(11);
    }
    if (((IData)(__VcpIff_cp_pad_pattern) & (0x0000000bU 
                                             == __VcpValue_cp_pad_pattern))) {
        this->__PVT____Vcp_cp_pad_pattern.incrementBin(12);
    }
    if (((IData)(__VcpIff_cp_pad_pattern) & (0x0000000cU 
                                             == __VcpValue_cp_pad_pattern))) {
        this->__PVT____Vcp_cp_pad_pattern.incrementBin(13);
    }
    if (((IData)(__VcpIff_cp_pad_pattern) & (0x0000000dU 
                                             == __VcpValue_cp_pad_pattern))) {
        this->__PVT____Vcp_cp_pad_pattern.incrementBin(14);
    }
    if (((IData)(__VcpIff_cp_pad_pattern) & (0x0000000eU 
                                             == __VcpValue_cp_pad_pattern))) {
        this->__PVT____Vcp_cp_pad_pattern.incrementBin(15);
    }
    if (((IData)(__VcpIff_cp_pad_pattern) & (0x0000000fU 
                                             == __VcpValue_cp_pad_pattern))) {
        this->__PVT____Vcp_cp_pad_pattern.incrementBin(16);
    }
    if (((IData)(__VcpIff_cp_pad_pattern) & (0x00000010U 
                                             == __VcpValue_cp_pad_pattern))) {
        this->__PVT____Vcp_cp_pad_pattern.incrementBin(17);
    }
    if (((IData)(__VcpIff_cp_pad_pattern) & (0x00000011U 
                                             == __VcpValue_cp_pad_pattern))) {
        this->__PVT____Vcp_cp_pad_pattern.incrementBin(18);
    }
    if (((IData)(__VcpIff_cp_pad_pattern) & (0x00000012U 
                                             == __VcpValue_cp_pad_pattern))) {
        this->__PVT____Vcp_cp_pad_pattern.incrementBin(19);
    }
    if (((IData)(__VcpIff_cp_pad_pattern) & (0x00000013U 
                                             == __VcpValue_cp_pad_pattern))) {
        this->__PVT____Vcp_cp_pad_pattern.incrementBin(20);
    }
    if (((IData)(__VcpIff_cp_pad_pattern) & (0x00000014U 
                                             == __VcpValue_cp_pad_pattern))) {
        this->__PVT____Vcp_cp_pad_pattern.incrementBin(21);
    }
    if (((IData)(__VcpIff_cp_pad_pattern) & (0x00000015U 
                                             == __VcpValue_cp_pad_pattern))) {
        this->__PVT____Vcp_cp_pad_pattern.incrementBin(22);
    }
    if (((IData)(__VcpIff_cp_pad_pattern) & (0x00000016U 
                                             == __VcpValue_cp_pad_pattern))) {
        this->__PVT____Vcp_cp_pad_pattern.incrementBin(23);
    }
    if (((IData)(__VcpIff_cp_pad_pattern) & (0x00000017U 
                                             == __VcpValue_cp_pad_pattern))) {
        this->__PVT____Vcp_cp_pad_pattern.incrementBin(24);
    }
    if (((IData)(__VcpIff_cp_pad_pattern) & (0x00000018U 
                                             == __VcpValue_cp_pad_pattern))) {
        this->__PVT____Vcp_cp_pad_pattern.incrementBin(25);
    }
    if (((IData)(__VcpIff_cp_pad_pattern) & (0x00000019U 
                                             == __VcpValue_cp_pad_pattern))) {
        this->__PVT____Vcp_cp_pad_pattern.incrementBin(26);
    }
    if (((IData)(__VcpIff_cp_pad_pattern) & (0x0000001aU 
                                             == __VcpValue_cp_pad_pattern))) {
        this->__PVT____Vcp_cp_pad_pattern.incrementBin(27);
    }
    if (((IData)(__VcpIff_cp_pad_pattern) & (0x0000001bU 
                                             == __VcpValue_cp_pad_pattern))) {
        this->__PVT____Vcp_cp_pad_pattern.incrementBin(28);
    }
    if (((IData)(__VcpIff_cp_pad_pattern) & (0x0000001cU 
                                             == __VcpValue_cp_pad_pattern))) {
        this->__PVT____Vcp_cp_pad_pattern.incrementBin(29);
    }
    if (((IData)(__VcpIff_cp_pad_pattern) & (0x0000001dU 
                                             == __VcpValue_cp_pad_pattern))) {
        this->__PVT____Vcp_cp_pad_pattern.incrementBin(30);
    }
    if (((IData)(__VcpIff_cp_pad_pattern) & (0x0000001eU 
                                             == __VcpValue_cp_pad_pattern))) {
        this->__PVT____Vcp_cp_pad_pattern.incrementBin(31);
    }
    if (((IData)(__VcpIff_cp_pad_pattern) & (0x0000001fU 
                                             == __VcpValue_cp_pad_pattern))) {
        this->__PVT____Vcp_cp_pad_pattern.incrementBin(32);
    }
    if (((IData)(__VcpIff_cp_pad_pattern) & (0x00000020U 
                                             == __VcpValue_cp_pad_pattern))) {
        this->__PVT____Vcp_cp_pad_pattern.incrementBin(33);
    }
    if (((IData)(__VcpIff_cp_pad_pattern) & (0x00000021U 
                                             == __VcpValue_cp_pad_pattern))) {
        this->__PVT____Vcp_cp_pad_pattern.incrementBin(34);
    }
    CData/*1:0*/ __VcpValue_cp_ceil_trigger;
    __VcpValue_cp_ceil_trigger = 0;
    __VcpValue_cp_ceil_trigger = this->__PVT__ct;
    if ((0U == (IData)(__VcpValue_cp_ceil_trigger))) {
        this->__PVT____Vcp_cp_ceil_trigger.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_ceil_trigger))) {
        this->__PVT____Vcp_cp_ceil_trigger.incrementBin(1);
    }
    CData/*0:0*/ __VcpValue_cp_ceil_high_zero;
    __VcpValue_cp_ceil_high_zero = 0;
    __VcpValue_cp_ceil_high_zero = this->__PVT__hz;
    CData/*0:0*/ __VcpIff_cp_ceil_high_zero;
    __VcpIff_cp_ceil_high_zero = 0;
    __VcpIff_cp_ceil_high_zero = this->__PVT__hz_v;
    if (((IData)(__VcpIff_cp_ceil_high_zero) & (IData)(__VcpValue_cp_ceil_high_zero))) {
        this->__PVT____Vcp_cp_ceil_high_zero.incrementBin(0);
    }
    CData/*1:0*/ __VcpValue_cp_ceil_relation;
    __VcpValue_cp_ceil_relation = 0;
    __VcpValue_cp_ceil_relation = this->__PVT__cr;
    if ((0U == (IData)(__VcpValue_cp_ceil_relation))) {
        this->__PVT____Vcp_cp_ceil_relation.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_ceil_relation))) {
        this->__PVT____Vcp_cp_ceil_relation.incrementBin(1);
    }
}

void Variane_testharness_fence_t_cov__03a__03acg_fence_t::__VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_fence_t_cov__03a__03acg_fence_t::__VnoInFunc_get_inst_coverage\n"); );
    // Body
    get_inst_coverage__Vfuncrtn = 0.0;
    double __Vcov = 0.0; double __Vtot = 0.0;
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_opcode0b.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_field_pattern.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_pad_class.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_prefence_activity.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_observed_effect.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_pad_pattern.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_ceil_trigger.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_ceil_high_zero.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_ceil_relation.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    get_inst_coverage__Vfuncrtn = (__Vtot != 0.0) ? (100.0 * __Vcov / __Vtot) : 100.0;
}

void Variane_testharness_fence_t_cov__03a__03acg_fence_t::__VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_fence_t_cov__03a__03acg_fence_t::__VnoInFunc_set_inst_name\n"); );
}

void Variane_testharness_fence_t_cov__03a__03acg_fence_t::_ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_fence_t_cov__03a__03acg_fence_t::_ctor_var_reset\n"); );
    // Body
    (void)vlSymsp;  // Prevent unused variable warning
    __PVT__op_v = 0;
    __PVT__fp = VL_SCOPED_RAND_RESET_I(5, 1275455718827937186ULL, 15708615916233941379ull);
    __PVT__pad_nz = 0;
    __PVT__pad_v = 0;
    __PVT__pa = VL_SCOPED_RAND_RESET_I(2, 1275455718827937186ULL, 8622988425897142041ull);
    __PVT__oe = VL_SCOPED_RAND_RESET_I(2, 1275455718827937186ULL, 6065859282030310819ull);
    __PVT__padc = 0;
    __PVT__padc_v = 0;
    __PVT__ct = VL_SCOPED_RAND_RESET_I(2, 1275455718827937186ULL, 15873651086861870064ull);
    __PVT__hz = 0;
    __PVT__hz_v = 0;
    __PVT__cr = VL_SCOPED_RAND_RESET_I(2, 1275455718827937186ULL, 13776066120507830656ull);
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
