// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

VL_ATTR_COLD void Variane_testharness_reset_boot_cov___eval_static__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_reset_boot_cov(Variane_testharness_reset_boot_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_reset_boot_cov___eval_static__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_reset_boot_cov\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__PVT__cg_reset_boot_i = VL_NEW(Variane_testharness_reset_boot_cov__03a__03acg_reset_boot, vlSymsp);
    const uint64_t __VscopeHash = VL_MURMUR64_HASH(vlSelf->vlNamep);
    VL_SCOPED_RAND_RESET_W(548, vlSelfRef.__PVT__unnamedblk1__DOT__r, __VscopeHash, 17228803511363397532ull);
}

VL_ATTR_COLD void Variane_testharness_reset_boot_cov___configure_coverage(Variane_testharness_reset_boot_cov* vlSelf, bool first) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_reset_boot_cov___configure_coverage\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    (void)first;  // Prevent unused variable warning
}
