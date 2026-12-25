// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

VL_ATTR_COLD void Variane_testharness_exception_cov___eval_static__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_exception_cov(Variane_testharness_exception_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_exception_cov___eval_static__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_exception_cov\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__PVT__cg_exception_i = VL_NEW(Variane_testharness_exception_cov__03a__03acg_exception, vlSymsp);
    const uint64_t __VscopeHash = VL_MURMUR64_HASH(vlSelf->vlNamep);
    vlSelfRef.__PVT__unnamedblk1__DOT__tv = VL_SCOPED_RAND_RESET_Q(64, __VscopeHash, 14604592197816337157ull);
    vlSelfRef.__PVT__unnamedblk1__DOT__enc = VL_SCOPED_RAND_RESET_Q(64, __VscopeHash, 2317821922273767270ull);
    vlSelfRef.__PVT__unnamedblk1__DOT__va = VL_SCOPED_RAND_RESET_Q(64, __VscopeHash, 662609485896874795ull);
    vlSelfRef.__PVT__unnamedblk1__DOT__to_s = 0U;
    vlSelfRef.__PVT__unnamedblk1__DOT__tc = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 11135910327478112271ull);
    VL_SCOPED_RAND_RESET_W(691, vlSelfRef.__PVT__unnamedblk2__DOT__t, __VscopeHash, 5156645893075558720ull);
    vlSelfRef.__PVT__unnamedblk2__DOT__m = VL_SCOPED_RAND_RESET_I(9, __VscopeHash, 17776230745465492290ull);
    vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__le = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 6843206194522896598ull);
    vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk4__DOT__se = VL_SCOPED_RAND_RESET_I(4, __VscopeHash, 2814544891174803888ull);
    vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk4__DOT__ci = 0U;
    vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk5__DOT__hook = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 530595735661361182ull);
    vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk5__DOT__mis = 0U;
    vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk5__DOT__page = 0U;
    vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk5__DOT__acc = 0U;
    vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk5__DOT__sz = 0U;
    vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk5__DOT__unnamedblk6__DOT__exp = VL_SCOPED_RAND_RESET_I(6, __VscopeHash, 11150439227423624664ull);
}

VL_ATTR_COLD void Variane_testharness_exception_cov___ctor_var_reset(Variane_testharness_exception_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_exception_cov___ctor_var_reset\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelf->__PVT__post_v = 0;
    const uint64_t __VscopeHash = VL_MURMUR64_HASH(vlSelf->vlNamep);
    VL_SCOPED_RAND_RESET_W(691, vlSelf->__PVT__pt, __VscopeHash, 5344833540692673681ull);
    vlSelf->__PVT__sfx_v = 0;
    vlSelf->__PVT__sfx_cnt = 0;
    vlSelf->__PVT__sfx_gran = VL_SCOPED_RAND_RESET_Q(53, __VscopeHash, 18035907315199985162ull);
    vlSelf->__PVT__sfx_hit = 0;
}

VL_ATTR_COLD void Variane_testharness_exception_cov___configure_coverage(Variane_testharness_exception_cov* vlSelf, bool first) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_exception_cov___configure_coverage\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    (void)first;  // Prevent unused variable warning
}
