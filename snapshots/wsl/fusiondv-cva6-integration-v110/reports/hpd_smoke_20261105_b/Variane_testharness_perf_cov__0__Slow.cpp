// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

VL_ATTR_COLD void Variane_testharness_perf_cov___eval_static__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_perf_cov(Variane_testharness_perf_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_perf_cov___eval_static__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_perf_cov\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__PVT__cg_perf_i = VL_NEW(Variane_testharness_perf_cov__03a__03acg_perf, vlSymsp);
    const uint64_t __VscopeHash = VL_MURMUR64_HASH(vlSelf->vlNamep);
    VL_SCOPED_RAND_RESET_W(294, vlSelfRef.__PVT__unnamedblk2__DOT__c, __VscopeHash, 14395807884828617598ull);
    vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__rd = 0U;
    vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__wr = 0U;
    vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__cy = 0U;
    vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__mc = 0U;
    vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__sc = 0U;
    vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk5__DOT__k = 0U;
    vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk6__DOT__k = 0U;
    vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk6__DOT__gate = 0U;
}

VL_ATTR_COLD void Variane_testharness_perf_cov___ctor_var_reset(Variane_testharness_perf_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_perf_cov___ctor_var_reset\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    const uint64_t __VscopeHash = VL_MURMUR64_HASH(vlSelf->vlNamep);
    vlSelf->__PVT__last_cy = VL_SCOPED_RAND_RESET_Q(64, __VscopeHash, 11596379169344341034ull);
    vlSelf->__PVT__last_ir = VL_SCOPED_RAND_RESET_Q(64, __VscopeHash, 4234509168420173257ull);
    vlSelf->__PVT__last_cy_v = 0;
    vlSelf->__PVT__last_ir_v = 0;
    vlSelf->__PVT__inh_at_cy = VL_SCOPED_RAND_RESET_I(32, __VscopeHash, 5166394650339412093ull);
    vlSelf->__PVT__inh_at_ir = VL_SCOPED_RAND_RESET_I(32, __VscopeHash, 2009270685295738528ull);
    for (int __Vi0 = 0; __Vi0 < 32; ++__Vi0) {
        vlSelf->__PVT__hpm_wr_pend[__Vi0] = 0;
    }
    vlSelf->__PVT__mcounteren = VL_SCOPED_RAND_RESET_I(32, __VscopeHash, 10529213515655366706ull);
    vlSelf->__PVT__scounteren = VL_SCOPED_RAND_RESET_I(32, __VscopeHash, 15538301638314159022ull);
    vlSelf->__PVT__mcountinhibit = VL_SCOPED_RAND_RESET_I(32, __VscopeHash, 16866594266110205059ull);
}

VL_ATTR_COLD void Variane_testharness_perf_cov___configure_coverage(Variane_testharness_perf_cov* vlSelf, bool first) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_perf_cov___configure_coverage\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    (void)first;  // Prevent unused variable warning
}
