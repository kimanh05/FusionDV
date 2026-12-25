// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

VL_ATTR_COLD void Variane_testharness_core_config_cov___eval_static__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_core_config_cov(Variane_testharness_core_config_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_core_config_cov___eval_static__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_core_config_cov\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__PVT__cg_core_config_i = VL_NEW(Variane_testharness_core_config_cov__03a__03acg_core_config, vlSymsp);
    vlSelfRef.__PVT__cg_pa_width_i = VL_NEW(Variane_testharness_core_config_cov__03a__03acg_pa_width, vlSymsp);
    vlSelfRef.__PVT__cg_rv64_width_i = VL_NEW(Variane_testharness_core_config_cov__03a__03acg_rv64_width, vlSymsp);
    const uint64_t __VscopeHash = VL_MURMUR64_HASH(vlSelf->vlNamep);
    VL_SCOPED_RAND_RESET_W(548, vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r, __VscopeHash, 14246498021298388714ull);
    vlSelfRef.__PVT__unnamedblk3__DOT__k = 0U;
    vlSelfRef.__PVT__unnamedblk3__DOT__unnamedblk4__DOT__w = VL_SCOPED_RAND_RESET_Q(64, __VscopeHash, 4121648871410672023ull);
    vlSelfRef.__PVT__unnamedblk3__DOT__unnamedblk5__DOT__rb = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 11202244592624161626ull);
}

VL_ATTR_COLD void Variane_testharness_core_config_cov___ctor_var_reset(Variane_testharness_core_config_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_core_config_cov___ctor_var_reset\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    const uint64_t __VscopeHash = VL_MURMUR64_HASH(vlSelf->vlNamep);
    for (int __Vi0 = 0; __Vi0 < 16; ++__Vi0) {
        vlSelf->__PVT__pmpaddr_last_wr[__Vi0] = VL_SCOPED_RAND_RESET_Q(64, __VscopeHash, 18375552122694305655ull);
    }
    for (int __Vi0 = 0; __Vi0 < 16; ++__Vi0) {
        vlSelf->__PVT__pmpaddr_wr_vld[__Vi0] = 0;
    }
    vlSelf->__PVT__unnamedblk1__DOT__i = 0;
}

VL_ATTR_COLD void Variane_testharness_core_config_cov___configure_coverage(Variane_testharness_core_config_cov* vlSelf, bool first) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_core_config_cov___configure_coverage\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    (void)first;  // Prevent unused variable warning
}
