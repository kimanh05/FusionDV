// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_trap_cov__03a__03acg_trap_context__Vclpkg::__VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_trap_cov__03a__03acg_trap_context__Vclpkg::__VnoInFunc_get_coverage\n"); );
    // Body
    get_coverage__Vfuncrtn = 0.0;
}

void Variane_testharness_trap_cov__03a__03acg_trap_context::init(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_trap_cov__03a__03acg_trap_context::new\n"); );
    // Body
    _ctor_var_reset(vlSymsp);
    this->__PVT____Vcp_cp_target_priv.init("cg_trap_context.cp_target_priv", 1, 2);
    this->__PVT____Vcp_cp_target_priv.addSingleNamer(VlCovBinKind::KIND_NORMAL, "M", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 66, 12);
    this->__PVT____Vcp_cp_target_priv.addSingleNamer(VlCovBinKind::KIND_NORMAL, "S", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 67, 12);
    this->__PVT____Vcp_cp_target_priv.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_trap_context");
    this->__PVT____Vcp_cp_context_field.init("cg_trap_context.cp_context_field", 1, 3);
    this->__PVT____Vcp_cp_context_field.addSingleNamer(VlCovBinKind::KIND_NORMAL, "xepc", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 70, 12);
    this->__PVT____Vcp_cp_context_field.addSingleNamer(VlCovBinKind::KIND_NORMAL, "xcause", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 70, 35);
    this->__PVT____Vcp_cp_context_field.addSingleNamer(VlCovBinKind::KIND_NORMAL, "xtval", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 70, 62);
    this->__PVT____Vcp_cp_context_field.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_trap_context");
    this->__PVT____Vcp_cp_tval_payload_class.init("cg_trap_context.cp_tval_payload_class", 1, 4);
    this->__PVT____Vcp_cp_tval_payload_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "zero", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 74, 12);
    this->__PVT____Vcp_cp_tval_payload_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "PC", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 74, 35);
    this->__PVT____Vcp_cp_tval_payload_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "instruction_encoding", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 74, 54);
    this->__PVT____Vcp_cp_tval_payload_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "faulting_VA", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 74, 92);
    this->__PVT____Vcp_cp_tval_payload_class.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_trap_context");
    this->__PVT____Vcp_cp_scratch_pattern.init("cg_trap_context.cp_scratch_pattern", 1, 66);
    this->__PVT____Vcp_cp_scratch_pattern.addSingleNamer(VlCovBinKind::KIND_NORMAL, "pattern_0x0", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 77, 12);
    this->__PVT____Vcp_cp_scratch_pattern.addSingleNamer(VlCovBinKind::KIND_NORMAL, "pattern_0xFFFFFFFFFFFFFFFF", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 78, 12);
    this->__PVT____Vcp_cp_scratch_pattern.addArrayNamer(VlCovBinKind::KIND_NORMAL, 64, "walking_1_each_writable_bit", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 79, 12);
    this->__PVT____Vcp_cp_scratch_pattern.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_trap_context");
    this->__PVT____Vcp_cp_scratch_csr.init("cg_trap_context.cp_scratch_csr", 1, 2);
    this->__PVT____Vcp_cp_scratch_csr.addSingleNamer(VlCovBinKind::KIND_NORMAL, "mscratch", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 82, 12);
    this->__PVT____Vcp_cp_scratch_csr.addSingleNamer(VlCovBinKind::KIND_NORMAL, "sscratch", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 83, 12);
    this->__PVT____Vcp_cp_scratch_csr.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_trap_context");
    this->__PVT____Vcp_cp_delegation_scenario.init("cg_trap_context.cp_delegation_scenario", 1, 5);
    this->__PVT____Vcp_cp_delegation_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "U_exception_not_delegated_to_M", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 88, 12);
    this->__PVT____Vcp_cp_delegation_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "U_exception_delegated_to_S", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 89, 12);
    this->__PVT____Vcp_cp_delegation_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "U_interrupt_not_delegated_to_M_or_higher_path", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 90, 12);
    this->__PVT____Vcp_cp_delegation_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "U_interrupt_delegated_to_S", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 91, 12);
    this->__PVT____Vcp_cp_delegation_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "S_ECALL_cause9_forced_to_M", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 92, 12);
    this->__PVT____Vcp_cp_delegation_scenario.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_trap_context");
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_target_priv, &this->__PVT____Vcp_cp_context_field}; this->__PVT____Vcx_cross_target_priv_context_field.init("cg_trap_context.cross_target_priv_context_field", 2, __Vcx_cps, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 72, 39); }
    this->__PVT____Vcx_cross_target_priv_context_field.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_trap_context");
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_scratch_csr, &this->__PVT____Vcp_cp_scratch_pattern}; this->__PVT____Vcx_cross_scratch_csr_pattern.init("cg_trap_context.cross_scratch_csr_pattern", 2, __Vcx_cps, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 85, 33); }
    this->__PVT____Vcx_cross_scratch_csr_pattern.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_trap_context");
}

