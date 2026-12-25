// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

VL_ATTR_COLD void Variane_testharness_trap_cov___eval_static__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_trap_cov(Variane_testharness_trap_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_trap_cov___eval_static__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_trap_cov\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__PVT__cg_trap_vector_i = VL_NEW(Variane_testharness_trap_cov__03a__03acg_trap_vector, vlSymsp);
    vlSelfRef.__PVT__cg_trap_context_i = VL_NEW(Variane_testharness_trap_cov__03a__03acg_trap_context, vlSymsp);
    const uint64_t __VscopeHash = VL_MURMUR64_HASH(vlSelf->vlNamep);
    vlSelfRef.__PVT__unnamedblk1__DOT__hpc = VL_SCOPED_RAND_RESET_Q(64, __VscopeHash, 14784820118275501108ull);
    vlSelfRef.__PVT__unnamedblk1__DOT__tc = VL_SCOPED_RAND_RESET_I(2, __VscopeHash, 11135910327478112271ull);
    vlSelfRef.__PVT__unnamedblk2__DOT__to_s = 0U;
    vlSelfRef.__PVT__unnamedblk2__DOT__epc = VL_SCOPED_RAND_RESET_Q(64, __VscopeHash, 4317312363593119730ull);
    vlSelfRef.__PVT__unnamedblk2__DOT__cause = VL_SCOPED_RAND_RESET_Q(64, __VscopeHash, 11813458051239926501ull);
    vlSelfRef.__PVT__unnamedblk2__DOT__tval = VL_SCOPED_RAND_RESET_Q(64, __VscopeHash, 13278207415601326915ull);
    vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__ds = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 15481444261994668594ull);
    vlSelfRef.__PVT__unnamedblk4__DOT__tvec = VL_SCOPED_RAND_RESET_Q(64, __VscopeHash, 14569440168805543423ull);
}

VL_ATTR_COLD void Variane_testharness_trap_cov___ctor_var_reset(Variane_testharness_trap_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_trap_cov___ctor_var_reset\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelf->__PVT__ctx_v = 0;
    vlSelf->__PVT__vec_v = 0;
    const uint64_t __VscopeHash = VL_MURMUR64_HASH(vlSelf->vlNamep);
    VL_SCOPED_RAND_RESET_W(691, vlSelf->__PVT__pt, __VscopeHash, 5344833540692673681ull);
    vlSelf->__PVT__exp_pc = VL_SCOPED_RAND_RESET_Q(64, __VscopeHash, 14365502755157371036ull);
    vlSelf->__PVT__exp_rtl = VL_SCOPED_RAND_RESET_Q(64, __VscopeHash, 13507683685072010675ull);
    vlSelf->__PVT__vec_to_s = 0;
    vlSelf->__PVT__vec_vect = 0;
}

VL_ATTR_COLD void Variane_testharness_trap_cov___configure_coverage(Variane_testharness_trap_cov* vlSelf, bool first) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_trap_cov___configure_coverage\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    (void)first;  // Prevent unused variable warning
}
