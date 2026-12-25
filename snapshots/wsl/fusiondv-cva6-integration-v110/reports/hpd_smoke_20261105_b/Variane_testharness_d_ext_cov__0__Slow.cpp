// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

VL_ATTR_COLD void Variane_testharness_d_ext_cov___eval_static__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_d_ext_cov(Variane_testharness_d_ext_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_d_ext_cov___eval_static__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_d_ext_cov\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__PVT__cg_d_ext_mem_i = VL_NEW(Variane_testharness_d_ext_cov__03a__03acg_d_ext_mem, vlSymsp);
    vlSelfRef.__PVT__cg_d_ext_arith_i = VL_NEW(Variane_testharness_d_ext_cov__03a__03acg_d_ext_arith, vlSymsp);
    vlSelfRef.__PVT__cg_d_ext_fma_i = VL_NEW(Variane_testharness_d_ext_cov__03a__03acg_d_ext_fma, vlSymsp);
    vlSelfRef.__PVT__cg_d_ext_misc_i = VL_NEW(Variane_testharness_d_ext_cov__03a__03acg_d_ext_misc, vlSymsp);
    vlSelfRef.__PVT__cg_d_ext_conv_i = VL_NEW(Variane_testharness_d_ext_cov__03a__03acg_d_ext_conv, vlSymsp);
}

VL_ATTR_COLD void Variane_testharness_d_ext_cov___ctor_var_reset(Variane_testharness_d_ext_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_d_ext_cov___ctor_var_reset\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelf->__PVT__unnamedblk5__DOT__i = 0;
}

VL_ATTR_COLD void Variane_testharness_d_ext_cov___configure_coverage(Variane_testharness_d_ext_cov* vlSelf, bool first) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_d_ext_cov___configure_coverage\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    (void)first;  // Prevent unused variable warning
}