void Variane_testharness_trap_cov__03a__03acg_trap_context::__VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, CData/*1:0*/ tp, CData/*1:0*/ fld, CData/*0:0*/ fld_v, CData/*2:0*/ tvc, CData/*0:0*/ tvc_v, IData/*31:0*/ scr, CData/*0:0*/ scr_is_s, CData/*0:0*/ scr_v, CData/*2:0*/ ds) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_trap_cov__03a__03acg_trap_context::__VnoInFunc_sample\n"); );
    // Body
    this->__PVT__tp = tp;
    this->__PVT__fld = fld;
    this->__PVT__fld_v = fld_v;
    this->__PVT__tvc = tvc;
    this->__PVT__tvc_v = tvc_v;
    this->__PVT__scr = scr;
    this->__PVT__scr_is_s = scr_is_s;
    this->__PVT__scr_v = scr_v;
    this->__PVT__ds = ds;
    CData/*1:0*/ __VcpValue_cp_target_priv;
    __VcpValue_cp_target_priv = 0;
    __VcpValue_cp_target_priv = this->__PVT__tp;
    CData/*0:0*/ __VcpIff_cp_target_priv;
    __VcpIff_cp_target_priv = 0;
    __VcpIff_cp_target_priv = this->__PVT__fld_v;
    this->__PVT____Vcp_cp_target_priv.clearHitList();
    if (((IData)(__VcpIff_cp_target_priv) & (3U == (IData)(__VcpValue_cp_target_priv)))) {
        this->__PVT____Vcp_cp_target_priv.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_target_priv) & (1U == (IData)(__VcpValue_cp_target_priv)))) {
        this->__PVT____Vcp_cp_target_priv.incrementBin(1);
    }
    CData/*1:0*/ __VcpValue_cp_context_field;
    __VcpValue_cp_context_field = 0;
    __VcpValue_cp_context_field = this->__PVT__fld;
    CData/*0:0*/ __VcpIff_cp_context_field;
    __VcpIff_cp_context_field = 0;
    __VcpIff_cp_context_field = this->__PVT__fld_v;
    this->__PVT____Vcp_cp_context_field.clearHitList();
    if (((IData)(__VcpIff_cp_context_field) & (0U == (IData)(__VcpValue_cp_context_field)))) {
        this->__PVT____Vcp_cp_context_field.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_context_field) & (1U == (IData)(__VcpValue_cp_context_field)))) {
        this->__PVT____Vcp_cp_context_field.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_context_field) & (2U == (IData)(__VcpValue_cp_context_field)))) {
        this->__PVT____Vcp_cp_context_field.incrementBin(2);
    }
    CData/*2:0*/ __VcpValue_cp_tval_payload_class;
    __VcpValue_cp_tval_payload_class = 0;
    __VcpValue_cp_tval_payload_class = this->__PVT__tvc;
    CData/*0:0*/ __VcpIff_cp_tval_payload_class;
    __VcpIff_cp_tval_payload_class = 0;
    __VcpIff_cp_tval_payload_class = this->__PVT__tvc_v;
    if (((IData)(__VcpIff_cp_tval_payload_class) & 
         (0U == (IData)(__VcpValue_cp_tval_payload_class)))) {
        this->__PVT____Vcp_cp_tval_payload_class.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_tval_payload_class) & 
         (1U == (IData)(__VcpValue_cp_tval_payload_class)))) {
        this->__PVT____Vcp_cp_tval_payload_class.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_tval_payload_class) & 
         (2U == (IData)(__VcpValue_cp_tval_payload_class)))) {
        this->__PVT____Vcp_cp_tval_payload_class.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_tval_payload_class) & 
         (3U == (IData)(__VcpValue_cp_tval_payload_class)))) {
        this->__PVT____Vcp_cp_tval_payload_class.incrementBin(3);
    }
    IData/*31:0*/ __VcpValue_cp_scratch_pattern;
    __VcpValue_cp_scratch_pattern = 0;
    __VcpValue_cp_scratch_pattern = this->__PVT__scr;
    CData/*0:0*/ __VcpIff_cp_scratch_pattern;
    __VcpIff_cp_scratch_pattern = 0;
    __VcpIff_cp_scratch_pattern = this->__PVT__scr_v;
    this->__PVT____Vcp_cp_scratch_pattern.clearHitList();
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (1U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (2U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (3U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(3);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (4U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(4);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (5U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(5);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (6U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(6);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (7U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(7);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (8U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(8);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (9U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(9);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x0000000aU 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(10);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x0000000bU 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(11);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x0000000cU 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(12);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x0000000dU 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(13);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x0000000eU 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(14);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x0000000fU 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(15);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x00000010U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(16);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x00000011U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(17);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x00000012U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(18);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x00000013U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(19);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x00000014U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(20);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x00000015U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(21);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x00000016U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(22);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x00000017U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(23);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x00000018U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(24);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x00000019U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(25);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x0000001aU 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(26);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x0000001bU 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(27);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x0000001cU 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(28);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x0000001dU 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(29);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x0000001eU 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(30);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x0000001fU 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(31);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x00000020U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(32);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x00000021U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(33);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x00000022U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(34);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x00000023U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(35);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x00000024U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(36);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x00000025U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(37);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x00000026U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(38);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x00000027U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(39);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x00000028U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(40);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x00000029U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(41);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x0000002aU 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(42);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x0000002bU 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(43);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x0000002cU 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(44);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x0000002dU 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(45);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x0000002eU 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(46);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x0000002fU 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(47);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x00000030U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(48);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x00000031U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(49);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x00000032U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(50);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x00000033U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(51);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x00000034U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(52);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x00000035U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(53);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x00000036U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(54);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x00000037U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(55);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x00000038U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(56);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x00000039U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(57);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x0000003aU 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(58);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x0000003bU 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(59);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x0000003cU 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(60);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x0000003dU 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(61);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x0000003eU 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(62);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x0000003fU 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(63);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x00000040U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(64);
    }
    if (((IData)(__VcpIff_cp_scratch_pattern) & (0x00000041U 
                                                 == __VcpValue_cp_scratch_pattern))) {
        this->__PVT____Vcp_cp_scratch_pattern.incrementBin(65);
    }
    CData/*0:0*/ __VcpValue_cp_scratch_csr;
    __VcpValue_cp_scratch_csr = 0;
    __VcpValue_cp_scratch_csr = this->__PVT__scr_is_s;
    CData/*0:0*/ __VcpIff_cp_scratch_csr;
    __VcpIff_cp_scratch_csr = 0;
    __VcpIff_cp_scratch_csr = this->__PVT__scr_v;
    this->__PVT____Vcp_cp_scratch_csr.clearHitList();
    if (((IData)(__VcpIff_cp_scratch_csr) & (~ (IData)(__VcpValue_cp_scratch_csr)))) {
        this->__PVT____Vcp_cp_scratch_csr.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_scratch_csr) & (IData)(__VcpValue_cp_scratch_csr))) {
        this->__PVT____Vcp_cp_scratch_csr.incrementBin(1);
    }
    CData/*2:0*/ __VcpValue_cp_delegation_scenario;
    __VcpValue_cp_delegation_scenario = 0;
    __VcpValue_cp_delegation_scenario = this->__PVT__ds;
    if ((0U == (IData)(__VcpValue_cp_delegation_scenario))) {
        this->__PVT____Vcp_cp_delegation_scenario.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_delegation_scenario))) {
        this->__PVT____Vcp_cp_delegation_scenario.incrementBin(1);
    }
    if ((2U == (IData)(__VcpValue_cp_delegation_scenario))) {
        this->__PVT____Vcp_cp_delegation_scenario.incrementBin(2);
    }
    if ((3U == (IData)(__VcpValue_cp_delegation_scenario))) {
        this->__PVT____Vcp_cp_delegation_scenario.incrementBin(3);
    }
    if ((4U == (IData)(__VcpValue_cp_delegation_scenario))) {
        this->__PVT____Vcp_cp_delegation_scenario.incrementBin(4);
    }
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_target_priv, &this->__PVT____Vcp_cp_context_field}; this->__PVT____Vcx_cross_target_priv_context_field.sample(__Vcx_cps); }
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_scratch_csr, &this->__PVT____Vcp_cp_scratch_pattern}; this->__PVT____Vcx_cross_scratch_csr_pattern.sample(__Vcx_cps); }
}

