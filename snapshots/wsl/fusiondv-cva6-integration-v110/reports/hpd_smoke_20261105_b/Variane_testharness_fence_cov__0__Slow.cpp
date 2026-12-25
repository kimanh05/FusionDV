// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

VL_ATTR_COLD void Variane_testharness_fence_cov___eval_static__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_fence_cov(Variane_testharness_fence_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_fence_cov___eval_static__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_fence_cov\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__PVT__cg_fence_i = VL_NEW(Variane_testharness_fence_cov__03a__03acg_fence, vlSymsp);
    const uint64_t __VscopeHash = VL_MURMUR64_HASH(vlSelf->vlNamep);
    VL_SCOPED_RAND_RESET_W(548, vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r, __VscopeHash, 1344530150042816824ull);
    vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__unnamedblk8__DOT__vis = 0U;
    vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__unnamedblk8__DOT__unnamedblk9__DOT__sz = 0U;
    vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__unnamedblk8__DOT__unnamedblk9__DOT__lane = 0U;
}

VL_ATTR_COLD void Variane_testharness_fence_cov___ctor_var_reset(Variane_testharness_fence_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_fence_cov___ctor_var_reset\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    const uint64_t __VscopeHash = VL_MURMUR64_HASH(vlSelf->vlNamep);
    for (int __Vi0 = 0; __Vi0 < 16; ++__Vi0) {
        vlSelf->__PVT__smc[__Vi0].__PVT__vld = 0;
        vlSelf->__PVT__smc[__Vi0].__PVT__addr8 = VL_SCOPED_RAND_RESET_Q(64, __VscopeHash, 8178675371051955206ull);
        vlSelf->__PVT__smc[__Vi0].__PVT__data = VL_SCOPED_RAND_RESET_Q(64, __VscopeHash, 8178675371051955206ull);
        vlSelf->__PVT__smc[__Vi0].__PVT__be = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 8178675371051955206ull);
        vlSelf->__PVT__smc[__Vi0].__PVT__epoch = 0;
    }
    vlSelf->__PVT__smc_wp = 0;
    vlSelf->__PVT__fencei_epoch = 0;
    vlSelf->__PVT__unnamedblk6__DOT__i = 0;
    vlSelf->__PVT__unnamedblk6__DOT__unnamedblk7__DOT__unnamedblk8__DOT__unnamedblk9__DOT__unnamedblk10__DOT__b = 0;
}

VL_ATTR_COLD void Variane_testharness_fence_cov___configure_coverage(Variane_testharness_fence_cov* vlSelf, bool first) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_fence_cov___configure_coverage\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    (void)first;  // Prevent unused variable warning
}
