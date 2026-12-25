// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

VL_ATTR_COLD void Variane_testharness_extra_isa_cov___eval_static__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_extra_isa_cov(Variane_testharness_extra_isa_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_extra_isa_cov___eval_static__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_extra_isa_cov\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__PVT__cg_extra_isa_i = VL_NEW(Variane_testharness_extra_isa_cov__03a__03acg_extra_isa, vlSymsp);
    const uint64_t __VscopeHash = VL_MURMUR64_HASH(vlSelf->vlNamep);
    VL_SCOPED_RAND_RESET_W(548, vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r, __VscopeHash, 14246498021298388714ull);
    vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__eo = VL_SCOPED_RAND_RESET_I(4, __VscopeHash, 1822621682116013020ull);
    vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__zba = 0U;
    vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__zbb = 0U;
    vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__zbsc = 0U;
    vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__two_src = 0U;
}

VL_ATTR_COLD void Variane_testharness_extra_isa_cov___ctor_var_reset(Variane_testharness_extra_isa_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_extra_isa_cov___ctor_var_reset\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelf->__PVT__unnamedblk1__DOT__i = 0;
}

VL_ATTR_COLD void Variane_testharness_extra_isa_cov___configure_coverage(Variane_testharness_extra_isa_cov* vlSelf, bool first) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_extra_isa_cov___configure_coverage\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    (void)first;  // Prevent unused variable warning
}
