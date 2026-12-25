// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

VL_ATTR_COLD void Variane_testharness_fence_t_cov___eval_static__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_fence_t_cov(Variane_testharness_fence_t_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_fence_t_cov___eval_static__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_fence_t_cov\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__PVT__cg_fence_t_i = VL_NEW(Variane_testharness_fence_t_cov__03a__03acg_fence_t, vlSymsp);
    const uint64_t __VscopeHash = VL_MURMUR64_HASH(vlSelf->vlNamep);
    VL_SCOPED_RAND_RESET_W(294, vlSelfRef.__PVT__unnamedblk1__DOT__c, __VscopeHash, 17968623311371781547ull);
    VL_SCOPED_RAND_RESET_W(548, vlSelfRef.__PVT__unnamedblk1__DOT__h, __VscopeHash, 539157103793793805ull);
    vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__f = VL_SCOPED_RAND_RESET_I(25, __VscopeHash, 15708520313052530752ull);
}

VL_ATTR_COLD void Variane_testharness_fence_t_cov___ctor_var_reset(Variane_testharness_fence_t_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_fence_t_cov___ctor_var_reset\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelf->__PVT__rand_pat.atDefault() = 0;
    const uint64_t __VscopeHash = VL_MURMUR64_HASH(vlSelf->vlNamep);
    vlSelf->__PVT__ft_q = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 16762994327508686530ull);
    vlSelf->__PVT__seq_v = 0;
    vlSelf->__PVT__seq_st_wait = 0;
    vlSelf->__PVT__seq_cache_busy = 0;
    vlSelf->__PVT__seq_drain = 0;
    vlSelf->__PVT__seq_flush = 0;
}

VL_ATTR_COLD void Variane_testharness_fence_t_cov___configure_coverage(Variane_testharness_fence_t_cov* vlSelf, bool first) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_fence_t_cov___configure_coverage\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    (void)first;  // Prevent unused variable warning
}
