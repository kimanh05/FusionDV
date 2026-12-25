// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

VL_ATTR_COLD void Variane_testharness_privilege_cov___eval_static__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_privilege_cov(Variane_testharness_privilege_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_privilege_cov___eval_static__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_privilege_cov\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__PVT__cg_privilege_i = VL_NEW(Variane_testharness_privilege_cov__03a__03acg_privilege, vlSymsp);
    const uint64_t __VscopeHash = VL_MURMUR64_HASH(vlSelf->vlNamep);
    vlSelfRef.__PVT__unnamedblk1__DOT__ts = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 14582136738138804960ull);
    vlSelfRef.__PVT__unnamedblk1__DOT__xr = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 18249590206305438232ull);
    vlSelfRef.__PVT__unnamedblk1__DOT__post = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 16378137319485348526ull);
    vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__oblig = 0U;
}

VL_ATTR_COLD void Variane_testharness_privilege_cov___ctor_var_reset(Variane_testharness_privilege_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_privilege_cov___ctor_var_reset\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelf->__PVT__pend_v = 0;
    vlSelf->__PVT__pend_is_xret = 0;
    vlSelf->__PVT__pend_is_mret = 0;
    vlSelf->__PVT__pend_mprv = 0;
    const uint64_t __VscopeHash = VL_MURMUR64_HASH(vlSelf->vlNamep);
    vlSelf->__PVT__pend_pre = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 6888769098671483908ull);
}

VL_ATTR_COLD void Variane_testharness_privilege_cov___configure_coverage(Variane_testharness_privilege_cov* vlSelf, bool first) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_privilege_cov___configure_coverage\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    (void)first;  // Prevent unused variable warning
}
