// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_sv39_cov__03a__03acg_sv39__Vclpkg::__VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_sv39_cov__03a__03acg_sv39__Vclpkg::__VnoInFunc_get_coverage\n"); );
    // Body
    get_coverage__Vfuncrtn = 0.0;
}

void Variane_testharness_sv39_cov__03a__03acg_sv39::init(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_sv39_cov__03a__03acg_sv39::new\n"); );
    // Body
    _ctor_var_reset(vlSymsp);
    this->__PVT____Vcp_cp_satp_mode.init("cg_sv39.cp_satp_mode", 1, 2);
    this->__PVT____Vcp_cp_satp_mode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "Bare", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 44, 12);
    this->__PVT____Vcp_cp_satp_mode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "Sv39", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 44, 32);
    this->__PVT____Vcp_cp_satp_mode.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_sv39");
    this->__PVT____Vcp_cp_ppn_pattern.init("cg_sv39.cp_ppn_pattern", 1, 46);
    this->__PVT____Vcp_cp_ppn_pattern.addSingleNamer(VlCovBinKind::KIND_NORMAL, "ppn_0x0", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 47, 12);
    this->__PVT____Vcp_cp_ppn_pattern.addSingleNamer(VlCovBinKind::KIND_NORMAL, "all_ones_44bit", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 48, 12);
    this->__PVT____Vcp_cp_ppn_pattern.addArrayNamer(VlCovBinKind::KIND_NORMAL, 44, "walking_1_each_of_44_bits", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 49, 12);
    this->__PVT____Vcp_cp_ppn_pattern.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_sv39");
    this->__PVT____Vcp_cp_asid_pattern.init("cg_sv39.cp_asid_pattern", 1, 18);
    this->__PVT____Vcp_cp_asid_pattern.addSingleNamer(VlCovBinKind::KIND_NORMAL, "asid_0x0000", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 52, 12);
    this->__PVT____Vcp_cp_asid_pattern.addSingleNamer(VlCovBinKind::KIND_NORMAL, "asid_0xFFFF", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 53, 12);
    this->__PVT____Vcp_cp_asid_pattern.addArrayNamer(VlCovBinKind::KIND_NORMAL, 16, "walking_1_each_of_16_bits", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 54, 12);
    this->__PVT____Vcp_cp_asid_pattern.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_sv39");
    this->__PVT____Vcp_cp_satp_write_scenario.init("cg_sv39.cp_satp_write_scenario", 1, 5);
    this->__PVT____Vcp_cp_satp_write_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "supported_Bare_write_accepted", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 58, 12);
    this->__PVT____Vcp_cp_satp_write_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "supported_Sv39_write_accepted", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 59, 12);
    this->__PVT____Vcp_cp_satp_write_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "unsupported_MODE_with_ASID_change_whole_write_dropped", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 60, 12);
    this->__PVT____Vcp_cp_satp_write_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "unsupported_MODE_with_PPN_change_whole_write_dropped", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 61, 12);
    this->__PVT____Vcp_cp_satp_write_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "unsupported_MODE_with_ASID_and_PPN_change_whole_write_dropped", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 62, 12);
    this->__PVT____Vcp_cp_satp_write_scenario.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_sv39");
    this->__PVT____Vcp_cp_sv39_translation_scenario.init("cg_sv39.cp_sv39_translation_scenario", 1, 6);
    this->__PVT____Vcp_cp_sv39_translation_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "L0_4KiB_leaf_success", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 66, 12);
    this->__PVT____Vcp_cp_sv39_translation_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "L1_superpage_aligned_success", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 67, 12);
    this->__PVT____Vcp_cp_sv39_translation_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "L2_superpage_aligned_success", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 68, 12);
    this->__PVT____Vcp_cp_sv39_translation_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "L1_superpage_misaligned_fault", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 69, 12);
    this->__PVT____Vcp_cp_sv39_translation_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "L2_superpage_misaligned_fault", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 70, 12);
    this->__PVT____Vcp_cp_sv39_translation_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "noncanonical_VA_fault", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 71, 12);
    this->__PVT____Vcp_cp_sv39_translation_scenario.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_sv39");
    this->__PVT____Vcp_cp_translation_access_type.init("cg_sv39.cp_translation_access_type", 1, 3);
    this->__PVT____Vcp_cp_translation_access_type.addSingleNamer(VlCovBinKind::KIND_NORMAL, "fetch", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 75, 12);
    this->__PVT____Vcp_cp_translation_access_type.addSingleNamer(VlCovBinKind::KIND_NORMAL, "load", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 75, 37);
    this->__PVT____Vcp_cp_translation_access_type.addSingleNamer(VlCovBinKind::KIND_NORMAL, "store", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 75, 60);
    this->__PVT____Vcp_cp_translation_access_type.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_sv39");
    this->__PVT____Vcp_cp_ad_access_scenario.init("cg_sv39.cp_ad_access_scenario", 1, 6);
    this->__PVT____Vcp_cp_ad_access_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "A0_fetch_fault", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 79, 12);
    this->__PVT____Vcp_cp_ad_access_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "A0_load_fault", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 80, 12);
    this->__PVT____Vcp_cp_ad_access_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "A0_store_fault", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 81, 12);
    this->__PVT____Vcp_cp_ad_access_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "D0_store_fault", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 82, 12);
    this->__PVT____Vcp_cp_ad_access_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SW_set_A_retry_success", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 83, 12);
    this->__PVT____Vcp_cp_ad_access_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SW_set_D_retry_success", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 84, 12);
    this->__PVT____Vcp_cp_ad_access_scenario.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_sv39");
    this->__PVT____Vcp_cp_walker_update.init("cg_sv39.cp_walker_update", 1, 2);
    this->__PVT____Vcp_cp_walker_update.addSingleNamer(VlCovBinKind::KIND_NORMAL, "PTE_A_unchanged_by_HW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 87, 12);
    this->__PVT____Vcp_cp_walker_update.addSingleNamer(VlCovBinKind::KIND_NORMAL, "PTE_D_unchanged_by_HW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 88, 12);
    this->__PVT____Vcp_cp_walker_update.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_sv39");
    this->__PVT____Vcp_cp_pte_permission_scenario.init("cg_sv39.cp_pte_permission_scenario", 1, 9);
    this->__PVT____Vcp_cp_pte_permission_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "U_load_U_Rpage_allow", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 92, 12);
    this->__PVT____Vcp_cp_pte_permission_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "U_store_U_Wpage_allow", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 93, 12);
    this->__PVT____Vcp_cp_pte_permission_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "U_fetch_U_Xpage_allow", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 94, 12);
    this->__PVT____Vcp_cp_pte_permission_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "S_load_U_page_SUM0_fault", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 95, 12);
    this->__PVT____Vcp_cp_pte_permission_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "S_load_U_page_SUM1_allow", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 96, 12);
    this->__PVT____Vcp_cp_pte_permission_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "S_load_Xonly_MXR0_fault", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 97, 12);
    this->__PVT____Vcp_cp_pte_permission_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "S_load_Xonly_MXR1_allow", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 98, 12);
    this->__PVT____Vcp_cp_pte_permission_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "reserved_or_invalid_PTE_fault", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 99, 12);
    this->__PVT____Vcp_cp_pte_permission_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "W1_R0_reserved_fault", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 100, 12);
    this->__PVT____Vcp_cp_pte_permission_scenario.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_sv39");
    this->__PVT____Vcp_cp_sfence_scope.init("cg_sv39.cp_sfence_scope", 1, 4);
    this->__PVT____Vcp_cp_sfence_scope.addSingleNamer(VlCovBinKind::KIND_NORMAL, "rs1_x0_rs2_x0_global", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 104, 12);
    this->__PVT____Vcp_cp_sfence_scope.addSingleNamer(VlCovBinKind::KIND_NORMAL, "rs1_vaddr_rs2_x0_address", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 105, 12);
    this->__PVT____Vcp_cp_sfence_scope.addSingleNamer(VlCovBinKind::KIND_NORMAL, "rs1_x0_rs2_asid_asid", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 106, 12);
    this->__PVT____Vcp_cp_sfence_scope.addSingleNamer(VlCovBinKind::KIND_NORMAL, "rs1_vaddr_rs2_asid_addr_asid", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 107, 12);
    this->__PVT____Vcp_cp_sfence_scope.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_sv39");
    this->__PVT____Vcp_cp_mapping_visibility.init("cg_sv39.cp_mapping_visibility", 1, 2);
    this->__PVT____Vcp_cp_mapping_visibility.addSingleNamer(VlCovBinKind::KIND_NORMAL, "old_mapping_seen_before_fence", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 110, 12);
    this->__PVT____Vcp_cp_mapping_visibility.addSingleNamer(VlCovBinKind::KIND_NORMAL, "new_mapping_seen_after_fence", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 111, 12);
    this->__PVT____Vcp_cp_mapping_visibility.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_sv39");
    this->__PVT____Vcp_cp_tvm_vmop_scenario.init("cg_sv39.cp_tvm_vmop_scenario", 1, 6);
    this->__PVT____Vcp_cp_tvm_vmop_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "TVM0_S_satp_read_allowed", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 115, 12);
    this->__PVT____Vcp_cp_tvm_vmop_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "TVM0_S_satp_write_allowed", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 116, 12);
    this->__PVT____Vcp_cp_tvm_vmop_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "TVM0_S_SFENCE_allowed", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 117, 12);
    this->__PVT____Vcp_cp_tvm_vmop_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "TVM1_S_satp_read_IllegalInstruction", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 118, 12);
    this->__PVT____Vcp_cp_tvm_vmop_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "TVM1_S_satp_write_IllegalInstruction", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 119, 12);
    this->__PVT____Vcp_cp_tvm_vmop_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "TVM1_S_SFENCE_IllegalInstruction", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 120, 12);
    this->__PVT____Vcp_cp_tvm_vmop_scenario.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_sv39");
}

