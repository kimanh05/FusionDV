// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

VL_ATTR_COLD void Variane_testharness_sv39_cov___eval_static__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_sv39_cov(Variane_testharness_sv39_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_sv39_cov___eval_static__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_sv39_cov\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__PVT__cg_sv39_i = VL_NEW(Variane_testharness_sv39_cov__03a__03acg_sv39, vlSymsp);
    const uint64_t __VscopeHash = VL_MURMUR64_HASH(vlSelf->vlNamep);
    VL_SCOPED_RAND_RESET_W(294, vlSelfRef.__PVT__unnamedblk1__DOT__c, __VscopeHash, 17968623311371781547ull);
    vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__post = VL_SCOPED_RAND_RESET_Q(64, __VscopeHash, 1277922874734828899ull);
    vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__da = 0U;
    vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__dp = 0U;
    vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk4__DOT__wr = 0U;
    vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk5__DOT__wv = VL_SCOPED_RAND_RESET_Q(64, __VscopeHash, 386426025940746419ull);
    vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk6__DOT__p = VL_SCOPED_RAND_RESET_Q(64, __VscopeHash, 6401596928329285223ull);
    vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk6__DOT__vpn = VL_SCOPED_RAND_RESET_I(27, __VscopeHash, 1597519760428070905ull);
    VL_SCOPED_RAND_RESET_W(120, vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk6__DOT__unnamedblk7__DOT__e, __VscopeHash, 10151221543757000027ull);
    VL_SCOPED_RAND_RESET_W(110, vlSelfRef.__PVT__unnamedblk1__DOT__tlb_update_t_wrap__DOT__u, __VscopeHash, 10412009527898935947ull);
    vlSelfRef.__PVT__unnamedblk1__DOT__tlb_update_t_wrap__DOT__vpn = VL_SCOPED_RAND_RESET_I(27, __VscopeHash, 6730195040323254436ull);
    vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk8__DOT__vpn = VL_SCOPED_RAND_RESET_I(27, __VscopeHash, 8163577500971810082ull);
    VL_SCOPED_RAND_RESET_W(548, vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r, __VscopeHash, 14122291537250004418ull);
    vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__unnamedblk11__DOT__vpn = VL_SCOPED_RAND_RESET_I(27, __VscopeHash, 13764176944005364484ull);
    VL_SCOPED_RAND_RESET_W(548, vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r, __VscopeHash, 16922849212226939673ull);
}

VL_ATTR_COLD void Variane_testharness_sv39_cov___ctor_var_reset(Variane_testharness_sv39_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_sv39_cov___ctor_var_reset\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    const uint64_t __VscopeHash = VL_MURMUR64_HASH(vlSelf->vlNamep);
    VL_SCOPED_RAND_RESET_W(120, vlSelf->__PVT__vpn_map.atDefault(), __VscopeHash, 11328011886550374716ull);
    vlSelf->__PVT__vpn_bad.atDefault() = 0;
    vlSelf->__PVT__vpn_w1r0.atDefault() = 0;
    vlSelf->__PVT__ad_fault.atDefault() = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 11638024929472365332ull);
    vlSelf->__PVT__pa2vpn.atDefault() = VL_SCOPED_RAND_RESET_I(27, __VscopeHash, 17658392880381601206ull);
    vlSelf->__PVT__mod_pte.atDefault() = VL_SCOPED_RAND_RESET_Q(64, __VscopeHash, 10593686343461396567ull);
    vlSelf->__PVT__mod_epoch.atDefault() = 0;
    vlSelf->__PVT__sfence_epoch = 0;
    vlSelf->__PVT__first_cycle = 0;
    vlSelf->__PVT__sw_pend = 0;
    vlSelf->__PVT__sw_pre = VL_SCOPED_RAND_RESET_Q(64, __VscopeHash, 12424648995579929677ull);
    vlSelf->__PVT__sw_wv = VL_SCOPED_RAND_RESET_Q(64, __VscopeHash, 4011220718516969020ull);
    vlSelf->__PVT__pend_mis_v = 0;
    vlSelf->__PVT__pend_mis = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 6418703579931476113ull);
    vlSelf->__PVT__pend_ad_v = 0;
    vlSelf->__PVT__pend_ad = VL_SCOPED_RAND_RESET_I(3, __VscopeHash, 10862042107587840083ull);
    vlSelf->__PVT__pend_vpn = VL_SCOPED_RAND_RESET_I(27, __VscopeHash, 15893719840674761545ull);
    vlSelf->__PVT__pend_bad_v = 0;
    vlSelf->__PVT__pend_bad_w1r0 = 0;
    vlSelf->__PVT__ptw_wrote = 0;
    vlSelf->__PVT__unnamedblk1__DOT__unnamedblk9__DOT__i = 0;
}

VL_ATTR_COLD void Variane_testharness_sv39_cov___configure_coverage(Variane_testharness_sv39_cov* vlSelf, bool first) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_sv39_cov___configure_coverage\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    (void)first;  // Prevent unused variable warning
}
