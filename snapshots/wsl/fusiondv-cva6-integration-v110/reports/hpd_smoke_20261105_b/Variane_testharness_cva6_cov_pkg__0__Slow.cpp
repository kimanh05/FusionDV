// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

VL_ATTR_COLD void Variane_testharness_cva6_cov_pkg___eval_static__TOP__cva6_cov_pkg(Variane_testharness_cva6_cov_pkg* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Variane_testharness_cva6_cov_pkg___eval_static__TOP__cva6_cov_pkg\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__PVT__tb_fault_setup_mask = 0U;
}

VL_ATTR_COLD void Variane_testharness_cva6_cov_pkg___ctor_var_reset(Variane_testharness_cva6_cov_pkg* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Variane_testharness_cva6_cov_pkg___ctor_var_reset\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    for (int __Vi0 = 0; __Vi0 < 11; ++__Vi0) {
        vlSelf->dev_cnt[__Vi0] = 0;
    }
    vlSelf->dev_summary_done = 0;
    VL_ZERO_RESET_W(160, vlSelf->__VcaseTableOut65);
}

VL_ATTR_COLD void Variane_testharness_cva6_cov_pkg___configure_coverage(Variane_testharness_cva6_cov_pkg* vlSelf, bool first) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Variane_testharness_cva6_cov_pkg___configure_coverage\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    (void)first;  // Prevent unused variable warning
}
