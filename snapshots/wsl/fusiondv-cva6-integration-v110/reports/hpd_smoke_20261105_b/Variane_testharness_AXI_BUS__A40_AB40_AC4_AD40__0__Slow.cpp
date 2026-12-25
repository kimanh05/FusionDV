// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

VL_ATTR_COLD void Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40___ctor_var_reset(Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+          Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40___ctor_var_reset\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    const uint64_t __VscopeHash = VL_MURMUR64_HASH(vlSelf->vlNamep);
    vlSelf->aw_ready = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 191578932042233452ull);
    vlSelf->w_ready = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 6191156139041826059ull);
    vlSelf->ar_ready = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 6480720733453627862ull);
    vlSelf->__VdfgRegularize_h6e95ff9d_0_53 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_501 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_936 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_937 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_938 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_939 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_940 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_941 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_942 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_943 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_944 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_945 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_946 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_947 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_948 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_949 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_950 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_951 = 0;
    VL_ZERO_RESET_W(306, vlSelf->__VdfgRegularize_h6e95ff9d_0_1026);
    VL_ZERO_RESET_W(941, vlSelf->__VdfgRegularize_h6e95ff9d_0_1365);
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2062 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2574 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2575 = 0;
    VL_ZERO_RESET_W(168, vlSelf->__VdfgRegularize_h6e95ff9d_0_2611);
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2618 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2620 = 0;
}

VL_ATTR_COLD void Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40___configure_coverage(Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40* vlSelf, bool first) {
    VL_DEBUG_IF(VL_DBG_MSGF("+          Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40___configure_coverage\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    (void)first;  // Prevent unused variable warning
}
