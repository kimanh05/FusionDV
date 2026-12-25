// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_exception_cov__03a__03acg_exception__Vclpkg::__VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_exception_cov__03a__03acg_exception__Vclpkg::__VnoInFunc_get_coverage\n"); );
    // Body
    get_coverage__Vfuncrtn = 0.0;
}

void Variane_testharness_exception_cov__03a__03acg_exception::init(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_exception_cov__03a__03acg_exception::new\n"); );
    // Body
    _ctor_var_reset(vlSymsp);
    this->__PVT____Vcp_cp_instruction_exception_cause.init("cg_exception.cp_instruction_exception_cause", 1, 5);
    this->__PVT____Vcp_cp_instruction_exception_cause.addSingleNamer(VlCovBinKind::KIND_NORMAL, "cause1_instruction_access_fault", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 35, 12);
    this->__PVT____Vcp_cp_instruction_exception_cause.addSingleNamer(VlCovBinKind::KIND_NORMAL, "cause2_illegal_instruction", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 36, 12);
    this->__PVT____Vcp_cp_instruction_exception_cause.addSingleNamer(VlCovBinKind::KIND_NORMAL, "cause3_breakpoint", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 37, 12);
    this->__PVT____Vcp_cp_instruction_exception_cause.addSingleNamer(VlCovBinKind::KIND_NORMAL, "cause12_instruction_page_fault", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 38, 12);
    this->__PVT____Vcp_cp_instruction_exception_cause.addSingleNamer(VlCovBinKind::KIND_IGNORE, "cause0_instruction_address_misaligned", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 40, 19);
    this->__PVT____Vcp_cp_instruction_exception_cause.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_exception");
    this->__PVT____Vcp_cp_load_exception_scenario.init("cg_exception.cp_load_exception_scenario", 1, 6);
    this->__PVT____Vcp_cp_load_exception_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "normal_load_cause4_misaligned", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 44, 12);
    this->__PVT____Vcp_cp_load_exception_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "normal_load_cause5_access_fault", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 45, 12);
    this->__PVT____Vcp_cp_load_exception_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "normal_load_cause13_page_fault", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 46, 12);
    this->__PVT____Vcp_cp_load_exception_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "LR_cause4_misaligned", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 47, 12);
    this->__PVT____Vcp_cp_load_exception_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "LR_cause5_access_fault", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 48, 12);
    this->__PVT____Vcp_cp_load_exception_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "LR_cause13_page_fault_where_translation_applies", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 49, 12);
    this->__PVT____Vcp_cp_load_exception_scenario.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_exception");
    this->__PVT____Vcp_cp_store_exception_scenario.init("cg_exception.cp_store_exception_scenario", 1, 9);
    this->__PVT____Vcp_cp_store_exception_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "store_cause6_misaligned", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 53, 12);
    this->__PVT____Vcp_cp_store_exception_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "store_cause7_access_fault", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 53, 57);
    this->__PVT____Vcp_cp_store_exception_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "store_cause15_page_fault", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 54, 12);
    this->__PVT____Vcp_cp_store_exception_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SC_cause6_misaligned", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 55, 12);
    this->__PVT____Vcp_cp_store_exception_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SC_cause7_access_fault", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 55, 57);
    this->__PVT____Vcp_cp_store_exception_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SC_cause15_page_fault", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 56, 12);
    this->__PVT____Vcp_cp_store_exception_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "AMO_cause6_misaligned", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 57, 12);
    this->__PVT____Vcp_cp_store_exception_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "AMO_cause7_access_fault", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 57, 57);
    this->__PVT____Vcp_cp_store_exception_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "AMO_cause15_page_fault", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 58, 12);
    this->__PVT____Vcp_cp_store_exception_scenario.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_exception");
    this->__PVT____Vcp_cp_mem_side_effect.init("cg_exception.cp_mem_side_effect", 1, 1);
    this->__PVT____Vcp_cp_mem_side_effect.addSingleNamer(VlCovBinKind::KIND_NORMAL, "memory_unchanged_on_fault", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 61, 12);
    this->__PVT____Vcp_cp_mem_side_effect.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_exception");
    this->__PVT____Vcp_cp_ecall_source.init("cg_exception.cp_ecall_source", 1, 3);
    this->__PVT____Vcp_cp_ecall_source.addSingleNamer(VlCovBinKind::KIND_NORMAL, "U", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 65, 12);
    this->__PVT____Vcp_cp_ecall_source.addSingleNamer(VlCovBinKind::KIND_NORMAL, "S", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 65, 42);
    this->__PVT____Vcp_cp_ecall_source.addSingleNamer(VlCovBinKind::KIND_NORMAL, "M", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 65, 72);
    this->__PVT____Vcp_cp_ecall_source.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_exception");
    this->__PVT____Vcp_cp_cause.init("cg_exception.cp_cause", 1, 3);
    this->__PVT____Vcp_cp_cause.addSingleNamer(VlCovBinKind::KIND_NORMAL, "cause8_ecall_U", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 68, 12);
    this->__PVT____Vcp_cp_cause.addSingleNamer(VlCovBinKind::KIND_NORMAL, "cause9_ecall_S", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 68, 42);
    this->__PVT____Vcp_cp_cause.addSingleNamer(VlCovBinKind::KIND_NORMAL, "cause11_ecall_M", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 68, 72);
    this->__PVT____Vcp_cp_cause.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_exception");
    this->__PVT____Vcp_cp_target_priv.init("cg_exception.cp_target_priv", 1, 2);
    this->__PVT____Vcp_cp_target_priv.addSingleNamer(VlCovBinKind::KIND_NORMAL, "M", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 71, 12);
    this->__PVT____Vcp_cp_target_priv.addSingleNamer(VlCovBinKind::KIND_NORMAL, "S", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 71, 42);
    this->__PVT____Vcp_cp_target_priv.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_exception");
    this->__PVT____Vcp_cp_tval_contract_scenario.init("cg_exception.cp_tval_contract_scenario", 1, 7);
    this->__PVT____Vcp_cp_tval_contract_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "access_fault_faulting_VA", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 80, 12);
    this->__PVT____Vcp_cp_tval_contract_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "page_fault_faulting_VA", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 81, 12);
    this->__PVT____Vcp_cp_tval_contract_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "misaligned_faulting_VA", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 82, 12);
    this->__PVT____Vcp_cp_tval_contract_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "illegal_instruction_faulting_encoding", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 83, 12);
    this->__PVT____Vcp_cp_tval_contract_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "software_EBREAK_PC", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 84, 12);
    this->__PVT____Vcp_cp_tval_contract_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "ECALL_0", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 85, 12);
    this->__PVT____Vcp_cp_tval_contract_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "interrupt_0", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 86, 12);
    this->__PVT____Vcp_cp_tval_contract_scenario.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_exception");
    this->__PVT____Vcp_cp_priority_scenario.init("cg_exception.cp_priority_scenario", 1, 5);
    this->__PVT____Vcp_cp_priority_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "data_misaligned_plus_page_selects_misaligned", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 90, 12);
    this->__PVT____Vcp_cp_priority_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "data_page_plus_access_selects_page", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 91, 12);
    this->__PVT____Vcp_cp_priority_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "data_misaligned_plus_access_selects_misaligned", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 92, 12);
    this->__PVT____Vcp_cp_priority_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "crafted_fetch_competing_fault_selects_highest_fetch_cause", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 93, 12);
    this->__PVT____Vcp_cp_priority_scenario.addSingleNamer(VlCovBinKind::KIND_NORMAL, "illegal_vs_lower_priority_condition_selects_illegal", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 94, 12);
    this->__PVT____Vcp_cp_priority_scenario.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_exception");
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_ecall_source, &this->__PVT____Vcp_cp_target_priv}; this->__PVT____Vcx_cross_ecall_source_target.init("cg_exception.cross_ecall_source_target", 2, __Vcx_cps, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 74, 33); }
    this->__PVT____Vcx_cross_ecall_source_target.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_exception");
}

