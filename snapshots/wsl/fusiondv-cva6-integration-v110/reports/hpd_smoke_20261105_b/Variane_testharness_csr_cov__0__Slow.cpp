// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

VL_ATTR_COLD void Variane_testharness_csr_cov___eval_static__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_csr_cov(Variane_testharness_csr_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_csr_cov___eval_static__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_csr_cov\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__PVT__cg_csr_i = VL_NEW(Variane_testharness_csr_cov__03a__03acg_csr, vlSymsp);
    const uint64_t __VscopeHash = VL_MURMUR64_HASH(vlSelf->vlNamep);
    VL_SCOPED_RAND_RESET_W(294, vlSelfRef.__PVT__unnamedblk1__DOT__c, __VscopeHash, 17968623311371781547ull);
    vlSelfRef.__PVT__unnamedblk1__DOT__cak = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 10462664343315375550ull);
    vlSelfRef.__PVT__unnamedblk1__DOT__cval = 0U;
    vlSelfRef.__PVT__unnamedblk1__DOT__irq_pe = 0U;
    vlSelfRef.__PVT__unnamedblk1__DOT__ms = VL_SCOPED_RAND_RESET_Q(64, __VscopeHash, 10685397759357117029ull);
    vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__touched = 0U;
    VL_SCOPED_RAND_RESET_W(548, vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk3__DOT__unnamedblk4__DOT__r, __VscopeHash, 6110039134226239380ull);
}

VL_ATTR_COLD void Variane_testharness_csr_cov___ctor_var_reset(Variane_testharness_csr_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_csr_cov___ctor_var_reset\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelf->__PVT__icache_touched = 0;
    vlSelf->__PVT__dcache_touched = 0;
    vlSelf->__PVT__irq_pe_q = 0;
    vlSelf->__PVT__unnamedblk1__DOT__unnamedblk3__DOT__i = 0;
}

VL_ATTR_COLD void Variane_testharness_csr_cov___configure_coverage(Variane_testharness_csr_cov* vlSelf, bool first) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_csr_cov___configure_coverage\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    (void)first;  // Prevent unused variable warning
}
