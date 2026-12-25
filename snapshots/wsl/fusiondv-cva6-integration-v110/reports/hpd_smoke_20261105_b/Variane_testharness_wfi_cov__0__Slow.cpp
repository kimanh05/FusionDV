// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

VL_ATTR_COLD void Variane_testharness_wfi_cov___eval_static__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_wfi_cov(Variane_testharness_wfi_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_wfi_cov___eval_static__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_wfi_cov\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__PVT__cg_wfi_i = VL_NEW(Variane_testharness_wfi_cov__03a__03acg_wfi, vlSymsp);
    const uint64_t __VscopeHash = VL_MURMUR64_HASH(vlSelf->vlNamep);
    VL_SCOPED_RAND_RESET_W(548, vlSelfRef.__PVT__unnamedblk1__DOT__r, __VscopeHash, 17228803511363397532ull);
    vlSelfRef.__PVT__unnamedblk1__DOT__ev = 0U;
    vlSelfRef.__PVT__unnamedblk1__DOT__retired = 0U;
    vlSelfRef.__PVT__unnamedblk1__DOT__illegal = 0U;
    vlSelfRef.__PVT__unnamedblk1__DOT__pend = 0U;
    vlSelfRef.__PVT__unnamedblk1__DOT__p = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 1773204396809870449ull);
    vlSelfRef.__PVT__unnamedblk1__DOT__ws = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 1134979822844201512ull);
    vlSelfRef.__PVT__unnamedblk1__DOT__ts = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 14582136738138804960ull);
    vlSelfRef.__PVT__unnamedblk1__DOT__tw = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 12011782506130012001ull);
}

VL_ATTR_COLD void Variane_testharness_wfi_cov___configure_coverage(Variane_testharness_wfi_cov* vlSelf, bool first) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_wfi_cov___configure_coverage\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    (void)first;  // Prevent unused variable warning
}