void Variane_testharness_exception_cov__03a__03acg_exception::__VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, CData/*5:0*/ icause, CData/*0:0*/ ie_v, CData/*2:0*/ le, CData/*3:0*/ se, CData/*0:0*/ sidefx, CData/*1:0*/ esrc, CData/*5:0*/ ecause, CData/*1:0*/ etgt, CData/*0:0*/ ec_v, CData/*2:0*/ tc, CData/*2:0*/ pr) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_exception_cov__03a__03acg_exception::__VnoInFunc_sample\n"); );
    // Body
    this->__PVT__icause = icause;
    this->__PVT__ie_v = ie_v;
    this->__PVT__le = le;
    this->__PVT__se = se;
    this->__PVT__sidefx = sidefx;
    this->__PVT__esrc = esrc;
    this->__PVT__ecause = ecause;
    this->__PVT__etgt = etgt;
    this->__PVT__ec_v = ec_v;
    this->__PVT__tc = tc;
    this->__PVT__pr = pr;
    CData/*5:0*/ __VcpValue_cp_instruction_exception_cause;
    __VcpValue_cp_instruction_exception_cause = 0;
    __VcpValue_cp_instruction_exception_cause = this->__PVT__icause;
    CData/*0:0*/ __VcpIff_cp_instruction_exception_cause;
    __VcpIff_cp_instruction_exception_cause = 0;
    __VcpIff_cp_instruction_exception_cause = this->__PVT__ie_v;
    if (((IData)(__VcpIff_cp_instruction_exception_cause) 
         & (1U == (IData)(__VcpValue_cp_instruction_exception_cause)))) {
        this->__PVT____Vcp_cp_instruction_exception_cause.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_instruction_exception_cause) 
         & (2U == (IData)(__VcpValue_cp_instruction_exception_cause)))) {
        this->__PVT____Vcp_cp_instruction_exception_cause.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_instruction_exception_cause) 
         & (3U == (IData)(__VcpValue_cp_instruction_exception_cause)))) {
        this->__PVT____Vcp_cp_instruction_exception_cause.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_instruction_exception_cause) 
         & (0x0cU == (IData)(__VcpValue_cp_instruction_exception_cause)))) {
        this->__PVT____Vcp_cp_instruction_exception_cause.incrementBin(3);
    }
    if (((IData)(__VcpIff_cp_instruction_exception_cause) 
         & (0U == (IData)(__VcpValue_cp_instruction_exception_cause)))) {
        this->__PVT____Vcp_cp_instruction_exception_cause.recordHit(4);
    }
    CData/*2:0*/ __VcpValue_cp_load_exception_scenario;
    __VcpValue_cp_load_exception_scenario = 0;
    __VcpValue_cp_load_exception_scenario = this->__PVT__le;
    if ((0U == (IData)(__VcpValue_cp_load_exception_scenario))) {
        this->__PVT____Vcp_cp_load_exception_scenario.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_load_exception_scenario))) {
        this->__PVT____Vcp_cp_load_exception_scenario.incrementBin(1);
    }
    if ((2U == (IData)(__VcpValue_cp_load_exception_scenario))) {
        this->__PVT____Vcp_cp_load_exception_scenario.incrementBin(2);
    }
    if ((3U == (IData)(__VcpValue_cp_load_exception_scenario))) {
        this->__PVT____Vcp_cp_load_exception_scenario.incrementBin(3);
    }
    if ((4U == (IData)(__VcpValue_cp_load_exception_scenario))) {
        this->__PVT____Vcp_cp_load_exception_scenario.incrementBin(4);
    }
    if ((5U == (IData)(__VcpValue_cp_load_exception_scenario))) {
        this->__PVT____Vcp_cp_load_exception_scenario.incrementBin(5);
    }
    CData/*3:0*/ __VcpValue_cp_store_exception_scenario;
    __VcpValue_cp_store_exception_scenario = 0;
    __VcpValue_cp_store_exception_scenario = this->__PVT__se;
    if ((0U == (IData)(__VcpValue_cp_store_exception_scenario))) {
        this->__PVT____Vcp_cp_store_exception_scenario.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_store_exception_scenario))) {
        this->__PVT____Vcp_cp_store_exception_scenario.incrementBin(1);
    }
    if ((2U == (IData)(__VcpValue_cp_store_exception_scenario))) {
        this->__PVT____Vcp_cp_store_exception_scenario.incrementBin(2);
    }
    if ((3U == (IData)(__VcpValue_cp_store_exception_scenario))) {
        this->__PVT____Vcp_cp_store_exception_scenario.incrementBin(3);
    }
    if ((4U == (IData)(__VcpValue_cp_store_exception_scenario))) {
        this->__PVT____Vcp_cp_store_exception_scenario.incrementBin(4);
    }
    if ((5U == (IData)(__VcpValue_cp_store_exception_scenario))) {
        this->__PVT____Vcp_cp_store_exception_scenario.incrementBin(5);
    }
    if ((6U == (IData)(__VcpValue_cp_store_exception_scenario))) {
        this->__PVT____Vcp_cp_store_exception_scenario.incrementBin(6);
    }
    if ((7U == (IData)(__VcpValue_cp_store_exception_scenario))) {
        this->__PVT____Vcp_cp_store_exception_scenario.incrementBin(7);
    }
    if ((8U == (IData)(__VcpValue_cp_store_exception_scenario))) {
        this->__PVT____Vcp_cp_store_exception_scenario.incrementBin(8);
    }
    CData/*0:0*/ __VcpValue_cp_mem_side_effect;
    __VcpValue_cp_mem_side_effect = 0;
    __VcpValue_cp_mem_side_effect = this->__PVT__sidefx;
    if (__VcpValue_cp_mem_side_effect) {
        this->__PVT____Vcp_cp_mem_side_effect.incrementBin(0);
    }
    CData/*1:0*/ __VcpValue_cp_ecall_source;
    __VcpValue_cp_ecall_source = 0;
    __VcpValue_cp_ecall_source = this->__PVT__esrc;
    CData/*0:0*/ __VcpIff_cp_ecall_source;
    __VcpIff_cp_ecall_source = 0;
    __VcpIff_cp_ecall_source = this->__PVT__ec_v;
    this->__PVT____Vcp_cp_ecall_source.clearHitList();
    if (((IData)(__VcpIff_cp_ecall_source) & (0U == (IData)(__VcpValue_cp_ecall_source)))) {
        this->__PVT____Vcp_cp_ecall_source.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_ecall_source) & (1U == (IData)(__VcpValue_cp_ecall_source)))) {
        this->__PVT____Vcp_cp_ecall_source.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_ecall_source) & (3U == (IData)(__VcpValue_cp_ecall_source)))) {
        this->__PVT____Vcp_cp_ecall_source.incrementBin(2);
    }
    CData/*5:0*/ __VcpValue_cp_cause;
    __VcpValue_cp_cause = 0;
    __VcpValue_cp_cause = this->__PVT__ecause;
    CData/*0:0*/ __VcpIff_cp_cause;
    __VcpIff_cp_cause = 0;
    __VcpIff_cp_cause = this->__PVT__ec_v;
    if (((IData)(__VcpIff_cp_cause) & (8U == (IData)(__VcpValue_cp_cause)))) {
        this->__PVT____Vcp_cp_cause.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_cause) & (9U == (IData)(__VcpValue_cp_cause)))) {
        this->__PVT____Vcp_cp_cause.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_cause) & (0x0bU == (IData)(__VcpValue_cp_cause)))) {
        this->__PVT____Vcp_cp_cause.incrementBin(2);
    }
    CData/*1:0*/ __VcpValue_cp_target_priv;
    __VcpValue_cp_target_priv = 0;
    __VcpValue_cp_target_priv = this->__PVT__etgt;
    CData/*0:0*/ __VcpIff_cp_target_priv;
    __VcpIff_cp_target_priv = 0;
    __VcpIff_cp_target_priv = this->__PVT__ec_v;
    this->__PVT____Vcp_cp_target_priv.clearHitList();
    if (((IData)(__VcpIff_cp_target_priv) & (3U == (IData)(__VcpValue_cp_target_priv)))) {
        this->__PVT____Vcp_cp_target_priv.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_target_priv) & (1U == (IData)(__VcpValue_cp_target_priv)))) {
        this->__PVT____Vcp_cp_target_priv.incrementBin(1);
    }
    CData/*2:0*/ __VcpValue_cp_tval_contract_scenario;
    __VcpValue_cp_tval_contract_scenario = 0;
    __VcpValue_cp_tval_contract_scenario = this->__PVT__tc;
    if ((0U == (IData)(__VcpValue_cp_tval_contract_scenario))) {
        this->__PVT____Vcp_cp_tval_contract_scenario.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_tval_contract_scenario))) {
        this->__PVT____Vcp_cp_tval_contract_scenario.incrementBin(1);
    }
    if ((2U == (IData)(__VcpValue_cp_tval_contract_scenario))) {
        this->__PVT____Vcp_cp_tval_contract_scenario.incrementBin(2);
    }
    if ((3U == (IData)(__VcpValue_cp_tval_contract_scenario))) {
        this->__PVT____Vcp_cp_tval_contract_scenario.incrementBin(3);
    }
    if ((4U == (IData)(__VcpValue_cp_tval_contract_scenario))) {
        this->__PVT____Vcp_cp_tval_contract_scenario.incrementBin(4);
    }
    if ((5U == (IData)(__VcpValue_cp_tval_contract_scenario))) {
        this->__PVT____Vcp_cp_tval_contract_scenario.incrementBin(5);
    }
    if ((6U == (IData)(__VcpValue_cp_tval_contract_scenario))) {
        this->__PVT____Vcp_cp_tval_contract_scenario.incrementBin(6);
    }
    CData/*2:0*/ __VcpValue_cp_priority_scenario;
    __VcpValue_cp_priority_scenario = 0;
    __VcpValue_cp_priority_scenario = this->__PVT__pr;
    if ((0U == (IData)(__VcpValue_cp_priority_scenario))) {
        this->__PVT____Vcp_cp_priority_scenario.incrementBin(0);
    }
    if ((1U == (IData)(__VcpValue_cp_priority_scenario))) {
        this->__PVT____Vcp_cp_priority_scenario.incrementBin(1);
    }
    if ((2U == (IData)(__VcpValue_cp_priority_scenario))) {
        this->__PVT____Vcp_cp_priority_scenario.incrementBin(2);
    }
    if ((3U == (IData)(__VcpValue_cp_priority_scenario))) {
        this->__PVT____Vcp_cp_priority_scenario.incrementBin(3);
    }
    if ((4U == (IData)(__VcpValue_cp_priority_scenario))) {
        this->__PVT____Vcp_cp_priority_scenario.incrementBin(4);
    }
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_ecall_source, &this->__PVT____Vcp_cp_target_priv}; this->__PVT____Vcx_cross_ecall_source_target.sample(__Vcx_cps); }
}

