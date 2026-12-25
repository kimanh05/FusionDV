// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

VL_ATTR_COLD void Variane_testharness_interrupt_cov___eval_static__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_interrupt_cov(Variane_testharness_interrupt_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_interrupt_cov___eval_static__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_interrupt_cov\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__PVT__cg_interrupt_i = VL_NEW(Variane_testharness_interrupt_cov__03a__03acg_interrupt, vlSymsp);
    vlSelfRef.__PVT__unnamedblk2__DOT__trap_irq = 0U;
    const uint64_t __VscopeHash = VL_MURMUR64_HASH(vlSelf->vlNamep);
    vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__c = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 1434870195471114283ull);
    vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__took = 0U;
    vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__unnamedblk5__DOT__g = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 15462639994126836244ull);
    vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__unnamedblk5__DOT__m = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 8599856647839929243ull);
    vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk6__DOT__ps = VL_SCOPED_RAND_RESET_I(6, __VscopeHash, 727566675427661020ull);
    vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk6__DOT__pe = VL_SCOPED_RAND_RESET_Q(64, __VscopeHash, 8025542766271329809ull);
    vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk6__DOT__k = 0U;
    vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk6__DOT__unnamedblk8__DOT__to_s = 0U;
}

VL_ATTR_COLD void Variane_testharness_interrupt_cov___ctor_var_reset(Variane_testharness_interrupt_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_interrupt_cov___ctor_var_reset\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    const uint64_t __VscopeHash = VL_MURMUR64_HASH(vlSelf->vlNamep);
    for (int __Vi0 = 0; __Vi0 < 6; ++__Vi0) {
        vlSelf->__PVT__cls_q[__Vi0] = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 14848144440975732593ull);
    }
    for (int __Vi0 = 0; __Vi0 < 6; ++__Vi0) {
        vlSelf->__PVT__hold[__Vi0] = 0;
    }
    for (int __Vi0 = 0; __Vi0 < 6; ++__Vi0) {
        vlSelf->__PVT__hold_done[__Vi0] = 0;
    }
    for (int __Vi0 = 0; __Vi0 < 6; ++__Vi0) {
        vlSelf->__PVT__taken_wait[__Vi0] = 0;
    }
    for (int __Vi0 = 0; __Vi0 < 6; ++__Vi0) {
        vlSelf->__PVT__clr_cnt[__Vi0] = 0;
    }
    vlSelf->__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k = 0;
    vlSelf->__PVT__unnamedblk2__DOT__unnamedblk9__DOT__k = 0;
}

VL_ATTR_COLD void Variane_testharness_interrupt_cov___configure_coverage(Variane_testharness_interrupt_cov* vlSelf, bool first) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_interrupt_cov___configure_coverage\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    (void)first;  // Prevent unused variable warning
}
