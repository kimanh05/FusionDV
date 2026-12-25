// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_csr_cov__03a__03acg_csr__Vclpkg::__VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_csr_cov__03a__03acg_csr__Vclpkg::__VnoInFunc_get_coverage\n"); );
    // Body
    get_coverage__Vfuncrtn = 0.0;
}

void Variane_testharness_csr_cov__03a__03acg_csr::init(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_csr_cov__03a__03acg_csr::new\n"); );
    // Body
    _ctor_var_reset(vlSymsp);
    this->__PVT____Vcp_cp_csr_op.init("cg_csr.cp_csr_op", 1, 6);
    this->__PVT____Vcp_cp_csr_op.addSingleNamer(VlCovBinKind::KIND_NORMAL, "CSRRW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 31, 12);
    this->__PVT____Vcp_cp_csr_op.addSingleNamer(VlCovBinKind::KIND_NORMAL, "CSRRS", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 31, 38);
    this->__PVT____Vcp_cp_csr_op.addSingleNamer(VlCovBinKind::KIND_NORMAL, "CSRRC", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 31, 64);
    this->__PVT____Vcp_cp_csr_op.addSingleNamer(VlCovBinKind::KIND_NORMAL, "CSRRWI", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 32, 12);
    this->__PVT____Vcp_cp_csr_op.addSingleNamer(VlCovBinKind::KIND_NORMAL, "CSRRSI", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 32, 38);
    this->__PVT____Vcp_cp_csr_op.addSingleNamer(VlCovBinKind::KIND_NORMAL, "CSRRCI", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 32, 64);
    this->__PVT____Vcp_cp_csr_op.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_csr");
    this->__PVT____Vcp_cp_access_class.init("cg_csr.cp_access_class", 1, 3);
    this->__PVT____Vcp_cp_access_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "RW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 36, 12);
    this->__PVT____Vcp_cp_access_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "RO", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 37, 12);
    this->__PVT____Vcp_cp_access_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "WARL_noop", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 38, 12);
    this->__PVT____Vcp_cp_access_class.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_csr");
    this->__PVT____Vcp_cp_zero_semantic.init("cg_csr.cp_zero_semantic", 1, 3);
    this->__PVT____Vcp_cp_zero_semantic.addSingleNamer(VlCovBinKind::KIND_NORMAL, "rd_x0", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 41, 12);
    this->__PVT____Vcp_cp_zero_semantic.addSingleNamer(VlCovBinKind::KIND_NORMAL, "rs1_x0_or_zimm0", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 42, 12);
    this->__PVT____Vcp_cp_zero_semantic.addSingleNamer(VlCovBinKind::KIND_NORMAL, "ordinary_nonzero", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 43, 12);
    this->__PVT____Vcp_cp_zero_semantic.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_csr");
    this->__PVT____Vcp_cp_csr_addr_class.init("cg_csr.cp_csr_addr_class", 1, 4);
    this->__PVT____Vcp_cp_csr_addr_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "implemented_RW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 47, 12);
    this->__PVT____Vcp_cp_csr_addr_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "implemented_RO", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 48, 12);
    this->__PVT____Vcp_cp_csr_addr_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "WARL_noop", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 49, 12);
    this->__PVT____Vcp_cp_csr_addr_class.addSingleNamer(VlCovBinKind::KIND_NORMAL, "unimplemented", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 50, 12);
    this->__PVT____Vcp_cp_csr_addr_class.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_csr");
    this->__PVT____Vcp_cp_priv.init("cg_csr.cp_priv", 1, 3);
    this->__PVT____Vcp_cp_priv.addSingleNamer(VlCovBinKind::KIND_NORMAL, "M", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 53, 12);
    this->__PVT____Vcp_cp_priv.addSingleNamer(VlCovBinKind::KIND_NORMAL, "S", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 53, 42);
    this->__PVT____Vcp_cp_priv.addSingleNamer(VlCovBinKind::KIND_NORMAL, "U", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 53, 72);
    this->__PVT____Vcp_cp_priv.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_csr");
    this->__PVT____Vcp_cp_access_kind.init("cg_csr.cp_access_kind", 1, 4);
    this->__PVT____Vcp_cp_access_kind.addSingleNamer(VlCovBinKind::KIND_NORMAL, "read", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 56, 12);
    this->__PVT____Vcp_cp_access_kind.addSingleNamer(VlCovBinKind::KIND_NORMAL, "write", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 56, 35);
    this->__PVT____Vcp_cp_access_kind.addSingleNamer(VlCovBinKind::KIND_NORMAL, "set", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 56, 60);
    this->__PVT____Vcp_cp_access_kind.addSingleNamer(VlCovBinKind::KIND_NORMAL, "clear", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 56, 81);
    this->__PVT____Vcp_cp_access_kind.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_csr");
    this->__PVT____Vcp_cp_outcome.init("cg_csr.cp_outcome", 1, 2);
    this->__PVT____Vcp_cp_outcome.addSingleNamer(VlCovBinKind::KIND_NORMAL, "commit", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 59, 12);
    this->__PVT____Vcp_cp_outcome.addSingleNamer(VlCovBinKind::KIND_NORMAL, "Illegal_Instruction", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 60, 12);
    this->__PVT____Vcp_cp_outcome.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_csr");
    this->__PVT____Vcp_cp_status_field.init("cg_csr.cp_status_field", 1, 10);
    this->__PVT____Vcp_cp_status_field.addSingleNamer(VlCovBinKind::KIND_NORMAL, "MIE", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 70, 12);
    this->__PVT____Vcp_cp_status_field.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SIE", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 70, 33);
    this->__PVT____Vcp_cp_status_field.addSingleNamer(VlCovBinKind::KIND_NORMAL, "MPIE", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 70, 54);
    this->__PVT____Vcp_cp_status_field.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SPIE", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 70, 77);
    this->__PVT____Vcp_cp_status_field.addSingleNamer(VlCovBinKind::KIND_NORMAL, "MPP", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 71, 12);
    this->__PVT____Vcp_cp_status_field.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SPP", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 71, 33);
    this->__PVT____Vcp_cp_status_field.addSingleNamer(VlCovBinKind::KIND_NORMAL, "MPRV", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 71, 54);
    this->__PVT____Vcp_cp_status_field.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SUM", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 71, 77);
    this->__PVT____Vcp_cp_status_field.addSingleNamer(VlCovBinKind::KIND_NORMAL, "MXR", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 72, 12);
    this->__PVT____Vcp_cp_status_field.addSingleNamer(VlCovBinKind::KIND_NORMAL, "FS", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 72, 33);
    this->__PVT____Vcp_cp_status_field.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_csr");
    this->__PVT____Vcp_cp_field_value.init("cg_csr.cp_field_value", 1, 4);
    this->__PVT____Vcp_cp_field_value.addSingleNamer(VlCovBinKind::KIND_NORMAL, "value_0", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 75, 12);
    this->__PVT____Vcp_cp_field_value.addSingleNamer(VlCovBinKind::KIND_NORMAL, "value_1", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 75, 35);
    this->__PVT____Vcp_cp_field_value.addSingleNamer(VlCovBinKind::KIND_NORMAL, "value_2", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 75, 58);
    this->__PVT____Vcp_cp_field_value.addSingleNamer(VlCovBinKind::KIND_NORMAL, "value_3", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 75, 81);
    this->__PVT____Vcp_cp_field_value.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_csr");
    this->__PVT____Vcp_cp_dependent_operation.init("cg_csr.cp_dependent_operation", 1, 4);
    this->__PVT____Vcp_cp_dependent_operation.addSingleNamer(VlCovBinKind::KIND_NORMAL, "interrupt", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 78, 12);
    this->__PVT____Vcp_cp_dependent_operation.addSingleNamer(VlCovBinKind::KIND_NORMAL, "xRET", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 78, 45);
    this->__PVT____Vcp_cp_dependent_operation.addSingleNamer(VlCovBinKind::KIND_NORMAL, "memory_access", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 79, 12);
    this->__PVT____Vcp_cp_dependent_operation.addSingleNamer(VlCovBinKind::KIND_NORMAL, "FP_access", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 79, 53);
    this->__PVT____Vcp_cp_dependent_operation.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_csr");
    this->__PVT____Vcp_cp_id_csr.init("cg_csr.cp_id_csr", 1, 6);
    this->__PVT____Vcp_cp_id_csr.addSingleNamer(VlCovBinKind::KIND_NORMAL, "misa", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 89, 12);
    this->__PVT____Vcp_cp_id_csr.addSingleNamer(VlCovBinKind::KIND_NORMAL, "mvendorid", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 89, 35);
    this->__PVT____Vcp_cp_id_csr.addSingleNamer(VlCovBinKind::KIND_NORMAL, "marchid", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 89, 63);
    this->__PVT____Vcp_cp_id_csr.addSingleNamer(VlCovBinKind::KIND_NORMAL, "mimpid", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 90, 12);
    this->__PVT____Vcp_cp_id_csr.addSingleNamer(VlCovBinKind::KIND_NORMAL, "mhartid", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 90, 37);
    this->__PVT____Vcp_cp_id_csr.addSingleNamer(VlCovBinKind::KIND_NORMAL, "mconfigptr", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 91, 12);
    this->__PVT____Vcp_cp_id_csr.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_csr");
    this->__PVT____Vcp_cp_cache_csr.init("cg_csr.cp_cache_csr", 1, 2);
    this->__PVT____Vcp_cp_cache_csr.addSingleNamer(VlCovBinKind::KIND_NORMAL, "icache_0x7C0", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 94, 12);
    this->__PVT____Vcp_cp_cache_csr.addSingleNamer(VlCovBinKind::KIND_NORMAL, "dcache_0x7C1", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 95, 12);
    this->__PVT____Vcp_cp_cache_csr.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_csr");
    this->__PVT____Vcp_cp_cache_access_kind.init("cg_csr.cp_cache_access_kind", 1, 3);
    this->__PVT____Vcp_cp_cache_access_kind.addSingleNamer(VlCovBinKind::KIND_NORMAL, "reset_read", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 99, 12);
    this->__PVT____Vcp_cp_cache_access_kind.addSingleNamer(VlCovBinKind::KIND_NORMAL, "read", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 99, 47);
    this->__PVT____Vcp_cp_cache_access_kind.addSingleNamer(VlCovBinKind::KIND_NORMAL, "write", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 99, 70);
    this->__PVT____Vcp_cp_cache_access_kind.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_csr");
    this->__PVT____Vcp_cp_cache_value.init("cg_csr.cp_cache_value", 1, 2);
    this->__PVT____Vcp_cp_cache_value.addSingleNamer(VlCovBinKind::KIND_NORMAL, "value_0", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 102, 12);
    this->__PVT____Vcp_cp_cache_value.addSingleNamer(VlCovBinKind::KIND_NORMAL, "value_1", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 102, 35);
    this->__PVT____Vcp_cp_cache_value.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_csr");
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_csr_addr_class, &this->__PVT____Vcp_cp_priv, &this->__PVT____Vcp_cp_outcome}; this->__PVT____Vcx_cross_csr_legality.init("cg_csr.cross_csr_legality", 3, __Vcx_cps, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 63, 26); }
    this->__PVT____Vcx_cross_csr_legality.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_csr");
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_status_field, &this->__PVT____Vcp_cp_field_value}; this->__PVT____Vcx_cross_status_field_value.init("cg_csr.cross_status_field_value", 2, __Vcx_cps, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 82, 32); }
    this->__PVT____Vcx_cross_status_field_value.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_csr");
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_cache_csr, &this->__PVT____Vcp_cp_cache_access_kind}; this->__PVT____Vcx_cross_cache_csr_access_kind.init("cg_csr.cross_cache_csr_access_kind", 2, __Vcx_cps, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 104, 35); }
    this->__PVT____Vcx_cross_cache_csr_access_kind.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_csr");
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_cache_csr, &this->__PVT____Vcp_cp_cache_value}; this->__PVT____Vcx_cross_cache_csr_value.init("cg_csr.cross_cache_csr_value", 2, __Vcx_cps, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 105, 35); }
    this->__PVT____Vcx_cross_cache_csr_value.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_csr");
}

