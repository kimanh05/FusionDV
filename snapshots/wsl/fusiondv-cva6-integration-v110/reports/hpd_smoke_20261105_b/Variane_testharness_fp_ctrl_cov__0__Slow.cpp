// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

VL_ATTR_COLD void Variane_testharness_fp_ctrl_cov___eval_static__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_fp_ctrl_cov(Variane_testharness_fp_ctrl_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_fp_ctrl_cov___eval_static__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_fp_ctrl_cov\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__PVT__cg_fp_ctrl_i = VL_NEW(Variane_testharness_fp_ctrl_cov__03a__03acg_fp_ctrl, vlSymsp);
    const uint64_t __VscopeHash = VL_MURMUR64_HASH(vlSelf->vlNamep);
    VL_SCOPED_RAND_RESET_W(294, vlSelfRef.__PVT__unnamedblk1__DOT__c, __VscopeHash, 17968623311371781547ull);
    vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__al = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 12888404906761984940ull);
    vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__reads = 0U;
    vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__writes = 0U;
    vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__rmv = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 7362734541526246721ull);
    vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__ffv = VL_SCOPED_RAND_RESET_I(5, __VscopeHash, 973530190905775061ull);
    VL_SCOPED_RAND_RESET_W(548, vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk3__DOT__unnamedblk4__DOT__r, __VscopeHash, 6110039134226239380ull);
}

VL_ATTR_COLD void Variane_testharness_fp_ctrl_cov___ctor_var_reset(Variane_testharness_fp_ctrl_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_fp_ctrl_cov___ctor_var_reset\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    const uint64_t __VscopeHash = VL_MURMUR64_HASH(vlSelf->vlNamep);
    vlSelf->__PVT__last_wr_csr = VL_SCOPED_RAND_RESET_I(12, __VscopeHash, 8076683652548080372ull);
    vlSelf->__PVT__last_wr_val = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 11146272023677317947ull);
    vlSelf->__PVT__last_wr_vld = 0;
    vlSelf->__PVT__unnamedblk1__DOT__unnamedblk3__DOT__i = 0;
}

VL_ATTR_COLD void Variane_testharness_fp_ctrl_cov___configure_coverage(Variane_testharness_fp_ctrl_cov* vlSelf, bool first) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_fp_ctrl_cov___configure_coverage\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    (void)first;  // Prevent unused variable warning
}