void Variane_testharness_sv39_cov__03a__03acg_sv39::__VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, CData/*3:0*/ mode, IData/*31:0*/ ppnc, IData/*31:0*/ asidc, CData/*0:0*/ satp_v, CData/*2:0*/ sw, CData/*2:0*/ ts, CData/*1:0*/ xa, CData/*2:0*/ ad, CData/*1:0*/ wu, CData/*3:0*/ pp, CData/*2:0*/ sf, CData/*1:0*/ mv, CData/*2:0*/ tv) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_sv39_cov__03a__03acg_sv39::__VnoInFunc_sample\n"); );
    // Body
    this->__PVT__mode = mode;
    this->__PVT__ppnc = ppnc;
    this->__PVT__asidc = asidc;
    this->__PVT__satp_v = satp_v;
    this->__PVT__sw = sw;
    this->__PVT__ts = ts;
    this->__PVT__xa = xa;
    this->__PVT__ad = ad;
    this->__PVT__wu = wu;
    this->__PVT__pp = pp;
    this->__PVT__sf = sf;
    this->__PVT__mv = mv;
    this->__PVT__tv = tv;
    CData/*3:0*/ __VcpValue_cp_satp_mode;
    __VcpValue_cp_satp_mode = 0;
    __VcpValue_cp_satp_mode = this->__PVT__mode;
    CData/*0:0*/ __VcpIff_cp_satp_mode;
    __VcpIff_cp_satp_mode = 0;
    __VcpIff_cp_satp_mode = this->__PVT__satp_v;
    if (((IData)(__VcpIff_cp_satp_mode) & (0U == (IData)(__VcpValue_cp_satp_mode)))) {
        this->__PVT____Vcp_cp_satp_mode.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_satp_mode) & (8U == (IData)(__VcpValue_cp_satp_mode)))) {
        this->__PVT____Vcp_cp_satp_mode.incrementBin(1);
    }
    IData/*31:0*/ __VcpValue_cp_ppn_pattern;
    __VcpValue_cp_ppn_pattern = 0;
    __VcpValue_cp_ppn_pattern = this->__PVT__ppnc;
    CData/*0:0*/ __VcpIff_cp_ppn_pattern;
    __VcpIff_cp_ppn_pattern = 0;
    __VcpIff_cp_ppn_pattern = this->__PVT__satp_v;
    if (((IData)(__VcpIff_cp_ppn_pattern) & (0U == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (1U == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (2U == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (3U == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(3);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (4U == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(4);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (5U == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(5);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (6U == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(6);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (7U == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(7);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (8U == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(8);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (9U == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(9);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (0x0000000aU 
                                             == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(10);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (0x0000000bU 
                                             == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(11);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (0x0000000cU 
                                             == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(12);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (0x0000000dU 
                                             == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(13);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (0x0000000eU 
                                             == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(14);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (0x0000000fU 
                                             == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(15);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (0x00000010U 
                                             == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(16);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (0x00000011U 
                                             == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(17);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (0x00000012U 
                                             == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(18);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (0x00000013U 
                                             == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(19);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (0x00000014U 
                                             == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(20);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (0x00000015U 
                                             == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(21);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (0x00000016U 
                                             == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(22);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (0x00000017U 
                                             == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(23);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (0x00000018U 
                                             == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(24);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (0x00000019U 
                                             == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(25);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (0x0000001aU 
                                             == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(26);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (0x0000001bU 
                                             == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(27);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (0x0000001cU 
                                             == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(28);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (0x0000001dU 
                                             == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(29);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (0x0000001eU 
                                             == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(30);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (0x0000001fU 
                                             == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(31);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (0x00000020U 
                                             == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(32);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (0x00000021U 
                                             == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(33);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (0x00000022U 
                                             == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(34);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (0x00000023U 
                                             == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(35);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (0x00000024U 
                                             == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(36);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (0x00000025U 
                                             == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(37);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (0x00000026U 
                                             == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(38);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (0x00000027U 
                                             == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(39);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (0x00000028U 
                                             == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(40);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (0x00000029U 
                                             == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(41);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (0x0000002aU 
                                             == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(42);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (0x0000002bU 
                                             == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(43);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (0x0000002cU 
                                             == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(44);
    }
    if (((IData)(__VcpIff_cp_ppn_pattern) & (0x0000002dU 
                                             == __VcpValue_cp_ppn_pattern))) {
        this->__PVT____Vcp_cp_ppn_pattern.incrementBin(45);
    }
    IData/*31:0*/ __VcpValue_cp_asid_pattern;
    __VcpValue_cp_asid_pattern = 0;
    __VcpValue_cp_asid_pattern = this->__PVT__asidc;
    CData/*0:0*/ __VcpIff_cp_asid_pattern;
    __VcpIff_cp_asid_pattern = 0;
    __VcpIff_cp_asid_pattern = this->__PVT__satp_v;
    if (((IData)(__VcpIff_cp_asid_pattern) & (0U == __VcpValue_cp_asid_pattern))) {
        this->__PVT____Vcp_cp_asid_pattern.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_asid_pattern) & (1U == __VcpValue_cp_asid_pattern))) {
        this->__PVT____Vcp_cp_asid_pattern.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_asid_pattern) & (2U == __VcpValue_cp_asid_pattern))) {
        this->__PVT____Vcp_cp_asid_pattern.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_asid_pattern) & (3U == __VcpValue_cp_asid_pattern))) {
        this->__PVT____Vcp_cp_asid_pattern.incrementBin(3);
    }
    if (((IData)(__VcpIff_cp_asid_pattern) & (4U == __VcpValue_cp_asid_pattern))) {
        this->__PVT____Vcp_cp_asid_pattern.incrementBin(4);
    }
    if (((IData)(__VcpIff_cp_asid_pattern) & (5U == __VcpValue_cp_asid_pattern))) {
        this->__PVT____Vcp_cp_asid_pattern.incrementBin(5);
    }
    if (((IData)(__VcpIff_cp_asid_pattern) & (6U == __VcpValue_cp_asid_pattern))) {
        this->__PVT____Vcp_cp_asid_pattern.incrementBin(6);
    }
    if (((IData)(__VcpIff_cp_asid_pattern) & (7U == __VcpValue_cp_asid_pattern))) {
        this->__PVT____Vcp_cp_asid_pattern.incrementBin(7);
    }
    if (((IData)(__VcpIff_cp_asid_pattern) & (8U == __VcpValue_cp_asid_pattern))) {
        this->__PVT____Vcp_cp_asid_pattern.incrementBin(8);
    }
    if (((IData)(__VcpIff_cp_asid_pattern) & (9U == __VcpValue_cp_asid_pattern))) {
        this->__PVT____Vcp_cp_asid_pattern.incrementBin(9);
    }
    if (((IData)(__VcpIff_cp_asid_pattern) & (0x0000000aU 
                                              == __VcpValue_cp_asid_pattern))) {
        this->__PVT____Vcp_cp_asid_pattern.incrementBin(10);
    }
    if (((IData)(__VcpIff_cp_asid_pattern) & (0x0000000bU 
                                              == __VcpValue_cp_asid_pattern))) {
        this->__PVT____Vcp_cp_asid_pattern.incrementBin(11);
    }
    if (((IData)(__VcpIff_cp_asid_pattern) & (0x0000000cU 
                                              == __VcpValue_cp_asid_pattern))) {
        this->__PVT____Vcp_cp_asid_pattern.incrementBin(12);
    }
    if (((IData)(__VcpIff_cp_asid_pattern) & (0x0000000dU 
                                              == __VcpValue_cp_asid_pattern))) {
        this->__PVT____Vcp_cp_asid_pattern.incrementBin(13);
    }
    if (((IData)(__VcpIff_cp_asid_pattern) & (0x0000000eU 
                                              == __VcpValue_cp_asid_pattern))) {
        this->__PVT____Vcp_cp_asid_pattern.incrementBin(14);
    }
    if (((IData)(__VcpIff_cp_asid_pattern) & (0x0000000fU 
                                              == __VcpValue_cp_asid_pattern))) {
        this->__PVT____Vcp_cp_asid_pattern.incrementBin(15);
    }
    if (((IData)(__VcpIff_cp_asid_pattern) & (0x00000010U 
                                              == __VcpValue_cp_asid_pattern))) {
        this->__PVT____Vcp_cp_asid_pattern.incrementBin(16);
    }
    if (((IData)(__VcpIff_cp_asid_pattern) & (0x00000011U 
                                              == __VcpValue_cp_asid_pattern))) {
        this->__PVT____Vcp_cp_asid_pattern.incrementBin(17);
    }
    CData/*2:0*/ __VcpValue_cp_satp_write_scenario;
    __VcpValue_cp_satp_write_scenario = 0;
    __VcpValue_cp_satp_write_scenario = this->__PVT__sw;
    if ((0U == (IData)(__VcpValue_cp_satp_write_scenario))) {
        this->__PVT____Vcp_cp_satp_write_scenario.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_satp_write_scenario))) {
        this->__PVT____Vcp_cp_satp_write_scenario.incrementBin(1);
    }
    if ((2U == (IData)(__VcpValue_cp_satp_write_scenario))) {
        this->__PVT____Vcp_cp_satp_write_scenario.incrementBin(2);
    }
    if ((3U == (IData)(__VcpValue_cp_satp_write_scenario))) {
        this->__PVT____Vcp_cp_satp_write_scenario.incrementBin(3);
    }
    if ((4U == (IData)(__VcpValue_cp_satp_write_scenario))) {
        this->__PVT____Vcp_cp_satp_write_scenario.incrementBin(4);
    }
    CData/*2:0*/ __VcpValue_cp_sv39_translation_scenario;
    __VcpValue_cp_sv39_translation_scenario = 0;
    __VcpValue_cp_sv39_translation_scenario = this->__PVT__ts;
    if ((0U == (IData)(__VcpValue_cp_sv39_translation_scenario))) {
        this->__PVT____Vcp_cp_sv39_translation_scenario.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_sv39_translation_scenario))) {
        this->__PVT____Vcp_cp_sv39_translation_scenario.incrementBin(1);
    }
    if ((2U == (IData)(__VcpValue_cp_sv39_translation_scenario))) {
        this->__PVT____Vcp_cp_sv39_translation_scenario.incrementBin(2);
    }
    if ((3U == (IData)(__VcpValue_cp_sv39_translation_scenario))) {
        this->__PVT____Vcp_cp_sv39_translation_scenario.incrementBin(3);
    }
    if ((4U == (IData)(__VcpValue_cp_sv39_translation_scenario))) {
        this->__PVT____Vcp_cp_sv39_translation_scenario.incrementBin(4);
    }
    if ((5U == (IData)(__VcpValue_cp_sv39_translation_scenario))) {
        this->__PVT____Vcp_cp_sv39_translation_scenario.incrementBin(5);
    }
    CData/*1:0*/ __VcpValue_cp_translation_access_type;
    __VcpValue_cp_translation_access_type = 0;
    __VcpValue_cp_translation_access_type = this->__PVT__xa;
    if ((0U == (IData)(__VcpValue_cp_translation_access_type))) {
        this->__PVT____Vcp_cp_translation_access_type.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_translation_access_type))) {
        this->__PVT____Vcp_cp_translation_access_type.incrementBin(1);
    }
    if ((2U == (IData)(__VcpValue_cp_translation_access_type))) {
        this->__PVT____Vcp_cp_translation_access_type.incrementBin(2);
    }
    CData/*2:0*/ __VcpValue_cp_ad_access_scenario;
    __VcpValue_cp_ad_access_scenario = 0;
    __VcpValue_cp_ad_access_scenario = this->__PVT__ad;
    if ((0U == (IData)(__VcpValue_cp_ad_access_scenario))) {
        this->__PVT____Vcp_cp_ad_access_scenario.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_ad_access_scenario))) {
        this->__PVT____Vcp_cp_ad_access_scenario.incrementBin(1);
    }
    if ((2U == (IData)(__VcpValue_cp_ad_access_scenario))) {
        this->__PVT____Vcp_cp_ad_access_scenario.incrementBin(2);
    }
    if ((3U == (IData)(__VcpValue_cp_ad_access_scenario))) {
        this->__PVT____Vcp_cp_ad_access_scenario.incrementBin(3);
    }
    if ((4U == (IData)(__VcpValue_cp_ad_access_scenario))) {
        this->__PVT____Vcp_cp_ad_access_scenario.incrementBin(4);
    }
    if ((5U == (IData)(__VcpValue_cp_ad_access_scenario))) {
        this->__PVT____Vcp_cp_ad_access_scenario.incrementBin(5);
    }
    CData/*1:0*/ __VcpValue_cp_walker_update;
    __VcpValue_cp_walker_update = 0;
    __VcpValue_cp_walker_update = this->__PVT__wu;
    if ((0U == (IData)(__VcpValue_cp_walker_update))) {
        this->__PVT____Vcp_cp_walker_update.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_walker_update))) {
        this->__PVT____Vcp_cp_walker_update.incrementBin(1);
    }
    CData/*3:0*/ __VcpValue_cp_pte_permission_scenario;
    __VcpValue_cp_pte_permission_scenario = 0;
    __VcpValue_cp_pte_permission_scenario = this->__PVT__pp;
    if ((0U == (IData)(__VcpValue_cp_pte_permission_scenario))) {
        this->__PVT____Vcp_cp_pte_permission_scenario.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_pte_permission_scenario))) {
        this->__PVT____Vcp_cp_pte_permission_scenario.incrementBin(1);
    }
    if ((2U == (IData)(__VcpValue_cp_pte_permission_scenario))) {
        this->__PVT____Vcp_cp_pte_permission_scenario.incrementBin(2);
    }
    if ((3U == (IData)(__VcpValue_cp_pte_permission_scenario))) {
        this->__PVT____Vcp_cp_pte_permission_scenario.incrementBin(3);
    }
    if ((4U == (IData)(__VcpValue_cp_pte_permission_scenario))) {
        this->__PVT____Vcp_cp_pte_permission_scenario.incrementBin(4);
    }
    if ((5U == (IData)(__VcpValue_cp_pte_permission_scenario))) {
        this->__PVT____Vcp_cp_pte_permission_scenario.incrementBin(5);
    }
    if ((6U == (IData)(__VcpValue_cp_pte_permission_scenario))) {
        this->__PVT____Vcp_cp_pte_permission_scenario.incrementBin(6);
    }
    if ((7U == (IData)(__VcpValue_cp_pte_permission_scenario))) {
        this->__PVT____Vcp_cp_pte_permission_scenario.incrementBin(7);
    }
    if ((8U == (IData)(__VcpValue_cp_pte_permission_scenario))) {
        this->__PVT____Vcp_cp_pte_permission_scenario.incrementBin(8);
    }
    CData/*2:0*/ __VcpValue_cp_sfence_scope;
    __VcpValue_cp_sfence_scope = 0;
    __VcpValue_cp_sfence_scope = this->__PVT__sf;
    if ((0U == (IData)(__VcpValue_cp_sfence_scope))) {
        this->__PVT____Vcp_cp_sfence_scope.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_sfence_scope))) {
        this->__PVT____Vcp_cp_sfence_scope.incrementBin(1);
    }
    if ((2U == (IData)(__VcpValue_cp_sfence_scope))) {
        this->__PVT____Vcp_cp_sfence_scope.incrementBin(2);
    }
    if ((3U == (IData)(__VcpValue_cp_sfence_scope))) {
        this->__PVT____Vcp_cp_sfence_scope.incrementBin(3);
    }
    CData/*1:0*/ __VcpValue_cp_mapping_visibility;
    __VcpValue_cp_mapping_visibility = 0;
    __VcpValue_cp_mapping_visibility = this->__PVT__mv;
    if ((0U == (IData)(__VcpValue_cp_mapping_visibility))) {
        this->__PVT____Vcp_cp_mapping_visibility.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_mapping_visibility))) {
        this->__PVT____Vcp_cp_mapping_visibility.incrementBin(1);
    }
    CData/*2:0*/ __VcpValue_cp_tvm_vmop_scenario;
    __VcpValue_cp_tvm_vmop_scenario = 0;
    __VcpValue_cp_tvm_vmop_scenario = this->__PVT__tv;
    if ((0U == (IData)(__VcpValue_cp_tvm_vmop_scenario))) {
        this->__PVT____Vcp_cp_tvm_vmop_scenario.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_tvm_vmop_scenario))) {
        this->__PVT____Vcp_cp_tvm_vmop_scenario.incrementBin(1);
    }
    if ((2U == (IData)(__VcpValue_cp_tvm_vmop_scenario))) {
        this->__PVT____Vcp_cp_tvm_vmop_scenario.incrementBin(2);
    }
    if ((3U == (IData)(__VcpValue_cp_tvm_vmop_scenario))) {
        this->__PVT____Vcp_cp_tvm_vmop_scenario.incrementBin(3);
    }
    if ((4U == (IData)(__VcpValue_cp_tvm_vmop_scenario))) {
        this->__PVT____Vcp_cp_tvm_vmop_scenario.incrementBin(4);
    }
    if ((5U == (IData)(__VcpValue_cp_tvm_vmop_scenario))) {
        this->__PVT____Vcp_cp_tvm_vmop_scenario.incrementBin(5);
    }
}

void Variane_testharness_sv39_cov__03a__03acg_sv39::__VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_sv39_cov__03a__03acg_sv39::__VnoInFunc_get_inst_coverage\n"); );
    // Body
    get_inst_coverage__Vfuncrtn = 0.0;
    double __Vcov = 0.0; double __Vtot = 0.0;
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_satp_mode.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_ppn_pattern.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_asid_pattern.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_satp_write_scenario.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_sv39_translation_scenario.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_translation_access_type.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_ad_access_scenario.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_walker_update.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_pte_permission_scenario.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_sfence_scope.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_mapping_visibility.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_tvm_vmop_scenario.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    get_inst_coverage__Vfuncrtn = (__Vtot != 0.0) ? (100.0 * __Vcov / __Vtot) : 100.0;
}

void Variane_testharness_sv39_cov__03a__03acg_sv39::__VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_sv39_cov__03a__03acg_sv39::__VnoInFunc_set_inst_name\n"); );
}

void Variane_testharness_sv39_cov__03a__03acg_sv39::_ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_sv39_cov__03a__03acg_sv39::_ctor_var_reset\n"); );
    // Body
    (void)vlSymsp;  // Prevent unused variable warning
    __PVT__mode = VL_SCOPED_RAND_RESET_I(4, 207700064091502215ULL, 2288075164703132177ull);
    __PVT__ppnc = 0;
    __PVT__asidc = 0;
    __PVT__satp_v = 0;
    __PVT__sw = VL_SCOPED_RAND_RESET_I(3, 207700064091502215ULL, 6428059944100430812ull);
    __PVT__ts = VL_SCOPED_RAND_RESET_I(3, 207700064091502215ULL, 4950757572332304006ull);
    __PVT__xa = VL_SCOPED_RAND_RESET_I(2, 207700064091502215ULL, 7831648150548777939ull);
    __PVT__ad = VL_SCOPED_RAND_RESET_I(3, 207700064091502215ULL, 18290523468037346343ull);
    __PVT__wu = VL_SCOPED_RAND_RESET_I(2, 207700064091502215ULL, 14128868414998774409ull);
    __PVT__pp = VL_SCOPED_RAND_RESET_I(4, 207700064091502215ULL, 9283573780681563056ull);
    __PVT__sf = VL_SCOPED_RAND_RESET_I(3, 207700064091502215ULL, 7225492000434612084ull);
    __PVT__mv = VL_SCOPED_RAND_RESET_I(2, 207700064091502215ULL, 5081865534638341124ull);
    __PVT__tv = VL_SCOPED_RAND_RESET_I(3, 207700064091502215ULL, 4140439155030681496ull);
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