void Variane_testharness_trap_cov__03a__03acg_trap_context::__VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_trap_cov__03a__03acg_trap_context::__VnoInFunc_get_inst_coverage\n"); );
    // Body
    get_inst_coverage__Vfuncrtn = 0.0;
    double __Vcov = 0.0; double __Vtot = 0.0;
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_target_priv.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_context_field.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_tval_payload_class.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_scratch_pattern.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_scratch_csr.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_delegation_scenario.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcx_cross_target_priv_context_field.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcx_cross_scratch_csr_pattern.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    get_inst_coverage__Vfuncrtn = (__Vtot != 0.0) ? (100.0 * __Vcov / __Vtot) : 100.0;
}

void Variane_testharness_trap_cov__03a__03acg_trap_context::__VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_trap_cov__03a__03acg_trap_context::__VnoInFunc_set_inst_name\n"); );
}

void Variane_testharness_trap_cov__03a__03acg_trap_context::_ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_trap_cov__03a__03acg_trap_context::_ctor_var_reset\n"); );
    // Body
    (void)vlSymsp;  // Prevent unused variable warning
    __PVT__tp = VL_SCOPED_RAND_RESET_I(2, 5523441816081127824ULL, 2199259611705938403ull);
    __PVT__fld = VL_SCOPED_RAND_RESET_I(2, 5523441816081127824ULL, 8660923081967077472ull);
    __PVT__fld_v = 0;
    __PVT__tvc = VL_SCOPED_RAND_RESET_I(3, 5523441816081127824ULL, 10324251146856392278ull);
    __PVT__tvc_v = 0;
    __PVT__scr = 0;
    __PVT__scr_is_s = 0;
    __PVT__scr_v = 0;
    __PVT__ds = VL_SCOPED_RAND_RESET_I(3, 5523441816081127824ULL, 10343076919720641053ull);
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