void Variane_testharness_exception_cov__03a__03acg_exception::__VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_exception_cov__03a__03acg_exception::__VnoInFunc_get_inst_coverage\n"); );
    // Body
    get_inst_coverage__Vfuncrtn = 0.0;
    double __Vcov = 0.0; double __Vtot = 0.0;
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_instruction_exception_cause.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_load_exception_scenario.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_store_exception_scenario.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_mem_side_effect.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_ecall_source.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_cause.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_target_priv.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_tval_contract_scenario.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_priority_scenario.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcx_cross_ecall_source_target.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    get_inst_coverage__Vfuncrtn = (__Vtot != 0.0) ? (100.0 * __Vcov / __Vtot) : 100.0;
}

void Variane_testharness_exception_cov__03a__03acg_exception::__VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_exception_cov__03a__03acg_exception::__VnoInFunc_set_inst_name\n"); );
}

void Variane_testharness_exception_cov__03a__03acg_exception::_ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_exception_cov__03a__03acg_exception::_ctor_var_reset\n"); );
    // Body
    (void)vlSymsp;  // Prevent unused variable warning
    __PVT__icause = VL_SCOPED_RAND_RESET_I(6, 10890604038073193168ULL, 4284757408350922898ull);
    __PVT__ie_v = 0;
    __PVT__le = VL_SCOPED_RAND_RESET_I(3, 10890604038073193168ULL, 18197037023634208128ull);
    __PVT__se = VL_SCOPED_RAND_RESET_I(4, 10890604038073193168ULL, 677312232240094545ull);
    __PVT__sidefx = 0;
    __PVT__esrc = VL_SCOPED_RAND_RESET_I(2, 10890604038073193168ULL, 10069416115257278303ull);
    __PVT__ecause = VL_SCOPED_RAND_RESET_I(6, 10890604038073193168ULL, 9399192265089905083ull);
    __PVT__etgt = VL_SCOPED_RAND_RESET_I(2, 10890604038073193168ULL, 8218950215407090675ull);
    __PVT__ec_v = 0;
    __PVT__tc = VL_SCOPED_RAND_RESET_I(3, 10890604038073193168ULL, 11437618214103708755ull);
    __PVT__pr = VL_SCOPED_RAND_RESET_I(3, 10890604038073193168ULL, 6900084753796494229ull);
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