void Variane_testharness_csr_cov__03a__03acg_csr::__VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, VlWide<10>/*293:0*/ c, CData/*0:0*/ csr_v, CData/*1:0*/ cls, CData/*3:0*/ fld, CData/*1:0*/ fval, CData/*2:0*/ dep, CData/*1:0*/ cak, CData/*0:0*/ cval) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_csr_cov__03a__03acg_csr::__VnoInFunc_sample\n"); );
    // Body
    this->__PVT__c[0U] = c[0U];
    this->__PVT__c[1U] = c[1U];
    this->__PVT__c[2U] = c[2U];
    this->__PVT__c[3U] = c[3U];
    this->__PVT__c[4U] = c[4U];
    this->__PVT__c[5U] = c[5U];
    this->__PVT__c[6U] = c[6U];
    this->__PVT__c[7U] = c[7U];
    this->__PVT__c[8U] = c[8U];
    this->__PVT__c[9U] = c[9U];
    this->__PVT__csr_v = csr_v;
    this->__PVT__cls = cls;
    this->__PVT__fld = fld;
    this->__PVT__fval = fval;
    this->__PVT__dep = dep;
    this->__PVT__cak = cak;
    this->__PVT__cval = cval;
    SData/*8:0*/ __VcpValue_cp_csr_op;
    __VcpValue_cp_csr_op = 0;
    __VcpValue_cp_csr_op = (0x000001ffU & ((this->__PVT__c[9U] 
                                            << 4U) 
                                           | (this->__PVT__c[8U] 
                                              >> 0x0000001cU)));
    CData/*0:0*/ __VcpIff_cp_csr_op;
    __VcpIff_cp_csr_op = 0;
    __VcpIff_cp_csr_op = this->__PVT__csr_v;
    if (((IData)(__VcpIff_cp_csr_op) & (0x003bU == (IData)(__VcpValue_cp_csr_op)))) {
        this->__PVT____Vcp_cp_csr_op.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_csr_op) & (0x003cU == (IData)(__VcpValue_cp_csr_op)))) {
        this->__PVT____Vcp_cp_csr_op.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_csr_op) & (0x003dU == (IData)(__VcpValue_cp_csr_op)))) {
        this->__PVT____Vcp_cp_csr_op.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_csr_op) & (0x003eU == (IData)(__VcpValue_cp_csr_op)))) {
        this->__PVT____Vcp_cp_csr_op.incrementBin(3);
    }
    if (((IData)(__VcpIff_cp_csr_op) & (0x003fU == (IData)(__VcpValue_cp_csr_op)))) {
        this->__PVT____Vcp_cp_csr_op.incrementBin(4);
    }
    if (((IData)(__VcpIff_cp_csr_op) & (0x0040U == (IData)(__VcpValue_cp_csr_op)))) {
        this->__PVT____Vcp_cp_csr_op.incrementBin(5);
    }
    CData/*1:0*/ __VcpValue_cp_access_class;
    __VcpValue_cp_access_class = 0;
    __VcpValue_cp_access_class = this->__PVT__cls;
    CData/*0:0*/ __VcpIff_cp_access_class;
    __VcpIff_cp_access_class = 0;
    __VcpIff_cp_access_class = ((IData)(this->__PVT__csr_v) 
                                & (~ (this->__PVT__c[8U] 
                                      >> 3U)));
    if (((IData)(__VcpIff_cp_access_class) & (0U == (IData)(__VcpValue_cp_access_class)))) {
        this->__PVT____Vcp_cp_access_class.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_access_class) & (1U == (IData)(__VcpValue_cp_access_class)))) {
        this->__PVT____Vcp_cp_access_class.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_access_class) & (2U == (IData)(__VcpValue_cp_access_class)))) {
        this->__PVT____Vcp_cp_access_class.incrementBin(2);
    }
    CData/*1:0*/ __VcpValue_cp_zero_semantic;
    __VcpValue_cp_zero_semantic = 0;
    __VcpValue_cp_zero_semantic = (((0U == (0x0000001fU 
                                            & (this->__PVT__c[8U] 
                                               >> 0x0000000bU))) 
                                    << 1U) | (0U == 
                                              (0x0000001fU 
                                               & (this->__PVT__c[8U] 
                                                  >> 6U))));
    CData/*0:0*/ __VcpIff_cp_zero_semantic;
    __VcpIff_cp_zero_semantic = 0;
    __VcpIff_cp_zero_semantic = this->__PVT__csr_v;
    if (((IData)(__VcpIff_cp_zero_semantic) & ((2U 
                                                == (IData)(__VcpValue_cp_zero_semantic)) 
                                               | (3U 
                                                  == (IData)(__VcpValue_cp_zero_semantic))))) {
        this->__PVT____Vcp_cp_zero_semantic.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_zero_semantic) & ((1U 
                                                == (IData)(__VcpValue_cp_zero_semantic)) 
                                               | (3U 
                                                  == (IData)(__VcpValue_cp_zero_semantic))))) {
        this->__PVT____Vcp_cp_zero_semantic.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_zero_semantic) & (0U == (IData)(__VcpValue_cp_zero_semantic)))) {
        this->__PVT____Vcp_cp_zero_semantic.incrementBin(2);
    }
    CData/*1:0*/ __VcpValue_cp_csr_addr_class;
    __VcpValue_cp_csr_addr_class = 0;
    __VcpValue_cp_csr_addr_class = this->__PVT__cls;
    CData/*0:0*/ __VcpIff_cp_csr_addr_class;
    __VcpIff_cp_csr_addr_class = 0;
    __VcpIff_cp_csr_addr_class = this->__PVT__csr_v;
    this->__PVT____Vcp_cp_csr_addr_class.clearHitList();
    if (((IData)(__VcpIff_cp_csr_addr_class) & (0U 
                                                == (IData)(__VcpValue_cp_csr_addr_class)))) {
        this->__PVT____Vcp_cp_csr_addr_class.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_csr_addr_class) & (1U 
                                                == (IData)(__VcpValue_cp_csr_addr_class)))) {
        this->__PVT____Vcp_cp_csr_addr_class.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_csr_addr_class) & (2U 
                                                == (IData)(__VcpValue_cp_csr_addr_class)))) {
        this->__PVT____Vcp_cp_csr_addr_class.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_csr_addr_class) & (3U 
                                                == (IData)(__VcpValue_cp_csr_addr_class)))) {
        this->__PVT____Vcp_cp_csr_addr_class.incrementBin(3);
    }
    CData/*1:0*/ __VcpValue_cp_priv;
    __VcpValue_cp_priv = 0;
    __VcpValue_cp_priv = (3U & (this->__PVT__c[2U] 
                                >> 1U));
    CData/*0:0*/ __VcpIff_cp_priv;
    __VcpIff_cp_priv = 0;
    __VcpIff_cp_priv = this->__PVT__csr_v;
    this->__PVT____Vcp_cp_priv.clearHitList();
    if (((IData)(__VcpIff_cp_priv) & (3U == (IData)(__VcpValue_cp_priv)))) {
        this->__PVT____Vcp_cp_priv.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_priv) & (1U == (IData)(__VcpValue_cp_priv)))) {
        this->__PVT____Vcp_cp_priv.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_priv) & (0U == (IData)(__VcpValue_cp_priv)))) {
        this->__PVT____Vcp_cp_priv.incrementBin(2);
    }
    CData/*1:0*/ __VcpValue_cp_access_kind;
    __VcpValue_cp_access_kind = 0;
    __VcpValue_cp_access_kind = (3U & (this->__PVT__c[8U] 
                                       >> 4U));
    CData/*0:0*/ __VcpIff_cp_access_kind;
    __VcpIff_cp_access_kind = 0;
    __VcpIff_cp_access_kind = this->__PVT__csr_v;
    if (((IData)(__VcpIff_cp_access_kind) & (0U == (IData)(__VcpValue_cp_access_kind)))) {
        this->__PVT____Vcp_cp_access_kind.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_access_kind) & (1U == (IData)(__VcpValue_cp_access_kind)))) {
        this->__PVT____Vcp_cp_access_kind.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_access_kind) & (2U == (IData)(__VcpValue_cp_access_kind)))) {
        this->__PVT____Vcp_cp_access_kind.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_access_kind) & (3U == (IData)(__VcpValue_cp_access_kind)))) {
        this->__PVT____Vcp_cp_access_kind.incrementBin(3);
    }
    CData/*0:0*/ __VcpValue_cp_outcome;
    __VcpValue_cp_outcome = 0;
    __VcpValue_cp_outcome = (1U & (this->__PVT__c[8U] 
                                   >> 3U));
    CData/*0:0*/ __VcpIff_cp_outcome;
    __VcpIff_cp_outcome = 0;
    __VcpIff_cp_outcome = this->__PVT__csr_v;
    this->__PVT____Vcp_cp_outcome.clearHitList();
    if (((IData)(__VcpIff_cp_outcome) & (~ (IData)(__VcpValue_cp_outcome)))) {
        this->__PVT____Vcp_cp_outcome.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_outcome) & (IData)(__VcpValue_cp_outcome))) {
        this->__PVT____Vcp_cp_outcome.incrementBin(1);
    }
    CData/*3:0*/ __VcpValue_cp_status_field;
    __VcpValue_cp_status_field = 0;
    __VcpValue_cp_status_field = this->__PVT__fld;
    CData/*0:0*/ __VcpIff_cp_status_field;
    __VcpIff_cp_status_field = 0;
    __VcpIff_cp_status_field = (0x0aU != (IData)(this->__PVT__fld));
    this->__PVT____Vcp_cp_status_field.clearHitList();
    if (((IData)(__VcpIff_cp_status_field) & (0U == (IData)(__VcpValue_cp_status_field)))) {
        this->__PVT____Vcp_cp_status_field.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_status_field) & (1U == (IData)(__VcpValue_cp_status_field)))) {
        this->__PVT____Vcp_cp_status_field.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_status_field) & (2U == (IData)(__VcpValue_cp_status_field)))) {
        this->__PVT____Vcp_cp_status_field.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_status_field) & (3U == (IData)(__VcpValue_cp_status_field)))) {
        this->__PVT____Vcp_cp_status_field.incrementBin(3);
    }
    if (((IData)(__VcpIff_cp_status_field) & (4U == (IData)(__VcpValue_cp_status_field)))) {
        this->__PVT____Vcp_cp_status_field.incrementBin(4);
    }
    if (((IData)(__VcpIff_cp_status_field) & (5U == (IData)(__VcpValue_cp_status_field)))) {
        this->__PVT____Vcp_cp_status_field.incrementBin(5);
    }
    if (((IData)(__VcpIff_cp_status_field) & (6U == (IData)(__VcpValue_cp_status_field)))) {
        this->__PVT____Vcp_cp_status_field.incrementBin(6);
    }
    if (((IData)(__VcpIff_cp_status_field) & (7U == (IData)(__VcpValue_cp_status_field)))) {
        this->__PVT____Vcp_cp_status_field.incrementBin(7);
    }
    if (((IData)(__VcpIff_cp_status_field) & (8U == (IData)(__VcpValue_cp_status_field)))) {
        this->__PVT____Vcp_cp_status_field.incrementBin(8);
    }
    if (((IData)(__VcpIff_cp_status_field) & (9U == (IData)(__VcpValue_cp_status_field)))) {
        this->__PVT____Vcp_cp_status_field.incrementBin(9);
    }
    CData/*1:0*/ __VcpValue_cp_field_value;
    __VcpValue_cp_field_value = 0;
    __VcpValue_cp_field_value = this->__PVT__fval;
    CData/*0:0*/ __VcpIff_cp_field_value;
    __VcpIff_cp_field_value = 0;
    __VcpIff_cp_field_value = (0x0aU != (IData)(this->__PVT__fld));
    this->__PVT____Vcp_cp_field_value.clearHitList();
    if (((IData)(__VcpIff_cp_field_value) & (0U == (IData)(__VcpValue_cp_field_value)))) {
        this->__PVT____Vcp_cp_field_value.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_field_value) & (1U == (IData)(__VcpValue_cp_field_value)))) {
        this->__PVT____Vcp_cp_field_value.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_field_value) & (2U == (IData)(__VcpValue_cp_field_value)))) {
        this->__PVT____Vcp_cp_field_value.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_field_value) & (3U == (IData)(__VcpValue_cp_field_value)))) {
        this->__PVT____Vcp_cp_field_value.incrementBin(3);
    }
    CData/*2:0*/ __VcpValue_cp_dependent_operation;
    __VcpValue_cp_dependent_operation = 0;
    __VcpValue_cp_dependent_operation = this->__PVT__dep;
    CData/*0:0*/ __VcpIff_cp_dependent_operation;
    __VcpIff_cp_dependent_operation = 0;
    __VcpIff_cp_dependent_operation = (0x0aU != (IData)(this->__PVT__fld));
    if (((IData)(__VcpIff_cp_dependent_operation) & 
         (0U == (IData)(__VcpValue_cp_dependent_operation)))) {
        this->__PVT____Vcp_cp_dependent_operation.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_dependent_operation) & 
         (1U == (IData)(__VcpValue_cp_dependent_operation)))) {
        this->__PVT____Vcp_cp_dependent_operation.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_dependent_operation) & 
         (2U == (IData)(__VcpValue_cp_dependent_operation)))) {
        this->__PVT____Vcp_cp_dependent_operation.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_dependent_operation) & 
         (3U == (IData)(__VcpValue_cp_dependent_operation)))) {
        this->__PVT____Vcp_cp_dependent_operation.incrementBin(3);
    }
    SData/*11:0*/ __VcpValue_cp_id_csr;
    __VcpValue_cp_id_csr = 0;
    __VcpValue_cp_id_csr = (0x00000fffU & (this->__PVT__c[8U] 
                                           >> 0x00000010U));
    CData/*0:0*/ __VcpIff_cp_id_csr;
    __VcpIff_cp_id_csr = 0;
    __VcpIff_cp_id_csr = (((IData)(this->__PVT__csr_v) 
                           & (~ (this->__PVT__c[8U] 
                                 >> 3U))) & (IData)(
                                                    ((0U 
                                                      != 
                                                      (0x0000f800U 
                                                       & this->__PVT__c[8U])) 
                                                     | (0U 
                                                        == 
                                                        (3U 
                                                         & (this->__PVT__c[8U] 
                                                            >> 4U))))));
    if (((IData)(__VcpIff_cp_id_csr) & (0x0301U == (IData)(__VcpValue_cp_id_csr)))) {
        this->__PVT____Vcp_cp_id_csr.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_id_csr) & (0x0f11U == (IData)(__VcpValue_cp_id_csr)))) {
        this->__PVT____Vcp_cp_id_csr.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_id_csr) & (0x0f12U == (IData)(__VcpValue_cp_id_csr)))) {
        this->__PVT____Vcp_cp_id_csr.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_id_csr) & (0x0f13U == (IData)(__VcpValue_cp_id_csr)))) {
        this->__PVT____Vcp_cp_id_csr.incrementBin(3);
    }
    if (((IData)(__VcpIff_cp_id_csr) & (0x0f14U == (IData)(__VcpValue_cp_id_csr)))) {
        this->__PVT____Vcp_cp_id_csr.incrementBin(4);
    }
    if (((IData)(__VcpIff_cp_id_csr) & (0x0f15U == (IData)(__VcpValue_cp_id_csr)))) {
        this->__PVT____Vcp_cp_id_csr.incrementBin(5);
    }
    SData/*11:0*/ __VcpValue_cp_cache_csr;
    __VcpValue_cp_cache_csr = 0;
    __VcpValue_cp_cache_csr = (0x00000fffU & (this->__PVT__c[8U] 
                                              >> 0x00000010U));
    CData/*0:0*/ __VcpIff_cp_cache_csr;
    __VcpIff_cp_cache_csr = 0;
    __VcpIff_cp_cache_csr = ((IData)(this->__PVT__csr_v) 
                             & (~ (this->__PVT__c[8U] 
                                   >> 3U)));
    this->__PVT____Vcp_cp_cache_csr.clearHitList();
    if (((IData)(__VcpIff_cp_cache_csr) & (0x07c0U 
                                           == (IData)(__VcpValue_cp_cache_csr)))) {
        this->__PVT____Vcp_cp_cache_csr.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_cache_csr) & (0x07c1U 
                                           == (IData)(__VcpValue_cp_cache_csr)))) {
        this->__PVT____Vcp_cp_cache_csr.incrementBin(1);
    }
    CData/*1:0*/ __VcpValue_cp_cache_access_kind;
    __VcpValue_cp_cache_access_kind = 0;
    __VcpValue_cp_cache_access_kind = this->__PVT__cak;
    CData/*0:0*/ __VcpIff_cp_cache_access_kind;
    __VcpIff_cp_cache_access_kind = 0;
    __VcpIff_cp_cache_access_kind = (3U != (IData)(this->__PVT__cak));
    this->__PVT____Vcp_cp_cache_access_kind.clearHitList();
    if (((IData)(__VcpIff_cp_cache_access_kind) & (0U 
                                                   == (IData)(__VcpValue_cp_cache_access_kind)))) {
        this->__PVT____Vcp_cp_cache_access_kind.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_cache_access_kind) & (1U 
                                                   == (IData)(__VcpValue_cp_cache_access_kind)))) {
        this->__PVT____Vcp_cp_cache_access_kind.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_cache_access_kind) & (2U 
                                                   == (IData)(__VcpValue_cp_cache_access_kind)))) {
        this->__PVT____Vcp_cp_cache_access_kind.incrementBin(2);
    }
    CData/*0:0*/ __VcpValue_cp_cache_value;
    __VcpValue_cp_cache_value = 0;
    __VcpValue_cp_cache_value = this->__PVT__cval;
    CData/*0:0*/ __VcpIff_cp_cache_value;
    __VcpIff_cp_cache_value = 0;
    __VcpIff_cp_cache_value = (3U != (IData)(this->__PVT__cak));
    this->__PVT____Vcp_cp_cache_value.clearHitList();
    if (((IData)(__VcpIff_cp_cache_value) & (~ (IData)(__VcpValue_cp_cache_value)))) {
        this->__PVT____Vcp_cp_cache_value.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_cache_value) & (IData)(__VcpValue_cp_cache_value))) {
        this->__PVT____Vcp_cp_cache_value.incrementBin(1);
    }
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_csr_addr_class, &this->__PVT____Vcp_cp_priv, &this->__PVT____Vcp_cp_outcome}; this->__PVT____Vcx_cross_csr_legality.sample(__Vcx_cps); }
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_status_field, &this->__PVT____Vcp_cp_field_value}; this->__PVT____Vcx_cross_status_field_value.sample(__Vcx_cps); }
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_cache_csr, &this->__PVT____Vcp_cp_cache_access_kind}; this->__PVT____Vcx_cross_cache_csr_access_kind.sample(__Vcx_cps); }
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_cache_csr, &this->__PVT____Vcp_cp_cache_value}; this->__PVT____Vcx_cross_cache_csr_value.sample(__Vcx_cps); }
}

