// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

VL_ATTR_COLD void Variane_testharness_pmp_cov___eval_static__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_pmp_cov(Variane_testharness_pmp_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_pmp_cov___eval_static__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_pmp_cov\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__PVT__cg_pmp_i = VL_NEW(Variane_testharness_pmp_cov__03a__03acg_pmp, vlSymsp);
    const uint64_t __VscopeHash = VL_MURMUR64_HASH(vlSelf->vlNamep);
    VL_SCOPED_RAND_RESET_W(294, vlSelfRef.__PVT__unnamedblk5__DOT__c, __VscopeHash, 1997544006368746817ull);
    vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__k = 0U;
    vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__nv = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 17252748726950492256ull);
    vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__pv = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 5108008580832298792ull);
    vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__qv = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 10556125333698665351ull);
    vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k = 0U;
    vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk9__DOT__base = 0U;
    vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk11__DOT__k = 0U;
    VL_SCOPED_RAND_RESET_W(548, vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r, __VscopeHash, 5088345349981241811ull);
}

VL_ATTR_COLD void Variane_testharness_pmp_cov___ctor_var_reset(Variane_testharness_pmp_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_pmp_cov___ctor_var_reset\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelf->__PVT__wr_cfg_v = 0;
    vlSelf->__PVT__wr_cfg_base = 0;
    const uint64_t __VscopeHash = VL_MURMUR64_HASH(vlSelf->vlNamep);
    vlSelf->__PVT__wr_cfg_val = VL_SCOPED_RAND_RESET_Q(64, __VscopeHash, 10649673420542122578ull);
    VL_SCOPED_RAND_RESET_W(128, vlSelf->__PVT__pre_cfg, __VscopeHash, 16275842731314045138ull);
    vlSelf->__PVT__wr_addr_v = 0;
    vlSelf->__PVT__wr_addr_k = 0;
    vlSelf->__PVT__wr_addr_val = VL_SCOPED_RAND_RESET_Q(64, __VscopeHash, 9777924134655765484ull);
    VL_SCOPED_RAND_RESET_W(864, vlSelf->__PVT__pre_addr, __VscopeHash, 17842220363837940272ull);
    vlSelf->__PVT__rb_v = 0;
    vlSelf->__PVT__rb_k = 0;
    vlSelf->__PVT__rb_w = VL_SCOPED_RAND_RESET_Q(64, __VscopeHash, 9120392243354559368ull);
    vlSelf->__PVT__unnamedblk5__DOT__unnamedblk6__DOT__e = 0;
    vlSelf->__PVT__unnamedblk5__DOT__unnamedblk9__DOT__unnamedblk10__DOT__e = 0;
    vlSelf->__PVT__unnamedblk5__DOT__unnamedblk12__DOT__i = 0;
}

VL_ATTR_COLD void Variane_testharness_pmp_cov___configure_coverage(Variane_testharness_pmp_cov* vlSelf, bool first) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_pmp_cov___configure_coverage\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    (void)first;  // Prevent unused variable warning
}