void Variane_testharness_csr_cov__03a__03acg_csr::__VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_csr_cov__03a__03acg_csr::__VnoInFunc_get_inst_coverage\n"); );
    // Body
    get_inst_coverage__Vfuncrtn = 0.0;
    double __Vcov = 0.0; double __Vtot = 0.0;
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_csr_op.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_access_class.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_zero_semantic.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_csr_addr_class.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_priv.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_access_kind.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_outcome.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_status_field.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_field_value.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_dependent_operation.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_id_csr.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_cache_csr.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_cache_access_kind.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_cache_value.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcx_cross_csr_legality.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcx_cross_status_field_value.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcx_cross_cache_csr_access_kind.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcx_cross_cache_csr_value.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    get_inst_coverage__Vfuncrtn = (__Vtot != 0.0) ? (100.0 * __Vcov / __Vtot) : 100.0;
}

void Variane_testharness_csr_cov__03a__03acg_csr::__VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_csr_cov__03a__03acg_csr::__VnoInFunc_set_inst_name\n"); );
}

void Variane_testharness_csr_cov__03a__03acg_csr::_ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_csr_cov__03a__03acg_csr::_ctor_var_reset\n"); );
    // Body
    (void)vlSymsp;  // Prevent unused variable warning
    VL_SCOPED_RAND_RESET_W(294, __PVT__c, 4500278494987008864ULL, 15598372446745583797ull);
    __PVT__csr_v = 0;
    __PVT__cls = VL_SCOPED_RAND_RESET_I(2, 4500278494987008864ULL, 10649989214444378040ull);
    __PVT__fld = VL_SCOPED_RAND_RESET_I(4, 4500278494987008864ULL, 8660923081967077472ull);
    __PVT__fval = VL_SCOPED_RAND_RESET_I(2, 4500278494987008864ULL, 16156997388999710665ull);
    __PVT__dep = VL_SCOPED_RAND_RESET_I(3, 4500278494987008864ULL, 3161953725080168345ull);
    __PVT__cak = VL_SCOPED_RAND_RESET_I(2, 4500278494987008864ULL, 4495896733183289727ull);
    __PVT__cval = 0;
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
