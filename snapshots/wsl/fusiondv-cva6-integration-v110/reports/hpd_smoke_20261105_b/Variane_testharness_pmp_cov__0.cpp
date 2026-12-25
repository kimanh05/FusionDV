// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

extern const VlWide<18>/*575:0*/ Variane_testharness__ConstPool__CONST_h523eb417_0;
extern const VlWide<28>/*895:0*/ Variane_testharness__ConstPool__CONST_hb40ea03a_0;
extern const VlUnpacked<CData/*1:0*/, 7> Variane_testharness__ConstPool__TABLE_h4207e6fa_0;

void Variane_testharness_pmp_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_pmp_cov__0(Variane_testharness_pmp_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_pmp_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_pmp_cov__0\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    IData/*31:0*/ __Vtask_s__1__ent;
    __Vtask_s__1__ent = 0;
    CData/*0:0*/ __Vtask_s__1__ent_v;
    __Vtask_s__1__ent_v = 0;
    IData/*31:0*/ __Vtask_s__1__cfgr;
    __Vtask_s__1__cfgr = 0;
    CData/*0:0*/ __Vtask_s__1__cfg_v;
    __Vtask_s__1__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__1__ar;
    __Vtask_s__1__ar = 0;
    CData/*0:0*/ __Vtask_s__1__ar_v;
    __Vtask_s__1__ar_v = 0;
    CData/*1:0*/ __Vtask_s__1__mode;
    __Vtask_s__1__mode = 0;
    CData/*0:0*/ __Vtask_s__1__mode_v;
    __Vtask_s__1__mode_v = 0;
    IData/*31:0*/ __Vtask_s__1__nsz;
    __Vtask_s__1__nsz = 0;
    CData/*0:0*/ __Vtask_s__1__nsz_v;
    __Vtask_s__1__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__1__na4;
    __Vtask_s__1__na4 = 0;
    CData/*0:0*/ __Vtask_s__1__na4_v;
    __Vtask_s__1__na4_v = 0;
    CData/*1:0*/ __Vtask_s__1__b0;
    __Vtask_s__1__b0 = 0;
    CData/*1:0*/ __Vtask_s__1__hb;
    __Vtask_s__1__hb = 0;
    CData/*3:0*/ __Vtask_s__1__ps;
    __Vtask_s__1__ps = 0;
    CData/*2:0*/ __Vtask_s__1__pl;
    __Vtask_s__1__pl = 0;
    CData/*2:0*/ __Vtask_s__1__fc;
    __Vtask_s__1__fc = 0;
    CData/*1:0*/ __Vtask_s__1__sf;
    __Vtask_s__1__sf = 0;
    IData/*31:0*/ __Vtask_s__3__ent;
    __Vtask_s__3__ent = 0;
    CData/*0:0*/ __Vtask_s__3__ent_v;
    __Vtask_s__3__ent_v = 0;
    IData/*31:0*/ __Vtask_s__3__cfgr;
    __Vtask_s__3__cfgr = 0;
    CData/*0:0*/ __Vtask_s__3__cfg_v;
    __Vtask_s__3__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__3__ar;
    __Vtask_s__3__ar = 0;
    CData/*0:0*/ __Vtask_s__3__ar_v;
    __Vtask_s__3__ar_v = 0;
    CData/*1:0*/ __Vtask_s__3__mode;
    __Vtask_s__3__mode = 0;
    CData/*0:0*/ __Vtask_s__3__mode_v;
    __Vtask_s__3__mode_v = 0;
    IData/*31:0*/ __Vtask_s__3__nsz;
    __Vtask_s__3__nsz = 0;
    CData/*0:0*/ __Vtask_s__3__nsz_v;
    __Vtask_s__3__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__3__na4;
    __Vtask_s__3__na4 = 0;
    CData/*0:0*/ __Vtask_s__3__na4_v;
    __Vtask_s__3__na4_v = 0;
    CData/*1:0*/ __Vtask_s__3__b0;
    __Vtask_s__3__b0 = 0;
    CData/*1:0*/ __Vtask_s__3__hb;
    __Vtask_s__3__hb = 0;
    CData/*3:0*/ __Vtask_s__3__ps;
    __Vtask_s__3__ps = 0;
    CData/*2:0*/ __Vtask_s__3__pl;
    __Vtask_s__3__pl = 0;
    CData/*2:0*/ __Vtask_s__3__fc;
    __Vtask_s__3__fc = 0;
    CData/*1:0*/ __Vtask_s__3__sf;
    __Vtask_s__3__sf = 0;
    IData/*31:0*/ __Vtask_s__5__ent;
    __Vtask_s__5__ent = 0;
    CData/*0:0*/ __Vtask_s__5__ent_v;
    __Vtask_s__5__ent_v = 0;
    IData/*31:0*/ __Vtask_s__5__cfgr;
    __Vtask_s__5__cfgr = 0;
    CData/*0:0*/ __Vtask_s__5__cfg_v;
    __Vtask_s__5__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__5__ar;
    __Vtask_s__5__ar = 0;
    CData/*0:0*/ __Vtask_s__5__ar_v;
    __Vtask_s__5__ar_v = 0;
    CData/*1:0*/ __Vtask_s__5__mode;
    __Vtask_s__5__mode = 0;
    CData/*0:0*/ __Vtask_s__5__mode_v;
    __Vtask_s__5__mode_v = 0;
    IData/*31:0*/ __Vtask_s__5__nsz;
    __Vtask_s__5__nsz = 0;
    CData/*0:0*/ __Vtask_s__5__nsz_v;
    __Vtask_s__5__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__5__na4;
    __Vtask_s__5__na4 = 0;
    CData/*0:0*/ __Vtask_s__5__na4_v;
    __Vtask_s__5__na4_v = 0;
    CData/*1:0*/ __Vtask_s__5__b0;
    __Vtask_s__5__b0 = 0;
    CData/*1:0*/ __Vtask_s__5__hb;
    __Vtask_s__5__hb = 0;
    CData/*3:0*/ __Vtask_s__5__ps;
    __Vtask_s__5__ps = 0;
    CData/*2:0*/ __Vtask_s__5__pl;
    __Vtask_s__5__pl = 0;
    CData/*2:0*/ __Vtask_s__5__fc;
    __Vtask_s__5__fc = 0;
    CData/*1:0*/ __Vtask_s__5__sf;
    __Vtask_s__5__sf = 0;
    IData/*31:0*/ __Vtask_s__7__ent;
    __Vtask_s__7__ent = 0;
    CData/*0:0*/ __Vtask_s__7__ent_v;
    __Vtask_s__7__ent_v = 0;
    IData/*31:0*/ __Vtask_s__7__cfgr;
    __Vtask_s__7__cfgr = 0;
    CData/*0:0*/ __Vtask_s__7__cfg_v;
    __Vtask_s__7__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__7__ar;
    __Vtask_s__7__ar = 0;
    CData/*0:0*/ __Vtask_s__7__ar_v;
    __Vtask_s__7__ar_v = 0;
    CData/*1:0*/ __Vtask_s__7__mode;
    __Vtask_s__7__mode = 0;
    CData/*0:0*/ __Vtask_s__7__mode_v;
    __Vtask_s__7__mode_v = 0;
    IData/*31:0*/ __Vtask_s__7__nsz;
    __Vtask_s__7__nsz = 0;
    CData/*0:0*/ __Vtask_s__7__nsz_v;
    __Vtask_s__7__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__7__na4;
    __Vtask_s__7__na4 = 0;
    CData/*0:0*/ __Vtask_s__7__na4_v;
    __Vtask_s__7__na4_v = 0;
    CData/*1:0*/ __Vtask_s__7__b0;
    __Vtask_s__7__b0 = 0;
    CData/*1:0*/ __Vtask_s__7__hb;
    __Vtask_s__7__hb = 0;
    CData/*3:0*/ __Vtask_s__7__ps;
    __Vtask_s__7__ps = 0;
    CData/*2:0*/ __Vtask_s__7__pl;
    __Vtask_s__7__pl = 0;
    CData/*2:0*/ __Vtask_s__7__fc;
    __Vtask_s__7__fc = 0;
    CData/*1:0*/ __Vtask_s__7__sf;
    __Vtask_s__7__sf = 0;
    QData/*53:0*/ __Vfunc_napot_lg__9__a;
    __Vfunc_napot_lg__9__a = 0;
    IData/*31:0*/ __Vfunc_napot_lg__9__t;
    __Vfunc_napot_lg__9__t = 0;
    IData/*31:0*/ __Vtask_s__10__ent;
    __Vtask_s__10__ent = 0;
    CData/*0:0*/ __Vtask_s__10__ent_v;
    __Vtask_s__10__ent_v = 0;
    IData/*31:0*/ __Vtask_s__10__cfgr;
    __Vtask_s__10__cfgr = 0;
    CData/*0:0*/ __Vtask_s__10__cfg_v;
    __Vtask_s__10__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__10__ar;
    __Vtask_s__10__ar = 0;
    CData/*0:0*/ __Vtask_s__10__ar_v;
    __Vtask_s__10__ar_v = 0;
    CData/*1:0*/ __Vtask_s__10__mode;
    __Vtask_s__10__mode = 0;
    CData/*0:0*/ __Vtask_s__10__mode_v;
    __Vtask_s__10__mode_v = 0;
    IData/*31:0*/ __Vtask_s__10__nsz;
    __Vtask_s__10__nsz = 0;
    CData/*0:0*/ __Vtask_s__10__nsz_v;
    __Vtask_s__10__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__10__na4;
    __Vtask_s__10__na4 = 0;
    CData/*0:0*/ __Vtask_s__10__na4_v;
    __Vtask_s__10__na4_v = 0;
    CData/*1:0*/ __Vtask_s__10__b0;
    __Vtask_s__10__b0 = 0;
    CData/*1:0*/ __Vtask_s__10__hb;
    __Vtask_s__10__hb = 0;
    CData/*3:0*/ __Vtask_s__10__ps;
    __Vtask_s__10__ps = 0;
    CData/*2:0*/ __Vtask_s__10__pl;
    __Vtask_s__10__pl = 0;
    CData/*2:0*/ __Vtask_s__10__fc;
    __Vtask_s__10__fc = 0;
    CData/*1:0*/ __Vtask_s__10__sf;
    __Vtask_s__10__sf = 0;
    IData/*31:0*/ __Vtask_s__14__ent;
    __Vtask_s__14__ent = 0;
    CData/*0:0*/ __Vtask_s__14__ent_v;
    __Vtask_s__14__ent_v = 0;
    IData/*31:0*/ __Vtask_s__14__cfgr;
    __Vtask_s__14__cfgr = 0;
    CData/*0:0*/ __Vtask_s__14__cfg_v;
    __Vtask_s__14__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__14__ar;
    __Vtask_s__14__ar = 0;
    CData/*0:0*/ __Vtask_s__14__ar_v;
    __Vtask_s__14__ar_v = 0;
    CData/*1:0*/ __Vtask_s__14__mode;
    __Vtask_s__14__mode = 0;
    CData/*0:0*/ __Vtask_s__14__mode_v;
    __Vtask_s__14__mode_v = 0;
    IData/*31:0*/ __Vtask_s__14__nsz;
    __Vtask_s__14__nsz = 0;
    CData/*0:0*/ __Vtask_s__14__nsz_v;
    __Vtask_s__14__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__14__na4;
    __Vtask_s__14__na4 = 0;
    CData/*0:0*/ __Vtask_s__14__na4_v;
    __Vtask_s__14__na4_v = 0;
    CData/*1:0*/ __Vtask_s__14__b0;
    __Vtask_s__14__b0 = 0;
    CData/*1:0*/ __Vtask_s__14__hb;
    __Vtask_s__14__hb = 0;
    CData/*3:0*/ __Vtask_s__14__ps;
    __Vtask_s__14__ps = 0;
    CData/*2:0*/ __Vtask_s__14__pl;
    __Vtask_s__14__pl = 0;
    CData/*2:0*/ __Vtask_s__14__fc;
    __Vtask_s__14__fc = 0;
    CData/*1:0*/ __Vtask_s__14__sf;
    __Vtask_s__14__sf = 0;
    IData/*31:0*/ __Vtask_s__16__ent;
    __Vtask_s__16__ent = 0;
    CData/*0:0*/ __Vtask_s__16__ent_v;
    __Vtask_s__16__ent_v = 0;
    IData/*31:0*/ __Vtask_s__16__cfgr;
    __Vtask_s__16__cfgr = 0;
    CData/*0:0*/ __Vtask_s__16__cfg_v;
    __Vtask_s__16__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__16__ar;
    __Vtask_s__16__ar = 0;
    CData/*0:0*/ __Vtask_s__16__ar_v;
    __Vtask_s__16__ar_v = 0;
    CData/*1:0*/ __Vtask_s__16__mode;
    __Vtask_s__16__mode = 0;
    CData/*0:0*/ __Vtask_s__16__mode_v;
    __Vtask_s__16__mode_v = 0;
    IData/*31:0*/ __Vtask_s__16__nsz;
    __Vtask_s__16__nsz = 0;
    CData/*0:0*/ __Vtask_s__16__nsz_v;
    __Vtask_s__16__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__16__na4;
    __Vtask_s__16__na4 = 0;
    CData/*0:0*/ __Vtask_s__16__na4_v;
    __Vtask_s__16__na4_v = 0;
    CData/*1:0*/ __Vtask_s__16__b0;
    __Vtask_s__16__b0 = 0;
    CData/*1:0*/ __Vtask_s__16__hb;
    __Vtask_s__16__hb = 0;
    CData/*3:0*/ __Vtask_s__16__ps;
    __Vtask_s__16__ps = 0;
    CData/*2:0*/ __Vtask_s__16__pl;
    __Vtask_s__16__pl = 0;
    CData/*2:0*/ __Vtask_s__16__fc;
    __Vtask_s__16__fc = 0;
    CData/*1:0*/ __Vtask_s__16__sf;
    __Vtask_s__16__sf = 0;
    QData/*53:0*/ __Vfunc_napot_lg__18__a;
    __Vfunc_napot_lg__18__a = 0;
    IData/*31:0*/ __Vfunc_napot_lg__18__t;
    __Vfunc_napot_lg__18__t = 0;
    IData/*31:0*/ __Vtask_s__19__ent;
    __Vtask_s__19__ent = 0;
    CData/*0:0*/ __Vtask_s__19__ent_v;
    __Vtask_s__19__ent_v = 0;
    IData/*31:0*/ __Vtask_s__19__cfgr;
    __Vtask_s__19__cfgr = 0;
    CData/*0:0*/ __Vtask_s__19__cfg_v;
    __Vtask_s__19__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__19__ar;
    __Vtask_s__19__ar = 0;
    CData/*0:0*/ __Vtask_s__19__ar_v;
    __Vtask_s__19__ar_v = 0;
    CData/*1:0*/ __Vtask_s__19__mode;
    __Vtask_s__19__mode = 0;
    CData/*0:0*/ __Vtask_s__19__mode_v;
    __Vtask_s__19__mode_v = 0;
    IData/*31:0*/ __Vtask_s__19__nsz;
    __Vtask_s__19__nsz = 0;
    CData/*0:0*/ __Vtask_s__19__nsz_v;
    __Vtask_s__19__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__19__na4;
    __Vtask_s__19__na4 = 0;
    CData/*0:0*/ __Vtask_s__19__na4_v;
    __Vtask_s__19__na4_v = 0;
    CData/*1:0*/ __Vtask_s__19__b0;
    __Vtask_s__19__b0 = 0;
    CData/*1:0*/ __Vtask_s__19__hb;
    __Vtask_s__19__hb = 0;
    CData/*3:0*/ __Vtask_s__19__ps;
    __Vtask_s__19__ps = 0;
    CData/*2:0*/ __Vtask_s__19__pl;
    __Vtask_s__19__pl = 0;
    CData/*2:0*/ __Vtask_s__19__fc;
    __Vtask_s__19__fc = 0;
    CData/*1:0*/ __Vtask_s__19__sf;
    __Vtask_s__19__sf = 0;
    IData/*31:0*/ __Vtask_s__21__ent;
    __Vtask_s__21__ent = 0;
    CData/*0:0*/ __Vtask_s__21__ent_v;
    __Vtask_s__21__ent_v = 0;
    IData/*31:0*/ __Vtask_s__21__cfgr;
    __Vtask_s__21__cfgr = 0;
    CData/*0:0*/ __Vtask_s__21__cfg_v;
    __Vtask_s__21__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__21__ar;
    __Vtask_s__21__ar = 0;
    CData/*0:0*/ __Vtask_s__21__ar_v;
    __Vtask_s__21__ar_v = 0;
    CData/*1:0*/ __Vtask_s__21__mode;
    __Vtask_s__21__mode = 0;
    CData/*0:0*/ __Vtask_s__21__mode_v;
    __Vtask_s__21__mode_v = 0;
    IData/*31:0*/ __Vtask_s__21__nsz;
    __Vtask_s__21__nsz = 0;
    CData/*0:0*/ __Vtask_s__21__nsz_v;
    __Vtask_s__21__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__21__na4;
    __Vtask_s__21__na4 = 0;
    CData/*0:0*/ __Vtask_s__21__na4_v;
    __Vtask_s__21__na4_v = 0;
    CData/*1:0*/ __Vtask_s__21__b0;
    __Vtask_s__21__b0 = 0;
    CData/*1:0*/ __Vtask_s__21__hb;
    __Vtask_s__21__hb = 0;
    CData/*3:0*/ __Vtask_s__21__ps;
    __Vtask_s__21__ps = 0;
    CData/*2:0*/ __Vtask_s__21__pl;
    __Vtask_s__21__pl = 0;
    CData/*2:0*/ __Vtask_s__21__fc;
    __Vtask_s__21__fc = 0;
    CData/*1:0*/ __Vtask_s__21__sf;
    __Vtask_s__21__sf = 0;
    IData/*31:0*/ __Vtask_s__23__ent;
    __Vtask_s__23__ent = 0;
    CData/*0:0*/ __Vtask_s__23__ent_v;
    __Vtask_s__23__ent_v = 0;
    IData/*31:0*/ __Vtask_s__23__cfgr;
    __Vtask_s__23__cfgr = 0;
    CData/*0:0*/ __Vtask_s__23__cfg_v;
    __Vtask_s__23__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__23__ar;
    __Vtask_s__23__ar = 0;
    CData/*0:0*/ __Vtask_s__23__ar_v;
    __Vtask_s__23__ar_v = 0;
    CData/*1:0*/ __Vtask_s__23__mode;
    __Vtask_s__23__mode = 0;
    CData/*0:0*/ __Vtask_s__23__mode_v;
    __Vtask_s__23__mode_v = 0;
    IData/*31:0*/ __Vtask_s__23__nsz;
    __Vtask_s__23__nsz = 0;
    CData/*0:0*/ __Vtask_s__23__nsz_v;
    __Vtask_s__23__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__23__na4;
    __Vtask_s__23__na4 = 0;
    CData/*0:0*/ __Vtask_s__23__na4_v;
    __Vtask_s__23__na4_v = 0;
    CData/*1:0*/ __Vtask_s__23__b0;
    __Vtask_s__23__b0 = 0;
    CData/*1:0*/ __Vtask_s__23__hb;
    __Vtask_s__23__hb = 0;
    CData/*3:0*/ __Vtask_s__23__ps;
    __Vtask_s__23__ps = 0;
    CData/*2:0*/ __Vtask_s__23__pl;
    __Vtask_s__23__pl = 0;
    CData/*2:0*/ __Vtask_s__23__fc;
    __Vtask_s__23__fc = 0;
    CData/*1:0*/ __Vtask_s__23__sf;
    __Vtask_s__23__sf = 0;
    IData/*31:0*/ __Vtask_s__25__ent;
    __Vtask_s__25__ent = 0;
    CData/*0:0*/ __Vtask_s__25__ent_v;
    __Vtask_s__25__ent_v = 0;
    IData/*31:0*/ __Vtask_s__25__cfgr;
    __Vtask_s__25__cfgr = 0;
    CData/*0:0*/ __Vtask_s__25__cfg_v;
    __Vtask_s__25__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__25__ar;
    __Vtask_s__25__ar = 0;
    CData/*0:0*/ __Vtask_s__25__ar_v;
    __Vtask_s__25__ar_v = 0;
    CData/*1:0*/ __Vtask_s__25__mode;
    __Vtask_s__25__mode = 0;
    CData/*0:0*/ __Vtask_s__25__mode_v;
    __Vtask_s__25__mode_v = 0;
    IData/*31:0*/ __Vtask_s__25__nsz;
    __Vtask_s__25__nsz = 0;
    CData/*0:0*/ __Vtask_s__25__nsz_v;
    __Vtask_s__25__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__25__na4;
    __Vtask_s__25__na4 = 0;
    CData/*0:0*/ __Vtask_s__25__na4_v;
    __Vtask_s__25__na4_v = 0;
    CData/*1:0*/ __Vtask_s__25__b0;
    __Vtask_s__25__b0 = 0;
    CData/*1:0*/ __Vtask_s__25__hb;
    __Vtask_s__25__hb = 0;
    CData/*3:0*/ __Vtask_s__25__ps;
    __Vtask_s__25__ps = 0;
    CData/*2:0*/ __Vtask_s__25__pl;
    __Vtask_s__25__pl = 0;
    CData/*2:0*/ __Vtask_s__25__fc;
    __Vtask_s__25__fc = 0;
    CData/*1:0*/ __Vtask_s__25__sf;
    __Vtask_s__25__sf = 0;
    IData/*31:0*/ __Vtask_s__27__ent;
    __Vtask_s__27__ent = 0;
    CData/*0:0*/ __Vtask_s__27__ent_v;
    __Vtask_s__27__ent_v = 0;
    IData/*31:0*/ __Vtask_s__27__cfgr;
    __Vtask_s__27__cfgr = 0;
    CData/*0:0*/ __Vtask_s__27__cfg_v;
    __Vtask_s__27__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__27__ar;
    __Vtask_s__27__ar = 0;
    CData/*0:0*/ __Vtask_s__27__ar_v;
    __Vtask_s__27__ar_v = 0;
    CData/*1:0*/ __Vtask_s__27__mode;
    __Vtask_s__27__mode = 0;
    CData/*0:0*/ __Vtask_s__27__mode_v;
    __Vtask_s__27__mode_v = 0;
    IData/*31:0*/ __Vtask_s__27__nsz;
    __Vtask_s__27__nsz = 0;
    CData/*0:0*/ __Vtask_s__27__nsz_v;
    __Vtask_s__27__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__27__na4;
    __Vtask_s__27__na4 = 0;
    CData/*0:0*/ __Vtask_s__27__na4_v;
    __Vtask_s__27__na4_v = 0;
    CData/*1:0*/ __Vtask_s__27__b0;
    __Vtask_s__27__b0 = 0;
    CData/*1:0*/ __Vtask_s__27__hb;
    __Vtask_s__27__hb = 0;
    CData/*3:0*/ __Vtask_s__27__ps;
    __Vtask_s__27__ps = 0;
    CData/*2:0*/ __Vtask_s__27__pl;
    __Vtask_s__27__pl = 0;
    CData/*2:0*/ __Vtask_s__27__fc;
    __Vtask_s__27__fc = 0;
    CData/*1:0*/ __Vtask_s__27__sf;
    __Vtask_s__27__sf = 0;
    IData/*31:0*/ __Vtask_s__29__ent;
    __Vtask_s__29__ent = 0;
    CData/*0:0*/ __Vtask_s__29__ent_v;
    __Vtask_s__29__ent_v = 0;
    IData/*31:0*/ __Vtask_s__29__cfgr;
    __Vtask_s__29__cfgr = 0;
    CData/*0:0*/ __Vtask_s__29__cfg_v;
    __Vtask_s__29__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__29__ar;
    __Vtask_s__29__ar = 0;
    CData/*0:0*/ __Vtask_s__29__ar_v;
    __Vtask_s__29__ar_v = 0;
    CData/*1:0*/ __Vtask_s__29__mode;
    __Vtask_s__29__mode = 0;
    CData/*0:0*/ __Vtask_s__29__mode_v;
    __Vtask_s__29__mode_v = 0;
    IData/*31:0*/ __Vtask_s__29__nsz;
    __Vtask_s__29__nsz = 0;
    CData/*0:0*/ __Vtask_s__29__nsz_v;
    __Vtask_s__29__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__29__na4;
    __Vtask_s__29__na4 = 0;
    CData/*0:0*/ __Vtask_s__29__na4_v;
    __Vtask_s__29__na4_v = 0;
    CData/*1:0*/ __Vtask_s__29__b0;
    __Vtask_s__29__b0 = 0;
    CData/*1:0*/ __Vtask_s__29__hb;
    __Vtask_s__29__hb = 0;
    CData/*3:0*/ __Vtask_s__29__ps;
    __Vtask_s__29__ps = 0;
    CData/*2:0*/ __Vtask_s__29__pl;
    __Vtask_s__29__pl = 0;
    CData/*2:0*/ __Vtask_s__29__fc;
    __Vtask_s__29__fc = 0;
    CData/*1:0*/ __Vtask_s__29__sf;
    __Vtask_s__29__sf = 0;
    IData/*31:0*/ __Vtask_s__31__ent;
    __Vtask_s__31__ent = 0;
    CData/*0:0*/ __Vtask_s__31__ent_v;
    __Vtask_s__31__ent_v = 0;
    IData/*31:0*/ __Vtask_s__31__cfgr;
    __Vtask_s__31__cfgr = 0;
    CData/*0:0*/ __Vtask_s__31__cfg_v;
    __Vtask_s__31__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__31__ar;
    __Vtask_s__31__ar = 0;
    CData/*0:0*/ __Vtask_s__31__ar_v;
    __Vtask_s__31__ar_v = 0;
    CData/*1:0*/ __Vtask_s__31__mode;
    __Vtask_s__31__mode = 0;
    CData/*0:0*/ __Vtask_s__31__mode_v;
    __Vtask_s__31__mode_v = 0;
    IData/*31:0*/ __Vtask_s__31__nsz;
    __Vtask_s__31__nsz = 0;
    CData/*0:0*/ __Vtask_s__31__nsz_v;
    __Vtask_s__31__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__31__na4;
    __Vtask_s__31__na4 = 0;
    CData/*0:0*/ __Vtask_s__31__na4_v;
    __Vtask_s__31__na4_v = 0;
    CData/*1:0*/ __Vtask_s__31__b0;
    __Vtask_s__31__b0 = 0;
    CData/*1:0*/ __Vtask_s__31__hb;
    __Vtask_s__31__hb = 0;
    CData/*3:0*/ __Vtask_s__31__ps;
    __Vtask_s__31__ps = 0;
    CData/*2:0*/ __Vtask_s__31__pl;
    __Vtask_s__31__pl = 0;
    CData/*2:0*/ __Vtask_s__31__fc;
    __Vtask_s__31__fc = 0;
    CData/*1:0*/ __Vtask_s__31__sf;
    __Vtask_s__31__sf = 0;
    IData/*31:0*/ __Vtask_s__33__ent;
    __Vtask_s__33__ent = 0;
    CData/*0:0*/ __Vtask_s__33__ent_v;
    __Vtask_s__33__ent_v = 0;
    IData/*31:0*/ __Vtask_s__33__cfgr;
    __Vtask_s__33__cfgr = 0;
    CData/*0:0*/ __Vtask_s__33__cfg_v;
    __Vtask_s__33__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__33__ar;
    __Vtask_s__33__ar = 0;
    CData/*0:0*/ __Vtask_s__33__ar_v;
    __Vtask_s__33__ar_v = 0;
    CData/*1:0*/ __Vtask_s__33__mode;
    __Vtask_s__33__mode = 0;
    CData/*0:0*/ __Vtask_s__33__mode_v;
    __Vtask_s__33__mode_v = 0;
    IData/*31:0*/ __Vtask_s__33__nsz;
    __Vtask_s__33__nsz = 0;
    CData/*0:0*/ __Vtask_s__33__nsz_v;
    __Vtask_s__33__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__33__na4;
    __Vtask_s__33__na4 = 0;
    CData/*0:0*/ __Vtask_s__33__na4_v;
    __Vtask_s__33__na4_v = 0;
    CData/*1:0*/ __Vtask_s__33__b0;
    __Vtask_s__33__b0 = 0;
    CData/*1:0*/ __Vtask_s__33__hb;
    __Vtask_s__33__hb = 0;
    CData/*3:0*/ __Vtask_s__33__ps;
    __Vtask_s__33__ps = 0;
    CData/*2:0*/ __Vtask_s__33__pl;
    __Vtask_s__33__pl = 0;
    CData/*2:0*/ __Vtask_s__33__fc;
    __Vtask_s__33__fc = 0;
    CData/*1:0*/ __Vtask_s__33__sf;
    __Vtask_s__33__sf = 0;
    IData/*31:0*/ __Vtask_s__35__ent;
    __Vtask_s__35__ent = 0;
    CData/*0:0*/ __Vtask_s__35__ent_v;
    __Vtask_s__35__ent_v = 0;
    IData/*31:0*/ __Vtask_s__35__cfgr;
    __Vtask_s__35__cfgr = 0;
    CData/*0:0*/ __Vtask_s__35__cfg_v;
    __Vtask_s__35__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__35__ar;
    __Vtask_s__35__ar = 0;
    CData/*0:0*/ __Vtask_s__35__ar_v;
    __Vtask_s__35__ar_v = 0;
    CData/*1:0*/ __Vtask_s__35__mode;
    __Vtask_s__35__mode = 0;
    CData/*0:0*/ __Vtask_s__35__mode_v;
    __Vtask_s__35__mode_v = 0;
    IData/*31:0*/ __Vtask_s__35__nsz;
    __Vtask_s__35__nsz = 0;
    CData/*0:0*/ __Vtask_s__35__nsz_v;
    __Vtask_s__35__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__35__na4;
    __Vtask_s__35__na4 = 0;
    CData/*0:0*/ __Vtask_s__35__na4_v;
    __Vtask_s__35__na4_v = 0;
    CData/*1:0*/ __Vtask_s__35__b0;
    __Vtask_s__35__b0 = 0;
    CData/*1:0*/ __Vtask_s__35__hb;
    __Vtask_s__35__hb = 0;
    CData/*3:0*/ __Vtask_s__35__ps;
    __Vtask_s__35__ps = 0;
    CData/*2:0*/ __Vtask_s__35__pl;
    __Vtask_s__35__pl = 0;
    CData/*2:0*/ __Vtask_s__35__fc;
    __Vtask_s__35__fc = 0;
    CData/*1:0*/ __Vtask_s__35__sf;
    __Vtask_s__35__sf = 0;
    VlWide<18>/*547:0*/ __Vtask_check_access__37__r;
    VL_ZERO_W(548, __Vtask_check_access__37__r);
    CData/*0:0*/ __Vtask_check_access__37__trapped;
    __Vtask_check_access__37__trapped = 0;
    QData/*63:0*/ __Vtask_check_access__37__cause;
    __Vtask_check_access__37__cause = 0;
    CData/*0:0*/ __Vtask_check_access__37__is_fetch;
    __Vtask_check_access__37__is_fetch = 0;
    CData/*0:0*/ __Vtask_check_access__37____VlefCond_14;
    __Vtask_check_access__37____VlefCond_14 = 0;
    CData/*0:0*/ __Vtask_check_access__37____VlefCall_13__is_amo_rmw;
    __Vtask_check_access__37____VlefCall_13__is_amo_rmw = 0;
    CData/*0:0*/ __Vtask_check_access__37____VlefCall_12__is_sc;
    __Vtask_check_access__37____VlefCall_12__is_sc = 0;
    CData/*0:0*/ __Vtask_check_access__37____VlefCall_11__is_amo_rmw;
    __Vtask_check_access__37____VlefCall_11__is_amo_rmw = 0;
    CData/*0:0*/ __Vtask_check_access__37____VlefCall_10__is_sc;
    __Vtask_check_access__37____VlefCall_10__is_sc = 0;
    CData/*0:0*/ __Vtask_check_access__37____VlefCall_9__is_lr;
    __Vtask_check_access__37____VlefCall_9__is_lr = 0;
    CData/*0:0*/ __Vtask_check_access__37____VlefCall_8__any_active;
    __Vtask_check_access__37____VlefCall_8__any_active = 0;
    CData/*0:0*/ __Vtask_check_access__37____VlefCall_7__any_active;
    __Vtask_check_access__37____VlefCall_7__any_active = 0;
    CData/*0:0*/ __Vtask_check_access__37____VlefCall_6__is_any_store;
    __Vtask_check_access__37____VlefCall_6__is_any_store = 0;
    CData/*0:0*/ __Vtask_check_access__37____VlefCall_5__is_fp_load;
    __Vtask_check_access__37____VlefCall_5__is_fp_load = 0;
    CData/*0:0*/ __Vtask_check_access__37____VlefCall_4__is_load_mn;
    __Vtask_check_access__37____VlefCall_4__is_load_mn = 0;
    IData/*31:0*/ __Vtask_check_access__37____VlefCond_3;
    __Vtask_check_access__37____VlefCond_3 = 0;
    IData/*31:0*/ __Vtask_check_access__37____VlefCall_2__mem_size_log2;
    __Vtask_check_access__37____VlefCall_2__mem_size_log2 = 0;
    QData/*63:0*/ __Vtask_check_access__37____VlefCond_1;
    __Vtask_check_access__37____VlefCond_1 = 0;
    CData/*0:0*/ __Vtask_check_access__37____VlefCall_0__is_atomic;
    __Vtask_check_access__37____VlefCall_0__is_atomic = 0;
    QData/*63:0*/ __Vtask_check_access__37__a;
    __Vtask_check_access__37__a = 0;
    IData/*31:0*/ __Vtask_check_access__37__sz;
    __Vtask_check_access__37__sz = 0;
    IData/*31:0*/ __Vtask_check_access__37__k;
    __Vtask_check_access__37__k = 0;
    IData/*31:0*/ __Vtask_check_access__37__nm;
    __Vtask_check_access__37__nm = 0;
    CData/*0:0*/ __Vtask_check_access__37__fault;
    __Vtask_check_access__37__fault = 0;
    CData/*0:0*/ __Vtask_check_access__37__is_ld;
    __Vtask_check_access__37__is_ld = 0;
    CData/*0:0*/ __Vtask_check_access__37__is_st;
    __Vtask_check_access__37__is_st = 0;
    CData/*0:0*/ __Vtask_check_access__37__pr;
    __Vtask_check_access__37__pr = 0;
    CData/*0:0*/ __Vtask_check_access__37__pw;
    __Vtask_check_access__37__pw = 0;
    CData/*0:0*/ __Vtask_check_access__37__px;
    __Vtask_check_access__37__px = 0;
    CData/*1:0*/ __Vtask_check_access__37__p;
    __Vtask_check_access__37__p = 0;
    CData/*0:0*/ __Vfunc_is_atomic__38__Vfuncout;
    __Vfunc_is_atomic__38__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_atomic__38__m;
    __Vfunc_is_atomic__38__m = 0;
    CData/*0:0*/ __Vfunc_is_atomic__38____VlefCall_2__is_amo_rmw;
    __Vfunc_is_atomic__38____VlefCall_2__is_amo_rmw = 0;
    CData/*0:0*/ __Vfunc_is_atomic__38____VlefCall_1__is_sc;
    __Vfunc_is_atomic__38____VlefCall_1__is_sc = 0;
    CData/*0:0*/ __Vfunc_is_atomic__38____VlefCall_0__is_lr;
    __Vfunc_is_atomic__38____VlefCall_0__is_lr = 0;
    CData/*0:0*/ __Vfunc_is_lr__39__Vfuncout;
    __Vfunc_is_lr__39__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_lr__39__m;
    __Vfunc_is_lr__39__m = 0;
    CData/*0:0*/ __Vfunc_is_sc__40__Vfuncout;
    __Vfunc_is_sc__40__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_sc__40__m;
    __Vfunc_is_sc__40__m = 0;
    CData/*0:0*/ __Vfunc_is_amo_rmw__41__Vfuncout;
    __Vfunc_is_amo_rmw__41__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_amo_rmw__41__m;
    __Vfunc_is_amo_rmw__41__m = 0;
    IData/*31:0*/ __Vfunc_mem_size_log2__42__Vfuncout;
    __Vfunc_mem_size_log2__42__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_mem_size_log2__42__m;
    __Vfunc_mem_size_log2__42__m = 0;
    CData/*0:0*/ __Vfunc_is_load_mn__43__Vfuncout;
    __Vfunc_is_load_mn__43__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_load_mn__43__m;
    __Vfunc_is_load_mn__43__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_load__44__Vfuncout;
    __Vfunc_is_fp_load__44__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_load__44__m;
    __Vfunc_is_fp_load__44__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__45__Vfuncout;
    __Vfunc_is_any_store__45__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_any_store__45__m;
    __Vfunc_is_any_store__45__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__45____VlefCall_1__is_fp_store;
    __Vfunc_is_any_store__45____VlefCall_1__is_fp_store = 0;
    CData/*0:0*/ __Vfunc_is_any_store__45____VlefCall_0__is_store_mn;
    __Vfunc_is_any_store__45____VlefCall_0__is_store_mn = 0;
    CData/*0:0*/ __Vfunc_is_store_mn__46__Vfuncout;
    __Vfunc_is_store_mn__46__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_store_mn__46__m;
    __Vfunc_is_store_mn__46__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_store__47__Vfuncout;
    __Vfunc_is_fp_store__47__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_store__47__m;
    __Vfunc_is_fp_store__47__m = 0;
    IData/*31:0*/ __Vfunc_pmp_match__48__Vfuncout;
    __Vfunc_pmp_match__48__Vfuncout = 0;
    QData/*63:0*/ __Vfunc_pmp_match__48__pa;
    __Vfunc_pmp_match__48__pa = 0;
    IData/*31:0*/ __Vfunc_pmp_match__48__sz;
    __Vfunc_pmp_match__48__sz = 0;
    IData/*31:0*/ __Vfunc_pmp_match__48__nmatch;
    __Vfunc_pmp_match__48__nmatch = 0;
    QData/*63:0*/ __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo;
    __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0;
    QData/*63:0*/ __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__hi;
    __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__hi = 0;
    CData/*0:0*/ __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m;
    __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m = 0;
    IData/*31:0*/ __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg;
    __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg = 0;
    IData/*31:0*/ __Vfunc_pmp_match__48__first;
    __Vfunc_pmp_match__48__first = 0;
    IData/*31:0*/ __Vfunc_napot_lg__49__Vfuncout;
    __Vfunc_napot_lg__49__Vfuncout = 0;
    QData/*53:0*/ __Vfunc_napot_lg__49__a;
    __Vfunc_napot_lg__49__a = 0;
    IData/*31:0*/ __Vfunc_napot_lg__49__t;
    __Vfunc_napot_lg__49__t = 0;
    IData/*31:0*/ __Vtask_s__50__ent;
    __Vtask_s__50__ent = 0;
    CData/*0:0*/ __Vtask_s__50__ent_v;
    __Vtask_s__50__ent_v = 0;
    IData/*31:0*/ __Vtask_s__50__cfgr;
    __Vtask_s__50__cfgr = 0;
    CData/*0:0*/ __Vtask_s__50__cfg_v;
    __Vtask_s__50__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__50__ar;
    __Vtask_s__50__ar = 0;
    CData/*0:0*/ __Vtask_s__50__ar_v;
    __Vtask_s__50__ar_v = 0;
    CData/*1:0*/ __Vtask_s__50__mode;
    __Vtask_s__50__mode = 0;
    CData/*0:0*/ __Vtask_s__50__mode_v;
    __Vtask_s__50__mode_v = 0;
    IData/*31:0*/ __Vtask_s__50__nsz;
    __Vtask_s__50__nsz = 0;
    CData/*0:0*/ __Vtask_s__50__nsz_v;
    __Vtask_s__50__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__50__na4;
    __Vtask_s__50__na4 = 0;
    CData/*0:0*/ __Vtask_s__50__na4_v;
    __Vtask_s__50__na4_v = 0;
    CData/*1:0*/ __Vtask_s__50__b0;
    __Vtask_s__50__b0 = 0;
    CData/*1:0*/ __Vtask_s__50__hb;
    __Vtask_s__50__hb = 0;
    CData/*3:0*/ __Vtask_s__50__ps;
    __Vtask_s__50__ps = 0;
    CData/*2:0*/ __Vtask_s__50__pl;
    __Vtask_s__50__pl = 0;
    CData/*2:0*/ __Vtask_s__50__fc;
    __Vtask_s__50__fc = 0;
    CData/*1:0*/ __Vtask_s__50__sf;
    __Vtask_s__50__sf = 0;
    CData/*0:0*/ __Vfunc_any_active__52__Vfuncout;
    __Vfunc_any_active__52__Vfuncout = 0;
    IData/*31:0*/ __Vtask_s__53__ent;
    __Vtask_s__53__ent = 0;
    CData/*0:0*/ __Vtask_s__53__ent_v;
    __Vtask_s__53__ent_v = 0;
    IData/*31:0*/ __Vtask_s__53__cfgr;
    __Vtask_s__53__cfgr = 0;
    CData/*0:0*/ __Vtask_s__53__cfg_v;
    __Vtask_s__53__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__53__ar;
    __Vtask_s__53__ar = 0;
    CData/*0:0*/ __Vtask_s__53__ar_v;
    __Vtask_s__53__ar_v = 0;
    CData/*1:0*/ __Vtask_s__53__mode;
    __Vtask_s__53__mode = 0;
    CData/*0:0*/ __Vtask_s__53__mode_v;
    __Vtask_s__53__mode_v = 0;
    IData/*31:0*/ __Vtask_s__53__nsz;
    __Vtask_s__53__nsz = 0;
    CData/*0:0*/ __Vtask_s__53__nsz_v;
    __Vtask_s__53__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__53__na4;
    __Vtask_s__53__na4 = 0;
    CData/*0:0*/ __Vtask_s__53__na4_v;
    __Vtask_s__53__na4_v = 0;
    CData/*1:0*/ __Vtask_s__53__b0;
    __Vtask_s__53__b0 = 0;
    CData/*1:0*/ __Vtask_s__53__hb;
    __Vtask_s__53__hb = 0;
    CData/*3:0*/ __Vtask_s__53__ps;
    __Vtask_s__53__ps = 0;
    CData/*2:0*/ __Vtask_s__53__pl;
    __Vtask_s__53__pl = 0;
    CData/*2:0*/ __Vtask_s__53__fc;
    __Vtask_s__53__fc = 0;
    CData/*1:0*/ __Vtask_s__53__sf;
    __Vtask_s__53__sf = 0;
    CData/*0:0*/ __Vfunc_any_active__55__Vfuncout;
    __Vfunc_any_active__55__Vfuncout = 0;
    IData/*31:0*/ __Vtask_s__56__ent;
    __Vtask_s__56__ent = 0;
    CData/*0:0*/ __Vtask_s__56__ent_v;
    __Vtask_s__56__ent_v = 0;
    IData/*31:0*/ __Vtask_s__56__cfgr;
    __Vtask_s__56__cfgr = 0;
    CData/*0:0*/ __Vtask_s__56__cfg_v;
    __Vtask_s__56__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__56__ar;
    __Vtask_s__56__ar = 0;
    CData/*0:0*/ __Vtask_s__56__ar_v;
    __Vtask_s__56__ar_v = 0;
    CData/*1:0*/ __Vtask_s__56__mode;
    __Vtask_s__56__mode = 0;
    CData/*0:0*/ __Vtask_s__56__mode_v;
    __Vtask_s__56__mode_v = 0;
    IData/*31:0*/ __Vtask_s__56__nsz;
    __Vtask_s__56__nsz = 0;
    CData/*0:0*/ __Vtask_s__56__nsz_v;
    __Vtask_s__56__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__56__na4;
    __Vtask_s__56__na4 = 0;
    CData/*0:0*/ __Vtask_s__56__na4_v;
    __Vtask_s__56__na4_v = 0;
    CData/*1:0*/ __Vtask_s__56__b0;
    __Vtask_s__56__b0 = 0;
    CData/*1:0*/ __Vtask_s__56__hb;
    __Vtask_s__56__hb = 0;
    CData/*3:0*/ __Vtask_s__56__ps;
    __Vtask_s__56__ps = 0;
    CData/*2:0*/ __Vtask_s__56__pl;
    __Vtask_s__56__pl = 0;
    CData/*2:0*/ __Vtask_s__56__fc;
    __Vtask_s__56__fc = 0;
    CData/*1:0*/ __Vtask_s__56__sf;
    __Vtask_s__56__sf = 0;
    IData/*31:0*/ __Vtask_s__58__ent;
    __Vtask_s__58__ent = 0;
    CData/*0:0*/ __Vtask_s__58__ent_v;
    __Vtask_s__58__ent_v = 0;
    IData/*31:0*/ __Vtask_s__58__cfgr;
    __Vtask_s__58__cfgr = 0;
    CData/*0:0*/ __Vtask_s__58__cfg_v;
    __Vtask_s__58__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__58__ar;
    __Vtask_s__58__ar = 0;
    CData/*0:0*/ __Vtask_s__58__ar_v;
    __Vtask_s__58__ar_v = 0;
    CData/*1:0*/ __Vtask_s__58__mode;
    __Vtask_s__58__mode = 0;
    CData/*0:0*/ __Vtask_s__58__mode_v;
    __Vtask_s__58__mode_v = 0;
    IData/*31:0*/ __Vtask_s__58__nsz;
    __Vtask_s__58__nsz = 0;
    CData/*0:0*/ __Vtask_s__58__nsz_v;
    __Vtask_s__58__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__58__na4;
    __Vtask_s__58__na4 = 0;
    CData/*0:0*/ __Vtask_s__58__na4_v;
    __Vtask_s__58__na4_v = 0;
    CData/*1:0*/ __Vtask_s__58__b0;
    __Vtask_s__58__b0 = 0;
    CData/*1:0*/ __Vtask_s__58__hb;
    __Vtask_s__58__hb = 0;
    CData/*3:0*/ __Vtask_s__58__ps;
    __Vtask_s__58__ps = 0;
    CData/*2:0*/ __Vtask_s__58__pl;
    __Vtask_s__58__pl = 0;
    CData/*2:0*/ __Vtask_s__58__fc;
    __Vtask_s__58__fc = 0;
    CData/*1:0*/ __Vtask_s__58__sf;
    __Vtask_s__58__sf = 0;
    IData/*31:0*/ __Vtask_s__60__ent;
    __Vtask_s__60__ent = 0;
    CData/*0:0*/ __Vtask_s__60__ent_v;
    __Vtask_s__60__ent_v = 0;
    IData/*31:0*/ __Vtask_s__60__cfgr;
    __Vtask_s__60__cfgr = 0;
    CData/*0:0*/ __Vtask_s__60__cfg_v;
    __Vtask_s__60__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__60__ar;
    __Vtask_s__60__ar = 0;
    CData/*0:0*/ __Vtask_s__60__ar_v;
    __Vtask_s__60__ar_v = 0;
    CData/*1:0*/ __Vtask_s__60__mode;
    __Vtask_s__60__mode = 0;
    CData/*0:0*/ __Vtask_s__60__mode_v;
    __Vtask_s__60__mode_v = 0;
    IData/*31:0*/ __Vtask_s__60__nsz;
    __Vtask_s__60__nsz = 0;
    CData/*0:0*/ __Vtask_s__60__nsz_v;
    __Vtask_s__60__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__60__na4;
    __Vtask_s__60__na4 = 0;
    CData/*0:0*/ __Vtask_s__60__na4_v;
    __Vtask_s__60__na4_v = 0;
    CData/*1:0*/ __Vtask_s__60__b0;
    __Vtask_s__60__b0 = 0;
    CData/*1:0*/ __Vtask_s__60__hb;
    __Vtask_s__60__hb = 0;
    CData/*3:0*/ __Vtask_s__60__ps;
    __Vtask_s__60__ps = 0;
    CData/*2:0*/ __Vtask_s__60__pl;
    __Vtask_s__60__pl = 0;
    CData/*2:0*/ __Vtask_s__60__fc;
    __Vtask_s__60__fc = 0;
    CData/*1:0*/ __Vtask_s__60__sf;
    __Vtask_s__60__sf = 0;
    IData/*31:0*/ __Vtask_s__62__ent;
    __Vtask_s__62__ent = 0;
    CData/*0:0*/ __Vtask_s__62__ent_v;
    __Vtask_s__62__ent_v = 0;
    IData/*31:0*/ __Vtask_s__62__cfgr;
    __Vtask_s__62__cfgr = 0;
    CData/*0:0*/ __Vtask_s__62__cfg_v;
    __Vtask_s__62__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__62__ar;
    __Vtask_s__62__ar = 0;
    CData/*0:0*/ __Vtask_s__62__ar_v;
    __Vtask_s__62__ar_v = 0;
    CData/*1:0*/ __Vtask_s__62__mode;
    __Vtask_s__62__mode = 0;
    CData/*0:0*/ __Vtask_s__62__mode_v;
    __Vtask_s__62__mode_v = 0;
    IData/*31:0*/ __Vtask_s__62__nsz;
    __Vtask_s__62__nsz = 0;
    CData/*0:0*/ __Vtask_s__62__nsz_v;
    __Vtask_s__62__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__62__na4;
    __Vtask_s__62__na4 = 0;
    CData/*0:0*/ __Vtask_s__62__na4_v;
    __Vtask_s__62__na4_v = 0;
    CData/*1:0*/ __Vtask_s__62__b0;
    __Vtask_s__62__b0 = 0;
    CData/*1:0*/ __Vtask_s__62__hb;
    __Vtask_s__62__hb = 0;
    CData/*3:0*/ __Vtask_s__62__ps;
    __Vtask_s__62__ps = 0;
    CData/*2:0*/ __Vtask_s__62__pl;
    __Vtask_s__62__pl = 0;
    CData/*2:0*/ __Vtask_s__62__fc;
    __Vtask_s__62__fc = 0;
    CData/*1:0*/ __Vtask_s__62__sf;
    __Vtask_s__62__sf = 0;
    IData/*31:0*/ __Vtask_s__64__ent;
    __Vtask_s__64__ent = 0;
    CData/*0:0*/ __Vtask_s__64__ent_v;
    __Vtask_s__64__ent_v = 0;
    IData/*31:0*/ __Vtask_s__64__cfgr;
    __Vtask_s__64__cfgr = 0;
    CData/*0:0*/ __Vtask_s__64__cfg_v;
    __Vtask_s__64__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__64__ar;
    __Vtask_s__64__ar = 0;
    CData/*0:0*/ __Vtask_s__64__ar_v;
    __Vtask_s__64__ar_v = 0;
    CData/*1:0*/ __Vtask_s__64__mode;
    __Vtask_s__64__mode = 0;
    CData/*0:0*/ __Vtask_s__64__mode_v;
    __Vtask_s__64__mode_v = 0;
    IData/*31:0*/ __Vtask_s__64__nsz;
    __Vtask_s__64__nsz = 0;
    CData/*0:0*/ __Vtask_s__64__nsz_v;
    __Vtask_s__64__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__64__na4;
    __Vtask_s__64__na4 = 0;
    CData/*0:0*/ __Vtask_s__64__na4_v;
    __Vtask_s__64__na4_v = 0;
    CData/*1:0*/ __Vtask_s__64__b0;
    __Vtask_s__64__b0 = 0;
    CData/*1:0*/ __Vtask_s__64__hb;
    __Vtask_s__64__hb = 0;
    CData/*3:0*/ __Vtask_s__64__ps;
    __Vtask_s__64__ps = 0;
    CData/*2:0*/ __Vtask_s__64__pl;
    __Vtask_s__64__pl = 0;
    CData/*2:0*/ __Vtask_s__64__fc;
    __Vtask_s__64__fc = 0;
    CData/*1:0*/ __Vtask_s__64__sf;
    __Vtask_s__64__sf = 0;
    IData/*31:0*/ __Vtask_s__66__ent;
    __Vtask_s__66__ent = 0;
    CData/*0:0*/ __Vtask_s__66__ent_v;
    __Vtask_s__66__ent_v = 0;
    IData/*31:0*/ __Vtask_s__66__cfgr;
    __Vtask_s__66__cfgr = 0;
    CData/*0:0*/ __Vtask_s__66__cfg_v;
    __Vtask_s__66__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__66__ar;
    __Vtask_s__66__ar = 0;
    CData/*0:0*/ __Vtask_s__66__ar_v;
    __Vtask_s__66__ar_v = 0;
    CData/*1:0*/ __Vtask_s__66__mode;
    __Vtask_s__66__mode = 0;
    CData/*0:0*/ __Vtask_s__66__mode_v;
    __Vtask_s__66__mode_v = 0;
    IData/*31:0*/ __Vtask_s__66__nsz;
    __Vtask_s__66__nsz = 0;
    CData/*0:0*/ __Vtask_s__66__nsz_v;
    __Vtask_s__66__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__66__na4;
    __Vtask_s__66__na4 = 0;
    CData/*0:0*/ __Vtask_s__66__na4_v;
    __Vtask_s__66__na4_v = 0;
    CData/*1:0*/ __Vtask_s__66__b0;
    __Vtask_s__66__b0 = 0;
    CData/*1:0*/ __Vtask_s__66__hb;
    __Vtask_s__66__hb = 0;
    CData/*3:0*/ __Vtask_s__66__ps;
    __Vtask_s__66__ps = 0;
    CData/*2:0*/ __Vtask_s__66__pl;
    __Vtask_s__66__pl = 0;
    CData/*2:0*/ __Vtask_s__66__fc;
    __Vtask_s__66__fc = 0;
    CData/*1:0*/ __Vtask_s__66__sf;
    __Vtask_s__66__sf = 0;
    IData/*31:0*/ __Vtask_s__68__ent;
    __Vtask_s__68__ent = 0;
    CData/*0:0*/ __Vtask_s__68__ent_v;
    __Vtask_s__68__ent_v = 0;
    IData/*31:0*/ __Vtask_s__68__cfgr;
    __Vtask_s__68__cfgr = 0;
    CData/*0:0*/ __Vtask_s__68__cfg_v;
    __Vtask_s__68__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__68__ar;
    __Vtask_s__68__ar = 0;
    CData/*0:0*/ __Vtask_s__68__ar_v;
    __Vtask_s__68__ar_v = 0;
    CData/*1:0*/ __Vtask_s__68__mode;
    __Vtask_s__68__mode = 0;
    CData/*0:0*/ __Vtask_s__68__mode_v;
    __Vtask_s__68__mode_v = 0;
    IData/*31:0*/ __Vtask_s__68__nsz;
    __Vtask_s__68__nsz = 0;
    CData/*0:0*/ __Vtask_s__68__nsz_v;
    __Vtask_s__68__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__68__na4;
    __Vtask_s__68__na4 = 0;
    CData/*0:0*/ __Vtask_s__68__na4_v;
    __Vtask_s__68__na4_v = 0;
    CData/*1:0*/ __Vtask_s__68__b0;
    __Vtask_s__68__b0 = 0;
    CData/*1:0*/ __Vtask_s__68__hb;
    __Vtask_s__68__hb = 0;
    CData/*3:0*/ __Vtask_s__68__ps;
    __Vtask_s__68__ps = 0;
    CData/*2:0*/ __Vtask_s__68__pl;
    __Vtask_s__68__pl = 0;
    CData/*2:0*/ __Vtask_s__68__fc;
    __Vtask_s__68__fc = 0;
    CData/*1:0*/ __Vtask_s__68__sf;
    __Vtask_s__68__sf = 0;
    CData/*0:0*/ __Vfunc_is_lr__70__Vfuncout;
    __Vfunc_is_lr__70__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_lr__70__m;
    __Vfunc_is_lr__70__m = 0;
    IData/*31:0*/ __Vtask_dev_note__71__d;
    __Vtask_dev_note__71__d = 0;
    IData/*31:0*/ __Vtask_s__72__ent;
    __Vtask_s__72__ent = 0;
    CData/*0:0*/ __Vtask_s__72__ent_v;
    __Vtask_s__72__ent_v = 0;
    IData/*31:0*/ __Vtask_s__72__cfgr;
    __Vtask_s__72__cfgr = 0;
    CData/*0:0*/ __Vtask_s__72__cfg_v;
    __Vtask_s__72__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__72__ar;
    __Vtask_s__72__ar = 0;
    CData/*0:0*/ __Vtask_s__72__ar_v;
    __Vtask_s__72__ar_v = 0;
    CData/*1:0*/ __Vtask_s__72__mode;
    __Vtask_s__72__mode = 0;
    CData/*0:0*/ __Vtask_s__72__mode_v;
    __Vtask_s__72__mode_v = 0;
    IData/*31:0*/ __Vtask_s__72__nsz;
    __Vtask_s__72__nsz = 0;
    CData/*0:0*/ __Vtask_s__72__nsz_v;
    __Vtask_s__72__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__72__na4;
    __Vtask_s__72__na4 = 0;
    CData/*0:0*/ __Vtask_s__72__na4_v;
    __Vtask_s__72__na4_v = 0;
    CData/*1:0*/ __Vtask_s__72__b0;
    __Vtask_s__72__b0 = 0;
    CData/*1:0*/ __Vtask_s__72__hb;
    __Vtask_s__72__hb = 0;
    CData/*3:0*/ __Vtask_s__72__ps;
    __Vtask_s__72__ps = 0;
    CData/*2:0*/ __Vtask_s__72__pl;
    __Vtask_s__72__pl = 0;
    CData/*2:0*/ __Vtask_s__72__fc;
    __Vtask_s__72__fc = 0;
    CData/*1:0*/ __Vtask_s__72__sf;
    __Vtask_s__72__sf = 0;
    CData/*0:0*/ __Vfunc_is_sc__74__Vfuncout;
    __Vfunc_is_sc__74__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_sc__74__m;
    __Vfunc_is_sc__74__m = 0;
    IData/*31:0*/ __Vtask_s__75__ent;
    __Vtask_s__75__ent = 0;
    CData/*0:0*/ __Vtask_s__75__ent_v;
    __Vtask_s__75__ent_v = 0;
    IData/*31:0*/ __Vtask_s__75__cfgr;
    __Vtask_s__75__cfgr = 0;
    CData/*0:0*/ __Vtask_s__75__cfg_v;
    __Vtask_s__75__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__75__ar;
    __Vtask_s__75__ar = 0;
    CData/*0:0*/ __Vtask_s__75__ar_v;
    __Vtask_s__75__ar_v = 0;
    CData/*1:0*/ __Vtask_s__75__mode;
    __Vtask_s__75__mode = 0;
    CData/*0:0*/ __Vtask_s__75__mode_v;
    __Vtask_s__75__mode_v = 0;
    IData/*31:0*/ __Vtask_s__75__nsz;
    __Vtask_s__75__nsz = 0;
    CData/*0:0*/ __Vtask_s__75__nsz_v;
    __Vtask_s__75__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__75__na4;
    __Vtask_s__75__na4 = 0;
    CData/*0:0*/ __Vtask_s__75__na4_v;
    __Vtask_s__75__na4_v = 0;
    CData/*1:0*/ __Vtask_s__75__b0;
    __Vtask_s__75__b0 = 0;
    CData/*1:0*/ __Vtask_s__75__hb;
    __Vtask_s__75__hb = 0;
    CData/*3:0*/ __Vtask_s__75__ps;
    __Vtask_s__75__ps = 0;
    CData/*2:0*/ __Vtask_s__75__pl;
    __Vtask_s__75__pl = 0;
    CData/*2:0*/ __Vtask_s__75__fc;
    __Vtask_s__75__fc = 0;
    CData/*1:0*/ __Vtask_s__75__sf;
    __Vtask_s__75__sf = 0;
    CData/*0:0*/ __Vfunc_is_amo_rmw__77__Vfuncout;
    __Vfunc_is_amo_rmw__77__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_amo_rmw__77__m;
    __Vfunc_is_amo_rmw__77__m = 0;
    IData/*31:0*/ __Vtask_s__78__ent;
    __Vtask_s__78__ent = 0;
    CData/*0:0*/ __Vtask_s__78__ent_v;
    __Vtask_s__78__ent_v = 0;
    IData/*31:0*/ __Vtask_s__78__cfgr;
    __Vtask_s__78__cfgr = 0;
    CData/*0:0*/ __Vtask_s__78__cfg_v;
    __Vtask_s__78__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__78__ar;
    __Vtask_s__78__ar = 0;
    CData/*0:0*/ __Vtask_s__78__ar_v;
    __Vtask_s__78__ar_v = 0;
    CData/*1:0*/ __Vtask_s__78__mode;
    __Vtask_s__78__mode = 0;
    CData/*0:0*/ __Vtask_s__78__mode_v;
    __Vtask_s__78__mode_v = 0;
    IData/*31:0*/ __Vtask_s__78__nsz;
    __Vtask_s__78__nsz = 0;
    CData/*0:0*/ __Vtask_s__78__nsz_v;
    __Vtask_s__78__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__78__na4;
    __Vtask_s__78__na4 = 0;
    CData/*0:0*/ __Vtask_s__78__na4_v;
    __Vtask_s__78__na4_v = 0;
    CData/*1:0*/ __Vtask_s__78__b0;
    __Vtask_s__78__b0 = 0;
    CData/*1:0*/ __Vtask_s__78__hb;
    __Vtask_s__78__hb = 0;
    CData/*3:0*/ __Vtask_s__78__ps;
    __Vtask_s__78__ps = 0;
    CData/*2:0*/ __Vtask_s__78__pl;
    __Vtask_s__78__pl = 0;
    CData/*2:0*/ __Vtask_s__78__fc;
    __Vtask_s__78__fc = 0;
    CData/*1:0*/ __Vtask_s__78__sf;
    __Vtask_s__78__sf = 0;
    IData/*31:0*/ __Vtask_s__80__ent;
    __Vtask_s__80__ent = 0;
    CData/*0:0*/ __Vtask_s__80__ent_v;
    __Vtask_s__80__ent_v = 0;
    IData/*31:0*/ __Vtask_s__80__cfgr;
    __Vtask_s__80__cfgr = 0;
    CData/*0:0*/ __Vtask_s__80__cfg_v;
    __Vtask_s__80__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__80__ar;
    __Vtask_s__80__ar = 0;
    CData/*0:0*/ __Vtask_s__80__ar_v;
    __Vtask_s__80__ar_v = 0;
    CData/*1:0*/ __Vtask_s__80__mode;
    __Vtask_s__80__mode = 0;
    CData/*0:0*/ __Vtask_s__80__mode_v;
    __Vtask_s__80__mode_v = 0;
    IData/*31:0*/ __Vtask_s__80__nsz;
    __Vtask_s__80__nsz = 0;
    CData/*0:0*/ __Vtask_s__80__nsz_v;
    __Vtask_s__80__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__80__na4;
    __Vtask_s__80__na4 = 0;
    CData/*0:0*/ __Vtask_s__80__na4_v;
    __Vtask_s__80__na4_v = 0;
    CData/*1:0*/ __Vtask_s__80__b0;
    __Vtask_s__80__b0 = 0;
    CData/*1:0*/ __Vtask_s__80__hb;
    __Vtask_s__80__hb = 0;
    CData/*3:0*/ __Vtask_s__80__ps;
    __Vtask_s__80__ps = 0;
    CData/*2:0*/ __Vtask_s__80__pl;
    __Vtask_s__80__pl = 0;
    CData/*2:0*/ __Vtask_s__80__fc;
    __Vtask_s__80__fc = 0;
    CData/*1:0*/ __Vtask_s__80__sf;
    __Vtask_s__80__sf = 0;
    CData/*0:0*/ __Vfunc_is_sc__82__Vfuncout;
    __Vfunc_is_sc__82__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_sc__82__m;
    __Vfunc_is_sc__82__m = 0;
    CData/*0:0*/ __Vfunc_is_amo_rmw__83__Vfuncout;
    __Vfunc_is_amo_rmw__83__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_amo_rmw__83__m;
    __Vfunc_is_amo_rmw__83__m = 0;
    IData/*31:0*/ __Vtask_s__84__ent;
    __Vtask_s__84__ent = 0;
    CData/*0:0*/ __Vtask_s__84__ent_v;
    __Vtask_s__84__ent_v = 0;
    IData/*31:0*/ __Vtask_s__84__cfgr;
    __Vtask_s__84__cfgr = 0;
    CData/*0:0*/ __Vtask_s__84__cfg_v;
    __Vtask_s__84__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__84__ar;
    __Vtask_s__84__ar = 0;
    CData/*0:0*/ __Vtask_s__84__ar_v;
    __Vtask_s__84__ar_v = 0;
    CData/*1:0*/ __Vtask_s__84__mode;
    __Vtask_s__84__mode = 0;
    CData/*0:0*/ __Vtask_s__84__mode_v;
    __Vtask_s__84__mode_v = 0;
    IData/*31:0*/ __Vtask_s__84__nsz;
    __Vtask_s__84__nsz = 0;
    CData/*0:0*/ __Vtask_s__84__nsz_v;
    __Vtask_s__84__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__84__na4;
    __Vtask_s__84__na4 = 0;
    CData/*0:0*/ __Vtask_s__84__na4_v;
    __Vtask_s__84__na4_v = 0;
    CData/*1:0*/ __Vtask_s__84__b0;
    __Vtask_s__84__b0 = 0;
    CData/*1:0*/ __Vtask_s__84__hb;
    __Vtask_s__84__hb = 0;
    CData/*3:0*/ __Vtask_s__84__ps;
    __Vtask_s__84__ps = 0;
    CData/*2:0*/ __Vtask_s__84__pl;
    __Vtask_s__84__pl = 0;
    CData/*2:0*/ __Vtask_s__84__fc;
    __Vtask_s__84__fc = 0;
    CData/*1:0*/ __Vtask_s__84__sf;
    __Vtask_s__84__sf = 0;
    SData/*8:0*/ __Vfunc_is_mem__86__m;
    __Vfunc_is_mem__86__m = 0;
    CData/*0:0*/ __Vfunc_is_mem__86____VlefCall_3__is_amo_rmw;
    __Vfunc_is_mem__86____VlefCall_3__is_amo_rmw = 0;
    CData/*0:0*/ __Vfunc_is_mem__86____VlefCall_2__is_sc;
    __Vfunc_is_mem__86____VlefCall_2__is_sc = 0;
    CData/*0:0*/ __Vfunc_is_mem__86____VlefCall_1__is_any_store;
    __Vfunc_is_mem__86____VlefCall_1__is_any_store = 0;
    CData/*0:0*/ __Vfunc_is_mem__86____VlefCall_0__is_any_load;
    __Vfunc_is_mem__86____VlefCall_0__is_any_load = 0;
    CData/*0:0*/ __Vfunc_is_any_load__87__Vfuncout;
    __Vfunc_is_any_load__87__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_any_load__87__m;
    __Vfunc_is_any_load__87__m = 0;
    CData/*0:0*/ __Vfunc_is_any_load__87____VlefCall_2__is_lr;
    __Vfunc_is_any_load__87____VlefCall_2__is_lr = 0;
    CData/*0:0*/ __Vfunc_is_any_load__87____VlefCall_1__is_fp_load;
    __Vfunc_is_any_load__87____VlefCall_1__is_fp_load = 0;
    CData/*0:0*/ __Vfunc_is_any_load__87____VlefCall_0__is_load_mn;
    __Vfunc_is_any_load__87____VlefCall_0__is_load_mn = 0;
    CData/*0:0*/ __Vfunc_is_load_mn__88__Vfuncout;
    __Vfunc_is_load_mn__88__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_load_mn__88__m;
    __Vfunc_is_load_mn__88__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_load__89__Vfuncout;
    __Vfunc_is_fp_load__89__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_load__89__m;
    __Vfunc_is_fp_load__89__m = 0;
    CData/*0:0*/ __Vfunc_is_lr__90__Vfuncout;
    __Vfunc_is_lr__90__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_lr__90__m;
    __Vfunc_is_lr__90__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__91__Vfuncout;
    __Vfunc_is_any_store__91__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_any_store__91__m;
    __Vfunc_is_any_store__91__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__91____VlefCall_1__is_fp_store;
    __Vfunc_is_any_store__91____VlefCall_1__is_fp_store = 0;
    CData/*0:0*/ __Vfunc_is_any_store__91____VlefCall_0__is_store_mn;
    __Vfunc_is_any_store__91____VlefCall_0__is_store_mn = 0;
    CData/*0:0*/ __Vfunc_is_store_mn__92__Vfuncout;
    __Vfunc_is_store_mn__92__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_store_mn__92__m;
    __Vfunc_is_store_mn__92__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_store__93__Vfuncout;
    __Vfunc_is_fp_store__93__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_store__93__m;
    __Vfunc_is_fp_store__93__m = 0;
    CData/*0:0*/ __Vfunc_is_sc__94__Vfuncout;
    __Vfunc_is_sc__94__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_sc__94__m;
    __Vfunc_is_sc__94__m = 0;
    CData/*0:0*/ __Vfunc_is_amo_rmw__95__Vfuncout;
    __Vfunc_is_amo_rmw__95__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_amo_rmw__95__m;
    __Vfunc_is_amo_rmw__95__m = 0;
    VlWide<18>/*547:0*/ __Vtask_check_access__96__r;
    VL_ZERO_W(548, __Vtask_check_access__96__r);
    CData/*0:0*/ __Vtask_check_access__96__trapped;
    __Vtask_check_access__96__trapped = 0;
    QData/*63:0*/ __Vtask_check_access__96__cause;
    __Vtask_check_access__96__cause = 0;
    CData/*0:0*/ __Vtask_check_access__96__is_fetch;
    __Vtask_check_access__96__is_fetch = 0;
    CData/*0:0*/ __Vtask_check_access__96____VlefCond_14;
    __Vtask_check_access__96____VlefCond_14 = 0;
    CData/*0:0*/ __Vtask_check_access__96____VlefCall_13__is_amo_rmw;
    __Vtask_check_access__96____VlefCall_13__is_amo_rmw = 0;
    CData/*0:0*/ __Vtask_check_access__96____VlefCall_12__is_sc;
    __Vtask_check_access__96____VlefCall_12__is_sc = 0;
    CData/*0:0*/ __Vtask_check_access__96____VlefCall_11__is_amo_rmw;
    __Vtask_check_access__96____VlefCall_11__is_amo_rmw = 0;
    CData/*0:0*/ __Vtask_check_access__96____VlefCall_10__is_sc;
    __Vtask_check_access__96____VlefCall_10__is_sc = 0;
    CData/*0:0*/ __Vtask_check_access__96____VlefCall_9__is_lr;
    __Vtask_check_access__96____VlefCall_9__is_lr = 0;
    CData/*0:0*/ __Vtask_check_access__96____VlefCall_8__any_active;
    __Vtask_check_access__96____VlefCall_8__any_active = 0;
    CData/*0:0*/ __Vtask_check_access__96____VlefCall_7__any_active;
    __Vtask_check_access__96____VlefCall_7__any_active = 0;
    CData/*0:0*/ __Vtask_check_access__96____VlefCall_6__is_any_store;
    __Vtask_check_access__96____VlefCall_6__is_any_store = 0;
    CData/*0:0*/ __Vtask_check_access__96____VlefCall_5__is_fp_load;
    __Vtask_check_access__96____VlefCall_5__is_fp_load = 0;
    CData/*0:0*/ __Vtask_check_access__96____VlefCall_4__is_load_mn;
    __Vtask_check_access__96____VlefCall_4__is_load_mn = 0;
    IData/*31:0*/ __Vtask_check_access__96____VlefCond_3;
    __Vtask_check_access__96____VlefCond_3 = 0;
    IData/*31:0*/ __Vtask_check_access__96____VlefCall_2__mem_size_log2;
    __Vtask_check_access__96____VlefCall_2__mem_size_log2 = 0;
    QData/*63:0*/ __Vtask_check_access__96____VlefCond_1;
    __Vtask_check_access__96____VlefCond_1 = 0;
    CData/*0:0*/ __Vtask_check_access__96____VlefCall_0__is_atomic;
    __Vtask_check_access__96____VlefCall_0__is_atomic = 0;
    QData/*63:0*/ __Vtask_check_access__96__a;
    __Vtask_check_access__96__a = 0;
    IData/*31:0*/ __Vtask_check_access__96__sz;
    __Vtask_check_access__96__sz = 0;
    IData/*31:0*/ __Vtask_check_access__96__k;
    __Vtask_check_access__96__k = 0;
    IData/*31:0*/ __Vtask_check_access__96__nm;
    __Vtask_check_access__96__nm = 0;
    CData/*0:0*/ __Vtask_check_access__96__fault;
    __Vtask_check_access__96__fault = 0;
    CData/*0:0*/ __Vtask_check_access__96__is_ld;
    __Vtask_check_access__96__is_ld = 0;
    CData/*0:0*/ __Vtask_check_access__96__is_st;
    __Vtask_check_access__96__is_st = 0;
    CData/*0:0*/ __Vtask_check_access__96__pr;
    __Vtask_check_access__96__pr = 0;
    CData/*0:0*/ __Vtask_check_access__96__pw;
    __Vtask_check_access__96__pw = 0;
    CData/*0:0*/ __Vtask_check_access__96__px;
    __Vtask_check_access__96__px = 0;
    CData/*1:0*/ __Vtask_check_access__96__p;
    __Vtask_check_access__96__p = 0;
    CData/*0:0*/ __Vfunc_is_atomic__97__Vfuncout;
    __Vfunc_is_atomic__97__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_atomic__97__m;
    __Vfunc_is_atomic__97__m = 0;
    CData/*0:0*/ __Vfunc_is_atomic__97____VlefCall_2__is_amo_rmw;
    __Vfunc_is_atomic__97____VlefCall_2__is_amo_rmw = 0;
    CData/*0:0*/ __Vfunc_is_atomic__97____VlefCall_1__is_sc;
    __Vfunc_is_atomic__97____VlefCall_1__is_sc = 0;
    CData/*0:0*/ __Vfunc_is_atomic__97____VlefCall_0__is_lr;
    __Vfunc_is_atomic__97____VlefCall_0__is_lr = 0;
    CData/*0:0*/ __Vfunc_is_lr__98__Vfuncout;
    __Vfunc_is_lr__98__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_lr__98__m;
    __Vfunc_is_lr__98__m = 0;
    CData/*0:0*/ __Vfunc_is_sc__99__Vfuncout;
    __Vfunc_is_sc__99__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_sc__99__m;
    __Vfunc_is_sc__99__m = 0;
    CData/*0:0*/ __Vfunc_is_amo_rmw__100__Vfuncout;
    __Vfunc_is_amo_rmw__100__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_amo_rmw__100__m;
    __Vfunc_is_amo_rmw__100__m = 0;
    IData/*31:0*/ __Vfunc_mem_size_log2__101__Vfuncout;
    __Vfunc_mem_size_log2__101__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_mem_size_log2__101__m;
    __Vfunc_mem_size_log2__101__m = 0;
    CData/*0:0*/ __Vfunc_is_load_mn__102__Vfuncout;
    __Vfunc_is_load_mn__102__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_load_mn__102__m;
    __Vfunc_is_load_mn__102__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_load__103__Vfuncout;
    __Vfunc_is_fp_load__103__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_load__103__m;
    __Vfunc_is_fp_load__103__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__104__Vfuncout;
    __Vfunc_is_any_store__104__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_any_store__104__m;
    __Vfunc_is_any_store__104__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__104____VlefCall_1__is_fp_store;
    __Vfunc_is_any_store__104____VlefCall_1__is_fp_store = 0;
    CData/*0:0*/ __Vfunc_is_any_store__104____VlefCall_0__is_store_mn;
    __Vfunc_is_any_store__104____VlefCall_0__is_store_mn = 0;
    CData/*0:0*/ __Vfunc_is_store_mn__105__Vfuncout;
    __Vfunc_is_store_mn__105__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_store_mn__105__m;
    __Vfunc_is_store_mn__105__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_store__106__Vfuncout;
    __Vfunc_is_fp_store__106__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_store__106__m;
    __Vfunc_is_fp_store__106__m = 0;
    IData/*31:0*/ __Vfunc_pmp_match__107__Vfuncout;
    __Vfunc_pmp_match__107__Vfuncout = 0;
    QData/*63:0*/ __Vfunc_pmp_match__107__pa;
    __Vfunc_pmp_match__107__pa = 0;
    IData/*31:0*/ __Vfunc_pmp_match__107__sz;
    __Vfunc_pmp_match__107__sz = 0;
    IData/*31:0*/ __Vfunc_pmp_match__107__nmatch;
    __Vfunc_pmp_match__107__nmatch = 0;
    QData/*63:0*/ __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo;
    __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0;
    QData/*63:0*/ __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__hi;
    __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__hi = 0;
    CData/*0:0*/ __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m;
    __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m = 0;
    IData/*31:0*/ __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg;
    __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg = 0;
    IData/*31:0*/ __Vfunc_pmp_match__107__first;
    __Vfunc_pmp_match__107__first = 0;
    IData/*31:0*/ __Vfunc_napot_lg__108__Vfuncout;
    __Vfunc_napot_lg__108__Vfuncout = 0;
    QData/*53:0*/ __Vfunc_napot_lg__108__a;
    __Vfunc_napot_lg__108__a = 0;
    IData/*31:0*/ __Vfunc_napot_lg__108__t;
    __Vfunc_napot_lg__108__t = 0;
    IData/*31:0*/ __Vtask_s__109__ent;
    __Vtask_s__109__ent = 0;
    CData/*0:0*/ __Vtask_s__109__ent_v;
    __Vtask_s__109__ent_v = 0;
    IData/*31:0*/ __Vtask_s__109__cfgr;
    __Vtask_s__109__cfgr = 0;
    CData/*0:0*/ __Vtask_s__109__cfg_v;
    __Vtask_s__109__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__109__ar;
    __Vtask_s__109__ar = 0;
    CData/*0:0*/ __Vtask_s__109__ar_v;
    __Vtask_s__109__ar_v = 0;
    CData/*1:0*/ __Vtask_s__109__mode;
    __Vtask_s__109__mode = 0;
    CData/*0:0*/ __Vtask_s__109__mode_v;
    __Vtask_s__109__mode_v = 0;
    IData/*31:0*/ __Vtask_s__109__nsz;
    __Vtask_s__109__nsz = 0;
    CData/*0:0*/ __Vtask_s__109__nsz_v;
    __Vtask_s__109__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__109__na4;
    __Vtask_s__109__na4 = 0;
    CData/*0:0*/ __Vtask_s__109__na4_v;
    __Vtask_s__109__na4_v = 0;
    CData/*1:0*/ __Vtask_s__109__b0;
    __Vtask_s__109__b0 = 0;
    CData/*1:0*/ __Vtask_s__109__hb;
    __Vtask_s__109__hb = 0;
    CData/*3:0*/ __Vtask_s__109__ps;
    __Vtask_s__109__ps = 0;
    CData/*2:0*/ __Vtask_s__109__pl;
    __Vtask_s__109__pl = 0;
    CData/*2:0*/ __Vtask_s__109__fc;
    __Vtask_s__109__fc = 0;
    CData/*1:0*/ __Vtask_s__109__sf;
    __Vtask_s__109__sf = 0;
    CData/*0:0*/ __Vfunc_any_active__111__Vfuncout;
    __Vfunc_any_active__111__Vfuncout = 0;
    IData/*31:0*/ __Vtask_s__112__ent;
    __Vtask_s__112__ent = 0;
    CData/*0:0*/ __Vtask_s__112__ent_v;
    __Vtask_s__112__ent_v = 0;
    IData/*31:0*/ __Vtask_s__112__cfgr;
    __Vtask_s__112__cfgr = 0;
    CData/*0:0*/ __Vtask_s__112__cfg_v;
    __Vtask_s__112__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__112__ar;
    __Vtask_s__112__ar = 0;
    CData/*0:0*/ __Vtask_s__112__ar_v;
    __Vtask_s__112__ar_v = 0;
    CData/*1:0*/ __Vtask_s__112__mode;
    __Vtask_s__112__mode = 0;
    CData/*0:0*/ __Vtask_s__112__mode_v;
    __Vtask_s__112__mode_v = 0;
    IData/*31:0*/ __Vtask_s__112__nsz;
    __Vtask_s__112__nsz = 0;
    CData/*0:0*/ __Vtask_s__112__nsz_v;
    __Vtask_s__112__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__112__na4;
    __Vtask_s__112__na4 = 0;
    CData/*0:0*/ __Vtask_s__112__na4_v;
    __Vtask_s__112__na4_v = 0;
    CData/*1:0*/ __Vtask_s__112__b0;
    __Vtask_s__112__b0 = 0;
    CData/*1:0*/ __Vtask_s__112__hb;
    __Vtask_s__112__hb = 0;
    CData/*3:0*/ __Vtask_s__112__ps;
    __Vtask_s__112__ps = 0;
    CData/*2:0*/ __Vtask_s__112__pl;
    __Vtask_s__112__pl = 0;
    CData/*2:0*/ __Vtask_s__112__fc;
    __Vtask_s__112__fc = 0;
    CData/*1:0*/ __Vtask_s__112__sf;
    __Vtask_s__112__sf = 0;
    CData/*0:0*/ __Vfunc_any_active__114__Vfuncout;
    __Vfunc_any_active__114__Vfuncout = 0;
    IData/*31:0*/ __Vtask_s__115__ent;
    __Vtask_s__115__ent = 0;
    CData/*0:0*/ __Vtask_s__115__ent_v;
    __Vtask_s__115__ent_v = 0;
    IData/*31:0*/ __Vtask_s__115__cfgr;
    __Vtask_s__115__cfgr = 0;
    CData/*0:0*/ __Vtask_s__115__cfg_v;
    __Vtask_s__115__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__115__ar;
    __Vtask_s__115__ar = 0;
    CData/*0:0*/ __Vtask_s__115__ar_v;
    __Vtask_s__115__ar_v = 0;
    CData/*1:0*/ __Vtask_s__115__mode;
    __Vtask_s__115__mode = 0;
    CData/*0:0*/ __Vtask_s__115__mode_v;
    __Vtask_s__115__mode_v = 0;
    IData/*31:0*/ __Vtask_s__115__nsz;
    __Vtask_s__115__nsz = 0;
    CData/*0:0*/ __Vtask_s__115__nsz_v;
    __Vtask_s__115__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__115__na4;
    __Vtask_s__115__na4 = 0;
    CData/*0:0*/ __Vtask_s__115__na4_v;
    __Vtask_s__115__na4_v = 0;
    CData/*1:0*/ __Vtask_s__115__b0;
    __Vtask_s__115__b0 = 0;
    CData/*1:0*/ __Vtask_s__115__hb;
    __Vtask_s__115__hb = 0;
    CData/*3:0*/ __Vtask_s__115__ps;
    __Vtask_s__115__ps = 0;
    CData/*2:0*/ __Vtask_s__115__pl;
    __Vtask_s__115__pl = 0;
    CData/*2:0*/ __Vtask_s__115__fc;
    __Vtask_s__115__fc = 0;
    CData/*1:0*/ __Vtask_s__115__sf;
    __Vtask_s__115__sf = 0;
    IData/*31:0*/ __Vtask_s__117__ent;
    __Vtask_s__117__ent = 0;
    CData/*0:0*/ __Vtask_s__117__ent_v;
    __Vtask_s__117__ent_v = 0;
    IData/*31:0*/ __Vtask_s__117__cfgr;
    __Vtask_s__117__cfgr = 0;
    CData/*0:0*/ __Vtask_s__117__cfg_v;
    __Vtask_s__117__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__117__ar;
    __Vtask_s__117__ar = 0;
    CData/*0:0*/ __Vtask_s__117__ar_v;
    __Vtask_s__117__ar_v = 0;
    CData/*1:0*/ __Vtask_s__117__mode;
    __Vtask_s__117__mode = 0;
    CData/*0:0*/ __Vtask_s__117__mode_v;
    __Vtask_s__117__mode_v = 0;
    IData/*31:0*/ __Vtask_s__117__nsz;
    __Vtask_s__117__nsz = 0;
    CData/*0:0*/ __Vtask_s__117__nsz_v;
    __Vtask_s__117__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__117__na4;
    __Vtask_s__117__na4 = 0;
    CData/*0:0*/ __Vtask_s__117__na4_v;
    __Vtask_s__117__na4_v = 0;
    CData/*1:0*/ __Vtask_s__117__b0;
    __Vtask_s__117__b0 = 0;
    CData/*1:0*/ __Vtask_s__117__hb;
    __Vtask_s__117__hb = 0;
    CData/*3:0*/ __Vtask_s__117__ps;
    __Vtask_s__117__ps = 0;
    CData/*2:0*/ __Vtask_s__117__pl;
    __Vtask_s__117__pl = 0;
    CData/*2:0*/ __Vtask_s__117__fc;
    __Vtask_s__117__fc = 0;
    CData/*1:0*/ __Vtask_s__117__sf;
    __Vtask_s__117__sf = 0;
    IData/*31:0*/ __Vtask_s__119__ent;
    __Vtask_s__119__ent = 0;
    CData/*0:0*/ __Vtask_s__119__ent_v;
    __Vtask_s__119__ent_v = 0;
    IData/*31:0*/ __Vtask_s__119__cfgr;
    __Vtask_s__119__cfgr = 0;
    CData/*0:0*/ __Vtask_s__119__cfg_v;
    __Vtask_s__119__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__119__ar;
    __Vtask_s__119__ar = 0;
    CData/*0:0*/ __Vtask_s__119__ar_v;
    __Vtask_s__119__ar_v = 0;
    CData/*1:0*/ __Vtask_s__119__mode;
    __Vtask_s__119__mode = 0;
    CData/*0:0*/ __Vtask_s__119__mode_v;
    __Vtask_s__119__mode_v = 0;
    IData/*31:0*/ __Vtask_s__119__nsz;
    __Vtask_s__119__nsz = 0;
    CData/*0:0*/ __Vtask_s__119__nsz_v;
    __Vtask_s__119__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__119__na4;
    __Vtask_s__119__na4 = 0;
    CData/*0:0*/ __Vtask_s__119__na4_v;
    __Vtask_s__119__na4_v = 0;
    CData/*1:0*/ __Vtask_s__119__b0;
    __Vtask_s__119__b0 = 0;
    CData/*1:0*/ __Vtask_s__119__hb;
    __Vtask_s__119__hb = 0;
    CData/*3:0*/ __Vtask_s__119__ps;
    __Vtask_s__119__ps = 0;
    CData/*2:0*/ __Vtask_s__119__pl;
    __Vtask_s__119__pl = 0;
    CData/*2:0*/ __Vtask_s__119__fc;
    __Vtask_s__119__fc = 0;
    CData/*1:0*/ __Vtask_s__119__sf;
    __Vtask_s__119__sf = 0;
    IData/*31:0*/ __Vtask_s__121__ent;
    __Vtask_s__121__ent = 0;
    CData/*0:0*/ __Vtask_s__121__ent_v;
    __Vtask_s__121__ent_v = 0;
    IData/*31:0*/ __Vtask_s__121__cfgr;
    __Vtask_s__121__cfgr = 0;
    CData/*0:0*/ __Vtask_s__121__cfg_v;
    __Vtask_s__121__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__121__ar;
    __Vtask_s__121__ar = 0;
    CData/*0:0*/ __Vtask_s__121__ar_v;
    __Vtask_s__121__ar_v = 0;
    CData/*1:0*/ __Vtask_s__121__mode;
    __Vtask_s__121__mode = 0;
    CData/*0:0*/ __Vtask_s__121__mode_v;
    __Vtask_s__121__mode_v = 0;
    IData/*31:0*/ __Vtask_s__121__nsz;
    __Vtask_s__121__nsz = 0;
    CData/*0:0*/ __Vtask_s__121__nsz_v;
    __Vtask_s__121__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__121__na4;
    __Vtask_s__121__na4 = 0;
    CData/*0:0*/ __Vtask_s__121__na4_v;
    __Vtask_s__121__na4_v = 0;
    CData/*1:0*/ __Vtask_s__121__b0;
    __Vtask_s__121__b0 = 0;
    CData/*1:0*/ __Vtask_s__121__hb;
    __Vtask_s__121__hb = 0;
    CData/*3:0*/ __Vtask_s__121__ps;
    __Vtask_s__121__ps = 0;
    CData/*2:0*/ __Vtask_s__121__pl;
    __Vtask_s__121__pl = 0;
    CData/*2:0*/ __Vtask_s__121__fc;
    __Vtask_s__121__fc = 0;
    CData/*1:0*/ __Vtask_s__121__sf;
    __Vtask_s__121__sf = 0;
    IData/*31:0*/ __Vtask_s__123__ent;
    __Vtask_s__123__ent = 0;
    CData/*0:0*/ __Vtask_s__123__ent_v;
    __Vtask_s__123__ent_v = 0;
    IData/*31:0*/ __Vtask_s__123__cfgr;
    __Vtask_s__123__cfgr = 0;
    CData/*0:0*/ __Vtask_s__123__cfg_v;
    __Vtask_s__123__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__123__ar;
    __Vtask_s__123__ar = 0;
    CData/*0:0*/ __Vtask_s__123__ar_v;
    __Vtask_s__123__ar_v = 0;
    CData/*1:0*/ __Vtask_s__123__mode;
    __Vtask_s__123__mode = 0;
    CData/*0:0*/ __Vtask_s__123__mode_v;
    __Vtask_s__123__mode_v = 0;
    IData/*31:0*/ __Vtask_s__123__nsz;
    __Vtask_s__123__nsz = 0;
    CData/*0:0*/ __Vtask_s__123__nsz_v;
    __Vtask_s__123__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__123__na4;
    __Vtask_s__123__na4 = 0;
    CData/*0:0*/ __Vtask_s__123__na4_v;
    __Vtask_s__123__na4_v = 0;
    CData/*1:0*/ __Vtask_s__123__b0;
    __Vtask_s__123__b0 = 0;
    CData/*1:0*/ __Vtask_s__123__hb;
    __Vtask_s__123__hb = 0;
    CData/*3:0*/ __Vtask_s__123__ps;
    __Vtask_s__123__ps = 0;
    CData/*2:0*/ __Vtask_s__123__pl;
    __Vtask_s__123__pl = 0;
    CData/*2:0*/ __Vtask_s__123__fc;
    __Vtask_s__123__fc = 0;
    CData/*1:0*/ __Vtask_s__123__sf;
    __Vtask_s__123__sf = 0;
    IData/*31:0*/ __Vtask_s__125__ent;
    __Vtask_s__125__ent = 0;
    CData/*0:0*/ __Vtask_s__125__ent_v;
    __Vtask_s__125__ent_v = 0;
    IData/*31:0*/ __Vtask_s__125__cfgr;
    __Vtask_s__125__cfgr = 0;
    CData/*0:0*/ __Vtask_s__125__cfg_v;
    __Vtask_s__125__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__125__ar;
    __Vtask_s__125__ar = 0;
    CData/*0:0*/ __Vtask_s__125__ar_v;
    __Vtask_s__125__ar_v = 0;
    CData/*1:0*/ __Vtask_s__125__mode;
    __Vtask_s__125__mode = 0;
    CData/*0:0*/ __Vtask_s__125__mode_v;
    __Vtask_s__125__mode_v = 0;
    IData/*31:0*/ __Vtask_s__125__nsz;
    __Vtask_s__125__nsz = 0;
    CData/*0:0*/ __Vtask_s__125__nsz_v;
    __Vtask_s__125__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__125__na4;
    __Vtask_s__125__na4 = 0;
    CData/*0:0*/ __Vtask_s__125__na4_v;
    __Vtask_s__125__na4_v = 0;
    CData/*1:0*/ __Vtask_s__125__b0;
    __Vtask_s__125__b0 = 0;
    CData/*1:0*/ __Vtask_s__125__hb;
    __Vtask_s__125__hb = 0;
    CData/*3:0*/ __Vtask_s__125__ps;
    __Vtask_s__125__ps = 0;
    CData/*2:0*/ __Vtask_s__125__pl;
    __Vtask_s__125__pl = 0;
    CData/*2:0*/ __Vtask_s__125__fc;
    __Vtask_s__125__fc = 0;
    CData/*1:0*/ __Vtask_s__125__sf;
    __Vtask_s__125__sf = 0;
    IData/*31:0*/ __Vtask_s__127__ent;
    __Vtask_s__127__ent = 0;
    CData/*0:0*/ __Vtask_s__127__ent_v;
    __Vtask_s__127__ent_v = 0;
    IData/*31:0*/ __Vtask_s__127__cfgr;
    __Vtask_s__127__cfgr = 0;
    CData/*0:0*/ __Vtask_s__127__cfg_v;
    __Vtask_s__127__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__127__ar;
    __Vtask_s__127__ar = 0;
    CData/*0:0*/ __Vtask_s__127__ar_v;
    __Vtask_s__127__ar_v = 0;
    CData/*1:0*/ __Vtask_s__127__mode;
    __Vtask_s__127__mode = 0;
    CData/*0:0*/ __Vtask_s__127__mode_v;
    __Vtask_s__127__mode_v = 0;
    IData/*31:0*/ __Vtask_s__127__nsz;
    __Vtask_s__127__nsz = 0;
    CData/*0:0*/ __Vtask_s__127__nsz_v;
    __Vtask_s__127__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__127__na4;
    __Vtask_s__127__na4 = 0;
    CData/*0:0*/ __Vtask_s__127__na4_v;
    __Vtask_s__127__na4_v = 0;
    CData/*1:0*/ __Vtask_s__127__b0;
    __Vtask_s__127__b0 = 0;
    CData/*1:0*/ __Vtask_s__127__hb;
    __Vtask_s__127__hb = 0;
    CData/*3:0*/ __Vtask_s__127__ps;
    __Vtask_s__127__ps = 0;
    CData/*2:0*/ __Vtask_s__127__pl;
    __Vtask_s__127__pl = 0;
    CData/*2:0*/ __Vtask_s__127__fc;
    __Vtask_s__127__fc = 0;
    CData/*1:0*/ __Vtask_s__127__sf;
    __Vtask_s__127__sf = 0;
    CData/*0:0*/ __Vfunc_is_lr__129__Vfuncout;
    __Vfunc_is_lr__129__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_lr__129__m;
    __Vfunc_is_lr__129__m = 0;
    IData/*31:0*/ __Vtask_dev_note__130__d;
    __Vtask_dev_note__130__d = 0;
    IData/*31:0*/ __Vtask_s__131__ent;
    __Vtask_s__131__ent = 0;
    CData/*0:0*/ __Vtask_s__131__ent_v;
    __Vtask_s__131__ent_v = 0;
    IData/*31:0*/ __Vtask_s__131__cfgr;
    __Vtask_s__131__cfgr = 0;
    CData/*0:0*/ __Vtask_s__131__cfg_v;
    __Vtask_s__131__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__131__ar;
    __Vtask_s__131__ar = 0;
    CData/*0:0*/ __Vtask_s__131__ar_v;
    __Vtask_s__131__ar_v = 0;
    CData/*1:0*/ __Vtask_s__131__mode;
    __Vtask_s__131__mode = 0;
    CData/*0:0*/ __Vtask_s__131__mode_v;
    __Vtask_s__131__mode_v = 0;
    IData/*31:0*/ __Vtask_s__131__nsz;
    __Vtask_s__131__nsz = 0;
    CData/*0:0*/ __Vtask_s__131__nsz_v;
    __Vtask_s__131__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__131__na4;
    __Vtask_s__131__na4 = 0;
    CData/*0:0*/ __Vtask_s__131__na4_v;
    __Vtask_s__131__na4_v = 0;
    CData/*1:0*/ __Vtask_s__131__b0;
    __Vtask_s__131__b0 = 0;
    CData/*1:0*/ __Vtask_s__131__hb;
    __Vtask_s__131__hb = 0;
    CData/*3:0*/ __Vtask_s__131__ps;
    __Vtask_s__131__ps = 0;
    CData/*2:0*/ __Vtask_s__131__pl;
    __Vtask_s__131__pl = 0;
    CData/*2:0*/ __Vtask_s__131__fc;
    __Vtask_s__131__fc = 0;
    CData/*1:0*/ __Vtask_s__131__sf;
    __Vtask_s__131__sf = 0;
    CData/*0:0*/ __Vfunc_is_sc__133__Vfuncout;
    __Vfunc_is_sc__133__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_sc__133__m;
    __Vfunc_is_sc__133__m = 0;
    IData/*31:0*/ __Vtask_s__134__ent;
    __Vtask_s__134__ent = 0;
    CData/*0:0*/ __Vtask_s__134__ent_v;
    __Vtask_s__134__ent_v = 0;
    IData/*31:0*/ __Vtask_s__134__cfgr;
    __Vtask_s__134__cfgr = 0;
    CData/*0:0*/ __Vtask_s__134__cfg_v;
    __Vtask_s__134__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__134__ar;
    __Vtask_s__134__ar = 0;
    CData/*0:0*/ __Vtask_s__134__ar_v;
    __Vtask_s__134__ar_v = 0;
    CData/*1:0*/ __Vtask_s__134__mode;
    __Vtask_s__134__mode = 0;
    CData/*0:0*/ __Vtask_s__134__mode_v;
    __Vtask_s__134__mode_v = 0;
    IData/*31:0*/ __Vtask_s__134__nsz;
    __Vtask_s__134__nsz = 0;
    CData/*0:0*/ __Vtask_s__134__nsz_v;
    __Vtask_s__134__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__134__na4;
    __Vtask_s__134__na4 = 0;
    CData/*0:0*/ __Vtask_s__134__na4_v;
    __Vtask_s__134__na4_v = 0;
    CData/*1:0*/ __Vtask_s__134__b0;
    __Vtask_s__134__b0 = 0;
    CData/*1:0*/ __Vtask_s__134__hb;
    __Vtask_s__134__hb = 0;
    CData/*3:0*/ __Vtask_s__134__ps;
    __Vtask_s__134__ps = 0;
    CData/*2:0*/ __Vtask_s__134__pl;
    __Vtask_s__134__pl = 0;
    CData/*2:0*/ __Vtask_s__134__fc;
    __Vtask_s__134__fc = 0;
    CData/*1:0*/ __Vtask_s__134__sf;
    __Vtask_s__134__sf = 0;
    CData/*0:0*/ __Vfunc_is_amo_rmw__136__Vfuncout;
    __Vfunc_is_amo_rmw__136__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_amo_rmw__136__m;
    __Vfunc_is_amo_rmw__136__m = 0;
    IData/*31:0*/ __Vtask_s__137__ent;
    __Vtask_s__137__ent = 0;
    CData/*0:0*/ __Vtask_s__137__ent_v;
    __Vtask_s__137__ent_v = 0;
    IData/*31:0*/ __Vtask_s__137__cfgr;
    __Vtask_s__137__cfgr = 0;
    CData/*0:0*/ __Vtask_s__137__cfg_v;
    __Vtask_s__137__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__137__ar;
    __Vtask_s__137__ar = 0;
    CData/*0:0*/ __Vtask_s__137__ar_v;
    __Vtask_s__137__ar_v = 0;
    CData/*1:0*/ __Vtask_s__137__mode;
    __Vtask_s__137__mode = 0;
    CData/*0:0*/ __Vtask_s__137__mode_v;
    __Vtask_s__137__mode_v = 0;
    IData/*31:0*/ __Vtask_s__137__nsz;
    __Vtask_s__137__nsz = 0;
    CData/*0:0*/ __Vtask_s__137__nsz_v;
    __Vtask_s__137__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__137__na4;
    __Vtask_s__137__na4 = 0;
    CData/*0:0*/ __Vtask_s__137__na4_v;
    __Vtask_s__137__na4_v = 0;
    CData/*1:0*/ __Vtask_s__137__b0;
    __Vtask_s__137__b0 = 0;
    CData/*1:0*/ __Vtask_s__137__hb;
    __Vtask_s__137__hb = 0;
    CData/*3:0*/ __Vtask_s__137__ps;
    __Vtask_s__137__ps = 0;
    CData/*2:0*/ __Vtask_s__137__pl;
    __Vtask_s__137__pl = 0;
    CData/*2:0*/ __Vtask_s__137__fc;
    __Vtask_s__137__fc = 0;
    CData/*1:0*/ __Vtask_s__137__sf;
    __Vtask_s__137__sf = 0;
    IData/*31:0*/ __Vtask_s__139__ent;
    __Vtask_s__139__ent = 0;
    CData/*0:0*/ __Vtask_s__139__ent_v;
    __Vtask_s__139__ent_v = 0;
    IData/*31:0*/ __Vtask_s__139__cfgr;
    __Vtask_s__139__cfgr = 0;
    CData/*0:0*/ __Vtask_s__139__cfg_v;
    __Vtask_s__139__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__139__ar;
    __Vtask_s__139__ar = 0;
    CData/*0:0*/ __Vtask_s__139__ar_v;
    __Vtask_s__139__ar_v = 0;
    CData/*1:0*/ __Vtask_s__139__mode;
    __Vtask_s__139__mode = 0;
    CData/*0:0*/ __Vtask_s__139__mode_v;
    __Vtask_s__139__mode_v = 0;
    IData/*31:0*/ __Vtask_s__139__nsz;
    __Vtask_s__139__nsz = 0;
    CData/*0:0*/ __Vtask_s__139__nsz_v;
    __Vtask_s__139__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__139__na4;
    __Vtask_s__139__na4 = 0;
    CData/*0:0*/ __Vtask_s__139__na4_v;
    __Vtask_s__139__na4_v = 0;
    CData/*1:0*/ __Vtask_s__139__b0;
    __Vtask_s__139__b0 = 0;
    CData/*1:0*/ __Vtask_s__139__hb;
    __Vtask_s__139__hb = 0;
    CData/*3:0*/ __Vtask_s__139__ps;
    __Vtask_s__139__ps = 0;
    CData/*2:0*/ __Vtask_s__139__pl;
    __Vtask_s__139__pl = 0;
    CData/*2:0*/ __Vtask_s__139__fc;
    __Vtask_s__139__fc = 0;
    CData/*1:0*/ __Vtask_s__139__sf;
    __Vtask_s__139__sf = 0;
    CData/*0:0*/ __Vfunc_is_sc__141__Vfuncout;
    __Vfunc_is_sc__141__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_sc__141__m;
    __Vfunc_is_sc__141__m = 0;
    CData/*0:0*/ __Vfunc_is_amo_rmw__142__Vfuncout;
    __Vfunc_is_amo_rmw__142__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_amo_rmw__142__m;
    __Vfunc_is_amo_rmw__142__m = 0;
    IData/*31:0*/ __Vtask_s__143__ent;
    __Vtask_s__143__ent = 0;
    CData/*0:0*/ __Vtask_s__143__ent_v;
    __Vtask_s__143__ent_v = 0;
    IData/*31:0*/ __Vtask_s__143__cfgr;
    __Vtask_s__143__cfgr = 0;
    CData/*0:0*/ __Vtask_s__143__cfg_v;
    __Vtask_s__143__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__143__ar;
    __Vtask_s__143__ar = 0;
    CData/*0:0*/ __Vtask_s__143__ar_v;
    __Vtask_s__143__ar_v = 0;
    CData/*1:0*/ __Vtask_s__143__mode;
    __Vtask_s__143__mode = 0;
    CData/*0:0*/ __Vtask_s__143__mode_v;
    __Vtask_s__143__mode_v = 0;
    IData/*31:0*/ __Vtask_s__143__nsz;
    __Vtask_s__143__nsz = 0;
    CData/*0:0*/ __Vtask_s__143__nsz_v;
    __Vtask_s__143__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__143__na4;
    __Vtask_s__143__na4 = 0;
    CData/*0:0*/ __Vtask_s__143__na4_v;
    __Vtask_s__143__na4_v = 0;
    CData/*1:0*/ __Vtask_s__143__b0;
    __Vtask_s__143__b0 = 0;
    CData/*1:0*/ __Vtask_s__143__hb;
    __Vtask_s__143__hb = 0;
    CData/*3:0*/ __Vtask_s__143__ps;
    __Vtask_s__143__ps = 0;
    CData/*2:0*/ __Vtask_s__143__pl;
    __Vtask_s__143__pl = 0;
    CData/*2:0*/ __Vtask_s__143__fc;
    __Vtask_s__143__fc = 0;
    CData/*1:0*/ __Vtask_s__143__sf;
    __Vtask_s__143__sf = 0;
    VlWide<18>/*547:0*/ __Vtask_check_access__145__r;
    VL_ZERO_W(548, __Vtask_check_access__145__r);
    CData/*0:0*/ __Vtask_check_access__145__trapped;
    __Vtask_check_access__145__trapped = 0;
    QData/*63:0*/ __Vtask_check_access__145__cause;
    __Vtask_check_access__145__cause = 0;
    CData/*0:0*/ __Vtask_check_access__145__is_fetch;
    __Vtask_check_access__145__is_fetch = 0;
    CData/*0:0*/ __Vtask_check_access__145____VlefCond_14;
    __Vtask_check_access__145____VlefCond_14 = 0;
    CData/*0:0*/ __Vtask_check_access__145____VlefCall_13__is_amo_rmw;
    __Vtask_check_access__145____VlefCall_13__is_amo_rmw = 0;
    CData/*0:0*/ __Vtask_check_access__145____VlefCall_12__is_sc;
    __Vtask_check_access__145____VlefCall_12__is_sc = 0;
    CData/*0:0*/ __Vtask_check_access__145____VlefCall_11__is_amo_rmw;
    __Vtask_check_access__145____VlefCall_11__is_amo_rmw = 0;
    CData/*0:0*/ __Vtask_check_access__145____VlefCall_10__is_sc;
    __Vtask_check_access__145____VlefCall_10__is_sc = 0;
    CData/*0:0*/ __Vtask_check_access__145____VlefCall_9__is_lr;
    __Vtask_check_access__145____VlefCall_9__is_lr = 0;
    CData/*0:0*/ __Vtask_check_access__145____VlefCall_8__any_active;
    __Vtask_check_access__145____VlefCall_8__any_active = 0;
    CData/*0:0*/ __Vtask_check_access__145____VlefCall_7__any_active;
    __Vtask_check_access__145____VlefCall_7__any_active = 0;
    CData/*0:0*/ __Vtask_check_access__145____VlefCall_6__is_any_store;
    __Vtask_check_access__145____VlefCall_6__is_any_store = 0;
    CData/*0:0*/ __Vtask_check_access__145____VlefCall_5__is_fp_load;
    __Vtask_check_access__145____VlefCall_5__is_fp_load = 0;
    CData/*0:0*/ __Vtask_check_access__145____VlefCall_4__is_load_mn;
    __Vtask_check_access__145____VlefCall_4__is_load_mn = 0;
    IData/*31:0*/ __Vtask_check_access__145____VlefCond_3;
    __Vtask_check_access__145____VlefCond_3 = 0;
    IData/*31:0*/ __Vtask_check_access__145____VlefCall_2__mem_size_log2;
    __Vtask_check_access__145____VlefCall_2__mem_size_log2 = 0;
    QData/*63:0*/ __Vtask_check_access__145____VlefCond_1;
    __Vtask_check_access__145____VlefCond_1 = 0;
    CData/*0:0*/ __Vtask_check_access__145____VlefCall_0__is_atomic;
    __Vtask_check_access__145____VlefCall_0__is_atomic = 0;
    QData/*63:0*/ __Vtask_check_access__145__a;
    __Vtask_check_access__145__a = 0;
    IData/*31:0*/ __Vtask_check_access__145__sz;
    __Vtask_check_access__145__sz = 0;
    IData/*31:0*/ __Vtask_check_access__145__k;
    __Vtask_check_access__145__k = 0;
    IData/*31:0*/ __Vtask_check_access__145__nm;
    __Vtask_check_access__145__nm = 0;
    CData/*0:0*/ __Vtask_check_access__145__fault;
    __Vtask_check_access__145__fault = 0;
    CData/*0:0*/ __Vtask_check_access__145__is_ld;
    __Vtask_check_access__145__is_ld = 0;
    CData/*0:0*/ __Vtask_check_access__145__is_st;
    __Vtask_check_access__145__is_st = 0;
    CData/*0:0*/ __Vtask_check_access__145__pr;
    __Vtask_check_access__145__pr = 0;
    CData/*0:0*/ __Vtask_check_access__145__pw;
    __Vtask_check_access__145__pw = 0;
    CData/*0:0*/ __Vtask_check_access__145__px;
    __Vtask_check_access__145__px = 0;
    CData/*1:0*/ __Vtask_check_access__145__p;
    __Vtask_check_access__145__p = 0;
    CData/*0:0*/ __Vfunc_is_atomic__146__Vfuncout;
    __Vfunc_is_atomic__146__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_atomic__146__m;
    __Vfunc_is_atomic__146__m = 0;
    CData/*0:0*/ __Vfunc_is_atomic__146____VlefCall_2__is_amo_rmw;
    __Vfunc_is_atomic__146____VlefCall_2__is_amo_rmw = 0;
    CData/*0:0*/ __Vfunc_is_atomic__146____VlefCall_1__is_sc;
    __Vfunc_is_atomic__146____VlefCall_1__is_sc = 0;
    CData/*0:0*/ __Vfunc_is_atomic__146____VlefCall_0__is_lr;
    __Vfunc_is_atomic__146____VlefCall_0__is_lr = 0;
    CData/*0:0*/ __Vfunc_is_lr__147__Vfuncout;
    __Vfunc_is_lr__147__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_lr__147__m;
    __Vfunc_is_lr__147__m = 0;
    CData/*0:0*/ __Vfunc_is_sc__148__Vfuncout;
    __Vfunc_is_sc__148__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_sc__148__m;
    __Vfunc_is_sc__148__m = 0;
    CData/*0:0*/ __Vfunc_is_amo_rmw__149__Vfuncout;
    __Vfunc_is_amo_rmw__149__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_amo_rmw__149__m;
    __Vfunc_is_amo_rmw__149__m = 0;
    IData/*31:0*/ __Vfunc_mem_size_log2__150__Vfuncout;
    __Vfunc_mem_size_log2__150__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_mem_size_log2__150__m;
    __Vfunc_mem_size_log2__150__m = 0;
    CData/*0:0*/ __Vfunc_is_load_mn__151__Vfuncout;
    __Vfunc_is_load_mn__151__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_load_mn__151__m;
    __Vfunc_is_load_mn__151__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_load__152__Vfuncout;
    __Vfunc_is_fp_load__152__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_load__152__m;
    __Vfunc_is_fp_load__152__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__153__Vfuncout;
    __Vfunc_is_any_store__153__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_any_store__153__m;
    __Vfunc_is_any_store__153__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__153____VlefCall_1__is_fp_store;
    __Vfunc_is_any_store__153____VlefCall_1__is_fp_store = 0;
    CData/*0:0*/ __Vfunc_is_any_store__153____VlefCall_0__is_store_mn;
    __Vfunc_is_any_store__153____VlefCall_0__is_store_mn = 0;
    CData/*0:0*/ __Vfunc_is_store_mn__154__Vfuncout;
    __Vfunc_is_store_mn__154__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_store_mn__154__m;
    __Vfunc_is_store_mn__154__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_store__155__Vfuncout;
    __Vfunc_is_fp_store__155__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_store__155__m;
    __Vfunc_is_fp_store__155__m = 0;
    IData/*31:0*/ __Vfunc_pmp_match__156__Vfuncout;
    __Vfunc_pmp_match__156__Vfuncout = 0;
    QData/*63:0*/ __Vfunc_pmp_match__156__pa;
    __Vfunc_pmp_match__156__pa = 0;
    IData/*31:0*/ __Vfunc_pmp_match__156__sz;
    __Vfunc_pmp_match__156__sz = 0;
    IData/*31:0*/ __Vfunc_pmp_match__156__nmatch;
    __Vfunc_pmp_match__156__nmatch = 0;
    QData/*63:0*/ __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo;
    __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0;
    QData/*63:0*/ __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__hi;
    __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__hi = 0;
    CData/*0:0*/ __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m;
    __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m = 0;
    IData/*31:0*/ __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg;
    __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg = 0;
    IData/*31:0*/ __Vfunc_pmp_match__156__first;
    __Vfunc_pmp_match__156__first = 0;
    IData/*31:0*/ __Vfunc_napot_lg__157__Vfuncout;
    __Vfunc_napot_lg__157__Vfuncout = 0;
    QData/*53:0*/ __Vfunc_napot_lg__157__a;
    __Vfunc_napot_lg__157__a = 0;
    IData/*31:0*/ __Vfunc_napot_lg__157__t;
    __Vfunc_napot_lg__157__t = 0;
    IData/*31:0*/ __Vtask_s__158__ent;
    __Vtask_s__158__ent = 0;
    CData/*0:0*/ __Vtask_s__158__ent_v;
    __Vtask_s__158__ent_v = 0;
    IData/*31:0*/ __Vtask_s__158__cfgr;
    __Vtask_s__158__cfgr = 0;
    CData/*0:0*/ __Vtask_s__158__cfg_v;
    __Vtask_s__158__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__158__ar;
    __Vtask_s__158__ar = 0;
    CData/*0:0*/ __Vtask_s__158__ar_v;
    __Vtask_s__158__ar_v = 0;
    CData/*1:0*/ __Vtask_s__158__mode;
    __Vtask_s__158__mode = 0;
    CData/*0:0*/ __Vtask_s__158__mode_v;
    __Vtask_s__158__mode_v = 0;
    IData/*31:0*/ __Vtask_s__158__nsz;
    __Vtask_s__158__nsz = 0;
    CData/*0:0*/ __Vtask_s__158__nsz_v;
    __Vtask_s__158__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__158__na4;
    __Vtask_s__158__na4 = 0;
    CData/*0:0*/ __Vtask_s__158__na4_v;
    __Vtask_s__158__na4_v = 0;
    CData/*1:0*/ __Vtask_s__158__b0;
    __Vtask_s__158__b0 = 0;
    CData/*1:0*/ __Vtask_s__158__hb;
    __Vtask_s__158__hb = 0;
    CData/*3:0*/ __Vtask_s__158__ps;
    __Vtask_s__158__ps = 0;
    CData/*2:0*/ __Vtask_s__158__pl;
    __Vtask_s__158__pl = 0;
    CData/*2:0*/ __Vtask_s__158__fc;
    __Vtask_s__158__fc = 0;
    CData/*1:0*/ __Vtask_s__158__sf;
    __Vtask_s__158__sf = 0;
    CData/*0:0*/ __Vfunc_any_active__160__Vfuncout;
    __Vfunc_any_active__160__Vfuncout = 0;
    IData/*31:0*/ __Vtask_s__161__ent;
    __Vtask_s__161__ent = 0;
    CData/*0:0*/ __Vtask_s__161__ent_v;
    __Vtask_s__161__ent_v = 0;
    IData/*31:0*/ __Vtask_s__161__cfgr;
    __Vtask_s__161__cfgr = 0;
    CData/*0:0*/ __Vtask_s__161__cfg_v;
    __Vtask_s__161__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__161__ar;
    __Vtask_s__161__ar = 0;
    CData/*0:0*/ __Vtask_s__161__ar_v;
    __Vtask_s__161__ar_v = 0;
    CData/*1:0*/ __Vtask_s__161__mode;
    __Vtask_s__161__mode = 0;
    CData/*0:0*/ __Vtask_s__161__mode_v;
    __Vtask_s__161__mode_v = 0;
    IData/*31:0*/ __Vtask_s__161__nsz;
    __Vtask_s__161__nsz = 0;
    CData/*0:0*/ __Vtask_s__161__nsz_v;
    __Vtask_s__161__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__161__na4;
    __Vtask_s__161__na4 = 0;
    CData/*0:0*/ __Vtask_s__161__na4_v;
    __Vtask_s__161__na4_v = 0;
    CData/*1:0*/ __Vtask_s__161__b0;
    __Vtask_s__161__b0 = 0;
    CData/*1:0*/ __Vtask_s__161__hb;
    __Vtask_s__161__hb = 0;
    CData/*3:0*/ __Vtask_s__161__ps;
    __Vtask_s__161__ps = 0;
    CData/*2:0*/ __Vtask_s__161__pl;
    __Vtask_s__161__pl = 0;
    CData/*2:0*/ __Vtask_s__161__fc;
    __Vtask_s__161__fc = 0;
    CData/*1:0*/ __Vtask_s__161__sf;
    __Vtask_s__161__sf = 0;
    CData/*0:0*/ __Vfunc_any_active__163__Vfuncout;
    __Vfunc_any_active__163__Vfuncout = 0;
    IData/*31:0*/ __Vtask_s__164__ent;
    __Vtask_s__164__ent = 0;
    CData/*0:0*/ __Vtask_s__164__ent_v;
    __Vtask_s__164__ent_v = 0;
    IData/*31:0*/ __Vtask_s__164__cfgr;
    __Vtask_s__164__cfgr = 0;
    CData/*0:0*/ __Vtask_s__164__cfg_v;
    __Vtask_s__164__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__164__ar;
    __Vtask_s__164__ar = 0;
    CData/*0:0*/ __Vtask_s__164__ar_v;
    __Vtask_s__164__ar_v = 0;
    CData/*1:0*/ __Vtask_s__164__mode;
    __Vtask_s__164__mode = 0;
    CData/*0:0*/ __Vtask_s__164__mode_v;
    __Vtask_s__164__mode_v = 0;
    IData/*31:0*/ __Vtask_s__164__nsz;
    __Vtask_s__164__nsz = 0;
    CData/*0:0*/ __Vtask_s__164__nsz_v;
    __Vtask_s__164__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__164__na4;
    __Vtask_s__164__na4 = 0;
    CData/*0:0*/ __Vtask_s__164__na4_v;
    __Vtask_s__164__na4_v = 0;
    CData/*1:0*/ __Vtask_s__164__b0;
    __Vtask_s__164__b0 = 0;
    CData/*1:0*/ __Vtask_s__164__hb;
    __Vtask_s__164__hb = 0;
    CData/*3:0*/ __Vtask_s__164__ps;
    __Vtask_s__164__ps = 0;
    CData/*2:0*/ __Vtask_s__164__pl;
    __Vtask_s__164__pl = 0;
    CData/*2:0*/ __Vtask_s__164__fc;
    __Vtask_s__164__fc = 0;
    CData/*1:0*/ __Vtask_s__164__sf;
    __Vtask_s__164__sf = 0;
    IData/*31:0*/ __Vtask_s__166__ent;
    __Vtask_s__166__ent = 0;
    CData/*0:0*/ __Vtask_s__166__ent_v;
    __Vtask_s__166__ent_v = 0;
    IData/*31:0*/ __Vtask_s__166__cfgr;
    __Vtask_s__166__cfgr = 0;
    CData/*0:0*/ __Vtask_s__166__cfg_v;
    __Vtask_s__166__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__166__ar;
    __Vtask_s__166__ar = 0;
    CData/*0:0*/ __Vtask_s__166__ar_v;
    __Vtask_s__166__ar_v = 0;
    CData/*1:0*/ __Vtask_s__166__mode;
    __Vtask_s__166__mode = 0;
    CData/*0:0*/ __Vtask_s__166__mode_v;
    __Vtask_s__166__mode_v = 0;
    IData/*31:0*/ __Vtask_s__166__nsz;
    __Vtask_s__166__nsz = 0;
    CData/*0:0*/ __Vtask_s__166__nsz_v;
    __Vtask_s__166__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__166__na4;
    __Vtask_s__166__na4 = 0;
    CData/*0:0*/ __Vtask_s__166__na4_v;
    __Vtask_s__166__na4_v = 0;
    CData/*1:0*/ __Vtask_s__166__b0;
    __Vtask_s__166__b0 = 0;
    CData/*1:0*/ __Vtask_s__166__hb;
    __Vtask_s__166__hb = 0;
    CData/*3:0*/ __Vtask_s__166__ps;
    __Vtask_s__166__ps = 0;
    CData/*2:0*/ __Vtask_s__166__pl;
    __Vtask_s__166__pl = 0;
    CData/*2:0*/ __Vtask_s__166__fc;
    __Vtask_s__166__fc = 0;
    CData/*1:0*/ __Vtask_s__166__sf;
    __Vtask_s__166__sf = 0;
    IData/*31:0*/ __Vtask_s__168__ent;
    __Vtask_s__168__ent = 0;
    CData/*0:0*/ __Vtask_s__168__ent_v;
    __Vtask_s__168__ent_v = 0;
    IData/*31:0*/ __Vtask_s__168__cfgr;
    __Vtask_s__168__cfgr = 0;
    CData/*0:0*/ __Vtask_s__168__cfg_v;
    __Vtask_s__168__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__168__ar;
    __Vtask_s__168__ar = 0;
    CData/*0:0*/ __Vtask_s__168__ar_v;
    __Vtask_s__168__ar_v = 0;
    CData/*1:0*/ __Vtask_s__168__mode;
    __Vtask_s__168__mode = 0;
    CData/*0:0*/ __Vtask_s__168__mode_v;
    __Vtask_s__168__mode_v = 0;
    IData/*31:0*/ __Vtask_s__168__nsz;
    __Vtask_s__168__nsz = 0;
    CData/*0:0*/ __Vtask_s__168__nsz_v;
    __Vtask_s__168__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__168__na4;
    __Vtask_s__168__na4 = 0;
    CData/*0:0*/ __Vtask_s__168__na4_v;
    __Vtask_s__168__na4_v = 0;
    CData/*1:0*/ __Vtask_s__168__b0;
    __Vtask_s__168__b0 = 0;
    CData/*1:0*/ __Vtask_s__168__hb;
    __Vtask_s__168__hb = 0;
    CData/*3:0*/ __Vtask_s__168__ps;
    __Vtask_s__168__ps = 0;
    CData/*2:0*/ __Vtask_s__168__pl;
    __Vtask_s__168__pl = 0;
    CData/*2:0*/ __Vtask_s__168__fc;
    __Vtask_s__168__fc = 0;
    CData/*1:0*/ __Vtask_s__168__sf;
    __Vtask_s__168__sf = 0;
    IData/*31:0*/ __Vtask_s__170__ent;
    __Vtask_s__170__ent = 0;
    CData/*0:0*/ __Vtask_s__170__ent_v;
    __Vtask_s__170__ent_v = 0;
    IData/*31:0*/ __Vtask_s__170__cfgr;
    __Vtask_s__170__cfgr = 0;
    CData/*0:0*/ __Vtask_s__170__cfg_v;
    __Vtask_s__170__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__170__ar;
    __Vtask_s__170__ar = 0;
    CData/*0:0*/ __Vtask_s__170__ar_v;
    __Vtask_s__170__ar_v = 0;
    CData/*1:0*/ __Vtask_s__170__mode;
    __Vtask_s__170__mode = 0;
    CData/*0:0*/ __Vtask_s__170__mode_v;
    __Vtask_s__170__mode_v = 0;
    IData/*31:0*/ __Vtask_s__170__nsz;
    __Vtask_s__170__nsz = 0;
    CData/*0:0*/ __Vtask_s__170__nsz_v;
    __Vtask_s__170__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__170__na4;
    __Vtask_s__170__na4 = 0;
    CData/*0:0*/ __Vtask_s__170__na4_v;
    __Vtask_s__170__na4_v = 0;
    CData/*1:0*/ __Vtask_s__170__b0;
    __Vtask_s__170__b0 = 0;
    CData/*1:0*/ __Vtask_s__170__hb;
    __Vtask_s__170__hb = 0;
    CData/*3:0*/ __Vtask_s__170__ps;
    __Vtask_s__170__ps = 0;
    CData/*2:0*/ __Vtask_s__170__pl;
    __Vtask_s__170__pl = 0;
    CData/*2:0*/ __Vtask_s__170__fc;
    __Vtask_s__170__fc = 0;
    CData/*1:0*/ __Vtask_s__170__sf;
    __Vtask_s__170__sf = 0;
    IData/*31:0*/ __Vtask_s__172__ent;
    __Vtask_s__172__ent = 0;
    CData/*0:0*/ __Vtask_s__172__ent_v;
    __Vtask_s__172__ent_v = 0;
    IData/*31:0*/ __Vtask_s__172__cfgr;
    __Vtask_s__172__cfgr = 0;
    CData/*0:0*/ __Vtask_s__172__cfg_v;
    __Vtask_s__172__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__172__ar;
    __Vtask_s__172__ar = 0;
    CData/*0:0*/ __Vtask_s__172__ar_v;
    __Vtask_s__172__ar_v = 0;
    CData/*1:0*/ __Vtask_s__172__mode;
    __Vtask_s__172__mode = 0;
    CData/*0:0*/ __Vtask_s__172__mode_v;
    __Vtask_s__172__mode_v = 0;
    IData/*31:0*/ __Vtask_s__172__nsz;
    __Vtask_s__172__nsz = 0;
    CData/*0:0*/ __Vtask_s__172__nsz_v;
    __Vtask_s__172__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__172__na4;
    __Vtask_s__172__na4 = 0;
    CData/*0:0*/ __Vtask_s__172__na4_v;
    __Vtask_s__172__na4_v = 0;
    CData/*1:0*/ __Vtask_s__172__b0;
    __Vtask_s__172__b0 = 0;
    CData/*1:0*/ __Vtask_s__172__hb;
    __Vtask_s__172__hb = 0;
    CData/*3:0*/ __Vtask_s__172__ps;
    __Vtask_s__172__ps = 0;
    CData/*2:0*/ __Vtask_s__172__pl;
    __Vtask_s__172__pl = 0;
    CData/*2:0*/ __Vtask_s__172__fc;
    __Vtask_s__172__fc = 0;
    CData/*1:0*/ __Vtask_s__172__sf;
    __Vtask_s__172__sf = 0;
    IData/*31:0*/ __Vtask_s__174__ent;
    __Vtask_s__174__ent = 0;
    CData/*0:0*/ __Vtask_s__174__ent_v;
    __Vtask_s__174__ent_v = 0;
    IData/*31:0*/ __Vtask_s__174__cfgr;
    __Vtask_s__174__cfgr = 0;
    CData/*0:0*/ __Vtask_s__174__cfg_v;
    __Vtask_s__174__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__174__ar;
    __Vtask_s__174__ar = 0;
    CData/*0:0*/ __Vtask_s__174__ar_v;
    __Vtask_s__174__ar_v = 0;
    CData/*1:0*/ __Vtask_s__174__mode;
    __Vtask_s__174__mode = 0;
    CData/*0:0*/ __Vtask_s__174__mode_v;
    __Vtask_s__174__mode_v = 0;
    IData/*31:0*/ __Vtask_s__174__nsz;
    __Vtask_s__174__nsz = 0;
    CData/*0:0*/ __Vtask_s__174__nsz_v;
    __Vtask_s__174__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__174__na4;
    __Vtask_s__174__na4 = 0;
    CData/*0:0*/ __Vtask_s__174__na4_v;
    __Vtask_s__174__na4_v = 0;
    CData/*1:0*/ __Vtask_s__174__b0;
    __Vtask_s__174__b0 = 0;
    CData/*1:0*/ __Vtask_s__174__hb;
    __Vtask_s__174__hb = 0;
    CData/*3:0*/ __Vtask_s__174__ps;
    __Vtask_s__174__ps = 0;
    CData/*2:0*/ __Vtask_s__174__pl;
    __Vtask_s__174__pl = 0;
    CData/*2:0*/ __Vtask_s__174__fc;
    __Vtask_s__174__fc = 0;
    CData/*1:0*/ __Vtask_s__174__sf;
    __Vtask_s__174__sf = 0;
    IData/*31:0*/ __Vtask_s__176__ent;
    __Vtask_s__176__ent = 0;
    CData/*0:0*/ __Vtask_s__176__ent_v;
    __Vtask_s__176__ent_v = 0;
    IData/*31:0*/ __Vtask_s__176__cfgr;
    __Vtask_s__176__cfgr = 0;
    CData/*0:0*/ __Vtask_s__176__cfg_v;
    __Vtask_s__176__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__176__ar;
    __Vtask_s__176__ar = 0;
    CData/*0:0*/ __Vtask_s__176__ar_v;
    __Vtask_s__176__ar_v = 0;
    CData/*1:0*/ __Vtask_s__176__mode;
    __Vtask_s__176__mode = 0;
    CData/*0:0*/ __Vtask_s__176__mode_v;
    __Vtask_s__176__mode_v = 0;
    IData/*31:0*/ __Vtask_s__176__nsz;
    __Vtask_s__176__nsz = 0;
    CData/*0:0*/ __Vtask_s__176__nsz_v;
    __Vtask_s__176__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__176__na4;
    __Vtask_s__176__na4 = 0;
    CData/*0:0*/ __Vtask_s__176__na4_v;
    __Vtask_s__176__na4_v = 0;
    CData/*1:0*/ __Vtask_s__176__b0;
    __Vtask_s__176__b0 = 0;
    CData/*1:0*/ __Vtask_s__176__hb;
    __Vtask_s__176__hb = 0;
    CData/*3:0*/ __Vtask_s__176__ps;
    __Vtask_s__176__ps = 0;
    CData/*2:0*/ __Vtask_s__176__pl;
    __Vtask_s__176__pl = 0;
    CData/*2:0*/ __Vtask_s__176__fc;
    __Vtask_s__176__fc = 0;
    CData/*1:0*/ __Vtask_s__176__sf;
    __Vtask_s__176__sf = 0;
    CData/*0:0*/ __Vfunc_is_lr__178__Vfuncout;
    __Vfunc_is_lr__178__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_lr__178__m;
    __Vfunc_is_lr__178__m = 0;
    IData/*31:0*/ __Vtask_dev_note__179__d;
    __Vtask_dev_note__179__d = 0;
    IData/*31:0*/ __Vtask_s__180__ent;
    __Vtask_s__180__ent = 0;
    CData/*0:0*/ __Vtask_s__180__ent_v;
    __Vtask_s__180__ent_v = 0;
    IData/*31:0*/ __Vtask_s__180__cfgr;
    __Vtask_s__180__cfgr = 0;
    CData/*0:0*/ __Vtask_s__180__cfg_v;
    __Vtask_s__180__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__180__ar;
    __Vtask_s__180__ar = 0;
    CData/*0:0*/ __Vtask_s__180__ar_v;
    __Vtask_s__180__ar_v = 0;
    CData/*1:0*/ __Vtask_s__180__mode;
    __Vtask_s__180__mode = 0;
    CData/*0:0*/ __Vtask_s__180__mode_v;
    __Vtask_s__180__mode_v = 0;
    IData/*31:0*/ __Vtask_s__180__nsz;
    __Vtask_s__180__nsz = 0;
    CData/*0:0*/ __Vtask_s__180__nsz_v;
    __Vtask_s__180__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__180__na4;
    __Vtask_s__180__na4 = 0;
    CData/*0:0*/ __Vtask_s__180__na4_v;
    __Vtask_s__180__na4_v = 0;
    CData/*1:0*/ __Vtask_s__180__b0;
    __Vtask_s__180__b0 = 0;
    CData/*1:0*/ __Vtask_s__180__hb;
    __Vtask_s__180__hb = 0;
    CData/*3:0*/ __Vtask_s__180__ps;
    __Vtask_s__180__ps = 0;
    CData/*2:0*/ __Vtask_s__180__pl;
    __Vtask_s__180__pl = 0;
    CData/*2:0*/ __Vtask_s__180__fc;
    __Vtask_s__180__fc = 0;
    CData/*1:0*/ __Vtask_s__180__sf;
    __Vtask_s__180__sf = 0;
    CData/*0:0*/ __Vfunc_is_sc__182__Vfuncout;
    __Vfunc_is_sc__182__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_sc__182__m;
    __Vfunc_is_sc__182__m = 0;
    IData/*31:0*/ __Vtask_s__183__ent;
    __Vtask_s__183__ent = 0;
    CData/*0:0*/ __Vtask_s__183__ent_v;
    __Vtask_s__183__ent_v = 0;
    IData/*31:0*/ __Vtask_s__183__cfgr;
    __Vtask_s__183__cfgr = 0;
    CData/*0:0*/ __Vtask_s__183__cfg_v;
    __Vtask_s__183__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__183__ar;
    __Vtask_s__183__ar = 0;
    CData/*0:0*/ __Vtask_s__183__ar_v;
    __Vtask_s__183__ar_v = 0;
    CData/*1:0*/ __Vtask_s__183__mode;
    __Vtask_s__183__mode = 0;
    CData/*0:0*/ __Vtask_s__183__mode_v;
    __Vtask_s__183__mode_v = 0;
    IData/*31:0*/ __Vtask_s__183__nsz;
    __Vtask_s__183__nsz = 0;
    CData/*0:0*/ __Vtask_s__183__nsz_v;
    __Vtask_s__183__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__183__na4;
    __Vtask_s__183__na4 = 0;
    CData/*0:0*/ __Vtask_s__183__na4_v;
    __Vtask_s__183__na4_v = 0;
    CData/*1:0*/ __Vtask_s__183__b0;
    __Vtask_s__183__b0 = 0;
    CData/*1:0*/ __Vtask_s__183__hb;
    __Vtask_s__183__hb = 0;
    CData/*3:0*/ __Vtask_s__183__ps;
    __Vtask_s__183__ps = 0;
    CData/*2:0*/ __Vtask_s__183__pl;
    __Vtask_s__183__pl = 0;
    CData/*2:0*/ __Vtask_s__183__fc;
    __Vtask_s__183__fc = 0;
    CData/*1:0*/ __Vtask_s__183__sf;
    __Vtask_s__183__sf = 0;
    CData/*0:0*/ __Vfunc_is_amo_rmw__185__Vfuncout;
    __Vfunc_is_amo_rmw__185__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_amo_rmw__185__m;
    __Vfunc_is_amo_rmw__185__m = 0;
    IData/*31:0*/ __Vtask_s__186__ent;
    __Vtask_s__186__ent = 0;
    CData/*0:0*/ __Vtask_s__186__ent_v;
    __Vtask_s__186__ent_v = 0;
    IData/*31:0*/ __Vtask_s__186__cfgr;
    __Vtask_s__186__cfgr = 0;
    CData/*0:0*/ __Vtask_s__186__cfg_v;
    __Vtask_s__186__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__186__ar;
    __Vtask_s__186__ar = 0;
    CData/*0:0*/ __Vtask_s__186__ar_v;
    __Vtask_s__186__ar_v = 0;
    CData/*1:0*/ __Vtask_s__186__mode;
    __Vtask_s__186__mode = 0;
    CData/*0:0*/ __Vtask_s__186__mode_v;
    __Vtask_s__186__mode_v = 0;
    IData/*31:0*/ __Vtask_s__186__nsz;
    __Vtask_s__186__nsz = 0;
    CData/*0:0*/ __Vtask_s__186__nsz_v;
    __Vtask_s__186__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__186__na4;
    __Vtask_s__186__na4 = 0;
    CData/*0:0*/ __Vtask_s__186__na4_v;
    __Vtask_s__186__na4_v = 0;
    CData/*1:0*/ __Vtask_s__186__b0;
    __Vtask_s__186__b0 = 0;
    CData/*1:0*/ __Vtask_s__186__hb;
    __Vtask_s__186__hb = 0;
    CData/*3:0*/ __Vtask_s__186__ps;
    __Vtask_s__186__ps = 0;
    CData/*2:0*/ __Vtask_s__186__pl;
    __Vtask_s__186__pl = 0;
    CData/*2:0*/ __Vtask_s__186__fc;
    __Vtask_s__186__fc = 0;
    CData/*1:0*/ __Vtask_s__186__sf;
    __Vtask_s__186__sf = 0;
    IData/*31:0*/ __Vtask_s__188__ent;
    __Vtask_s__188__ent = 0;
    CData/*0:0*/ __Vtask_s__188__ent_v;
    __Vtask_s__188__ent_v = 0;
    IData/*31:0*/ __Vtask_s__188__cfgr;
    __Vtask_s__188__cfgr = 0;
    CData/*0:0*/ __Vtask_s__188__cfg_v;
    __Vtask_s__188__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__188__ar;
    __Vtask_s__188__ar = 0;
    CData/*0:0*/ __Vtask_s__188__ar_v;
    __Vtask_s__188__ar_v = 0;
    CData/*1:0*/ __Vtask_s__188__mode;
    __Vtask_s__188__mode = 0;
    CData/*0:0*/ __Vtask_s__188__mode_v;
    __Vtask_s__188__mode_v = 0;
    IData/*31:0*/ __Vtask_s__188__nsz;
    __Vtask_s__188__nsz = 0;
    CData/*0:0*/ __Vtask_s__188__nsz_v;
    __Vtask_s__188__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__188__na4;
    __Vtask_s__188__na4 = 0;
    CData/*0:0*/ __Vtask_s__188__na4_v;
    __Vtask_s__188__na4_v = 0;
    CData/*1:0*/ __Vtask_s__188__b0;
    __Vtask_s__188__b0 = 0;
    CData/*1:0*/ __Vtask_s__188__hb;
    __Vtask_s__188__hb = 0;
    CData/*3:0*/ __Vtask_s__188__ps;
    __Vtask_s__188__ps = 0;
    CData/*2:0*/ __Vtask_s__188__pl;
    __Vtask_s__188__pl = 0;
    CData/*2:0*/ __Vtask_s__188__fc;
    __Vtask_s__188__fc = 0;
    CData/*1:0*/ __Vtask_s__188__sf;
    __Vtask_s__188__sf = 0;
    CData/*0:0*/ __Vfunc_is_sc__190__Vfuncout;
    __Vfunc_is_sc__190__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_sc__190__m;
    __Vfunc_is_sc__190__m = 0;
    CData/*0:0*/ __Vfunc_is_amo_rmw__191__Vfuncout;
    __Vfunc_is_amo_rmw__191__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_amo_rmw__191__m;
    __Vfunc_is_amo_rmw__191__m = 0;
    IData/*31:0*/ __Vtask_s__192__ent;
    __Vtask_s__192__ent = 0;
    CData/*0:0*/ __Vtask_s__192__ent_v;
    __Vtask_s__192__ent_v = 0;
    IData/*31:0*/ __Vtask_s__192__cfgr;
    __Vtask_s__192__cfgr = 0;
    CData/*0:0*/ __Vtask_s__192__cfg_v;
    __Vtask_s__192__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__192__ar;
    __Vtask_s__192__ar = 0;
    CData/*0:0*/ __Vtask_s__192__ar_v;
    __Vtask_s__192__ar_v = 0;
    CData/*1:0*/ __Vtask_s__192__mode;
    __Vtask_s__192__mode = 0;
    CData/*0:0*/ __Vtask_s__192__mode_v;
    __Vtask_s__192__mode_v = 0;
    IData/*31:0*/ __Vtask_s__192__nsz;
    __Vtask_s__192__nsz = 0;
    CData/*0:0*/ __Vtask_s__192__nsz_v;
    __Vtask_s__192__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__192__na4;
    __Vtask_s__192__na4 = 0;
    CData/*0:0*/ __Vtask_s__192__na4_v;
    __Vtask_s__192__na4_v = 0;
    CData/*1:0*/ __Vtask_s__192__b0;
    __Vtask_s__192__b0 = 0;
    CData/*1:0*/ __Vtask_s__192__hb;
    __Vtask_s__192__hb = 0;
    CData/*3:0*/ __Vtask_s__192__ps;
    __Vtask_s__192__ps = 0;
    CData/*2:0*/ __Vtask_s__192__pl;
    __Vtask_s__192__pl = 0;
    CData/*2:0*/ __Vtask_s__192__fc;
    __Vtask_s__192__fc = 0;
    CData/*1:0*/ __Vtask_s__192__sf;
    __Vtask_s__192__sf = 0;
    SData/*8:0*/ __Vfunc_is_mem__194__m;
    __Vfunc_is_mem__194__m = 0;
    CData/*0:0*/ __Vfunc_is_mem__194____VlefCall_3__is_amo_rmw;
    __Vfunc_is_mem__194____VlefCall_3__is_amo_rmw = 0;
    CData/*0:0*/ __Vfunc_is_mem__194____VlefCall_2__is_sc;
    __Vfunc_is_mem__194____VlefCall_2__is_sc = 0;
    CData/*0:0*/ __Vfunc_is_mem__194____VlefCall_1__is_any_store;
    __Vfunc_is_mem__194____VlefCall_1__is_any_store = 0;
    CData/*0:0*/ __Vfunc_is_mem__194____VlefCall_0__is_any_load;
    __Vfunc_is_mem__194____VlefCall_0__is_any_load = 0;
    CData/*0:0*/ __Vfunc_is_any_load__195__Vfuncout;
    __Vfunc_is_any_load__195__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_any_load__195__m;
    __Vfunc_is_any_load__195__m = 0;
    CData/*0:0*/ __Vfunc_is_any_load__195____VlefCall_2__is_lr;
    __Vfunc_is_any_load__195____VlefCall_2__is_lr = 0;
    CData/*0:0*/ __Vfunc_is_any_load__195____VlefCall_1__is_fp_load;
    __Vfunc_is_any_load__195____VlefCall_1__is_fp_load = 0;
    CData/*0:0*/ __Vfunc_is_any_load__195____VlefCall_0__is_load_mn;
    __Vfunc_is_any_load__195____VlefCall_0__is_load_mn = 0;
    CData/*0:0*/ __Vfunc_is_load_mn__196__Vfuncout;
    __Vfunc_is_load_mn__196__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_load_mn__196__m;
    __Vfunc_is_load_mn__196__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_load__197__Vfuncout;
    __Vfunc_is_fp_load__197__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_load__197__m;
    __Vfunc_is_fp_load__197__m = 0;
    CData/*0:0*/ __Vfunc_is_lr__198__Vfuncout;
    __Vfunc_is_lr__198__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_lr__198__m;
    __Vfunc_is_lr__198__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__199__Vfuncout;
    __Vfunc_is_any_store__199__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_any_store__199__m;
    __Vfunc_is_any_store__199__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__199____VlefCall_1__is_fp_store;
    __Vfunc_is_any_store__199____VlefCall_1__is_fp_store = 0;
    CData/*0:0*/ __Vfunc_is_any_store__199____VlefCall_0__is_store_mn;
    __Vfunc_is_any_store__199____VlefCall_0__is_store_mn = 0;
    CData/*0:0*/ __Vfunc_is_store_mn__200__Vfuncout;
    __Vfunc_is_store_mn__200__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_store_mn__200__m;
    __Vfunc_is_store_mn__200__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_store__201__Vfuncout;
    __Vfunc_is_fp_store__201__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_store__201__m;
    __Vfunc_is_fp_store__201__m = 0;
    CData/*0:0*/ __Vfunc_is_sc__202__Vfuncout;
    __Vfunc_is_sc__202__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_sc__202__m;
    __Vfunc_is_sc__202__m = 0;
    CData/*0:0*/ __Vfunc_is_amo_rmw__203__Vfuncout;
    __Vfunc_is_amo_rmw__203__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_amo_rmw__203__m;
    __Vfunc_is_amo_rmw__203__m = 0;
    VlWide<18>/*547:0*/ __Vtask_check_access__204__r;
    VL_ZERO_W(548, __Vtask_check_access__204__r);
    CData/*0:0*/ __Vtask_check_access__204__trapped;
    __Vtask_check_access__204__trapped = 0;
    QData/*63:0*/ __Vtask_check_access__204__cause;
    __Vtask_check_access__204__cause = 0;
    CData/*0:0*/ __Vtask_check_access__204__is_fetch;
    __Vtask_check_access__204__is_fetch = 0;
    CData/*0:0*/ __Vtask_check_access__204____VlefCond_14;
    __Vtask_check_access__204____VlefCond_14 = 0;
    CData/*0:0*/ __Vtask_check_access__204____VlefCall_13__is_amo_rmw;
    __Vtask_check_access__204____VlefCall_13__is_amo_rmw = 0;
    CData/*0:0*/ __Vtask_check_access__204____VlefCall_12__is_sc;
    __Vtask_check_access__204____VlefCall_12__is_sc = 0;
    CData/*0:0*/ __Vtask_check_access__204____VlefCall_11__is_amo_rmw;
    __Vtask_check_access__204____VlefCall_11__is_amo_rmw = 0;
    CData/*0:0*/ __Vtask_check_access__204____VlefCall_10__is_sc;
    __Vtask_check_access__204____VlefCall_10__is_sc = 0;
    CData/*0:0*/ __Vtask_check_access__204____VlefCall_9__is_lr;
    __Vtask_check_access__204____VlefCall_9__is_lr = 0;
    CData/*0:0*/ __Vtask_check_access__204____VlefCall_8__any_active;
    __Vtask_check_access__204____VlefCall_8__any_active = 0;
    CData/*0:0*/ __Vtask_check_access__204____VlefCall_7__any_active;
    __Vtask_check_access__204____VlefCall_7__any_active = 0;
    CData/*0:0*/ __Vtask_check_access__204____VlefCall_6__is_any_store;
    __Vtask_check_access__204____VlefCall_6__is_any_store = 0;
    CData/*0:0*/ __Vtask_check_access__204____VlefCall_5__is_fp_load;
    __Vtask_check_access__204____VlefCall_5__is_fp_load = 0;
    CData/*0:0*/ __Vtask_check_access__204____VlefCall_4__is_load_mn;
    __Vtask_check_access__204____VlefCall_4__is_load_mn = 0;
    IData/*31:0*/ __Vtask_check_access__204____VlefCond_3;
    __Vtask_check_access__204____VlefCond_3 = 0;
    IData/*31:0*/ __Vtask_check_access__204____VlefCall_2__mem_size_log2;
    __Vtask_check_access__204____VlefCall_2__mem_size_log2 = 0;
    QData/*63:0*/ __Vtask_check_access__204____VlefCond_1;
    __Vtask_check_access__204____VlefCond_1 = 0;
    CData/*0:0*/ __Vtask_check_access__204____VlefCall_0__is_atomic;
    __Vtask_check_access__204____VlefCall_0__is_atomic = 0;
    QData/*63:0*/ __Vtask_check_access__204__a;
    __Vtask_check_access__204__a = 0;
    IData/*31:0*/ __Vtask_check_access__204__sz;
    __Vtask_check_access__204__sz = 0;
    IData/*31:0*/ __Vtask_check_access__204__k;
    __Vtask_check_access__204__k = 0;
    IData/*31:0*/ __Vtask_check_access__204__nm;
    __Vtask_check_access__204__nm = 0;
    CData/*0:0*/ __Vtask_check_access__204__fault;
    __Vtask_check_access__204__fault = 0;
    CData/*0:0*/ __Vtask_check_access__204__is_ld;
    __Vtask_check_access__204__is_ld = 0;
    CData/*0:0*/ __Vtask_check_access__204__is_st;
    __Vtask_check_access__204__is_st = 0;
    CData/*0:0*/ __Vtask_check_access__204__pr;
    __Vtask_check_access__204__pr = 0;
    CData/*0:0*/ __Vtask_check_access__204__pw;
    __Vtask_check_access__204__pw = 0;
    CData/*0:0*/ __Vtask_check_access__204__px;
    __Vtask_check_access__204__px = 0;
    CData/*1:0*/ __Vtask_check_access__204__p;
    __Vtask_check_access__204__p = 0;
    CData/*0:0*/ __Vfunc_is_atomic__205__Vfuncout;
    __Vfunc_is_atomic__205__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_atomic__205__m;
    __Vfunc_is_atomic__205__m = 0;
    CData/*0:0*/ __Vfunc_is_atomic__205____VlefCall_2__is_amo_rmw;
    __Vfunc_is_atomic__205____VlefCall_2__is_amo_rmw = 0;
    CData/*0:0*/ __Vfunc_is_atomic__205____VlefCall_1__is_sc;
    __Vfunc_is_atomic__205____VlefCall_1__is_sc = 0;
    CData/*0:0*/ __Vfunc_is_atomic__205____VlefCall_0__is_lr;
    __Vfunc_is_atomic__205____VlefCall_0__is_lr = 0;
    CData/*0:0*/ __Vfunc_is_lr__206__Vfuncout;
    __Vfunc_is_lr__206__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_lr__206__m;
    __Vfunc_is_lr__206__m = 0;
    CData/*0:0*/ __Vfunc_is_sc__207__Vfuncout;
    __Vfunc_is_sc__207__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_sc__207__m;
    __Vfunc_is_sc__207__m = 0;
    CData/*0:0*/ __Vfunc_is_amo_rmw__208__Vfuncout;
    __Vfunc_is_amo_rmw__208__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_amo_rmw__208__m;
    __Vfunc_is_amo_rmw__208__m = 0;
    IData/*31:0*/ __Vfunc_mem_size_log2__209__Vfuncout;
    __Vfunc_mem_size_log2__209__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_mem_size_log2__209__m;
    __Vfunc_mem_size_log2__209__m = 0;
    CData/*0:0*/ __Vfunc_is_load_mn__210__Vfuncout;
    __Vfunc_is_load_mn__210__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_load_mn__210__m;
    __Vfunc_is_load_mn__210__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_load__211__Vfuncout;
    __Vfunc_is_fp_load__211__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_load__211__m;
    __Vfunc_is_fp_load__211__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__212__Vfuncout;
    __Vfunc_is_any_store__212__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_any_store__212__m;
    __Vfunc_is_any_store__212__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__212____VlefCall_1__is_fp_store;
    __Vfunc_is_any_store__212____VlefCall_1__is_fp_store = 0;
    CData/*0:0*/ __Vfunc_is_any_store__212____VlefCall_0__is_store_mn;
    __Vfunc_is_any_store__212____VlefCall_0__is_store_mn = 0;
    CData/*0:0*/ __Vfunc_is_store_mn__213__Vfuncout;
    __Vfunc_is_store_mn__213__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_store_mn__213__m;
    __Vfunc_is_store_mn__213__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_store__214__Vfuncout;
    __Vfunc_is_fp_store__214__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_store__214__m;
    __Vfunc_is_fp_store__214__m = 0;
    IData/*31:0*/ __Vfunc_pmp_match__215__Vfuncout;
    __Vfunc_pmp_match__215__Vfuncout = 0;
    QData/*63:0*/ __Vfunc_pmp_match__215__pa;
    __Vfunc_pmp_match__215__pa = 0;
    IData/*31:0*/ __Vfunc_pmp_match__215__sz;
    __Vfunc_pmp_match__215__sz = 0;
    IData/*31:0*/ __Vfunc_pmp_match__215__nmatch;
    __Vfunc_pmp_match__215__nmatch = 0;
    QData/*63:0*/ __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo;
    __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0;
    QData/*63:0*/ __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__hi;
    __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__hi = 0;
    CData/*0:0*/ __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m;
    __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m = 0;
    IData/*31:0*/ __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg;
    __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg = 0;
    IData/*31:0*/ __Vfunc_pmp_match__215__first;
    __Vfunc_pmp_match__215__first = 0;
    IData/*31:0*/ __Vfunc_napot_lg__216__Vfuncout;
    __Vfunc_napot_lg__216__Vfuncout = 0;
    QData/*53:0*/ __Vfunc_napot_lg__216__a;
    __Vfunc_napot_lg__216__a = 0;
    IData/*31:0*/ __Vfunc_napot_lg__216__t;
    __Vfunc_napot_lg__216__t = 0;
    IData/*31:0*/ __Vtask_s__217__ent;
    __Vtask_s__217__ent = 0;
    CData/*0:0*/ __Vtask_s__217__ent_v;
    __Vtask_s__217__ent_v = 0;
    IData/*31:0*/ __Vtask_s__217__cfgr;
    __Vtask_s__217__cfgr = 0;
    CData/*0:0*/ __Vtask_s__217__cfg_v;
    __Vtask_s__217__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__217__ar;
    __Vtask_s__217__ar = 0;
    CData/*0:0*/ __Vtask_s__217__ar_v;
    __Vtask_s__217__ar_v = 0;
    CData/*1:0*/ __Vtask_s__217__mode;
    __Vtask_s__217__mode = 0;
    CData/*0:0*/ __Vtask_s__217__mode_v;
    __Vtask_s__217__mode_v = 0;
    IData/*31:0*/ __Vtask_s__217__nsz;
    __Vtask_s__217__nsz = 0;
    CData/*0:0*/ __Vtask_s__217__nsz_v;
    __Vtask_s__217__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__217__na4;
    __Vtask_s__217__na4 = 0;
    CData/*0:0*/ __Vtask_s__217__na4_v;
    __Vtask_s__217__na4_v = 0;
    CData/*1:0*/ __Vtask_s__217__b0;
    __Vtask_s__217__b0 = 0;
    CData/*1:0*/ __Vtask_s__217__hb;
    __Vtask_s__217__hb = 0;
    CData/*3:0*/ __Vtask_s__217__ps;
    __Vtask_s__217__ps = 0;
    CData/*2:0*/ __Vtask_s__217__pl;
    __Vtask_s__217__pl = 0;
    CData/*2:0*/ __Vtask_s__217__fc;
    __Vtask_s__217__fc = 0;
    CData/*1:0*/ __Vtask_s__217__sf;
    __Vtask_s__217__sf = 0;
    CData/*0:0*/ __Vfunc_any_active__219__Vfuncout;
    __Vfunc_any_active__219__Vfuncout = 0;
    IData/*31:0*/ __Vtask_s__220__ent;
    __Vtask_s__220__ent = 0;
    CData/*0:0*/ __Vtask_s__220__ent_v;
    __Vtask_s__220__ent_v = 0;
    IData/*31:0*/ __Vtask_s__220__cfgr;
    __Vtask_s__220__cfgr = 0;
    CData/*0:0*/ __Vtask_s__220__cfg_v;
    __Vtask_s__220__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__220__ar;
    __Vtask_s__220__ar = 0;
    CData/*0:0*/ __Vtask_s__220__ar_v;
    __Vtask_s__220__ar_v = 0;
    CData/*1:0*/ __Vtask_s__220__mode;
    __Vtask_s__220__mode = 0;
    CData/*0:0*/ __Vtask_s__220__mode_v;
    __Vtask_s__220__mode_v = 0;
    IData/*31:0*/ __Vtask_s__220__nsz;
    __Vtask_s__220__nsz = 0;
    CData/*0:0*/ __Vtask_s__220__nsz_v;
    __Vtask_s__220__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__220__na4;
    __Vtask_s__220__na4 = 0;
    CData/*0:0*/ __Vtask_s__220__na4_v;
    __Vtask_s__220__na4_v = 0;
    CData/*1:0*/ __Vtask_s__220__b0;
    __Vtask_s__220__b0 = 0;
    CData/*1:0*/ __Vtask_s__220__hb;
    __Vtask_s__220__hb = 0;
    CData/*3:0*/ __Vtask_s__220__ps;
    __Vtask_s__220__ps = 0;
    CData/*2:0*/ __Vtask_s__220__pl;
    __Vtask_s__220__pl = 0;
    CData/*2:0*/ __Vtask_s__220__fc;
    __Vtask_s__220__fc = 0;
    CData/*1:0*/ __Vtask_s__220__sf;
    __Vtask_s__220__sf = 0;
    CData/*0:0*/ __Vfunc_any_active__222__Vfuncout;
    __Vfunc_any_active__222__Vfuncout = 0;
    IData/*31:0*/ __Vtask_s__223__ent;
    __Vtask_s__223__ent = 0;
    CData/*0:0*/ __Vtask_s__223__ent_v;
    __Vtask_s__223__ent_v = 0;
    IData/*31:0*/ __Vtask_s__223__cfgr;
    __Vtask_s__223__cfgr = 0;
    CData/*0:0*/ __Vtask_s__223__cfg_v;
    __Vtask_s__223__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__223__ar;
    __Vtask_s__223__ar = 0;
    CData/*0:0*/ __Vtask_s__223__ar_v;
    __Vtask_s__223__ar_v = 0;
    CData/*1:0*/ __Vtask_s__223__mode;
    __Vtask_s__223__mode = 0;
    CData/*0:0*/ __Vtask_s__223__mode_v;
    __Vtask_s__223__mode_v = 0;
    IData/*31:0*/ __Vtask_s__223__nsz;
    __Vtask_s__223__nsz = 0;
    CData/*0:0*/ __Vtask_s__223__nsz_v;
    __Vtask_s__223__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__223__na4;
    __Vtask_s__223__na4 = 0;
    CData/*0:0*/ __Vtask_s__223__na4_v;
    __Vtask_s__223__na4_v = 0;
    CData/*1:0*/ __Vtask_s__223__b0;
    __Vtask_s__223__b0 = 0;
    CData/*1:0*/ __Vtask_s__223__hb;
    __Vtask_s__223__hb = 0;
    CData/*3:0*/ __Vtask_s__223__ps;
    __Vtask_s__223__ps = 0;
    CData/*2:0*/ __Vtask_s__223__pl;
    __Vtask_s__223__pl = 0;
    CData/*2:0*/ __Vtask_s__223__fc;
    __Vtask_s__223__fc = 0;
    CData/*1:0*/ __Vtask_s__223__sf;
    __Vtask_s__223__sf = 0;
    IData/*31:0*/ __Vtask_s__225__ent;
    __Vtask_s__225__ent = 0;
    CData/*0:0*/ __Vtask_s__225__ent_v;
    __Vtask_s__225__ent_v = 0;
    IData/*31:0*/ __Vtask_s__225__cfgr;
    __Vtask_s__225__cfgr = 0;
    CData/*0:0*/ __Vtask_s__225__cfg_v;
    __Vtask_s__225__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__225__ar;
    __Vtask_s__225__ar = 0;
    CData/*0:0*/ __Vtask_s__225__ar_v;
    __Vtask_s__225__ar_v = 0;
    CData/*1:0*/ __Vtask_s__225__mode;
    __Vtask_s__225__mode = 0;
    CData/*0:0*/ __Vtask_s__225__mode_v;
    __Vtask_s__225__mode_v = 0;
    IData/*31:0*/ __Vtask_s__225__nsz;
    __Vtask_s__225__nsz = 0;
    CData/*0:0*/ __Vtask_s__225__nsz_v;
    __Vtask_s__225__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__225__na4;
    __Vtask_s__225__na4 = 0;
    CData/*0:0*/ __Vtask_s__225__na4_v;
    __Vtask_s__225__na4_v = 0;
    CData/*1:0*/ __Vtask_s__225__b0;
    __Vtask_s__225__b0 = 0;
    CData/*1:0*/ __Vtask_s__225__hb;
    __Vtask_s__225__hb = 0;
    CData/*3:0*/ __Vtask_s__225__ps;
    __Vtask_s__225__ps = 0;
    CData/*2:0*/ __Vtask_s__225__pl;
    __Vtask_s__225__pl = 0;
    CData/*2:0*/ __Vtask_s__225__fc;
    __Vtask_s__225__fc = 0;
    CData/*1:0*/ __Vtask_s__225__sf;
    __Vtask_s__225__sf = 0;
    IData/*31:0*/ __Vtask_s__227__ent;
    __Vtask_s__227__ent = 0;
    CData/*0:0*/ __Vtask_s__227__ent_v;
    __Vtask_s__227__ent_v = 0;
    IData/*31:0*/ __Vtask_s__227__cfgr;
    __Vtask_s__227__cfgr = 0;
    CData/*0:0*/ __Vtask_s__227__cfg_v;
    __Vtask_s__227__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__227__ar;
    __Vtask_s__227__ar = 0;
    CData/*0:0*/ __Vtask_s__227__ar_v;
    __Vtask_s__227__ar_v = 0;
    CData/*1:0*/ __Vtask_s__227__mode;
    __Vtask_s__227__mode = 0;
    CData/*0:0*/ __Vtask_s__227__mode_v;
    __Vtask_s__227__mode_v = 0;
    IData/*31:0*/ __Vtask_s__227__nsz;
    __Vtask_s__227__nsz = 0;
    CData/*0:0*/ __Vtask_s__227__nsz_v;
    __Vtask_s__227__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__227__na4;
    __Vtask_s__227__na4 = 0;
    CData/*0:0*/ __Vtask_s__227__na4_v;
    __Vtask_s__227__na4_v = 0;
    CData/*1:0*/ __Vtask_s__227__b0;
    __Vtask_s__227__b0 = 0;
    CData/*1:0*/ __Vtask_s__227__hb;
    __Vtask_s__227__hb = 0;
    CData/*3:0*/ __Vtask_s__227__ps;
    __Vtask_s__227__ps = 0;
    CData/*2:0*/ __Vtask_s__227__pl;
    __Vtask_s__227__pl = 0;
    CData/*2:0*/ __Vtask_s__227__fc;
    __Vtask_s__227__fc = 0;
    CData/*1:0*/ __Vtask_s__227__sf;
    __Vtask_s__227__sf = 0;
    IData/*31:0*/ __Vtask_s__229__ent;
    __Vtask_s__229__ent = 0;
    CData/*0:0*/ __Vtask_s__229__ent_v;
    __Vtask_s__229__ent_v = 0;
    IData/*31:0*/ __Vtask_s__229__cfgr;
    __Vtask_s__229__cfgr = 0;
    CData/*0:0*/ __Vtask_s__229__cfg_v;
    __Vtask_s__229__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__229__ar;
    __Vtask_s__229__ar = 0;
    CData/*0:0*/ __Vtask_s__229__ar_v;
    __Vtask_s__229__ar_v = 0;
    CData/*1:0*/ __Vtask_s__229__mode;
    __Vtask_s__229__mode = 0;
    CData/*0:0*/ __Vtask_s__229__mode_v;
    __Vtask_s__229__mode_v = 0;
    IData/*31:0*/ __Vtask_s__229__nsz;
    __Vtask_s__229__nsz = 0;
    CData/*0:0*/ __Vtask_s__229__nsz_v;
    __Vtask_s__229__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__229__na4;
    __Vtask_s__229__na4 = 0;
    CData/*0:0*/ __Vtask_s__229__na4_v;
    __Vtask_s__229__na4_v = 0;
    CData/*1:0*/ __Vtask_s__229__b0;
    __Vtask_s__229__b0 = 0;
    CData/*1:0*/ __Vtask_s__229__hb;
    __Vtask_s__229__hb = 0;
    CData/*3:0*/ __Vtask_s__229__ps;
    __Vtask_s__229__ps = 0;
    CData/*2:0*/ __Vtask_s__229__pl;
    __Vtask_s__229__pl = 0;
    CData/*2:0*/ __Vtask_s__229__fc;
    __Vtask_s__229__fc = 0;
    CData/*1:0*/ __Vtask_s__229__sf;
    __Vtask_s__229__sf = 0;
    IData/*31:0*/ __Vtask_s__231__ent;
    __Vtask_s__231__ent = 0;
    CData/*0:0*/ __Vtask_s__231__ent_v;
    __Vtask_s__231__ent_v = 0;
    IData/*31:0*/ __Vtask_s__231__cfgr;
    __Vtask_s__231__cfgr = 0;
    CData/*0:0*/ __Vtask_s__231__cfg_v;
    __Vtask_s__231__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__231__ar;
    __Vtask_s__231__ar = 0;
    CData/*0:0*/ __Vtask_s__231__ar_v;
    __Vtask_s__231__ar_v = 0;
    CData/*1:0*/ __Vtask_s__231__mode;
    __Vtask_s__231__mode = 0;
    CData/*0:0*/ __Vtask_s__231__mode_v;
    __Vtask_s__231__mode_v = 0;
    IData/*31:0*/ __Vtask_s__231__nsz;
    __Vtask_s__231__nsz = 0;
    CData/*0:0*/ __Vtask_s__231__nsz_v;
    __Vtask_s__231__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__231__na4;
    __Vtask_s__231__na4 = 0;
    CData/*0:0*/ __Vtask_s__231__na4_v;
    __Vtask_s__231__na4_v = 0;
    CData/*1:0*/ __Vtask_s__231__b0;
    __Vtask_s__231__b0 = 0;
    CData/*1:0*/ __Vtask_s__231__hb;
    __Vtask_s__231__hb = 0;
    CData/*3:0*/ __Vtask_s__231__ps;
    __Vtask_s__231__ps = 0;
    CData/*2:0*/ __Vtask_s__231__pl;
    __Vtask_s__231__pl = 0;
    CData/*2:0*/ __Vtask_s__231__fc;
    __Vtask_s__231__fc = 0;
    CData/*1:0*/ __Vtask_s__231__sf;
    __Vtask_s__231__sf = 0;
    IData/*31:0*/ __Vtask_s__233__ent;
    __Vtask_s__233__ent = 0;
    CData/*0:0*/ __Vtask_s__233__ent_v;
    __Vtask_s__233__ent_v = 0;
    IData/*31:0*/ __Vtask_s__233__cfgr;
    __Vtask_s__233__cfgr = 0;
    CData/*0:0*/ __Vtask_s__233__cfg_v;
    __Vtask_s__233__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__233__ar;
    __Vtask_s__233__ar = 0;
    CData/*0:0*/ __Vtask_s__233__ar_v;
    __Vtask_s__233__ar_v = 0;
    CData/*1:0*/ __Vtask_s__233__mode;
    __Vtask_s__233__mode = 0;
    CData/*0:0*/ __Vtask_s__233__mode_v;
    __Vtask_s__233__mode_v = 0;
    IData/*31:0*/ __Vtask_s__233__nsz;
    __Vtask_s__233__nsz = 0;
    CData/*0:0*/ __Vtask_s__233__nsz_v;
    __Vtask_s__233__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__233__na4;
    __Vtask_s__233__na4 = 0;
    CData/*0:0*/ __Vtask_s__233__na4_v;
    __Vtask_s__233__na4_v = 0;
    CData/*1:0*/ __Vtask_s__233__b0;
    __Vtask_s__233__b0 = 0;
    CData/*1:0*/ __Vtask_s__233__hb;
    __Vtask_s__233__hb = 0;
    CData/*3:0*/ __Vtask_s__233__ps;
    __Vtask_s__233__ps = 0;
    CData/*2:0*/ __Vtask_s__233__pl;
    __Vtask_s__233__pl = 0;
    CData/*2:0*/ __Vtask_s__233__fc;
    __Vtask_s__233__fc = 0;
    CData/*1:0*/ __Vtask_s__233__sf;
    __Vtask_s__233__sf = 0;
    IData/*31:0*/ __Vtask_s__235__ent;
    __Vtask_s__235__ent = 0;
    CData/*0:0*/ __Vtask_s__235__ent_v;
    __Vtask_s__235__ent_v = 0;
    IData/*31:0*/ __Vtask_s__235__cfgr;
    __Vtask_s__235__cfgr = 0;
    CData/*0:0*/ __Vtask_s__235__cfg_v;
    __Vtask_s__235__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__235__ar;
    __Vtask_s__235__ar = 0;
    CData/*0:0*/ __Vtask_s__235__ar_v;
    __Vtask_s__235__ar_v = 0;
    CData/*1:0*/ __Vtask_s__235__mode;
    __Vtask_s__235__mode = 0;
    CData/*0:0*/ __Vtask_s__235__mode_v;
    __Vtask_s__235__mode_v = 0;
    IData/*31:0*/ __Vtask_s__235__nsz;
    __Vtask_s__235__nsz = 0;
    CData/*0:0*/ __Vtask_s__235__nsz_v;
    __Vtask_s__235__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__235__na4;
    __Vtask_s__235__na4 = 0;
    CData/*0:0*/ __Vtask_s__235__na4_v;
    __Vtask_s__235__na4_v = 0;
    CData/*1:0*/ __Vtask_s__235__b0;
    __Vtask_s__235__b0 = 0;
    CData/*1:0*/ __Vtask_s__235__hb;
    __Vtask_s__235__hb = 0;
    CData/*3:0*/ __Vtask_s__235__ps;
    __Vtask_s__235__ps = 0;
    CData/*2:0*/ __Vtask_s__235__pl;
    __Vtask_s__235__pl = 0;
    CData/*2:0*/ __Vtask_s__235__fc;
    __Vtask_s__235__fc = 0;
    CData/*1:0*/ __Vtask_s__235__sf;
    __Vtask_s__235__sf = 0;
    CData/*0:0*/ __Vfunc_is_lr__237__Vfuncout;
    __Vfunc_is_lr__237__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_lr__237__m;
    __Vfunc_is_lr__237__m = 0;
    IData/*31:0*/ __Vtask_dev_note__238__d;
    __Vtask_dev_note__238__d = 0;
    IData/*31:0*/ __Vtask_s__239__ent;
    __Vtask_s__239__ent = 0;
    CData/*0:0*/ __Vtask_s__239__ent_v;
    __Vtask_s__239__ent_v = 0;
    IData/*31:0*/ __Vtask_s__239__cfgr;
    __Vtask_s__239__cfgr = 0;
    CData/*0:0*/ __Vtask_s__239__cfg_v;
    __Vtask_s__239__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__239__ar;
    __Vtask_s__239__ar = 0;
    CData/*0:0*/ __Vtask_s__239__ar_v;
    __Vtask_s__239__ar_v = 0;
    CData/*1:0*/ __Vtask_s__239__mode;
    __Vtask_s__239__mode = 0;
    CData/*0:0*/ __Vtask_s__239__mode_v;
    __Vtask_s__239__mode_v = 0;
    IData/*31:0*/ __Vtask_s__239__nsz;
    __Vtask_s__239__nsz = 0;
    CData/*0:0*/ __Vtask_s__239__nsz_v;
    __Vtask_s__239__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__239__na4;
    __Vtask_s__239__na4 = 0;
    CData/*0:0*/ __Vtask_s__239__na4_v;
    __Vtask_s__239__na4_v = 0;
    CData/*1:0*/ __Vtask_s__239__b0;
    __Vtask_s__239__b0 = 0;
    CData/*1:0*/ __Vtask_s__239__hb;
    __Vtask_s__239__hb = 0;
    CData/*3:0*/ __Vtask_s__239__ps;
    __Vtask_s__239__ps = 0;
    CData/*2:0*/ __Vtask_s__239__pl;
    __Vtask_s__239__pl = 0;
    CData/*2:0*/ __Vtask_s__239__fc;
    __Vtask_s__239__fc = 0;
    CData/*1:0*/ __Vtask_s__239__sf;
    __Vtask_s__239__sf = 0;
    CData/*0:0*/ __Vfunc_is_sc__241__Vfuncout;
    __Vfunc_is_sc__241__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_sc__241__m;
    __Vfunc_is_sc__241__m = 0;
    IData/*31:0*/ __Vtask_s__242__ent;
    __Vtask_s__242__ent = 0;
    CData/*0:0*/ __Vtask_s__242__ent_v;
    __Vtask_s__242__ent_v = 0;
    IData/*31:0*/ __Vtask_s__242__cfgr;
    __Vtask_s__242__cfgr = 0;
    CData/*0:0*/ __Vtask_s__242__cfg_v;
    __Vtask_s__242__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__242__ar;
    __Vtask_s__242__ar = 0;
    CData/*0:0*/ __Vtask_s__242__ar_v;
    __Vtask_s__242__ar_v = 0;
    CData/*1:0*/ __Vtask_s__242__mode;
    __Vtask_s__242__mode = 0;
    CData/*0:0*/ __Vtask_s__242__mode_v;
    __Vtask_s__242__mode_v = 0;
    IData/*31:0*/ __Vtask_s__242__nsz;
    __Vtask_s__242__nsz = 0;
    CData/*0:0*/ __Vtask_s__242__nsz_v;
    __Vtask_s__242__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__242__na4;
    __Vtask_s__242__na4 = 0;
    CData/*0:0*/ __Vtask_s__242__na4_v;
    __Vtask_s__242__na4_v = 0;
    CData/*1:0*/ __Vtask_s__242__b0;
    __Vtask_s__242__b0 = 0;
    CData/*1:0*/ __Vtask_s__242__hb;
    __Vtask_s__242__hb = 0;
    CData/*3:0*/ __Vtask_s__242__ps;
    __Vtask_s__242__ps = 0;
    CData/*2:0*/ __Vtask_s__242__pl;
    __Vtask_s__242__pl = 0;
    CData/*2:0*/ __Vtask_s__242__fc;
    __Vtask_s__242__fc = 0;
    CData/*1:0*/ __Vtask_s__242__sf;
    __Vtask_s__242__sf = 0;
    CData/*0:0*/ __Vfunc_is_amo_rmw__244__Vfuncout;
    __Vfunc_is_amo_rmw__244__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_amo_rmw__244__m;
    __Vfunc_is_amo_rmw__244__m = 0;
    IData/*31:0*/ __Vtask_s__245__ent;
    __Vtask_s__245__ent = 0;
    CData/*0:0*/ __Vtask_s__245__ent_v;
    __Vtask_s__245__ent_v = 0;
    IData/*31:0*/ __Vtask_s__245__cfgr;
    __Vtask_s__245__cfgr = 0;
    CData/*0:0*/ __Vtask_s__245__cfg_v;
    __Vtask_s__245__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__245__ar;
    __Vtask_s__245__ar = 0;
    CData/*0:0*/ __Vtask_s__245__ar_v;
    __Vtask_s__245__ar_v = 0;
    CData/*1:0*/ __Vtask_s__245__mode;
    __Vtask_s__245__mode = 0;
    CData/*0:0*/ __Vtask_s__245__mode_v;
    __Vtask_s__245__mode_v = 0;
    IData/*31:0*/ __Vtask_s__245__nsz;
    __Vtask_s__245__nsz = 0;
    CData/*0:0*/ __Vtask_s__245__nsz_v;
    __Vtask_s__245__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__245__na4;
    __Vtask_s__245__na4 = 0;
    CData/*0:0*/ __Vtask_s__245__na4_v;
    __Vtask_s__245__na4_v = 0;
    CData/*1:0*/ __Vtask_s__245__b0;
    __Vtask_s__245__b0 = 0;
    CData/*1:0*/ __Vtask_s__245__hb;
    __Vtask_s__245__hb = 0;
    CData/*3:0*/ __Vtask_s__245__ps;
    __Vtask_s__245__ps = 0;
    CData/*2:0*/ __Vtask_s__245__pl;
    __Vtask_s__245__pl = 0;
    CData/*2:0*/ __Vtask_s__245__fc;
    __Vtask_s__245__fc = 0;
    CData/*1:0*/ __Vtask_s__245__sf;
    __Vtask_s__245__sf = 0;
    IData/*31:0*/ __Vtask_s__247__ent;
    __Vtask_s__247__ent = 0;
    CData/*0:0*/ __Vtask_s__247__ent_v;
    __Vtask_s__247__ent_v = 0;
    IData/*31:0*/ __Vtask_s__247__cfgr;
    __Vtask_s__247__cfgr = 0;
    CData/*0:0*/ __Vtask_s__247__cfg_v;
    __Vtask_s__247__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__247__ar;
    __Vtask_s__247__ar = 0;
    CData/*0:0*/ __Vtask_s__247__ar_v;
    __Vtask_s__247__ar_v = 0;
    CData/*1:0*/ __Vtask_s__247__mode;
    __Vtask_s__247__mode = 0;
    CData/*0:0*/ __Vtask_s__247__mode_v;
    __Vtask_s__247__mode_v = 0;
    IData/*31:0*/ __Vtask_s__247__nsz;
    __Vtask_s__247__nsz = 0;
    CData/*0:0*/ __Vtask_s__247__nsz_v;
    __Vtask_s__247__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__247__na4;
    __Vtask_s__247__na4 = 0;
    CData/*0:0*/ __Vtask_s__247__na4_v;
    __Vtask_s__247__na4_v = 0;
    CData/*1:0*/ __Vtask_s__247__b0;
    __Vtask_s__247__b0 = 0;
    CData/*1:0*/ __Vtask_s__247__hb;
    __Vtask_s__247__hb = 0;
    CData/*3:0*/ __Vtask_s__247__ps;
    __Vtask_s__247__ps = 0;
    CData/*2:0*/ __Vtask_s__247__pl;
    __Vtask_s__247__pl = 0;
    CData/*2:0*/ __Vtask_s__247__fc;
    __Vtask_s__247__fc = 0;
    CData/*1:0*/ __Vtask_s__247__sf;
    __Vtask_s__247__sf = 0;
    CData/*0:0*/ __Vfunc_is_sc__249__Vfuncout;
    __Vfunc_is_sc__249__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_sc__249__m;
    __Vfunc_is_sc__249__m = 0;
    CData/*0:0*/ __Vfunc_is_amo_rmw__250__Vfuncout;
    __Vfunc_is_amo_rmw__250__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_amo_rmw__250__m;
    __Vfunc_is_amo_rmw__250__m = 0;
    IData/*31:0*/ __Vtask_s__251__ent;
    __Vtask_s__251__ent = 0;
    CData/*0:0*/ __Vtask_s__251__ent_v;
    __Vtask_s__251__ent_v = 0;
    IData/*31:0*/ __Vtask_s__251__cfgr;
    __Vtask_s__251__cfgr = 0;
    CData/*0:0*/ __Vtask_s__251__cfg_v;
    __Vtask_s__251__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__251__ar;
    __Vtask_s__251__ar = 0;
    CData/*0:0*/ __Vtask_s__251__ar_v;
    __Vtask_s__251__ar_v = 0;
    CData/*1:0*/ __Vtask_s__251__mode;
    __Vtask_s__251__mode = 0;
    CData/*0:0*/ __Vtask_s__251__mode_v;
    __Vtask_s__251__mode_v = 0;
    IData/*31:0*/ __Vtask_s__251__nsz;
    __Vtask_s__251__nsz = 0;
    CData/*0:0*/ __Vtask_s__251__nsz_v;
    __Vtask_s__251__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__251__na4;
    __Vtask_s__251__na4 = 0;
    CData/*0:0*/ __Vtask_s__251__na4_v;
    __Vtask_s__251__na4_v = 0;
    CData/*1:0*/ __Vtask_s__251__b0;
    __Vtask_s__251__b0 = 0;
    CData/*1:0*/ __Vtask_s__251__hb;
    __Vtask_s__251__hb = 0;
    CData/*3:0*/ __Vtask_s__251__ps;
    __Vtask_s__251__ps = 0;
    CData/*2:0*/ __Vtask_s__251__pl;
    __Vtask_s__251__pl = 0;
    CData/*2:0*/ __Vtask_s__251__fc;
    __Vtask_s__251__fc = 0;
    CData/*1:0*/ __Vtask_s__251__sf;
    __Vtask_s__251__sf = 0;
    VlWide<22>/*690:0*/ __Vtask_fault_order__253__t;
    VL_ZERO_W(691, __Vtask_fault_order__253__t);
    IData/*31:0*/ __Vtask_fault_order__253____VlefCall_0__mem_size_log2;
    __Vtask_fault_order__253____VlefCall_0__mem_size_log2 = 0;
    CData/*0:0*/ __Vtask_fault_order__253__mis;
    __Vtask_fault_order__253__mis = 0;
    CData/*0:0*/ __Vtask_fault_order__253__page;
    __Vtask_fault_order__253__page = 0;
    CData/*0:0*/ __Vtask_fault_order__253__acc;
    __Vtask_fault_order__253__acc = 0;
    CData/*0:0*/ __Vtask_fault_order__253__pmpd;
    __Vtask_fault_order__253__pmpd = 0;
    CData/*0:0*/ __Vtask_fault_order__253__mmapd;
    __Vtask_fault_order__253__mmapd = 0;
    CData/*1:0*/ __Vtask_fault_order__253__sf;
    __Vtask_fault_order__253__sf = 0;
    CData/*7:0*/ __Vtask_fault_order__253__hook;
    __Vtask_fault_order__253__hook = 0;
    IData/*31:0*/ __Vtask_fault_order__253__sz;
    __Vtask_fault_order__253__sz = 0;
    IData/*31:0*/ __Vfunc_mem_size_log2__254__Vfuncout;
    __Vfunc_mem_size_log2__254__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_mem_size_log2__254__m;
    __Vfunc_mem_size_log2__254__m = 0;
    IData/*31:0*/ __Vtask_s__255__ent;
    __Vtask_s__255__ent = 0;
    CData/*0:0*/ __Vtask_s__255__ent_v;
    __Vtask_s__255__ent_v = 0;
    IData/*31:0*/ __Vtask_s__255__cfgr;
    __Vtask_s__255__cfgr = 0;
    CData/*0:0*/ __Vtask_s__255__cfg_v;
    __Vtask_s__255__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__255__ar;
    __Vtask_s__255__ar = 0;
    CData/*0:0*/ __Vtask_s__255__ar_v;
    __Vtask_s__255__ar_v = 0;
    CData/*1:0*/ __Vtask_s__255__mode;
    __Vtask_s__255__mode = 0;
    CData/*0:0*/ __Vtask_s__255__mode_v;
    __Vtask_s__255__mode_v = 0;
    IData/*31:0*/ __Vtask_s__255__nsz;
    __Vtask_s__255__nsz = 0;
    CData/*0:0*/ __Vtask_s__255__nsz_v;
    __Vtask_s__255__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__255__na4;
    __Vtask_s__255__na4 = 0;
    CData/*0:0*/ __Vtask_s__255__na4_v;
    __Vtask_s__255__na4_v = 0;
    CData/*1:0*/ __Vtask_s__255__b0;
    __Vtask_s__255__b0 = 0;
    CData/*1:0*/ __Vtask_s__255__hb;
    __Vtask_s__255__hb = 0;
    CData/*3:0*/ __Vtask_s__255__ps;
    __Vtask_s__255__ps = 0;
    CData/*2:0*/ __Vtask_s__255__pl;
    __Vtask_s__255__pl = 0;
    CData/*2:0*/ __Vtask_s__255__fc;
    __Vtask_s__255__fc = 0;
    CData/*1:0*/ __Vtask_s__255__sf;
    __Vtask_s__255__sf = 0;
    IData/*31:0*/ __Vtask_s__257__ent;
    __Vtask_s__257__ent = 0;
    CData/*0:0*/ __Vtask_s__257__ent_v;
    __Vtask_s__257__ent_v = 0;
    IData/*31:0*/ __Vtask_s__257__cfgr;
    __Vtask_s__257__cfgr = 0;
    CData/*0:0*/ __Vtask_s__257__cfg_v;
    __Vtask_s__257__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__257__ar;
    __Vtask_s__257__ar = 0;
    CData/*0:0*/ __Vtask_s__257__ar_v;
    __Vtask_s__257__ar_v = 0;
    CData/*1:0*/ __Vtask_s__257__mode;
    __Vtask_s__257__mode = 0;
    CData/*0:0*/ __Vtask_s__257__mode_v;
    __Vtask_s__257__mode_v = 0;
    IData/*31:0*/ __Vtask_s__257__nsz;
    __Vtask_s__257__nsz = 0;
    CData/*0:0*/ __Vtask_s__257__nsz_v;
    __Vtask_s__257__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__257__na4;
    __Vtask_s__257__na4 = 0;
    CData/*0:0*/ __Vtask_s__257__na4_v;
    __Vtask_s__257__na4_v = 0;
    CData/*1:0*/ __Vtask_s__257__b0;
    __Vtask_s__257__b0 = 0;
    CData/*1:0*/ __Vtask_s__257__hb;
    __Vtask_s__257__hb = 0;
    CData/*3:0*/ __Vtask_s__257__ps;
    __Vtask_s__257__ps = 0;
    CData/*2:0*/ __Vtask_s__257__pl;
    __Vtask_s__257__pl = 0;
    CData/*2:0*/ __Vtask_s__257__fc;
    __Vtask_s__257__fc = 0;
    CData/*1:0*/ __Vtask_s__257__sf;
    __Vtask_s__257__sf = 0;
    IData/*31:0*/ __Vtask_s__259__ent;
    __Vtask_s__259__ent = 0;
    CData/*0:0*/ __Vtask_s__259__ent_v;
    __Vtask_s__259__ent_v = 0;
    IData/*31:0*/ __Vtask_s__259__cfgr;
    __Vtask_s__259__cfgr = 0;
    CData/*0:0*/ __Vtask_s__259__cfg_v;
    __Vtask_s__259__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__259__ar;
    __Vtask_s__259__ar = 0;
    CData/*0:0*/ __Vtask_s__259__ar_v;
    __Vtask_s__259__ar_v = 0;
    CData/*1:0*/ __Vtask_s__259__mode;
    __Vtask_s__259__mode = 0;
    CData/*0:0*/ __Vtask_s__259__mode_v;
    __Vtask_s__259__mode_v = 0;
    IData/*31:0*/ __Vtask_s__259__nsz;
    __Vtask_s__259__nsz = 0;
    CData/*0:0*/ __Vtask_s__259__nsz_v;
    __Vtask_s__259__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__259__na4;
    __Vtask_s__259__na4 = 0;
    CData/*0:0*/ __Vtask_s__259__na4_v;
    __Vtask_s__259__na4_v = 0;
    CData/*1:0*/ __Vtask_s__259__b0;
    __Vtask_s__259__b0 = 0;
    CData/*1:0*/ __Vtask_s__259__hb;
    __Vtask_s__259__hb = 0;
    CData/*3:0*/ __Vtask_s__259__ps;
    __Vtask_s__259__ps = 0;
    CData/*2:0*/ __Vtask_s__259__pl;
    __Vtask_s__259__pl = 0;
    CData/*2:0*/ __Vtask_s__259__fc;
    __Vtask_s__259__fc = 0;
    CData/*1:0*/ __Vtask_s__259__sf;
    __Vtask_s__259__sf = 0;
    IData/*31:0*/ __Vtask_s__261__ent;
    __Vtask_s__261__ent = 0;
    CData/*0:0*/ __Vtask_s__261__ent_v;
    __Vtask_s__261__ent_v = 0;
    IData/*31:0*/ __Vtask_s__261__cfgr;
    __Vtask_s__261__cfgr = 0;
    CData/*0:0*/ __Vtask_s__261__cfg_v;
    __Vtask_s__261__cfg_v = 0;
    IData/*31:0*/ __Vtask_s__261__ar;
    __Vtask_s__261__ar = 0;
    CData/*0:0*/ __Vtask_s__261__ar_v;
    __Vtask_s__261__ar_v = 0;
    CData/*1:0*/ __Vtask_s__261__mode;
    __Vtask_s__261__mode = 0;
    CData/*0:0*/ __Vtask_s__261__mode_v;
    __Vtask_s__261__mode_v = 0;
    IData/*31:0*/ __Vtask_s__261__nsz;
    __Vtask_s__261__nsz = 0;
    CData/*0:0*/ __Vtask_s__261__nsz_v;
    __Vtask_s__261__nsz_v = 0;
    CData/*1:0*/ __Vtask_s__261__na4;
    __Vtask_s__261__na4 = 0;
    CData/*0:0*/ __Vtask_s__261__na4_v;
    __Vtask_s__261__na4_v = 0;
    CData/*1:0*/ __Vtask_s__261__b0;
    __Vtask_s__261__b0 = 0;
    CData/*1:0*/ __Vtask_s__261__hb;
    __Vtask_s__261__hb = 0;
    CData/*3:0*/ __Vtask_s__261__ps;
    __Vtask_s__261__ps = 0;
    CData/*2:0*/ __Vtask_s__261__pl;
    __Vtask_s__261__pl = 0;
    CData/*2:0*/ __Vtask_s__261__fc;
    __Vtask_s__261__fc = 0;
    CData/*1:0*/ __Vtask_s__261__sf;
    __Vtask_s__261__sf = 0;
    VlWide<18>/*575:0*/ __Vtemp_1;
    std::string __Vtemp_2;
    std::string __Vtemp_4;
    std::string __Vtemp_5;
    std::string __Vtemp_7;
    std::string __Vtemp_9;
    std::string __Vtemp_11;
    std::string __Vtemp_13;
    std::string __Vtemp_15;
    IData/*31:0*/ __Vtemp_16;
    IData/*31:0*/ __VExpandSel_Lsb_1;
    IData/*31:0*/ __VExpandSel_Lsb_2;
    IData/*31:0*/ __VExpandSel_Lsb_3;
    IData/*31:0*/ __VExpandSel_WordIdx_8;
    IData/*31:0*/ __VExpandSel_LoShift_8;
    CData/*0:0*/ __VExpandSel_Aligned_8;
    IData/*31:0*/ __VExpandSel_HiShift_8;
    IData/*31:0*/ __VExpandSel_HiMask_8;
    IData/*31:0*/ __VExpandSel_Lsb_9;
    IData/*31:0*/ __VExpandSel_Lsb_10;
    IData/*31:0*/ __VExpandSel_Lsb_11;
    IData/*31:0*/ __VExpandSel_Lsb_12;
    IData/*31:0*/ __VExpandSel_Lsb_13;
    IData/*31:0*/ __VExpandSel_Lsb_14;
    IData/*31:0*/ __VExpandSel_Lsb_15;
    IData/*31:0*/ __VExpandSel_Lsb_16;
    IData/*31:0*/ __VExpandSel_Lsb_17;
    IData/*31:0*/ __VExpandSel_Lsb_18;
    IData/*31:0*/ __VExpandSel_Lsb_19;
    IData/*31:0*/ __VExpandSel_Lsb_20;
    IData/*31:0*/ __VExpandSel_Lsb_21;
    IData/*31:0*/ __VExpandSel_Lsb_22;
    IData/*31:0*/ __VExpandSel_Lsb_23;
    IData/*31:0*/ __VExpandSel_Lsb_24;
    // Body
    if ((8U & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_rstgen_main__DOT__i_rstgen_bypass__DOT__synch_regs_q))) {
        vlSelfRef.__PVT__unnamedblk5__DOT__c[0U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[0U];
        vlSelfRef.__PVT__unnamedblk5__DOT__c[1U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[1U];
        vlSelfRef.__PVT__unnamedblk5__DOT__c[2U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[2U];
        vlSelfRef.__PVT__unnamedblk5__DOT__c[3U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[3U];
        vlSelfRef.__PVT__unnamedblk5__DOT__c[4U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[4U];
        vlSelfRef.__PVT__unnamedblk5__DOT__c[5U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[5U];
        vlSelfRef.__PVT__unnamedblk5__DOT__c[6U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[6U];
        vlSelfRef.__PVT__unnamedblk5__DOT__c[7U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[7U];
        vlSelfRef.__PVT__unnamedblk5__DOT__c[8U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[8U];
        vlSelfRef.__PVT__unnamedblk5__DOT__c[9U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[9U];
        if (vlSelfRef.__PVT__wr_cfg_v) {
            vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__e = 0U;
            while (VL_GTS_III(32, 8U, vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__e)) {
                vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__k 
                    = (vlSelfRef.__PVT__wr_cfg_base 
                       + vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__e);
                vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__nv 
                    = (0x000000ffU & (IData)((vlSelfRef.__PVT__wr_cfg_val 
                                              >> (0x0000003fU 
                                                  & VL_MULS_III(32, (IData)(8U), vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__e)))));
                vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__pv 
                    = (0x000000ffU & (((0U == (0x0000001fU 
                                               & (vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__k 
                                                  << 3U)))
                                        ? 0U : (vlSelfRef.__PVT__pre_cfg
                                                [(((IData)(7U) 
                                                   + 
                                                   (0x0000007fU 
                                                    & (vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__k 
                                                       << 3U))) 
                                                  >> 5U)] 
                                                << 
                                                ((IData)(0x00000020U) 
                                                 - 
                                                 (0x0000001fU 
                                                  & (vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__k 
                                                     << 3U))))) 
                                      | (vlSelfRef.__PVT__pre_cfg
                                         [(3U & (vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__k 
                                                 >> 2U))] 
                                         >> (0x0000001fU 
                                             & (vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__k 
                                                << 3U)))));
                __VExpandSel_Lsb_1 = ((IData)(0x00000363U) 
                                      + (0x0000007fU 
                                         & (vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__k 
                                            << 3U)));
                vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__qv 
                    = (0x000000ffU & (((0U == (0x0000001fU 
                                               & __VExpandSel_Lsb_1))
                                        ? 0U : (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                                                [(((IData)(7U) 
                                                   + __VExpandSel_Lsb_1) 
                                                  >> 5U)] 
                                                << 
                                                ((IData)(0x00000020U) 
                                                 - 
                                                 (0x0000001fU 
                                                  & __VExpandSel_Lsb_1)))) 
                                      | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                                         [(__VExpandSel_Lsb_1 
                                           >> 5U)] 
                                         >> (0x0000001fU 
                                             & __VExpandSel_Lsb_1))));
                if ((8U > vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__k)) {
                    if ((2U == (3U & ((IData)(vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__nv) 
                                      >> 3U)))) {
                        __Vtask_s__1__sf = 3U;
                        __Vtask_s__1__fc = 4U;
                        __Vtask_s__1__pl = 5U;
                        __Vtask_s__1__ps = 0x0cU;
                        __Vtask_s__1__hb = 2U;
                        __Vtask_s__1__b0 = 3U;
                        __Vtask_s__1__na4_v = 1U;
                        __Vtask_s__1__na4 = (1U | (
                                                   ((3U 
                                                     & ((IData)(vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__qv) 
                                                        >> 3U)) 
                                                    == 
                                                    (3U 
                                                     & ((IData)(vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__pv) 
                                                        >> 3U))) 
                                                   << 1U));
                        __Vtask_s__1__nsz_v = 0U;
                        __Vtask_s__1__nsz = 0U;
                        __Vtask_s__1__mode_v = 0U;
                        __Vtask_s__1__mode = 0U;
                        __Vtask_s__1__ar_v = 0U;
                        __Vtask_s__1__ar = 0U;
                        __Vtask_s__1__cfg_v = 0U;
                        __Vtask_s__1__cfgr = 0U;
                        __Vtask_s__1__ent_v = 0U;
                        __Vtask_s__1__ent = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__1__ent, (IData)(__Vtask_s__1__ent_v), __Vtask_s__1__cfgr, (IData)(__Vtask_s__1__cfg_v), __Vtask_s__1__ar, (IData)(__Vtask_s__1__ar_v), __Vtask_s__1__mode, (IData)(__Vtask_s__1__mode_v), __Vtask_s__1__nsz, (IData)(__Vtask_s__1__nsz_v), __Vtask_s__1__na4, (IData)(__Vtask_s__1__na4_v), __Vtask_s__1__b0, (IData)(__Vtask_s__1__hb), __Vtask_s__1__ps, (IData)(__Vtask_s__1__pl), __Vtask_s__1__fc, (IData)(__Vtask_s__1__sf));
                    }
                    if (((((IData)(vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__pv) 
                           >> 7U) & ((IData)(vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__nv) 
                                     != (IData)(vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__pv))) 
                         & ((IData)(vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__qv) 
                            == (IData)(vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__pv)))) {
                        __Vtask_s__3__sf = 3U;
                        __Vtask_s__3__fc = 4U;
                        __Vtask_s__3__pl = 2U;
                        __Vtask_s__3__ps = 0x0cU;
                        __Vtask_s__3__hb = 2U;
                        __Vtask_s__3__b0 = 3U;
                        __Vtask_s__3__na4_v = 0U;
                        __Vtask_s__3__na4 = 0U;
                        __Vtask_s__3__nsz_v = 0U;
                        __Vtask_s__3__nsz = 0U;
                        __Vtask_s__3__mode_v = 0U;
                        __Vtask_s__3__mode = 0U;
                        __Vtask_s__3__ar_v = 0U;
                        __Vtask_s__3__ar = 0U;
                        __Vtask_s__3__cfg_v = 0U;
                        __Vtask_s__3__cfgr = 0U;
                        __Vtask_s__3__ent_v = 0U;
                        __Vtask_s__3__ent = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__3__ent, (IData)(__Vtask_s__3__ent_v), __Vtask_s__3__cfgr, (IData)(__Vtask_s__3__cfg_v), __Vtask_s__3__ar, (IData)(__Vtask_s__3__ar_v), __Vtask_s__3__mode, (IData)(__Vtask_s__3__mode_v), __Vtask_s__3__nsz, (IData)(__Vtask_s__3__nsz_v), __Vtask_s__3__na4, (IData)(__Vtask_s__3__na4_v), __Vtask_s__3__b0, (IData)(__Vtask_s__3__hb), __Vtask_s__3__ps, (IData)(__Vtask_s__3__pl), __Vtask_s__3__fc, (IData)(__Vtask_s__3__sf));
                    }
                    if ((((~ ((IData)(vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__pv) 
                              >> 7U)) & ((IData)(vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__nv) 
                                         != (IData)(vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__pv))) 
                         & ((IData)(vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__qv) 
                            == (IData)(vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__nv)))) {
                        __Vtask_s__5__sf = 3U;
                        __Vtask_s__5__fc = 4U;
                        __Vtask_s__5__pl = 1U;
                        __Vtask_s__5__ps = 0x0cU;
                        __Vtask_s__5__hb = 2U;
                        __Vtask_s__5__b0 = 3U;
                        __Vtask_s__5__na4_v = 0U;
                        __Vtask_s__5__na4 = 0U;
                        __Vtask_s__5__nsz_v = 0U;
                        __Vtask_s__5__nsz = 0U;
                        __Vtask_s__5__mode_v = 0U;
                        __Vtask_s__5__mode = 0U;
                        __Vtask_s__5__ar_v = 0U;
                        __Vtask_s__5__ar = 0U;
                        __Vtask_s__5__cfg_v = 0U;
                        __Vtask_s__5__cfgr = 0U;
                        __Vtask_s__5__ent_v = 0U;
                        __Vtask_s__5__ent = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__5__ent, (IData)(__Vtask_s__5__ent_v), __Vtask_s__5__cfgr, (IData)(__Vtask_s__5__cfg_v), __Vtask_s__5__ar, (IData)(__Vtask_s__5__ar_v), __Vtask_s__5__mode, (IData)(__Vtask_s__5__mode_v), __Vtask_s__5__nsz, (IData)(__Vtask_s__5__nsz_v), __Vtask_s__5__na4, (IData)(__Vtask_s__5__na4_v), __Vtask_s__5__b0, (IData)(__Vtask_s__5__hb), __Vtask_s__5__ps, (IData)(__Vtask_s__5__pl), __Vtask_s__5__fc, (IData)(__Vtask_s__5__sf));
                    }
                    if ((((IData)(vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__qv) 
                          != (IData)(vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__pv)) 
                         | ((IData)(vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__nv) 
                            == (IData)(vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__pv)))) {
                        __Vtask_s__7__sf = 3U;
                        __Vtask_s__7__fc = 4U;
                        __Vtask_s__7__pl = 5U;
                        __Vtask_s__7__ps = 0x0cU;
                        __Vtask_s__7__hb = 2U;
                        __Vtask_s__7__b0 = 3U;
                        __Vtask_s__7__na4_v = 0U;
                        __Vtask_s__7__na4 = 0U;
                        __Vtask_s__7__nsz_v = 0U;
                        __Vtask_s__7__nsz = 0U;
                        __Vtask_s__7__mode_v = (2U 
                                                != 
                                                (3U 
                                                 & ((IData)(vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__qv) 
                                                    >> 3U)));
                        __Vtask_s__7__mode = (3U & 
                                              ((IData)(vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__qv) 
                                               >> 3U));
                        __Vtask_s__7__ar_v = 0U;
                        __Vtask_s__7__ar = 0U;
                        __Vtask_s__7__cfg_v = 0U;
                        __Vtask_s__7__cfgr = 0U;
                        __Vtask_s__7__ent_v = 0U;
                        __Vtask_s__7__ent = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__7__ent, (IData)(__Vtask_s__7__ent_v), __Vtask_s__7__cfgr, (IData)(__Vtask_s__7__cfg_v), __Vtask_s__7__ar, (IData)(__Vtask_s__7__ar_v), __Vtask_s__7__mode, (IData)(__Vtask_s__7__mode_v), __Vtask_s__7__nsz, (IData)(__Vtask_s__7__nsz_v), __Vtask_s__7__na4, (IData)(__Vtask_s__7__na4_v), __Vtask_s__7__b0, (IData)(__Vtask_s__7__hb), __Vtask_s__7__ps, (IData)(__Vtask_s__7__pl), __Vtask_s__7__fc, (IData)(__Vtask_s__7__sf));
                        if ((3U == (3U & ((IData)(vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__qv) 
                                          >> 3U)))) {
                            __VExpandSel_Lsb_2 = ((IData)(3U) 
                                                  + 
                                                  (0x000003ffU 
                                                   & ((IData)(0x00000036U) 
                                                      * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__k)));
                            __Vfunc_napot_lg__9__a 
                                = (0x003fffffffffffffULL 
                                   & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                                                       [
                                                       (((IData)(0x00000035U) 
                                                         + __VExpandSel_Lsb_2) 
                                                        >> 5U)])) 
                                       << ((0U == (0x0000001fU 
                                                   & __VExpandSel_Lsb_2))
                                            ? 0x00000020U
                                            : ((IData)(0x00000040U) 
                                               - (0x0000001fU 
                                                  & __VExpandSel_Lsb_2)))) 
                                      | (((0U == (0x0000001fU 
                                                  & __VExpandSel_Lsb_2))
                                           ? 0ULL : 
                                          ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                                                           [
                                                           (((IData)(0x0000001fU) 
                                                             + __VExpandSel_Lsb_2) 
                                                            >> 5U)])) 
                                           << ((IData)(0x00000020U) 
                                               - (0x0000001fU 
                                                  & __VExpandSel_Lsb_2)))) 
                                         | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                                                            [
                                                            (__VExpandSel_Lsb_2 
                                                             >> 5U)])) 
                                            >> (0x0000001fU 
                                                & __VExpandSel_Lsb_2)))));
                            vlSelfRef.__VlemCall_0__napot_lg = 0U;
                            __Vfunc_napot_lg__9__t = 0U;
                            __Vfunc_napot_lg__9__t = 0U;
                            while ((VL_GTS_III(32, 0x00000036U, __Vfunc_napot_lg__9__t) 
                                    & ((0x35U >= (0x0000003fU 
                                                  & __Vfunc_napot_lg__9__t)) 
                                       && (1U & (IData)(
                                                        (__Vfunc_napot_lg__9__a 
                                                         >> 
                                                         (0x0000003fU 
                                                          & __Vfunc_napot_lg__9__t))))))) {
                                __Vfunc_napot_lg__9__t 
                                    = ((IData)(1U) 
                                       + __Vfunc_napot_lg__9__t);
                            }
                            vlSelfRef.__VlemCall_0__napot_lg 
                                = ((IData)(3U) + __Vfunc_napot_lg__9__t);
                            __Vtask_s__10__sf = 3U;
                            __Vtask_s__10__fc = 4U;
                            __Vtask_s__10__pl = 5U;
                            __Vtask_s__10__ps = 0x0cU;
                            __Vtask_s__10__hb = 2U;
                            __Vtask_s__10__b0 = 3U;
                            __Vtask_s__10__na4_v = 0U;
                            __Vtask_s__10__na4 = 0U;
                            __Vtask_s__10__nsz_v = 1U;
                            __Vtask_s__10__nsz = vlSelfRef.__VlemCall_0__napot_lg;
                            __Vtask_s__10__mode_v = 0U;
                            __Vtask_s__10__mode = 0U;
                            __Vtask_s__10__ar_v = 0U;
                            __Vtask_s__10__ar = 0U;
                            __Vtask_s__10__cfg_v = 0U;
                            __Vtask_s__10__cfgr = 0U;
                            __Vtask_s__10__ent_v = 0U;
                            __Vtask_s__10__ent = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__10__ent, (IData)(__Vtask_s__10__ent_v), __Vtask_s__10__cfgr, (IData)(__Vtask_s__10__cfg_v), __Vtask_s__10__ar, (IData)(__Vtask_s__10__ar_v), __Vtask_s__10__mode, (IData)(__Vtask_s__10__mode_v), __Vtask_s__10__nsz, (IData)(__Vtask_s__10__nsz_v), __Vtask_s__10__na4, (IData)(__Vtask_s__10__na4_v), __Vtask_s__10__b0, (IData)(__Vtask_s__10__hb), __Vtask_s__10__ps, (IData)(__Vtask_s__10__pl), __Vtask_s__10__fc, (IData)(__Vtask_s__10__sf));
                        }
                    }
                }
                vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__e 
                    = ((IData)(1U) + vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk6__DOT__e);
            }
            vlSelfRef.__PVT__wr_cfg_v = 0U;
        }
        if (vlSelfRef.__PVT__wr_addr_v) {
            vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k 
                = vlSelfRef.__PVT__wr_addr_k;
            if ((((((8U > ((IData)(1U) + vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k)) 
                    & (vlSelfRef.__PVT__pre_cfg[(((IData)(7U) 
                                                  + 
                                                  (0x0000007fU 
                                                   & (((IData)(1U) 
                                                       + vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k) 
                                                      << 3U))) 
                                                 >> 5U)] 
                       >> (0x0000001fU & ((IData)(7U) 
                                          + (0x0000007fU 
                                             & (((IData)(1U) 
                                                 + vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k) 
                                                << 3U)))))) 
                   & (1U == (3U & (((0U == (0x0000001fU 
                                            & ((IData)(3U) 
                                               + (0x0000007fU 
                                                  & (((IData)(1U) 
                                                      + vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k) 
                                                     << 3U)))))
                                     ? 0U : (vlSelfRef.__PVT__pre_cfg
                                             [(((IData)(4U) 
                                                + (0x0000007fU 
                                                   & (((IData)(1U) 
                                                       + vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k) 
                                                      << 3U))) 
                                               >> 5U)] 
                                             << ((IData)(0x00000020U) 
                                                 - 
                                                 (0x0000001fU 
                                                  & ((IData)(3U) 
                                                     + 
                                                     (0x0000007fU 
                                                      & (((IData)(1U) 
                                                          + vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k) 
                                                         << 3U))))))) 
                                   | (vlSelfRef.__PVT__pre_cfg
                                      [(((IData)(3U) 
                                         + (0x0000007fU 
                                            & (((IData)(1U) 
                                                + vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k) 
                                               << 3U))) 
                                        >> 5U)] >> 
                                      (0x0000001fU 
                                       & ((IData)(3U) 
                                          + (0x0000007fU 
                                             & (((IData)(1U) 
                                                 + vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k) 
                                                << 3U))))))))) 
                  & ((0x003fffffffffffffULL & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                                                                [
                                                                (((IData)(0x00000038U) 
                                                                  + 
                                                                  (0x000003ffU 
                                                                   & ((IData)(0x00000036U) 
                                                                      * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))) 
                                                                 >> 5U)])) 
                                                << 
                                                ((0U 
                                                  == 
                                                  (0x0000001fU 
                                                   & ((IData)(3U) 
                                                      + 
                                                      (0x000003ffU 
                                                       & ((IData)(0x00000036U) 
                                                          * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k)))))
                                                  ? 0x00000020U
                                                  : 
                                                 ((IData)(0x00000040U) 
                                                  - 
                                                  (0x0000001fU 
                                                   & ((IData)(3U) 
                                                      + 
                                                      (0x000003ffU 
                                                       & ((IData)(0x00000036U) 
                                                          * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))))))) 
                                               | (((0U 
                                                    == 
                                                    (0x0000001fU 
                                                     & ((IData)(3U) 
                                                        + 
                                                        (0x000003ffU 
                                                         & ((IData)(0x00000036U) 
                                                            * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k)))))
                                                    ? 0ULL
                                                    : 
                                                   ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                                                                    [
                                                                    (((IData)(0x00000022U) 
                                                                      + 
                                                                      (0x000003ffU 
                                                                       & ((IData)(0x00000036U) 
                                                                          * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))) 
                                                                     >> 5U)])) 
                                                    << 
                                                    ((IData)(0x00000020U) 
                                                     - 
                                                     (0x0000001fU 
                                                      & ((IData)(3U) 
                                                         + 
                                                         (0x000003ffU 
                                                          & ((IData)(0x00000036U) 
                                                             * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))))))) 
                                                  | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                                                                     [
                                                                     (((IData)(3U) 
                                                                       + 
                                                                       (0x000003ffU 
                                                                        & ((IData)(0x00000036U) 
                                                                           * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))) 
                                                                      >> 5U)])) 
                                                     >> 
                                                     (0x0000001fU 
                                                      & ((IData)(3U) 
                                                         + 
                                                         (0x000003ffU 
                                                          & ((IData)(0x00000036U) 
                                                             * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k)))))))) 
                     == ((0x035fU >= (0x000003ffU & 
                                      ((IData)(0x00000036U) 
                                       * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k)))
                          ? (0x003fffffffffffffULL 
                             & (((QData)((IData)(vlSelfRef.__PVT__pre_addr
                                                 [(
                                                   ((IData)(0x00000035U) 
                                                    + 
                                                    (0x000003ffU 
                                                     & ((IData)(0x00000036U) 
                                                        * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))) 
                                                   >> 5U)])) 
                                 << ((0U == (0x0000001fU 
                                             & ((IData)(0x00000036U) 
                                                * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k)))
                                      ? 0x00000020U
                                      : ((IData)(0x00000040U) 
                                         - (0x0000001fU 
                                            & ((IData)(0x00000036U) 
                                               * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))))) 
                                | (((0U == (0x0000001fU 
                                            & ((IData)(0x00000036U) 
                                               * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k)))
                                     ? 0ULL : ((QData)((IData)(vlSelfRef.__PVT__pre_addr
                                                               [
                                                               (((IData)(0x0000001fU) 
                                                                 + 
                                                                 (0x000003ffU 
                                                                  & ((IData)(0x00000036U) 
                                                                     * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))) 
                                                                >> 5U)])) 
                                               << ((IData)(0x00000020U) 
                                                   - 
                                                   (0x0000001fU 
                                                    & ((IData)(0x00000036U) 
                                                       * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))))) 
                                   | ((QData)((IData)(vlSelfRef.__PVT__pre_addr
                                                      [
                                                      (0x0000001fU 
                                                       & (((IData)(0x00000036U) 
                                                           * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k) 
                                                          >> 5U))])) 
                                      >> (0x0000001fU 
                                          & ((IData)(0x00000036U) 
                                             * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))))))
                          : 0ULL))) & ((0x003fffffffffffffULL 
                                        & vlSelfRef.__PVT__wr_addr_val) 
                                       != ((0x035fU 
                                            >= (0x000003ffU 
                                                & ((IData)(0x00000036U) 
                                                   * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k)))
                                            ? (0x003fffffffffffffULL 
                                               & (((QData)((IData)(vlSelfRef.__PVT__pre_addr
                                                                   [
                                                                   (((IData)(0x00000035U) 
                                                                     + 
                                                                     (0x000003ffU 
                                                                      & ((IData)(0x00000036U) 
                                                                         * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))) 
                                                                    >> 5U)])) 
                                                   << 
                                                   ((0U 
                                                     == 
                                                     (0x0000001fU 
                                                      & ((IData)(0x00000036U) 
                                                         * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k)))
                                                     ? 0x00000020U
                                                     : 
                                                    ((IData)(0x00000040U) 
                                                     - 
                                                     (0x0000001fU 
                                                      & ((IData)(0x00000036U) 
                                                         * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))))) 
                                                  | (((0U 
                                                       == 
                                                       (0x0000001fU 
                                                        & ((IData)(0x00000036U) 
                                                           * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k)))
                                                       ? 0ULL
                                                       : 
                                                      ((QData)((IData)(vlSelfRef.__PVT__pre_addr
                                                                       [
                                                                       (((IData)(0x0000001fU) 
                                                                         + 
                                                                         (0x000003ffU 
                                                                          & ((IData)(0x00000036U) 
                                                                             * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))) 
                                                                        >> 5U)])) 
                                                       << 
                                                       ((IData)(0x00000020U) 
                                                        - 
                                                        (0x0000001fU 
                                                         & ((IData)(0x00000036U) 
                                                            * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))))) 
                                                     | ((QData)((IData)(vlSelfRef.__PVT__pre_addr
                                                                        [
                                                                        (0x0000001fU 
                                                                         & (((IData)(0x00000036U) 
                                                                             * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k) 
                                                                            >> 5U))])) 
                                                        >> 
                                                        (0x0000001fU 
                                                         & ((IData)(0x00000036U) 
                                                            * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))))))
                                            : 0ULL)))) {
                VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, 0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U, 3U, 2U, 0x0cU, 4U, 4U, 3U);
            }
            if ((((vlSelfRef.__PVT__pre_cfg[(((IData)(7U) 
                                              + (0x0000007fU 
                                                 & (vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k 
                                                    << 3U))) 
                                             >> 5U)] 
                   >> (0x0000001fU & ((IData)(7U) + 
                                      (0x0000007fU 
                                       & (vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k 
                                          << 3U))))) 
                  & ((0x003fffffffffffffULL & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                                                                [
                                                                (((IData)(0x00000038U) 
                                                                  + 
                                                                  (0x000003ffU 
                                                                   & ((IData)(0x00000036U) 
                                                                      * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))) 
                                                                 >> 5U)])) 
                                                << 
                                                ((0U 
                                                  == 
                                                  (0x0000001fU 
                                                   & ((IData)(3U) 
                                                      + 
                                                      (0x000003ffU 
                                                       & ((IData)(0x00000036U) 
                                                          * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k)))))
                                                  ? 0x00000020U
                                                  : 
                                                 ((IData)(0x00000040U) 
                                                  - 
                                                  (0x0000001fU 
                                                   & ((IData)(3U) 
                                                      + 
                                                      (0x000003ffU 
                                                       & ((IData)(0x00000036U) 
                                                          * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))))))) 
                                               | (((0U 
                                                    == 
                                                    (0x0000001fU 
                                                     & ((IData)(3U) 
                                                        + 
                                                        (0x000003ffU 
                                                         & ((IData)(0x00000036U) 
                                                            * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k)))))
                                                    ? 0ULL
                                                    : 
                                                   ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                                                                    [
                                                                    (((IData)(0x00000022U) 
                                                                      + 
                                                                      (0x000003ffU 
                                                                       & ((IData)(0x00000036U) 
                                                                          * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))) 
                                                                     >> 5U)])) 
                                                    << 
                                                    ((IData)(0x00000020U) 
                                                     - 
                                                     (0x0000001fU 
                                                      & ((IData)(3U) 
                                                         + 
                                                         (0x000003ffU 
                                                          & ((IData)(0x00000036U) 
                                                             * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))))))) 
                                                  | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                                                                     [
                                                                     (((IData)(3U) 
                                                                       + 
                                                                       (0x000003ffU 
                                                                        & ((IData)(0x00000036U) 
                                                                           * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))) 
                                                                      >> 5U)])) 
                                                     >> 
                                                     (0x0000001fU 
                                                      & ((IData)(3U) 
                                                         + 
                                                         (0x000003ffU 
                                                          & ((IData)(0x00000036U) 
                                                             * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k)))))))) 
                     == ((0x035fU >= (0x000003ffU & 
                                      ((IData)(0x00000036U) 
                                       * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k)))
                          ? (0x003fffffffffffffULL 
                             & (((QData)((IData)(vlSelfRef.__PVT__pre_addr
                                                 [(
                                                   ((IData)(0x00000035U) 
                                                    + 
                                                    (0x000003ffU 
                                                     & ((IData)(0x00000036U) 
                                                        * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))) 
                                                   >> 5U)])) 
                                 << ((0U == (0x0000001fU 
                                             & ((IData)(0x00000036U) 
                                                * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k)))
                                      ? 0x00000020U
                                      : ((IData)(0x00000040U) 
                                         - (0x0000001fU 
                                            & ((IData)(0x00000036U) 
                                               * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))))) 
                                | (((0U == (0x0000001fU 
                                            & ((IData)(0x00000036U) 
                                               * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k)))
                                     ? 0ULL : ((QData)((IData)(vlSelfRef.__PVT__pre_addr
                                                               [
                                                               (((IData)(0x0000001fU) 
                                                                 + 
                                                                 (0x000003ffU 
                                                                  & ((IData)(0x00000036U) 
                                                                     * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))) 
                                                                >> 5U)])) 
                                               << ((IData)(0x00000020U) 
                                                   - 
                                                   (0x0000001fU 
                                                    & ((IData)(0x00000036U) 
                                                       * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))))) 
                                   | ((QData)((IData)(vlSelfRef.__PVT__pre_addr
                                                      [
                                                      (0x0000001fU 
                                                       & (((IData)(0x00000036U) 
                                                           * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k) 
                                                          >> 5U))])) 
                                      >> (0x0000001fU 
                                          & ((IData)(0x00000036U) 
                                             * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))))))
                          : 0ULL))) & ((0x003fffffffffffffULL 
                                        & vlSelfRef.__PVT__wr_addr_val) 
                                       != ((0x035fU 
                                            >= (0x000003ffU 
                                                & ((IData)(0x00000036U) 
                                                   * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k)))
                                            ? (0x003fffffffffffffULL 
                                               & (((QData)((IData)(vlSelfRef.__PVT__pre_addr
                                                                   [
                                                                   (((IData)(0x00000035U) 
                                                                     + 
                                                                     (0x000003ffU 
                                                                      & ((IData)(0x00000036U) 
                                                                         * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))) 
                                                                    >> 5U)])) 
                                                   << 
                                                   ((0U 
                                                     == 
                                                     (0x0000001fU 
                                                      & ((IData)(0x00000036U) 
                                                         * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k)))
                                                     ? 0x00000020U
                                                     : 
                                                    ((IData)(0x00000040U) 
                                                     - 
                                                     (0x0000001fU 
                                                      & ((IData)(0x00000036U) 
                                                         * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))))) 
                                                  | (((0U 
                                                       == 
                                                       (0x0000001fU 
                                                        & ((IData)(0x00000036U) 
                                                           * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k)))
                                                       ? 0ULL
                                                       : 
                                                      ((QData)((IData)(vlSelfRef.__PVT__pre_addr
                                                                       [
                                                                       (((IData)(0x0000001fU) 
                                                                         + 
                                                                         (0x000003ffU 
                                                                          & ((IData)(0x00000036U) 
                                                                             * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))) 
                                                                        >> 5U)])) 
                                                       << 
                                                       ((IData)(0x00000020U) 
                                                        - 
                                                        (0x0000001fU 
                                                         & ((IData)(0x00000036U) 
                                                            * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))))) 
                                                     | ((QData)((IData)(vlSelfRef.__PVT__pre_addr
                                                                        [
                                                                        (0x0000001fU 
                                                                         & (((IData)(0x00000036U) 
                                                                             * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k) 
                                                                            >> 5U))])) 
                                                        >> 
                                                        (0x0000001fU 
                                                         & ((IData)(0x00000036U) 
                                                            * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))))))
                                            : 0ULL)))) {
                __Vtask_s__14__sf = 3U;
                __Vtask_s__14__fc = 4U;
                __Vtask_s__14__pl = 2U;
                __Vtask_s__14__ps = 0x0cU;
                __Vtask_s__14__hb = 2U;
                __Vtask_s__14__b0 = 3U;
                __Vtask_s__14__na4_v = 0U;
                __Vtask_s__14__na4 = 0U;
                __Vtask_s__14__nsz_v = 0U;
                __Vtask_s__14__nsz = 0U;
                __Vtask_s__14__mode_v = 0U;
                __Vtask_s__14__mode = 0U;
                __Vtask_s__14__ar_v = 0U;
                __Vtask_s__14__ar = 0U;
                __Vtask_s__14__cfg_v = 0U;
                __Vtask_s__14__cfgr = 0U;
                __Vtask_s__14__ent_v = 0U;
                __Vtask_s__14__ent = 0U;
                VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__14__ent, (IData)(__Vtask_s__14__ent_v), __Vtask_s__14__cfgr, (IData)(__Vtask_s__14__cfg_v), __Vtask_s__14__ar, (IData)(__Vtask_s__14__ar_v), __Vtask_s__14__mode, (IData)(__Vtask_s__14__mode_v), __Vtask_s__14__nsz, (IData)(__Vtask_s__14__nsz_v), __Vtask_s__14__na4, (IData)(__Vtask_s__14__na4_v), __Vtask_s__14__b0, (IData)(__Vtask_s__14__hb), __Vtask_s__14__ps, (IData)(__Vtask_s__14__pl), __Vtask_s__14__fc, (IData)(__Vtask_s__14__sf));
            }
            if (((((~ (vlSelfRef.__PVT__pre_cfg[(((IData)(7U) 
                                                  + 
                                                  (0x0000007fU 
                                                   & (vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k 
                                                      << 3U))) 
                                                 >> 5U)] 
                       >> (0x0000001fU & ((IData)(7U) 
                                          + (0x0000007fU 
                                             & (vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k 
                                                << 3U)))))) 
                   & (~ (((8U > ((IData)(1U) + vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k)) 
                          & (vlSelfRef.__PVT__pre_cfg
                             [(((IData)(7U) + (0x0000007fU 
                                               & (((IData)(1U) 
                                                   + vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k) 
                                                  << 3U))) 
                               >> 5U)] >> (0x0000001fU 
                                           & ((IData)(7U) 
                                              + (0x0000007fU 
                                                 & (((IData)(1U) 
                                                     + vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k) 
                                                    << 3U)))))) 
                         & (1U == (3U & (((0U == (0x0000001fU 
                                                  & ((IData)(3U) 
                                                     + 
                                                     (0x0000007fU 
                                                      & (((IData)(1U) 
                                                          + vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k) 
                                                         << 3U)))))
                                           ? 0U : (vlSelfRef.__PVT__pre_cfg
                                                   [
                                                   (((IData)(4U) 
                                                     + 
                                                     (0x0000007fU 
                                                      & (((IData)(1U) 
                                                          + vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k) 
                                                         << 3U))) 
                                                    >> 5U)] 
                                                   << 
                                                   ((IData)(0x00000020U) 
                                                    - 
                                                    (0x0000001fU 
                                                     & ((IData)(3U) 
                                                        + 
                                                        (0x0000007fU 
                                                         & (((IData)(1U) 
                                                             + vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k) 
                                                            << 3U))))))) 
                                         | (vlSelfRef.__PVT__pre_cfg
                                            [(((IData)(3U) 
                                               + (0x0000007fU 
                                                  & (((IData)(1U) 
                                                      + vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k) 
                                                     << 3U))) 
                                              >> 5U)] 
                                            >> (0x0000001fU 
                                                & ((IData)(3U) 
                                                   + 
                                                   (0x0000007fU 
                                                    & (((IData)(1U) 
                                                        + vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k) 
                                                       << 3U))))))))))) 
                  & ((0x003fffffffffffffULL & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                                                                [
                                                                (((IData)(0x00000038U) 
                                                                  + 
                                                                  (0x000003ffU 
                                                                   & ((IData)(0x00000036U) 
                                                                      * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))) 
                                                                 >> 5U)])) 
                                                << 
                                                ((0U 
                                                  == 
                                                  (0x0000001fU 
                                                   & ((IData)(3U) 
                                                      + 
                                                      (0x000003ffU 
                                                       & ((IData)(0x00000036U) 
                                                          * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k)))))
                                                  ? 0x00000020U
                                                  : 
                                                 ((IData)(0x00000040U) 
                                                  - 
                                                  (0x0000001fU 
                                                   & ((IData)(3U) 
                                                      + 
                                                      (0x000003ffU 
                                                       & ((IData)(0x00000036U) 
                                                          * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))))))) 
                                               | (((0U 
                                                    == 
                                                    (0x0000001fU 
                                                     & ((IData)(3U) 
                                                        + 
                                                        (0x000003ffU 
                                                         & ((IData)(0x00000036U) 
                                                            * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k)))))
                                                    ? 0ULL
                                                    : 
                                                   ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                                                                    [
                                                                    (((IData)(0x00000022U) 
                                                                      + 
                                                                      (0x000003ffU 
                                                                       & ((IData)(0x00000036U) 
                                                                          * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))) 
                                                                     >> 5U)])) 
                                                    << 
                                                    ((IData)(0x00000020U) 
                                                     - 
                                                     (0x0000001fU 
                                                      & ((IData)(3U) 
                                                         + 
                                                         (0x000003ffU 
                                                          & ((IData)(0x00000036U) 
                                                             * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))))))) 
                                                  | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                                                                     [
                                                                     (((IData)(3U) 
                                                                       + 
                                                                       (0x000003ffU 
                                                                        & ((IData)(0x00000036U) 
                                                                           * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))) 
                                                                      >> 5U)])) 
                                                     >> 
                                                     (0x0000001fU 
                                                      & ((IData)(3U) 
                                                         + 
                                                         (0x000003ffU 
                                                          & ((IData)(0x00000036U) 
                                                             * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k)))))))) 
                     == (0x003fffffffffffffULL & vlSelfRef.__PVT__wr_addr_val))) 
                 & ((0x003fffffffffffffULL & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                                                               [
                                                               (((IData)(0x00000038U) 
                                                                 + 
                                                                 (0x000003ffU 
                                                                  & ((IData)(0x00000036U) 
                                                                     * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))) 
                                                                >> 5U)])) 
                                               << (
                                                   (0U 
                                                    == 
                                                    (0x0000001fU 
                                                     & ((IData)(3U) 
                                                        + 
                                                        (0x000003ffU 
                                                         & ((IData)(0x00000036U) 
                                                            * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k)))))
                                                    ? 0x00000020U
                                                    : 
                                                   ((IData)(0x00000040U) 
                                                    - 
                                                    (0x0000001fU 
                                                     & ((IData)(3U) 
                                                        + 
                                                        (0x000003ffU 
                                                         & ((IData)(0x00000036U) 
                                                            * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))))))) 
                                              | (((0U 
                                                   == 
                                                   (0x0000001fU 
                                                    & ((IData)(3U) 
                                                       + 
                                                       (0x000003ffU 
                                                        & ((IData)(0x00000036U) 
                                                           * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k)))))
                                                   ? 0ULL
                                                   : 
                                                  ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                                                                   [
                                                                   (((IData)(0x00000022U) 
                                                                     + 
                                                                     (0x000003ffU 
                                                                      & ((IData)(0x00000036U) 
                                                                         * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))) 
                                                                    >> 5U)])) 
                                                   << 
                                                   ((IData)(0x00000020U) 
                                                    - 
                                                    (0x0000001fU 
                                                     & ((IData)(3U) 
                                                        + 
                                                        (0x000003ffU 
                                                         & ((IData)(0x00000036U) 
                                                            * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))))))) 
                                                 | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                                                                    [
                                                                    (((IData)(3U) 
                                                                      + 
                                                                      (0x000003ffU 
                                                                       & ((IData)(0x00000036U) 
                                                                          * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))) 
                                                                     >> 5U)])) 
                                                    >> 
                                                    (0x0000001fU 
                                                     & ((IData)(3U) 
                                                        + 
                                                        (0x000003ffU 
                                                         & ((IData)(0x00000036U) 
                                                            * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k)))))))) 
                    != ((0x035fU >= (0x000003ffU & 
                                     ((IData)(0x00000036U) 
                                      * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k)))
                         ? (0x003fffffffffffffULL & 
                            (((QData)((IData)(vlSelfRef.__PVT__pre_addr
                                              [(((IData)(0x00000035U) 
                                                 + 
                                                 (0x000003ffU 
                                                  & ((IData)(0x00000036U) 
                                                     * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))) 
                                                >> 5U)])) 
                              << ((0U == (0x0000001fU 
                                          & ((IData)(0x00000036U) 
                                             * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k)))
                                   ? 0x00000020U : 
                                  ((IData)(0x00000040U) 
                                   - (0x0000001fU & 
                                      ((IData)(0x00000036U) 
                                       * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))))) 
                             | (((0U == (0x0000001fU 
                                         & ((IData)(0x00000036U) 
                                            * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k)))
                                  ? 0ULL : ((QData)((IData)(vlSelfRef.__PVT__pre_addr
                                                            [
                                                            (((IData)(0x0000001fU) 
                                                              + 
                                                              (0x000003ffU 
                                                               & ((IData)(0x00000036U) 
                                                                  * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))) 
                                                             >> 5U)])) 
                                            << ((IData)(0x00000020U) 
                                                - (0x0000001fU 
                                                   & ((IData)(0x00000036U) 
                                                      * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))))) 
                                | ((QData)((IData)(vlSelfRef.__PVT__pre_addr
                                                   [
                                                   (0x0000001fU 
                                                    & (((IData)(0x00000036U) 
                                                        * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k) 
                                                       >> 5U))])) 
                                   >> (0x0000001fU 
                                       & ((IData)(0x00000036U) 
                                          * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k))))))
                         : 0ULL)))) {
                __Vtask_s__16__sf = 3U;
                __Vtask_s__16__fc = 4U;
                __Vtask_s__16__pl = 1U;
                __Vtask_s__16__ps = 0x0cU;
                __Vtask_s__16__hb = 2U;
                __Vtask_s__16__b0 = 3U;
                __Vtask_s__16__na4_v = 0U;
                __Vtask_s__16__na4 = 0U;
                __Vtask_s__16__nsz_v = 0U;
                __Vtask_s__16__nsz = 0U;
                __Vtask_s__16__mode_v = 0U;
                __Vtask_s__16__mode = 0U;
                __Vtask_s__16__ar_v = 0U;
                __Vtask_s__16__ar = 0U;
                __Vtask_s__16__cfg_v = 0U;
                __Vtask_s__16__cfgr = 0U;
                __Vtask_s__16__ent_v = 0U;
                __Vtask_s__16__ent = 0U;
                VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__16__ent, (IData)(__Vtask_s__16__ent_v), __Vtask_s__16__cfgr, (IData)(__Vtask_s__16__cfg_v), __Vtask_s__16__ar, (IData)(__Vtask_s__16__ar_v), __Vtask_s__16__mode, (IData)(__Vtask_s__16__mode_v), __Vtask_s__16__nsz, (IData)(__Vtask_s__16__nsz_v), __Vtask_s__16__na4, (IData)(__Vtask_s__16__na4_v), __Vtask_s__16__b0, (IData)(__Vtask_s__16__hb), __Vtask_s__16__ps, (IData)(__Vtask_s__16__pl), __Vtask_s__16__fc, (IData)(__Vtask_s__16__sf));
            }
            if ((3U == (3U & (((0U == (0x0000001fU 
                                       & ((IData)(0x00000366U) 
                                          + (0x0000007fU 
                                             & (vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k 
                                                << 3U)))))
                                ? 0U : (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                                        [(((IData)(0x00000367U) 
                                           + (0x0000007fU 
                                              & (vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k 
                                                 << 3U))) 
                                          >> 5U)] << 
                                        ((IData)(0x00000020U) 
                                         - (0x0000001fU 
                                            & ((IData)(0x00000366U) 
                                               + (0x0000007fU 
                                                  & (vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k 
                                                     << 3U))))))) 
                              | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                                 [(((IData)(0x00000366U) 
                                    + (0x0000007fU 
                                       & (vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k 
                                          << 3U))) 
                                   >> 5U)] >> (0x0000001fU 
                                               & ((IData)(0x00000366U) 
                                                  + 
                                                  (0x0000007fU 
                                                   & (vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k 
                                                      << 3U))))))))) {
                __VExpandSel_Lsb_3 = ((IData)(3U) + 
                                      (0x000003ffU 
                                       & ((IData)(0x00000036U) 
                                          * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk8__DOT__k)));
                __Vfunc_napot_lg__18__a = (0x003fffffffffffffULL 
                                           & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                                                               [
                                                               (((IData)(0x00000035U) 
                                                                 + __VExpandSel_Lsb_3) 
                                                                >> 5U)])) 
                                               << (
                                                   (0U 
                                                    == 
                                                    (0x0000001fU 
                                                     & __VExpandSel_Lsb_3))
                                                    ? 0x00000020U
                                                    : 
                                                   ((IData)(0x00000040U) 
                                                    - 
                                                    (0x0000001fU 
                                                     & __VExpandSel_Lsb_3)))) 
                                              | (((0U 
                                                   == 
                                                   (0x0000001fU 
                                                    & __VExpandSel_Lsb_3))
                                                   ? 0ULL
                                                   : 
                                                  ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                                                                   [
                                                                   (((IData)(0x0000001fU) 
                                                                     + __VExpandSel_Lsb_3) 
                                                                    >> 5U)])) 
                                                   << 
                                                   ((IData)(0x00000020U) 
                                                    - 
                                                    (0x0000001fU 
                                                     & __VExpandSel_Lsb_3)))) 
                                                 | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                                                                    [
                                                                    (__VExpandSel_Lsb_3 
                                                                     >> 5U)])) 
                                                    >> 
                                                    (0x0000001fU 
                                                     & __VExpandSel_Lsb_3)))));
                vlSelfRef.__VlemCall_1__napot_lg = 0U;
                __Vfunc_napot_lg__18__t = 0U;
                __Vfunc_napot_lg__18__t = 0U;
                while ((VL_GTS_III(32, 0x00000036U, __Vfunc_napot_lg__18__t) 
                        & ((0x35U >= (0x0000003fU & __Vfunc_napot_lg__18__t)) 
                           && (1U & (IData)((__Vfunc_napot_lg__18__a 
                                             >> (0x0000003fU 
                                                 & __Vfunc_napot_lg__18__t))))))) {
                    __Vfunc_napot_lg__18__t = ((IData)(1U) 
                                               + __Vfunc_napot_lg__18__t);
                }
                vlSelfRef.__VlemCall_1__napot_lg = 
                    ((IData)(3U) + __Vfunc_napot_lg__18__t);
                __Vtask_s__19__sf = 3U;
                __Vtask_s__19__fc = 4U;
                __Vtask_s__19__pl = 5U;
                __Vtask_s__19__ps = 0x0cU;
                __Vtask_s__19__hb = 2U;
                __Vtask_s__19__b0 = 3U;
                __Vtask_s__19__na4_v = 0U;
                __Vtask_s__19__na4 = 0U;
                __Vtask_s__19__nsz_v = 1U;
                __Vtask_s__19__nsz = vlSelfRef.__VlemCall_1__napot_lg;
                __Vtask_s__19__mode_v = 0U;
                __Vtask_s__19__mode = 0U;
                __Vtask_s__19__ar_v = 0U;
                __Vtask_s__19__ar = 0U;
                __Vtask_s__19__cfg_v = 0U;
                __Vtask_s__19__cfgr = 0U;
                __Vtask_s__19__ent_v = 0U;
                __Vtask_s__19__ent = 0U;
                VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__19__ent, (IData)(__Vtask_s__19__ent_v), __Vtask_s__19__cfgr, (IData)(__Vtask_s__19__cfg_v), __Vtask_s__19__ar, (IData)(__Vtask_s__19__ar_v), __Vtask_s__19__mode, (IData)(__Vtask_s__19__mode_v), __Vtask_s__19__nsz, (IData)(__Vtask_s__19__nsz_v), __Vtask_s__19__na4, (IData)(__Vtask_s__19__na4_v), __Vtask_s__19__b0, (IData)(__Vtask_s__19__hb), __Vtask_s__19__ps, (IData)(__Vtask_s__19__pl), __Vtask_s__19__fc, (IData)(__Vtask_s__19__sf));
            }
            vlSelfRef.__PVT__wr_addr_v = 0U;
        }
        if ((((vlSelfRef.__PVT__unnamedblk5__DOT__c[9U] 
               >> 5U) & (~ (vlSelfRef.__PVT__unnamedblk5__DOT__c[8U] 
                            >> 3U))) & (((0x03a0U == 
                                          (0x00000fffU 
                                           & (vlSelfRef.__PVT__unnamedblk5__DOT__c[8U] 
                                              >> 0x00000010U))) 
                                         | (0x03a2U 
                                            == (0x00000fffU 
                                                & (vlSelfRef.__PVT__unnamedblk5__DOT__c[8U] 
                                                   >> 0x00000010U)))) 
                                        | ((0x03b0U 
                                            <= (0x00000fffU 
                                                & (vlSelfRef.__PVT__unnamedblk5__DOT__c[8U] 
                                                   >> 0x00000010U))) 
                                           & (0x03bfU 
                                              >= (0x00000fffU 
                                                  & (vlSelfRef.__PVT__unnamedblk5__DOT__c[8U] 
                                                     >> 0x00000010U))))))) {
            if (((0x03a0U == (0x00000fffU & (vlSelfRef.__PVT__unnamedblk5__DOT__c[8U] 
                                             >> 0x00000010U))) 
                 | (0x03a2U == (0x00000fffU & (vlSelfRef.__PVT__unnamedblk5__DOT__c[8U] 
                                               >> 0x00000010U))))) {
                if ((0x03a0U == (0x00000fffU & (vlSelfRef.__PVT__unnamedblk5__DOT__c[8U] 
                                                >> 0x00000010U)))) {
                    vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk9__DOT__base = 0U;
                    __Vtask_s__21__cfgr = 0U;
                } else {
                    vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk9__DOT__base = 8U;
                    __Vtask_s__21__cfgr = 2U;
                }
                __Vtask_s__21__sf = 3U;
                __Vtask_s__21__fc = 4U;
                __Vtask_s__21__pl = 5U;
                __Vtask_s__21__ps = 0x0cU;
                __Vtask_s__21__hb = 2U;
                __Vtask_s__21__b0 = 3U;
                __Vtask_s__21__na4_v = 0U;
                __Vtask_s__21__na4 = 0U;
                __Vtask_s__21__nsz_v = 0U;
                __Vtask_s__21__nsz = 0U;
                __Vtask_s__21__mode_v = 0U;
                __Vtask_s__21__mode = 0U;
                __Vtask_s__21__ar_v = 0U;
                __Vtask_s__21__ar = 0U;
                __Vtask_s__21__cfg_v = 1U;
                __Vtask_s__21__ent_v = 0U;
                __Vtask_s__21__ent = 0U;
                VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__21__ent, (IData)(__Vtask_s__21__ent_v), __Vtask_s__21__cfgr, (IData)(__Vtask_s__21__cfg_v), __Vtask_s__21__ar, (IData)(__Vtask_s__21__ar_v), __Vtask_s__21__mode, (IData)(__Vtask_s__21__mode_v), __Vtask_s__21__nsz, (IData)(__Vtask_s__21__nsz_v), __Vtask_s__21__na4, (IData)(__Vtask_s__21__na4_v), __Vtask_s__21__b0, (IData)(__Vtask_s__21__hb), __Vtask_s__21__ps, (IData)(__Vtask_s__21__pl), __Vtask_s__21__fc, (IData)(__Vtask_s__21__sf));
                vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk9__DOT__unnamedblk10__DOT__e = 0U;
                while (VL_GTS_III(32, 8U, vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk9__DOT__unnamedblk10__DOT__e)) {
                    if ((8U > (vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk9__DOT__base 
                               + vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk9__DOT__unnamedblk10__DOT__e))) {
                        __Vtask_s__23__sf = 3U;
                        __Vtask_s__23__fc = 4U;
                        __Vtask_s__23__pl = 5U;
                        __Vtask_s__23__ps = 0x0cU;
                        __Vtask_s__23__hb = 2U;
                        __Vtask_s__23__b0 = 3U;
                        __Vtask_s__23__na4_v = 0U;
                        __Vtask_s__23__na4 = 0U;
                        __Vtask_s__23__nsz_v = 0U;
                        __Vtask_s__23__nsz = 0U;
                        __Vtask_s__23__mode_v = 0U;
                        __Vtask_s__23__mode = 0U;
                        __Vtask_s__23__ar_v = 0U;
                        __Vtask_s__23__ar = 0U;
                        __Vtask_s__23__cfg_v = 0U;
                        __Vtask_s__23__cfgr = 0U;
                        __Vtask_s__23__ent_v = 1U;
                        __Vtask_s__23__ent = (vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk9__DOT__base 
                                              + vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk9__DOT__unnamedblk10__DOT__e);
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__23__ent, (IData)(__Vtask_s__23__ent_v), __Vtask_s__23__cfgr, (IData)(__Vtask_s__23__cfg_v), __Vtask_s__23__ar, (IData)(__Vtask_s__23__ar_v), __Vtask_s__23__mode, (IData)(__Vtask_s__23__mode_v), __Vtask_s__23__nsz, (IData)(__Vtask_s__23__nsz_v), __Vtask_s__23__na4, (IData)(__Vtask_s__23__na4_v), __Vtask_s__23__b0, (IData)(__Vtask_s__23__hb), __Vtask_s__23__ps, (IData)(__Vtask_s__23__pl), __Vtask_s__23__fc, (IData)(__Vtask_s__23__sf));
                    }
                    vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk9__DOT__unnamedblk10__DOT__e 
                        = ((IData)(1U) + vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk9__DOT__unnamedblk10__DOT__e);
                }
                if ((0U != (3U & (vlSelfRef.__PVT__unnamedblk5__DOT__c[8U] 
                                  >> 4U)))) {
                    vlSelfRef.__PVT__wr_cfg_v = 1U;
                    vlSelfRef.__PVT__wr_cfg_base = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk9__DOT__base;
                    vlSelfRef.__PVT__wr_cfg_val = (
                                                   ((QData)((IData)(vlSelfRef.__PVT__unnamedblk5__DOT__c[4U])) 
                                                    << 0x0000003dU) 
                                                   | (((QData)((IData)(vlSelfRef.__PVT__unnamedblk5__DOT__c[3U])) 
                                                       << 0x0000001dU) 
                                                      | ((QData)((IData)(vlSelfRef.__PVT__unnamedblk5__DOT__c[2U])) 
                                                         >> 3U)));
                    vlSelfRef.__PVT__pre_cfg[0U] = 
                        ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                          << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                             >> 3U));
                    vlSelfRef.__PVT__pre_cfg[1U] = 
                        ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[29U] 
                          << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                             >> 3U));
                    vlSelfRef.__PVT__pre_cfg[2U] = 
                        ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[30U] 
                          << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[29U] 
                                             >> 3U));
                    vlSelfRef.__PVT__pre_cfg[3U] = 
                        ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[31U] 
                          << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[30U] 
                                             >> 3U));
                    vlSelfRef.__PVT__pre_addr[0U] = 
                        ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[1U] 
                          << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[0U] 
                                             >> 3U));
                    vlSelfRef.__PVT__pre_addr[1U] = 
                        ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[2U] 
                          << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[1U] 
                                             >> 3U));
                    vlSelfRef.__PVT__pre_addr[2U] = 
                        ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[3U] 
                          << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[2U] 
                                             >> 3U));
                    vlSelfRef.__PVT__pre_addr[3U] = 
                        ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[4U] 
                          << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[3U] 
                                             >> 3U));
                    vlSelfRef.__PVT__pre_addr[4U] = 
                        ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[5U] 
                          << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[4U] 
                                             >> 3U));
                    vlSelfRef.__PVT__pre_addr[5U] = 
                        ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[6U] 
                          << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[5U] 
                                             >> 3U));
                    vlSelfRef.__PVT__pre_addr[6U] = 
                        ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[7U] 
                          << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[6U] 
                                             >> 3U));
                    vlSelfRef.__PVT__pre_addr[7U] = 
                        ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[8U] 
                          << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[7U] 
                                             >> 3U));
                    vlSelfRef.__PVT__pre_addr[8U] = 
                        ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[9U] 
                          << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[8U] 
                                             >> 3U));
                    vlSelfRef.__PVT__pre_addr[9U] = 
                        ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[10U] 
                          << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[9U] 
                                             >> 3U));
                    vlSelfRef.__PVT__pre_addr[10U] 
                        = ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[11U] 
                            << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[10U] 
                                               >> 3U));
                    vlSelfRef.__PVT__pre_addr[11U] 
                        = ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[12U] 
                            << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[11U] 
                                               >> 3U));
                    vlSelfRef.__PVT__pre_addr[12U] 
                        = ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[13U] 
                            << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[12U] 
                                               >> 3U));
                    vlSelfRef.__PVT__pre_addr[13U] 
                        = ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[14U] 
                            << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[13U] 
                                               >> 3U));
                    vlSelfRef.__PVT__pre_addr[14U] 
                        = ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[15U] 
                            << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[14U] 
                                               >> 3U));
                    vlSelfRef.__PVT__pre_addr[15U] 
                        = ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[16U] 
                            << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[15U] 
                                               >> 3U));
                    vlSelfRef.__PVT__pre_addr[16U] 
                        = ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[17U] 
                            << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[16U] 
                                               >> 3U));
                    vlSelfRef.__PVT__pre_addr[17U] 
                        = ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[18U] 
                            << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[17U] 
                                               >> 3U));
                    vlSelfRef.__PVT__pre_addr[18U] 
                        = ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[19U] 
                            << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[18U] 
                                               >> 3U));
                    vlSelfRef.__PVT__pre_addr[19U] 
                        = ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[20U] 
                            << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[19U] 
                                               >> 3U));
                    vlSelfRef.__PVT__pre_addr[20U] 
                        = ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[21U] 
                            << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[20U] 
                                               >> 3U));
                    vlSelfRef.__PVT__pre_addr[21U] 
                        = ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[22U] 
                            << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[21U] 
                                               >> 3U));
                    vlSelfRef.__PVT__pre_addr[22U] 
                        = ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[23U] 
                            << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[22U] 
                                               >> 3U));
                    vlSelfRef.__PVT__pre_addr[23U] 
                        = ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[24U] 
                            << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[23U] 
                                               >> 3U));
                    vlSelfRef.__PVT__pre_addr[24U] 
                        = ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[25U] 
                            << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[24U] 
                                               >> 3U));
                    vlSelfRef.__PVT__pre_addr[25U] 
                        = ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[26U] 
                            << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[25U] 
                                               >> 3U));
                    vlSelfRef.__PVT__pre_addr[26U] 
                        = ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                            << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[26U] 
                                               >> 3U));
                }
            } else {
                vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk11__DOT__k 
                    = ((0x00000fffU & (vlSelfRef.__PVT__unnamedblk5__DOT__c[8U] 
                                       >> 0x00000010U)) 
                       - (IData)(0x000003b0U));
                if ((8U > vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk11__DOT__k)) {
                    __Vtask_s__25__sf = 3U;
                    __Vtask_s__25__fc = 4U;
                    __Vtask_s__25__pl = 5U;
                    __Vtask_s__25__ps = 0x0cU;
                    __Vtask_s__25__hb = 2U;
                    __Vtask_s__25__b0 = 3U;
                    __Vtask_s__25__na4_v = 0U;
                    __Vtask_s__25__na4 = 0U;
                    __Vtask_s__25__nsz_v = 0U;
                    __Vtask_s__25__nsz = 0U;
                    __Vtask_s__25__mode_v = 0U;
                    __Vtask_s__25__mode = 0U;
                    __Vtask_s__25__ar_v = 1U;
                    __Vtask_s__25__ar = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk11__DOT__k;
                    __Vtask_s__25__cfg_v = 0U;
                    __Vtask_s__25__cfgr = 0U;
                    __Vtask_s__25__ent_v = 1U;
                    __Vtask_s__25__ent = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk11__DOT__k;
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__25__ent, (IData)(__Vtask_s__25__ent_v), __Vtask_s__25__cfgr, (IData)(__Vtask_s__25__cfg_v), __Vtask_s__25__ar, (IData)(__Vtask_s__25__ar_v), __Vtask_s__25__mode, (IData)(__Vtask_s__25__mode_v), __Vtask_s__25__nsz, (IData)(__Vtask_s__25__nsz_v), __Vtask_s__25__na4, (IData)(__Vtask_s__25__na4_v), __Vtask_s__25__b0, (IData)(__Vtask_s__25__hb), __Vtask_s__25__ps, (IData)(__Vtask_s__25__pl), __Vtask_s__25__fc, (IData)(__Vtask_s__25__sf));
                }
                if ((0U != (3U & (vlSelfRef.__PVT__unnamedblk5__DOT__c[8U] 
                                  >> 4U)))) {
                    vlSelfRef.__PVT__wr_addr_v = 1U;
                    vlSelfRef.__PVT__wr_addr_k = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk11__DOT__k;
                    vlSelfRef.__PVT__wr_addr_val = 
                        (((QData)((IData)(vlSelfRef.__PVT__unnamedblk5__DOT__c[4U])) 
                          << 0x0000003dU) | (((QData)((IData)(vlSelfRef.__PVT__unnamedblk5__DOT__c[3U])) 
                                              << 0x0000001dU) 
                                             | ((QData)((IData)(vlSelfRef.__PVT__unnamedblk5__DOT__c[2U])) 
                                                >> 3U)));
                    vlSelfRef.__PVT__pre_cfg[0U] = 
                        ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                          << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                             >> 3U));
                    vlSelfRef.__PVT__pre_cfg[1U] = 
                        ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[29U] 
                          << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                             >> 3U));
                    vlSelfRef.__PVT__pre_cfg[2U] = 
                        ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[30U] 
                          << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[29U] 
                                             >> 3U));
                    vlSelfRef.__PVT__pre_cfg[3U] = 
                        ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[31U] 
                          << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[30U] 
                                             >> 3U));
                    vlSelfRef.__PVT__pre_addr[0U] = 
                        ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[1U] 
                          << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[0U] 
                                             >> 3U));
                    vlSelfRef.__PVT__pre_addr[1U] = 
                        ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[2U] 
                          << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[1U] 
                                             >> 3U));
                    vlSelfRef.__PVT__pre_addr[2U] = 
                        ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[3U] 
                          << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[2U] 
                                             >> 3U));
                    vlSelfRef.__PVT__pre_addr[3U] = 
                        ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[4U] 
                          << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[3U] 
                                             >> 3U));
                    vlSelfRef.__PVT__pre_addr[4U] = 
                        ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[5U] 
                          << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[4U] 
                                             >> 3U));
                    vlSelfRef.__PVT__pre_addr[5U] = 
                        ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[6U] 
                          << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[5U] 
                                             >> 3U));
                    vlSelfRef.__PVT__pre_addr[6U] = 
                        ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[7U] 
                          << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[6U] 
                                             >> 3U));
                    vlSelfRef.__PVT__pre_addr[7U] = 
                        ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[8U] 
                          << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[7U] 
                                             >> 3U));
                    vlSelfRef.__PVT__pre_addr[8U] = 
                        ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[9U] 
                          << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[8U] 
                                             >> 3U));
                    vlSelfRef.__PVT__pre_addr[9U] = 
                        ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[10U] 
                          << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[9U] 
                                             >> 3U));
                    vlSelfRef.__PVT__pre_addr[10U] 
                        = ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[11U] 
                            << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[10U] 
                                               >> 3U));
                    vlSelfRef.__PVT__pre_addr[11U] 
                        = ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[12U] 
                            << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[11U] 
                                               >> 3U));
                    vlSelfRef.__PVT__pre_addr[12U] 
                        = ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[13U] 
                            << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[12U] 
                                               >> 3U));
                    vlSelfRef.__PVT__pre_addr[13U] 
                        = ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[14U] 
                            << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[13U] 
                                               >> 3U));
                    vlSelfRef.__PVT__pre_addr[14U] 
                        = ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[15U] 
                            << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[14U] 
                                               >> 3U));
                    vlSelfRef.__PVT__pre_addr[15U] 
                        = ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[16U] 
                            << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[15U] 
                                               >> 3U));
                    vlSelfRef.__PVT__pre_addr[16U] 
                        = ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[17U] 
                            << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[16U] 
                                               >> 3U));
                    vlSelfRef.__PVT__pre_addr[17U] 
                        = ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[18U] 
                            << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[17U] 
                                               >> 3U));
                    vlSelfRef.__PVT__pre_addr[18U] 
                        = ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[19U] 
                            << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[18U] 
                                               >> 3U));
                    vlSelfRef.__PVT__pre_addr[19U] 
                        = ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[20U] 
                            << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[19U] 
                                               >> 3U));
                    vlSelfRef.__PVT__pre_addr[20U] 
                        = ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[21U] 
                            << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[20U] 
                                               >> 3U));
                    vlSelfRef.__PVT__pre_addr[21U] 
                        = ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[22U] 
                            << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[21U] 
                                               >> 3U));
                    vlSelfRef.__PVT__pre_addr[22U] 
                        = ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[23U] 
                            << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[22U] 
                                               >> 3U));
                    vlSelfRef.__PVT__pre_addr[23U] 
                        = ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[24U] 
                            << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[23U] 
                                               >> 3U));
                    vlSelfRef.__PVT__pre_addr[24U] 
                        = ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[25U] 
                            << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[24U] 
                                               >> 3U));
                    vlSelfRef.__PVT__pre_addr[25U] 
                        = ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[26U] 
                            << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[25U] 
                                               >> 3U));
                    vlSelfRef.__PVT__pre_addr[26U] 
                        = ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                            << 0x0000001dU) | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[26U] 
                                               >> 3U));
                    vlSelfRef.__PVT__rb_v = 1U;
                    vlSelfRef.__PVT__rb_k = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk11__DOT__k;
                    vlSelfRef.__PVT__rb_w = (((QData)((IData)(vlSelfRef.__PVT__unnamedblk5__DOT__c[4U])) 
                                              << 0x0000003dU) 
                                             | (((QData)((IData)(vlSelfRef.__PVT__unnamedblk5__DOT__c[3U])) 
                                                 << 0x0000001dU) 
                                                | ((QData)((IData)(vlSelfRef.__PVT__unnamedblk5__DOT__c[2U])) 
                                                   >> 3U)));
                } else if (((IData)(vlSelfRef.__PVT__rb_v) 
                            & (vlSelfRef.__PVT__rb_k 
                               == vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk11__DOT__k))) {
                    if ((0U == (3U & (((0U == (0x0000001fU 
                                               & ((IData)(0x00000366U) 
                                                  + 
                                                  (0x0000007fU 
                                                   & (vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk11__DOT__k 
                                                      << 3U)))))
                                        ? 0U : (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                                                [(((IData)(0x00000367U) 
                                                   + 
                                                   (0x0000007fU 
                                                    & (vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk11__DOT__k 
                                                       << 3U))) 
                                                  >> 5U)] 
                                                << 
                                                ((IData)(0x00000020U) 
                                                 - 
                                                 (0x0000001fU 
                                                  & ((IData)(0x00000366U) 
                                                     + 
                                                     (0x0000007fU 
                                                      & (vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk11__DOT__k 
                                                         << 3U))))))) 
                                      | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                                         [(((IData)(0x00000366U) 
                                            + (0x0000007fU 
                                               & (vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk11__DOT__k 
                                                  << 3U))) 
                                           >> 5U)] 
                                         >> (0x0000001fU 
                                             & ((IData)(0x00000366U) 
                                                + (0x0000007fU 
                                                   & (vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk11__DOT__k 
                                                      << 3U))))))))) {
                        if ((1U & (~ (vlSelfRef.__PVT__unnamedblk5__DOT__c[4U] 
                                      >> 3U)))) {
                            __Vtask_s__27__sf = 3U;
                            __Vtask_s__27__fc = 4U;
                            __Vtask_s__27__pl = 5U;
                            __Vtask_s__27__ps = 0x0cU;
                            __Vtask_s__27__hb = 2U;
                            __Vtask_s__27__b0 = 0U;
                            __Vtask_s__27__na4_v = 0U;
                            __Vtask_s__27__na4 = 0U;
                            __Vtask_s__27__nsz_v = 0U;
                            __Vtask_s__27__nsz = 0U;
                            __Vtask_s__27__mode_v = 0U;
                            __Vtask_s__27__mode = 0U;
                            __Vtask_s__27__ar_v = 0U;
                            __Vtask_s__27__ar = 0U;
                            __Vtask_s__27__cfg_v = 0U;
                            __Vtask_s__27__cfgr = 0U;
                            __Vtask_s__27__ent_v = 0U;
                            __Vtask_s__27__ent = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__27__ent, (IData)(__Vtask_s__27__ent_v), __Vtask_s__27__cfgr, (IData)(__Vtask_s__27__cfg_v), __Vtask_s__27__ar, (IData)(__Vtask_s__27__ar_v), __Vtask_s__27__mode, (IData)(__Vtask_s__27__mode_v), __Vtask_s__27__nsz, (IData)(__Vtask_s__27__nsz_v), __Vtask_s__27__na4, (IData)(__Vtask_s__27__na4_v), __Vtask_s__27__b0, (IData)(__Vtask_s__27__hb), __Vtask_s__27__ps, (IData)(__Vtask_s__27__pl), __Vtask_s__27__fc, (IData)(__Vtask_s__27__sf));
                        }
                    } else if ((1U == (3U & (((0U == 
                                               (0x0000001fU 
                                                & ((IData)(0x00000366U) 
                                                   + 
                                                   (0x0000007fU 
                                                    & (vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk11__DOT__k 
                                                       << 3U)))))
                                               ? 0U
                                               : (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                                                  [
                                                  (((IData)(0x00000367U) 
                                                    + 
                                                    (0x0000007fU 
                                                     & (vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk11__DOT__k 
                                                        << 3U))) 
                                                   >> 5U)] 
                                                  << 
                                                  ((IData)(0x00000020U) 
                                                   - 
                                                   (0x0000001fU 
                                                    & ((IData)(0x00000366U) 
                                                       + 
                                                       (0x0000007fU 
                                                        & (vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk11__DOT__k 
                                                           << 3U))))))) 
                                             | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                                                [(((IData)(0x00000366U) 
                                                   + 
                                                   (0x0000007fU 
                                                    & (vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk11__DOT__k 
                                                       << 3U))) 
                                                  >> 5U)] 
                                                >> 
                                                (0x0000001fU 
                                                 & ((IData)(0x00000366U) 
                                                    + 
                                                    (0x0000007fU 
                                                     & (vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk11__DOT__k 
                                                        << 3U))))))))) {
                        if ((1U & (~ (vlSelfRef.__PVT__unnamedblk5__DOT__c[4U] 
                                      >> 3U)))) {
                            __Vtask_s__29__sf = 3U;
                            __Vtask_s__29__fc = 4U;
                            __Vtask_s__29__pl = 5U;
                            __Vtask_s__29__ps = 0x0cU;
                            __Vtask_s__29__hb = 2U;
                            __Vtask_s__29__b0 = 1U;
                            __Vtask_s__29__na4_v = 0U;
                            __Vtask_s__29__na4 = 0U;
                            __Vtask_s__29__nsz_v = 0U;
                            __Vtask_s__29__nsz = 0U;
                            __Vtask_s__29__mode_v = 0U;
                            __Vtask_s__29__mode = 0U;
                            __Vtask_s__29__ar_v = 0U;
                            __Vtask_s__29__ar = 0U;
                            __Vtask_s__29__cfg_v = 0U;
                            __Vtask_s__29__cfgr = 0U;
                            __Vtask_s__29__ent_v = 0U;
                            __Vtask_s__29__ent = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__29__ent, (IData)(__Vtask_s__29__ent_v), __Vtask_s__29__cfgr, (IData)(__Vtask_s__29__cfg_v), __Vtask_s__29__ar, (IData)(__Vtask_s__29__ar_v), __Vtask_s__29__mode, (IData)(__Vtask_s__29__mode_v), __Vtask_s__29__nsz, (IData)(__Vtask_s__29__nsz_v), __Vtask_s__29__na4, (IData)(__Vtask_s__29__na4_v), __Vtask_s__29__b0, (IData)(__Vtask_s__29__hb), __Vtask_s__29__ps, (IData)(__Vtask_s__29__pl), __Vtask_s__29__fc, (IData)(__Vtask_s__29__sf));
                        }
                    } else if ((3U == (3U & (((0U == 
                                               (0x0000001fU 
                                                & ((IData)(0x00000366U) 
                                                   + 
                                                   (0x0000007fU 
                                                    & (vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk11__DOT__k 
                                                       << 3U)))))
                                               ? 0U
                                               : (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                                                  [
                                                  (((IData)(0x00000367U) 
                                                    + 
                                                    (0x0000007fU 
                                                     & (vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk11__DOT__k 
                                                        << 3U))) 
                                                   >> 5U)] 
                                                  << 
                                                  ((IData)(0x00000020U) 
                                                   - 
                                                   (0x0000001fU 
                                                    & ((IData)(0x00000366U) 
                                                       + 
                                                       (0x0000007fU 
                                                        & (vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk11__DOT__k 
                                                           << 3U))))))) 
                                             | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                                                [(((IData)(0x00000366U) 
                                                   + 
                                                   (0x0000007fU 
                                                    & (vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk11__DOT__k 
                                                       << 3U))) 
                                                  >> 5U)] 
                                                >> 
                                                (0x0000001fU 
                                                 & ((IData)(0x00000366U) 
                                                    + 
                                                    (0x0000007fU 
                                                     & (vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk11__DOT__k 
                                                        << 3U))))))))) {
                        if ((1U & ((IData)(vlSelfRef.__PVT__rb_w) 
                                   & (vlSelfRef.__PVT__unnamedblk5__DOT__c[4U] 
                                      >> 3U)))) {
                            __Vtask_s__31__sf = 3U;
                            __Vtask_s__31__fc = 4U;
                            __Vtask_s__31__pl = 5U;
                            __Vtask_s__31__ps = 0x0cU;
                            __Vtask_s__31__hb = 2U;
                            __Vtask_s__31__b0 = 2U;
                            __Vtask_s__31__na4_v = 0U;
                            __Vtask_s__31__na4 = 0U;
                            __Vtask_s__31__nsz_v = 0U;
                            __Vtask_s__31__nsz = 0U;
                            __Vtask_s__31__mode_v = 0U;
                            __Vtask_s__31__mode = 0U;
                            __Vtask_s__31__ar_v = 0U;
                            __Vtask_s__31__ar = 0U;
                            __Vtask_s__31__cfg_v = 0U;
                            __Vtask_s__31__cfgr = 0U;
                            __Vtask_s__31__ent_v = 0U;
                            __Vtask_s__31__ent = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__31__ent, (IData)(__Vtask_s__31__ent_v), __Vtask_s__31__cfgr, (IData)(__Vtask_s__31__cfg_v), __Vtask_s__31__ar, (IData)(__Vtask_s__31__ar_v), __Vtask_s__31__mode, (IData)(__Vtask_s__31__mode_v), __Vtask_s__31__nsz, (IData)(__Vtask_s__31__nsz_v), __Vtask_s__31__na4, (IData)(__Vtask_s__31__na4_v), __Vtask_s__31__b0, (IData)(__Vtask_s__31__hb), __Vtask_s__31__ps, (IData)(__Vtask_s__31__pl), __Vtask_s__31__fc, (IData)(__Vtask_s__31__sf));
                        }
                    }
                    if (((0U != (0x000003ffU & (IData)(
                                                       (vlSelfRef.__PVT__rb_w 
                                                        >> 0x36U)))) 
                         & (0U == (0x000003ffU & ((vlSelfRef.__PVT__unnamedblk5__DOT__c[6U] 
                                                   << 7U) 
                                                  | (vlSelfRef.__PVT__unnamedblk5__DOT__c[5U] 
                                                     >> 0x00000019U)))))) {
                        __Vtask_s__33__sf = 3U;
                        __Vtask_s__33__fc = 4U;
                        __Vtask_s__33__pl = 5U;
                        __Vtask_s__33__ps = 0x0cU;
                        __Vtask_s__33__hb = 0U;
                        __Vtask_s__33__b0 = 3U;
                        __Vtask_s__33__na4_v = 0U;
                        __Vtask_s__33__na4 = 0U;
                        __Vtask_s__33__nsz_v = 0U;
                        __Vtask_s__33__nsz = 0U;
                        __Vtask_s__33__mode_v = 0U;
                        __Vtask_s__33__mode = 0U;
                        __Vtask_s__33__ar_v = 0U;
                        __Vtask_s__33__ar = 0U;
                        __Vtask_s__33__cfg_v = 0U;
                        __Vtask_s__33__cfgr = 0U;
                        __Vtask_s__33__ent_v = 0U;
                        __Vtask_s__33__ent = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__33__ent, (IData)(__Vtask_s__33__ent_v), __Vtask_s__33__cfgr, (IData)(__Vtask_s__33__cfg_v), __Vtask_s__33__ar, (IData)(__Vtask_s__33__ar_v), __Vtask_s__33__mode, (IData)(__Vtask_s__33__mode_v), __Vtask_s__33__nsz, (IData)(__Vtask_s__33__nsz_v), __Vtask_s__33__na4, (IData)(__Vtask_s__33__na4_v), __Vtask_s__33__b0, (IData)(__Vtask_s__33__hb), __Vtask_s__33__ps, (IData)(__Vtask_s__33__pl), __Vtask_s__33__fc, (IData)(__Vtask_s__33__sf));
                    }
                    if ((1U & ((IData)((vlSelfRef.__PVT__rb_w 
                                        >> 0x35U)) 
                               & (vlSelfRef.__PVT__unnamedblk5__DOT__c[5U] 
                                  >> 0x00000018U)))) {
                        __Vtask_s__35__sf = 3U;
                        __Vtask_s__35__fc = 4U;
                        __Vtask_s__35__pl = 5U;
                        __Vtask_s__35__ps = 0x0cU;
                        __Vtask_s__35__hb = 1U;
                        __Vtask_s__35__b0 = 3U;
                        __Vtask_s__35__na4_v = 0U;
                        __Vtask_s__35__na4 = 0U;
                        __Vtask_s__35__nsz_v = 0U;
                        __Vtask_s__35__nsz = 0U;
                        __Vtask_s__35__mode_v = 0U;
                        __Vtask_s__35__mode = 0U;
                        __Vtask_s__35__ar_v = 0U;
                        __Vtask_s__35__ar = 0U;
                        __Vtask_s__35__cfg_v = 0U;
                        __Vtask_s__35__cfgr = 0U;
                        __Vtask_s__35__ent_v = 0U;
                        __Vtask_s__35__ent = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__35__ent, (IData)(__Vtask_s__35__ent_v), __Vtask_s__35__cfgr, (IData)(__Vtask_s__35__cfg_v), __Vtask_s__35__ar, (IData)(__Vtask_s__35__ar_v), __Vtask_s__35__mode, (IData)(__Vtask_s__35__mode_v), __Vtask_s__35__nsz, (IData)(__Vtask_s__35__nsz_v), __Vtask_s__35__na4, (IData)(__Vtask_s__35__na4_v), __Vtask_s__35__b0, (IData)(__Vtask_s__35__hb), __Vtask_s__35__ps, (IData)(__Vtask_s__35__pl), __Vtask_s__35__fc, (IData)(__Vtask_s__35__sf));
                    }
                    vlSelfRef.__PVT__rb_v = 0U;
                }
            }
        }
        vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__i = 0U;
        while ((2U > vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__i)) {
            if ((0x0447U >= (0x000007ffU & ((IData)(0x00000224U) 
                                            * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__i)))) {
                __VExpandSel_WordIdx_8 = (0x0000003fU 
                                          & (((IData)(0x00000224U) 
                                              * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__i) 
                                             >> 5U));
                __VExpandSel_LoShift_8 = (0x0000001fU 
                                          & ((IData)(0x00000224U) 
                                             * vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__i));
                __VExpandSel_Aligned_8 = (0U == __VExpandSel_LoShift_8);
                if (__VExpandSel_Aligned_8) {
                    __VExpandSel_HiShift_8 = 0U;
                    __VExpandSel_HiMask_8 = 0U;
                } else {
                    __VExpandSel_HiShift_8 = ((IData)(0x00000020U) 
                                              - __VExpandSel_LoShift_8);
                    __VExpandSel_HiMask_8 = 0xffffffffU;
                }
                __Vtemp_1[0U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                   [((IData)(1U) + __VExpandSel_WordIdx_8)] 
                                   << __VExpandSel_HiShift_8) 
                                  & __VExpandSel_HiMask_8) 
                                 | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [__VExpandSel_WordIdx_8] 
                                    >> __VExpandSel_LoShift_8));
                __Vtemp_1[1U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                   [((IData)(2U) + __VExpandSel_WordIdx_8)] 
                                   << __VExpandSel_HiShift_8) 
                                  & __VExpandSel_HiMask_8) 
                                 | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(1U) + __VExpandSel_WordIdx_8)] 
                                    >> __VExpandSel_LoShift_8));
                __Vtemp_1[2U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                   [((IData)(3U) + __VExpandSel_WordIdx_8)] 
                                   << __VExpandSel_HiShift_8) 
                                  & __VExpandSel_HiMask_8) 
                                 | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(2U) + __VExpandSel_WordIdx_8)] 
                                    >> __VExpandSel_LoShift_8));
                __Vtemp_1[3U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                   [((IData)(4U) + __VExpandSel_WordIdx_8)] 
                                   << __VExpandSel_HiShift_8) 
                                  & __VExpandSel_HiMask_8) 
                                 | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(3U) + __VExpandSel_WordIdx_8)] 
                                    >> __VExpandSel_LoShift_8));
                __Vtemp_1[4U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                   [((IData)(5U) + __VExpandSel_WordIdx_8)] 
                                   << __VExpandSel_HiShift_8) 
                                  & __VExpandSel_HiMask_8) 
                                 | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(4U) + __VExpandSel_WordIdx_8)] 
                                    >> __VExpandSel_LoShift_8));
                __Vtemp_1[5U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                   [((IData)(6U) + __VExpandSel_WordIdx_8)] 
                                   << __VExpandSel_HiShift_8) 
                                  & __VExpandSel_HiMask_8) 
                                 | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(5U) + __VExpandSel_WordIdx_8)] 
                                    >> __VExpandSel_LoShift_8));
                __Vtemp_1[6U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                   [((IData)(7U) + __VExpandSel_WordIdx_8)] 
                                   << __VExpandSel_HiShift_8) 
                                  & __VExpandSel_HiMask_8) 
                                 | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(6U) + __VExpandSel_WordIdx_8)] 
                                    >> __VExpandSel_LoShift_8));
                __Vtemp_1[7U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                   [((IData)(8U) + __VExpandSel_WordIdx_8)] 
                                   << __VExpandSel_HiShift_8) 
                                  & __VExpandSel_HiMask_8) 
                                 | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(7U) + __VExpandSel_WordIdx_8)] 
                                    >> __VExpandSel_LoShift_8));
                __Vtemp_1[8U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                   [((IData)(9U) + __VExpandSel_WordIdx_8)] 
                                   << __VExpandSel_HiShift_8) 
                                  & __VExpandSel_HiMask_8) 
                                 | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(8U) + __VExpandSel_WordIdx_8)] 
                                    >> __VExpandSel_LoShift_8));
                __Vtemp_1[9U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                   [((IData)(0x0000000aU) 
                                     + __VExpandSel_WordIdx_8)] 
                                   << __VExpandSel_HiShift_8) 
                                  & __VExpandSel_HiMask_8) 
                                 | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(9U) + __VExpandSel_WordIdx_8)] 
                                    >> __VExpandSel_LoShift_8));
                __Vtemp_1[10U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(0x0000000bU) 
                                      + __VExpandSel_WordIdx_8)] 
                                    << __VExpandSel_HiShift_8) 
                                   & __VExpandSel_HiMask_8) 
                                  | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                     [((IData)(0x0000000aU) 
                                       + __VExpandSel_WordIdx_8)] 
                                     >> __VExpandSel_LoShift_8));
                __Vtemp_1[11U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(0x0000000cU) 
                                      + __VExpandSel_WordIdx_8)] 
                                    << __VExpandSel_HiShift_8) 
                                   & __VExpandSel_HiMask_8) 
                                  | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                     [((IData)(0x0000000bU) 
                                       + __VExpandSel_WordIdx_8)] 
                                     >> __VExpandSel_LoShift_8));
                __Vtemp_1[12U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(0x0000000dU) 
                                      + __VExpandSel_WordIdx_8)] 
                                    << __VExpandSel_HiShift_8) 
                                   & __VExpandSel_HiMask_8) 
                                  | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                     [((IData)(0x0000000cU) 
                                       + __VExpandSel_WordIdx_8)] 
                                     >> __VExpandSel_LoShift_8));
                __Vtemp_1[13U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(0x0000000eU) 
                                      + __VExpandSel_WordIdx_8)] 
                                    << __VExpandSel_HiShift_8) 
                                   & __VExpandSel_HiMask_8) 
                                  | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                     [((IData)(0x0000000dU) 
                                       + __VExpandSel_WordIdx_8)] 
                                     >> __VExpandSel_LoShift_8));
                __Vtemp_1[14U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(0x0000000fU) 
                                      + __VExpandSel_WordIdx_8)] 
                                    << __VExpandSel_HiShift_8) 
                                   & __VExpandSel_HiMask_8) 
                                  | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                     [((IData)(0x0000000eU) 
                                       + __VExpandSel_WordIdx_8)] 
                                     >> __VExpandSel_LoShift_8));
                __Vtemp_1[15U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(0x00000010U) 
                                      + __VExpandSel_WordIdx_8)] 
                                    << __VExpandSel_HiShift_8) 
                                   & __VExpandSel_HiMask_8) 
                                  | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                     [((IData)(0x0000000fU) 
                                       + __VExpandSel_WordIdx_8)] 
                                     >> __VExpandSel_LoShift_8));
                __Vtemp_1[16U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(0x00000011U) 
                                      + __VExpandSel_WordIdx_8)] 
                                    << __VExpandSel_HiShift_8) 
                                   & __VExpandSel_HiMask_8) 
                                  | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                     [((IData)(0x00000010U) 
                                       + __VExpandSel_WordIdx_8)] 
                                     >> __VExpandSel_LoShift_8));
                __Vtemp_1[17U] = (((((0x00000011U <= __VExpandSel_WordIdx_8)
                                      ? 0U : vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                     [((IData)(0x00000012U) 
                                       + __VExpandSel_WordIdx_8)]) 
                                    << __VExpandSel_HiShift_8) 
                                   & __VExpandSel_HiMask_8) 
                                  | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                     [((IData)(0x00000011U) 
                                       + __VExpandSel_WordIdx_8)] 
                                     >> __VExpandSel_LoShift_8));
            } else {
                VL_ASSIGN_W(548, __Vtemp_1, Variane_testharness__ConstPool__CONST_h523eb417_0);
            }
            vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[0U] 
                = __Vtemp_1[0U];
            vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[1U] 
                = __Vtemp_1[1U];
            vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[2U] 
                = __Vtemp_1[2U];
            vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[3U] 
                = __Vtemp_1[3U];
            vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[4U] 
                = __Vtemp_1[4U];
            vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[5U] 
                = __Vtemp_1[5U];
            vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[6U] 
                = __Vtemp_1[6U];
            vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[7U] 
                = __Vtemp_1[7U];
            vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[8U] 
                = __Vtemp_1[8U];
            vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[9U] 
                = __Vtemp_1[9U];
            vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[10U] 
                = __Vtemp_1[10U];
            vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[11U] 
                = __Vtemp_1[11U];
            vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[12U] 
                = __Vtemp_1[12U];
            vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[13U] 
                = __Vtemp_1[13U];
            vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[14U] 
                = __Vtemp_1[14U];
            vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[15U] 
                = __Vtemp_1[15U];
            vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[16U] 
                = __Vtemp_1[16U];
            vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[17U] 
                = (0x0000000fU & __Vtemp_1[17U]);
            if ((8U & vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[17U])) {
                __Vtask_check_access__37__is_fetch = 1U;
                __Vtask_check_access__37__cause = 0ULL;
                __Vtask_check_access__37__trapped = 0U;
                __Vtask_check_access__37__r[0U] = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[0U];
                __Vtask_check_access__37__r[1U] = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[1U];
                __Vtask_check_access__37__r[2U] = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[2U];
                __Vtask_check_access__37__r[3U] = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[3U];
                __Vtask_check_access__37__r[4U] = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[4U];
                __Vtask_check_access__37__r[5U] = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[5U];
                __Vtask_check_access__37__r[6U] = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[6U];
                __Vtask_check_access__37__r[7U] = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[7U];
                __Vtask_check_access__37__r[8U] = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[8U];
                __Vtask_check_access__37__r[9U] = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[9U];
                __Vtask_check_access__37__r[10U] = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[10U];
                __Vtask_check_access__37__r[11U] = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[11U];
                __Vtask_check_access__37__r[12U] = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[12U];
                __Vtask_check_access__37__r[13U] = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[13U];
                __Vtask_check_access__37__r[14U] = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[14U];
                __Vtask_check_access__37__r[15U] = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[15U];
                __Vtask_check_access__37__r[16U] = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[16U];
                __Vtask_check_access__37__r[17U] = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[17U];
                {
                    __Vtask_check_access__37__a = 0;
                    __Vtask_check_access__37__sz = 0U;
                    __Vtask_check_access__37__k = 0U;
                    __Vtask_check_access__37__nm = 0U;
                    __Vtask_check_access__37__fault = 0U;
                    __Vtask_check_access__37__is_ld = 0U;
                    __Vtask_check_access__37__is_st = 0U;
                    __Vtask_check_access__37__pr = 0U;
                    __Vtask_check_access__37__pw = 0U;
                    __Vtask_check_access__37__px = 0U;
                    __Vtask_check_access__37__p = 0;
                    if ((1U & ((~ (IData)(__Vtask_check_access__37__is_fetch)) 
                               & (__Vtask_check_access__37__r[4U] 
                                  >> 0x00000010U)))) {
                        goto __Vlabel0;
                    }
                    if (((IData)(__Vtask_check_access__37__is_fetch) 
                         & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[0U] 
                            >> 1U))) {
                        goto __Vlabel0;
                    }
                    if (__Vtask_check_access__37__is_fetch) {
                        __Vtask_check_access__37____VlefCond_1 
                            = (((QData)((IData)(__Vtask_check_access__37__r[16U])) 
                                << 0x00000021U) | (
                                                   ((QData)((IData)(__Vtask_check_access__37__r[15U])) 
                                                    << 1U) 
                                                   | ((QData)((IData)(__Vtask_check_access__37__r[14U])) 
                                                      >> 0x0000001fU)));
                        __Vtask_check_access__37__a 
                            = __Vtask_check_access__37____VlefCond_1;
                        __Vtask_check_access__37____VlefCond_3 
                            = ((IData)((0x40000000U 
                                        == (0x60000000U 
                                            & __Vtask_check_access__37__r[13U])))
                                ? 4U : 2U);
                    } else {
                        __Vfunc_is_atomic__38__m = 
                            (0x000001ffU & (__Vtask_check_access__37__r[13U] 
                                            >> 0x00000014U));
                        __Vfunc_is_atomic__38__Vfuncout = 0U;
                        __Vfunc_is_lr__39__m = __Vfunc_is_atomic__38__m;
                        __Vfunc_is_lr__39__Vfuncout = 0U;
                        __Vfunc_is_lr__39__Vfuncout 
                            = ((0x004eU == (IData)(__Vfunc_is_lr__39__m)) 
                               | (0x0059U == (IData)(__Vfunc_is_lr__39__m)));
                        __Vfunc_is_atomic__38____VlefCall_0__is_lr 
                            = __Vfunc_is_lr__39__Vfuncout;
                        __Vfunc_is_sc__40__m = __Vfunc_is_atomic__38__m;
                        __Vfunc_is_sc__40__Vfuncout = 0U;
                        __Vfunc_is_sc__40__Vfuncout 
                            = ((0x004fU == (IData)(__Vfunc_is_sc__40__m)) 
                               | (0x005aU == (IData)(__Vfunc_is_sc__40__m)));
                        __Vfunc_is_atomic__38____VlefCall_1__is_sc 
                            = __Vfunc_is_sc__40__Vfuncout;
                        __Vfunc_is_amo_rmw__41__m = __Vfunc_is_atomic__38__m;
                        __Vfunc_is_amo_rmw__41__Vfuncout = 0U;
                        __Vfunc_is_amo_rmw__41__Vfuncout 
                            = (((0x0050U <= (IData)(__Vfunc_is_amo_rmw__41__m)) 
                                & (0x0058U >= (IData)(__Vfunc_is_amo_rmw__41__m))) 
                               | ((0x005bU <= (IData)(__Vfunc_is_amo_rmw__41__m)) 
                                  & (0x0063U >= (IData)(__Vfunc_is_amo_rmw__41__m))));
                        __Vfunc_is_atomic__38____VlefCall_2__is_amo_rmw 
                            = __Vfunc_is_amo_rmw__41__Vfuncout;
                        __Vfunc_is_atomic__38__Vfuncout 
                            = (((IData)(__Vfunc_is_atomic__38____VlefCall_0__is_lr) 
                                | (IData)(__Vfunc_is_atomic__38____VlefCall_1__is_sc)) 
                               | (IData)(__Vfunc_is_atomic__38____VlefCall_2__is_amo_rmw));
                        __Vtask_check_access__37____VlefCall_0__is_atomic 
                            = __Vfunc_is_atomic__38__Vfuncout;
                        __Vtask_check_access__37____VlefCond_1 
                            = ((IData)(__Vtask_check_access__37____VlefCall_0__is_atomic)
                                ? (((QData)((IData)(__Vtask_check_access__37__r[12U])) 
                                    << 0x0000002fU) 
                                   | (((QData)((IData)(__Vtask_check_access__37__r[11U])) 
                                       << 0x0000000fU) 
                                      | ((QData)((IData)(__Vtask_check_access__37__r[10U])) 
                                         >> 0x00000011U)))
                                : (((QData)((IData)(__Vtask_check_access__37__r[6U])) 
                                    << 0x0000002fU) 
                                   | (((QData)((IData)(__Vtask_check_access__37__r[5U])) 
                                       << 0x0000000fU) 
                                      | ((QData)((IData)(__Vtask_check_access__37__r[4U])) 
                                         >> 0x00000011U))));
                        __Vtask_check_access__37__a 
                            = __Vtask_check_access__37____VlefCond_1;
                        __Vfunc_mem_size_log2__42__m 
                            = (0x000001ffU & (__Vtask_check_access__37__r[13U] 
                                              >> 0x00000014U));
                        __Vfunc_mem_size_log2__42__Vfuncout = 0U;
                        __Vfunc_mem_size_log2__42__Vfuncout 
                            = ((0x00000100U & (IData)(__Vfunc_mem_size_log2__42__m))
                                ? 3U : ((0x00000080U 
                                         & (IData)(__Vfunc_mem_size_log2__42__m))
                                         ? 3U : ((0x00000040U 
                                                  & (IData)(__Vfunc_mem_size_log2__42__m))
                                                  ? 
                                                 ((0x00000020U 
                                                   & (IData)(__Vfunc_mem_size_log2__42__m))
                                                   ? 
                                                  ((0x00000010U 
                                                    & (IData)(__Vfunc_mem_size_log2__42__m))
                                                    ? 3U
                                                    : 
                                                   ((8U 
                                                     & (IData)(__Vfunc_mem_size_log2__42__m))
                                                     ? 3U
                                                     : 
                                                    ((4U 
                                                      & (IData)(__Vfunc_mem_size_log2__42__m))
                                                      ? 
                                                     ((2U 
                                                       & (IData)(__Vfunc_mem_size_log2__42__m))
                                                       ? 3U
                                                       : 2U)
                                                      : 3U)))
                                                   : 
                                                  ((0x00000010U 
                                                    & (IData)(__Vfunc_mem_size_log2__42__m))
                                                    ? 
                                                   ((8U 
                                                     & (IData)(__Vfunc_mem_size_log2__42__m))
                                                     ? 
                                                    ((4U 
                                                      & (IData)(__Vfunc_mem_size_log2__42__m))
                                                      ? 3U
                                                      : 
                                                     ((2U 
                                                       & (IData)(__Vfunc_mem_size_log2__42__m))
                                                       ? 3U
                                                       : 
                                                      ((1U 
                                                        & (IData)(__Vfunc_mem_size_log2__42__m))
                                                        ? 3U
                                                        : 2U)))
                                                     : 2U)
                                                    : 
                                                   ((8U 
                                                     & (IData)(__Vfunc_mem_size_log2__42__m))
                                                     ? 
                                                    ((4U 
                                                      & (IData)(__Vfunc_mem_size_log2__42__m))
                                                      ? 
                                                     ((2U 
                                                       & (IData)(__Vfunc_mem_size_log2__42__m))
                                                       ? 2U
                                                       : 3U)
                                                      : 3U)
                                                     : 3U)))
                                                  : 
                                                 ((0x00000020U 
                                                   & (IData)(__Vfunc_mem_size_log2__42__m))
                                                   ? 3U
                                                   : 
                                                  ((0x00000010U 
                                                    & (IData)(__Vfunc_mem_size_log2__42__m))
                                                    ? 
                                                   ((8U 
                                                     & (IData)(__Vfunc_mem_size_log2__42__m))
                                                     ? 3U
                                                     : 
                                                    ((4U 
                                                      & (IData)(__Vfunc_mem_size_log2__42__m))
                                                      ? 
                                                     ((2U 
                                                       & (IData)(__Vfunc_mem_size_log2__42__m))
                                                       ? 3U
                                                       : 
                                                      ((1U 
                                                        & (IData)(__Vfunc_mem_size_log2__42__m))
                                                        ? 3U
                                                        : 2U))
                                                      : 
                                                     ((2U 
                                                       & (IData)(__Vfunc_mem_size_log2__42__m))
                                                       ? 
                                                      ((1U 
                                                        & (IData)(__Vfunc_mem_size_log2__42__m))
                                                        ? 1U
                                                        : 0U)
                                                       : 
                                                      ((1U 
                                                        & (IData)(__Vfunc_mem_size_log2__42__m))
                                                        ? 2U
                                                        : 1U))))
                                                    : 
                                                   ((8U 
                                                     & (IData)(__Vfunc_mem_size_log2__42__m))
                                                     ? 
                                                    ((4U 
                                                      & (IData)(__Vfunc_mem_size_log2__42__m))
                                                      ? 
                                                     ((2U 
                                                       & (IData)(__Vfunc_mem_size_log2__42__m))
                                                       ? 
                                                      ((1U 
                                                        & (IData)(__Vfunc_mem_size_log2__42__m))
                                                        ? 0U
                                                        : 3U)
                                                       : 
                                                      ((1U 
                                                        & (IData)(__Vfunc_mem_size_log2__42__m))
                                                        ? 2U
                                                        : 1U))
                                                      : 
                                                     ((2U 
                                                       & (IData)(__Vfunc_mem_size_log2__42__m))
                                                       ? 
                                                      ((1U 
                                                        & (IData)(__Vfunc_mem_size_log2__42__m))
                                                        ? 0U
                                                        : 3U)
                                                       : 3U))
                                                     : 3U))))));
                        __Vtask_check_access__37____VlefCall_2__mem_size_log2 
                            = __Vfunc_mem_size_log2__42__Vfuncout;
                        __Vtask_check_access__37____VlefCond_3 
                            = VL_SHIFTL_III(32,32,32, (IData)(1U), __Vtask_check_access__37____VlefCall_2__mem_size_log2);
                    }
                    __Vtask_check_access__37__sz = __Vtask_check_access__37____VlefCond_3;
                    __Vfunc_is_load_mn__43__m = (0x000001ffU 
                                                 & (__Vtask_check_access__37__r[13U] 
                                                    >> 0x00000014U));
                    __Vfunc_is_load_mn__43__Vfuncout = 0U;
                    __Vfunc_is_load_mn__43__Vfuncout 
                        = (((((((0x000bU == (IData)(__Vfunc_is_load_mn__43__m)) 
                                | (0x000cU == (IData)(__Vfunc_is_load_mn__43__m))) 
                               | (0x000dU == (IData)(__Vfunc_is_load_mn__43__m))) 
                              | (0x000eU == (IData)(__Vfunc_is_load_mn__43__m))) 
                             | (0x000fU == (IData)(__Vfunc_is_load_mn__43__m))) 
                            | (0x0010U == (IData)(__Vfunc_is_load_mn__43__m))) 
                           | (0x0011U == (IData)(__Vfunc_is_load_mn__43__m)));
                    __Vtask_check_access__37____VlefCall_4__is_load_mn 
                        = __Vfunc_is_load_mn__43__Vfuncout;
                    __Vfunc_is_fp_load__44__m = (0x000001ffU 
                                                 & (__Vtask_check_access__37__r[13U] 
                                                    >> 0x00000014U));
                    __Vfunc_is_fp_load__44__Vfuncout = 0U;
                    __Vfunc_is_fp_load__44__Vfuncout 
                        = ((0x0064U == (IData)(__Vfunc_is_fp_load__44__m)) 
                           | (0x0082U == (IData)(__Vfunc_is_fp_load__44__m)));
                    __Vtask_check_access__37____VlefCall_5__is_fp_load 
                        = __Vfunc_is_fp_load__44__Vfuncout;
                    __Vtask_check_access__37__is_ld 
                        = ((~ (IData)(__Vtask_check_access__37__is_fetch)) 
                           & ((IData)(__Vtask_check_access__37____VlefCall_4__is_load_mn) 
                              | (IData)(__Vtask_check_access__37____VlefCall_5__is_fp_load)));
                    __Vfunc_is_any_store__45__m = (0x000001ffU 
                                                   & (__Vtask_check_access__37__r[13U] 
                                                      >> 0x00000014U));
                    __Vfunc_is_any_store__45__Vfuncout = 0U;
                    __Vfunc_is_store_mn__46__m = __Vfunc_is_any_store__45__m;
                    __Vfunc_is_store_mn__46__Vfuncout = 0U;
                    __Vfunc_is_store_mn__46__Vfuncout 
                        = ((((0x0012U == (IData)(__Vfunc_is_store_mn__46__m)) 
                             | (0x0013U == (IData)(__Vfunc_is_store_mn__46__m))) 
                            | (0x0014U == (IData)(__Vfunc_is_store_mn__46__m))) 
                           | (0x0015U == (IData)(__Vfunc_is_store_mn__46__m)));
                    __Vfunc_is_any_store__45____VlefCall_0__is_store_mn 
                        = __Vfunc_is_store_mn__46__Vfuncout;
                    __Vfunc_is_fp_store__47__m = __Vfunc_is_any_store__45__m;
                    __Vfunc_is_fp_store__47__Vfuncout = 0U;
                    __Vfunc_is_fp_store__47__Vfuncout 
                        = ((0x0065U == (IData)(__Vfunc_is_fp_store__47__m)) 
                           | (0x0083U == (IData)(__Vfunc_is_fp_store__47__m)));
                    __Vfunc_is_any_store__45____VlefCall_1__is_fp_store 
                        = __Vfunc_is_fp_store__47__Vfuncout;
                    __Vfunc_is_any_store__45__Vfuncout 
                        = ((IData)(__Vfunc_is_any_store__45____VlefCall_0__is_store_mn) 
                           | (IData)(__Vfunc_is_any_store__45____VlefCall_1__is_fp_store));
                    __Vtask_check_access__37____VlefCall_6__is_any_store 
                        = __Vfunc_is_any_store__45__Vfuncout;
                    __Vtask_check_access__37__is_st 
                        = ((~ (IData)(__Vtask_check_access__37__is_fetch)) 
                           & (IData)(__Vtask_check_access__37____VlefCall_6__is_any_store));
                    __Vtask_check_access__37__fault 
                        = ((IData)(__Vtask_check_access__37__trapped) 
                           & (((1ULL == __Vtask_check_access__37__cause) 
                               | (5ULL == __Vtask_check_access__37__cause)) 
                              | (7ULL == __Vtask_check_access__37__cause)));
                    __Vtask_check_access__37__p = (3U 
                                                   & ((1U 
                                                       & ((~ (IData)(__Vtask_check_access__37__is_fetch)) 
                                                          & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                                             >> 0x00000014U)))
                                                       ? 
                                                      ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                                        << 0x00000012U) 
                                                       | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                                          >> 0x0000000eU))
                                                       : 
                                                      ((__Vtask_check_access__37__r[0U] 
                                                        << 0x0000001fU) 
                                                       | (__Vtask_check_access__37__r[0U] 
                                                          >> 1U))));
                    __Vfunc_pmp_match__48__sz = __Vtask_check_access__37__sz;
                    __Vfunc_pmp_match__48__pa = __Vtask_check_access__37__a;
                    __Vfunc_pmp_match__48__Vfuncout = 0U;
                    __Vfunc_pmp_match__48__nmatch = 0U;
                    __Vfunc_pmp_match__48__first = 0U;
                    __Vfunc_pmp_match__48__first = 0xffffffffU;
                    __Vfunc_pmp_match__48__nmatch = 0U;
                    __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0;
                    __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__hi = 0;
                    __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    if ((1U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                      >> 6U)))) {
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0ULL;
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__hi 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[1U])) 
                                   << 0x0000001fU) 
                                  | (0x7ffffffffffffffcULL 
                                     & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[0U])) 
                                        >> 1U))));
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__48__pa 
                                >= __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__48__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__48__sz))) 
                                  <= __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__hi));
                    } else if ((3U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                             >> 6U)))) {
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg = 0U;
                        __Vfunc_napot_lg__49__a = (0x003fffffffffffffULL 
                                                   & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[1U])) 
                                                       << 0x0000001dU) 
                                                      | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[0U])) 
                                                         >> 3U)));
                        __Vfunc_napot_lg__49__Vfuncout = 0U;
                        __Vfunc_napot_lg__49__t = 0U;
                        __Vfunc_napot_lg__49__t = 0U;
                        while ((VL_GTS_III(32, 0x00000036U, __Vfunc_napot_lg__49__t) 
                                & ((0x35U >= (0x0000003fU 
                                              & __Vfunc_napot_lg__49__t)) 
                                   && (1U & (IData)(
                                                    (__Vfunc_napot_lg__49__a 
                                                     >> 
                                                     (0x0000003fU 
                                                      & __Vfunc_napot_lg__49__t))))))) {
                            __Vfunc_napot_lg__49__t 
                                = ((IData)(1U) + __Vfunc_napot_lg__49__t);
                        }
                        __Vfunc_napot_lg__49__Vfuncout 
                            = ((IData)(3U) + __Vfunc_napot_lg__49__t);
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg 
                            = __Vfunc_napot_lg__49__Vfuncout;
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & ((((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[1U])) 
                                    << 0x0000001fU) 
                                   | (0x7ffffffffffffffcULL 
                                      & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[0U])) 
                                         >> 1U))) & 
                                  (~ (VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg) 
                                      - 1ULL))));
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__48__pa 
                                >= __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__48__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__48__sz))) 
                                  <= (__Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                      + VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg))));
                    }
                    __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0;
                    __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__hi = 0;
                    if (__Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m) {
                        __Vfunc_pmp_match__48__nmatch 
                            = ((IData)(1U) + __Vfunc_pmp_match__48__nmatch);
                        if (VL_GTS_III(32, 0U, __Vfunc_pmp_match__48__first)) {
                            __Vfunc_pmp_match__48__first = 0U;
                        }
                    }
                    __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    if ((1U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                      >> 0x0000000eU)))) {
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[1U])) 
                                   << 0x0000001fU) 
                                  | (0x7ffffffffffffffcULL 
                                     & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[0U])) 
                                        >> 1U))));
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__hi 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[3U])) 
                                   << 0x00000029U) 
                                  | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[2U])) 
                                      << 9U) | (0x000001fffffffffcULL 
                                                & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[1U])) 
                                                   >> 0x00000017U)))));
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__48__pa 
                                >= __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__48__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__48__sz))) 
                                  <= __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__hi));
                    } else if ((3U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                             >> 0x0000000eU)))) {
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg = 0U;
                        __Vfunc_napot_lg__49__a = (0x003fffffffffffffULL 
                                                   & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[3U])) 
                                                       << 0x00000027U) 
                                                      | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[2U])) 
                                                          << 7U) 
                                                         | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[1U])) 
                                                            >> 0x00000019U))));
                        __Vfunc_napot_lg__49__Vfuncout = 0U;
                        __Vfunc_napot_lg__49__t = 0U;
                        __Vfunc_napot_lg__49__t = 0U;
                        while ((VL_GTS_III(32, 0x00000036U, __Vfunc_napot_lg__49__t) 
                                & ((0x35U >= (0x0000003fU 
                                              & __Vfunc_napot_lg__49__t)) 
                                   && (1U & (IData)(
                                                    (__Vfunc_napot_lg__49__a 
                                                     >> 
                                                     (0x0000003fU 
                                                      & __Vfunc_napot_lg__49__t))))))) {
                            __Vfunc_napot_lg__49__t 
                                = ((IData)(1U) + __Vfunc_napot_lg__49__t);
                        }
                        __Vfunc_napot_lg__49__Vfuncout 
                            = ((IData)(3U) + __Vfunc_napot_lg__49__t);
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg 
                            = __Vfunc_napot_lg__49__Vfuncout;
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & ((((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[3U])) 
                                    << 0x00000029U) 
                                   | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[2U])) 
                                       << 9U) | (0x000001fffffffffcULL 
                                                 & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[1U])) 
                                                    >> 0x00000017U)))) 
                                  & (~ (VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg) 
                                        - 1ULL))));
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__48__pa 
                                >= __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__48__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__48__sz))) 
                                  <= (__Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                      + VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg))));
                    }
                    __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0;
                    __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__hi = 0;
                    if (__Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m) {
                        __Vfunc_pmp_match__48__nmatch 
                            = ((IData)(1U) + __Vfunc_pmp_match__48__nmatch);
                        if (VL_GTS_III(32, 0U, __Vfunc_pmp_match__48__first)) {
                            __Vfunc_pmp_match__48__first = 1U;
                        }
                    }
                    __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    if ((1U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                      >> 0x00000016U)))) {
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[3U])) 
                                   << 0x00000029U) 
                                  | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[2U])) 
                                      << 9U) | (0x000001fffffffffcULL 
                                                & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[1U])) 
                                                   >> 0x00000017U)))));
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__hi 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[5U])) 
                                   << 0x00000033U) 
                                  | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[4U])) 
                                      << 0x00000013U) 
                                     | (0x0007fffffffffffcULL 
                                        & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[3U])) 
                                           >> 0x0000000dU)))));
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__48__pa 
                                >= __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__48__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__48__sz))) 
                                  <= __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__hi));
                    } else if ((3U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                             >> 0x00000016U)))) {
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg = 0U;
                        __Vfunc_napot_lg__49__a = (0x003fffffffffffffULL 
                                                   & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[5U])) 
                                                       << 0x00000031U) 
                                                      | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[4U])) 
                                                          << 0x00000011U) 
                                                         | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[3U])) 
                                                            >> 0x0000000fU))));
                        __Vfunc_napot_lg__49__Vfuncout = 0U;
                        __Vfunc_napot_lg__49__t = 0U;
                        __Vfunc_napot_lg__49__t = 0U;
                        while ((VL_GTS_III(32, 0x00000036U, __Vfunc_napot_lg__49__t) 
                                & ((0x35U >= (0x0000003fU 
                                              & __Vfunc_napot_lg__49__t)) 
                                   && (1U & (IData)(
                                                    (__Vfunc_napot_lg__49__a 
                                                     >> 
                                                     (0x0000003fU 
                                                      & __Vfunc_napot_lg__49__t))))))) {
                            __Vfunc_napot_lg__49__t 
                                = ((IData)(1U) + __Vfunc_napot_lg__49__t);
                        }
                        __Vfunc_napot_lg__49__Vfuncout 
                            = ((IData)(3U) + __Vfunc_napot_lg__49__t);
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg 
                            = __Vfunc_napot_lg__49__Vfuncout;
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & ((((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[5U])) 
                                    << 0x00000033U) 
                                   | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[4U])) 
                                       << 0x00000013U) 
                                      | (0x0007fffffffffffcULL 
                                         & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[3U])) 
                                            >> 0x0000000dU)))) 
                                  & (~ (VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg) 
                                        - 1ULL))));
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__48__pa 
                                >= __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__48__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__48__sz))) 
                                  <= (__Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                      + VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg))));
                    }
                    __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0;
                    __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__hi = 0;
                    if (__Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m) {
                        __Vfunc_pmp_match__48__nmatch 
                            = ((IData)(1U) + __Vfunc_pmp_match__48__nmatch);
                        if (VL_GTS_III(32, 0U, __Vfunc_pmp_match__48__first)) {
                            __Vfunc_pmp_match__48__first = 2U;
                        }
                    }
                    __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    if ((1U == (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                >> 0x0000001eU))) {
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[5U])) 
                                   << 0x00000033U) 
                                  | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[4U])) 
                                      << 0x00000013U) 
                                     | (0x0007fffffffffffcULL 
                                        & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[3U])) 
                                           >> 0x0000000dU)))));
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__hi 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[6U])) 
                                   << 0x0000001dU) 
                                  | (0x1ffffffffffffffcULL 
                                     & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[5U])) 
                                        >> 3U))));
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__48__pa 
                                >= __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__48__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__48__sz))) 
                                  <= __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__hi));
                    } else if ((3U == (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                       >> 0x0000001eU))) {
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg = 0U;
                        __Vfunc_napot_lg__49__a = (0x003fffffffffffffULL 
                                                   & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[6U])) 
                                                       << 0x0000001bU) 
                                                      | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[5U])) 
                                                         >> 5U)));
                        __Vfunc_napot_lg__49__Vfuncout = 0U;
                        __Vfunc_napot_lg__49__t = 0U;
                        __Vfunc_napot_lg__49__t = 0U;
                        while ((VL_GTS_III(32, 0x00000036U, __Vfunc_napot_lg__49__t) 
                                & ((0x35U >= (0x0000003fU 
                                              & __Vfunc_napot_lg__49__t)) 
                                   && (1U & (IData)(
                                                    (__Vfunc_napot_lg__49__a 
                                                     >> 
                                                     (0x0000003fU 
                                                      & __Vfunc_napot_lg__49__t))))))) {
                            __Vfunc_napot_lg__49__t 
                                = ((IData)(1U) + __Vfunc_napot_lg__49__t);
                        }
                        __Vfunc_napot_lg__49__Vfuncout 
                            = ((IData)(3U) + __Vfunc_napot_lg__49__t);
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg 
                            = __Vfunc_napot_lg__49__Vfuncout;
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & ((((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[6U])) 
                                    << 0x0000001dU) 
                                   | (0x1ffffffffffffffcULL 
                                      & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[5U])) 
                                         >> 3U))) & 
                                  (~ (VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg) 
                                      - 1ULL))));
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__48__pa 
                                >= __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__48__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__48__sz))) 
                                  <= (__Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                      + VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg))));
                    }
                    __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0;
                    __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__hi = 0;
                    if (__Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m) {
                        __Vfunc_pmp_match__48__nmatch 
                            = ((IData)(1U) + __Vfunc_pmp_match__48__nmatch);
                        if (VL_GTS_III(32, 0U, __Vfunc_pmp_match__48__first)) {
                            __Vfunc_pmp_match__48__first = 3U;
                        }
                    }
                    __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    if ((1U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                      >> 6U)))) {
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[6U])) 
                                   << 0x0000001dU) 
                                  | (0x1ffffffffffffffcULL 
                                     & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[5U])) 
                                        >> 3U))));
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__hi 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[8U])) 
                                   << 0x00000027U) 
                                  | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[7U])) 
                                      << 7U) | (0x0000007ffffffffcULL 
                                                & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[6U])) 
                                                   >> 0x00000019U)))));
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__48__pa 
                                >= __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__48__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__48__sz))) 
                                  <= __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__hi));
                    } else if ((3U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                             >> 6U)))) {
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg = 0U;
                        __Vfunc_napot_lg__49__a = (0x003fffffffffffffULL 
                                                   & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[8U])) 
                                                       << 0x00000025U) 
                                                      | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[7U])) 
                                                          << 5U) 
                                                         | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[6U])) 
                                                            >> 0x0000001bU))));
                        __Vfunc_napot_lg__49__Vfuncout = 0U;
                        __Vfunc_napot_lg__49__t = 0U;
                        __Vfunc_napot_lg__49__t = 0U;
                        while ((VL_GTS_III(32, 0x00000036U, __Vfunc_napot_lg__49__t) 
                                & ((0x35U >= (0x0000003fU 
                                              & __Vfunc_napot_lg__49__t)) 
                                   && (1U & (IData)(
                                                    (__Vfunc_napot_lg__49__a 
                                                     >> 
                                                     (0x0000003fU 
                                                      & __Vfunc_napot_lg__49__t))))))) {
                            __Vfunc_napot_lg__49__t 
                                = ((IData)(1U) + __Vfunc_napot_lg__49__t);
                        }
                        __Vfunc_napot_lg__49__Vfuncout 
                            = ((IData)(3U) + __Vfunc_napot_lg__49__t);
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg 
                            = __Vfunc_napot_lg__49__Vfuncout;
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & ((((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[8U])) 
                                    << 0x00000027U) 
                                   | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[7U])) 
                                       << 7U) | (0x0000007ffffffffcULL 
                                                 & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[6U])) 
                                                    >> 0x00000019U)))) 
                                  & (~ (VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg) 
                                        - 1ULL))));
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__48__pa 
                                >= __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__48__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__48__sz))) 
                                  <= (__Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                      + VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg))));
                    }
                    __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0;
                    __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__hi = 0;
                    if (__Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m) {
                        __Vfunc_pmp_match__48__nmatch 
                            = ((IData)(1U) + __Vfunc_pmp_match__48__nmatch);
                        if (VL_GTS_III(32, 0U, __Vfunc_pmp_match__48__first)) {
                            __Vfunc_pmp_match__48__first = 4U;
                        }
                    }
                    __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    if ((1U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                      >> 0x0000000eU)))) {
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[8U])) 
                                   << 0x00000027U) 
                                  | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[7U])) 
                                      << 7U) | (0x0000007ffffffffcULL 
                                                & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[6U])) 
                                                   >> 0x00000019U)))));
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__hi 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[10U])) 
                                   << 0x00000031U) 
                                  | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[9U])) 
                                      << 0x00000011U) 
                                     | (0x0001fffffffffffcULL 
                                        & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[8U])) 
                                           >> 0x0000000fU)))));
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__48__pa 
                                >= __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__48__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__48__sz))) 
                                  <= __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__hi));
                    } else if ((3U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                             >> 0x0000000eU)))) {
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg = 0U;
                        __Vfunc_napot_lg__49__a = (0x003fffffffffffffULL 
                                                   & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[10U])) 
                                                       << 0x0000002fU) 
                                                      | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[9U])) 
                                                          << 0x0000000fU) 
                                                         | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[8U])) 
                                                            >> 0x00000011U))));
                        __Vfunc_napot_lg__49__Vfuncout = 0U;
                        __Vfunc_napot_lg__49__t = 0U;
                        __Vfunc_napot_lg__49__t = 0U;
                        while ((VL_GTS_III(32, 0x00000036U, __Vfunc_napot_lg__49__t) 
                                & ((0x35U >= (0x0000003fU 
                                              & __Vfunc_napot_lg__49__t)) 
                                   && (1U & (IData)(
                                                    (__Vfunc_napot_lg__49__a 
                                                     >> 
                                                     (0x0000003fU 
                                                      & __Vfunc_napot_lg__49__t))))))) {
                            __Vfunc_napot_lg__49__t 
                                = ((IData)(1U) + __Vfunc_napot_lg__49__t);
                        }
                        __Vfunc_napot_lg__49__Vfuncout 
                            = ((IData)(3U) + __Vfunc_napot_lg__49__t);
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg 
                            = __Vfunc_napot_lg__49__Vfuncout;
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & ((((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[10U])) 
                                    << 0x00000031U) 
                                   | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[9U])) 
                                       << 0x00000011U) 
                                      | (0x0001fffffffffffcULL 
                                         & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[8U])) 
                                            >> 0x0000000fU)))) 
                                  & (~ (VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg) 
                                        - 1ULL))));
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__48__pa 
                                >= __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__48__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__48__sz))) 
                                  <= (__Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                      + VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg))));
                    }
                    __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0;
                    __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__hi = 0;
                    if (__Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m) {
                        __Vfunc_pmp_match__48__nmatch 
                            = ((IData)(1U) + __Vfunc_pmp_match__48__nmatch);
                        if (VL_GTS_III(32, 0U, __Vfunc_pmp_match__48__first)) {
                            __Vfunc_pmp_match__48__first = 5U;
                        }
                    }
                    __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    if ((1U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                      >> 0x00000016U)))) {
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[10U])) 
                                   << 0x00000031U) 
                                  | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[9U])) 
                                      << 0x00000011U) 
                                     | (0x0001fffffffffffcULL 
                                        & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[8U])) 
                                           >> 0x0000000fU)))));
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__hi 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[11U])) 
                                   << 0x0000001bU) 
                                  | (0x07fffffffffffffcULL 
                                     & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[10U])) 
                                        >> 5U))));
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__48__pa 
                                >= __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__48__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__48__sz))) 
                                  <= __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__hi));
                    } else if ((3U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                             >> 0x00000016U)))) {
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg = 0U;
                        __Vfunc_napot_lg__49__a = (0x003fffffffffffffULL 
                                                   & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[11U])) 
                                                       << 0x00000019U) 
                                                      | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[10U])) 
                                                         >> 7U)));
                        __Vfunc_napot_lg__49__Vfuncout = 0U;
                        __Vfunc_napot_lg__49__t = 0U;
                        __Vfunc_napot_lg__49__t = 0U;
                        while ((VL_GTS_III(32, 0x00000036U, __Vfunc_napot_lg__49__t) 
                                & ((0x35U >= (0x0000003fU 
                                              & __Vfunc_napot_lg__49__t)) 
                                   && (1U & (IData)(
                                                    (__Vfunc_napot_lg__49__a 
                                                     >> 
                                                     (0x0000003fU 
                                                      & __Vfunc_napot_lg__49__t))))))) {
                            __Vfunc_napot_lg__49__t 
                                = ((IData)(1U) + __Vfunc_napot_lg__49__t);
                        }
                        __Vfunc_napot_lg__49__Vfuncout 
                            = ((IData)(3U) + __Vfunc_napot_lg__49__t);
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg 
                            = __Vfunc_napot_lg__49__Vfuncout;
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & ((((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[11U])) 
                                    << 0x0000001bU) 
                                   | (0x07fffffffffffffcULL 
                                      & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[10U])) 
                                         >> 5U))) & 
                                  (~ (VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg) 
                                      - 1ULL))));
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__48__pa 
                                >= __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__48__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__48__sz))) 
                                  <= (__Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                      + VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg))));
                    }
                    __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0;
                    __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__hi = 0;
                    if (__Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m) {
                        __Vfunc_pmp_match__48__nmatch 
                            = ((IData)(1U) + __Vfunc_pmp_match__48__nmatch);
                        if (VL_GTS_III(32, 0U, __Vfunc_pmp_match__48__first)) {
                            __Vfunc_pmp_match__48__first = 6U;
                        }
                    }
                    __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    if ((1U == (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                >> 0x0000001eU))) {
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[11U])) 
                                   << 0x0000001bU) 
                                  | (0x07fffffffffffffcULL 
                                     & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[10U])) 
                                        >> 5U))));
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__hi 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[13U])) 
                                   << 0x00000025U) 
                                  | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[12U])) 
                                      << 5U) | (0x0000001ffffffffcULL 
                                                & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[11U])) 
                                                   >> 0x0000001bU)))));
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__48__pa 
                                >= __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__48__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__48__sz))) 
                                  <= __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__hi));
                    } else if ((3U == (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                       >> 0x0000001eU))) {
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg = 0U;
                        __Vfunc_napot_lg__49__a = (0x003fffffffffffffULL 
                                                   & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[13U])) 
                                                       << 0x00000023U) 
                                                      | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[12U])) 
                                                          << 3U) 
                                                         | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[11U])) 
                                                            >> 0x0000001dU))));
                        __Vfunc_napot_lg__49__Vfuncout = 0U;
                        __Vfunc_napot_lg__49__t = 0U;
                        __Vfunc_napot_lg__49__t = 0U;
                        while ((VL_GTS_III(32, 0x00000036U, __Vfunc_napot_lg__49__t) 
                                & ((0x35U >= (0x0000003fU 
                                              & __Vfunc_napot_lg__49__t)) 
                                   && (1U & (IData)(
                                                    (__Vfunc_napot_lg__49__a 
                                                     >> 
                                                     (0x0000003fU 
                                                      & __Vfunc_napot_lg__49__t))))))) {
                            __Vfunc_napot_lg__49__t 
                                = ((IData)(1U) + __Vfunc_napot_lg__49__t);
                        }
                        __Vfunc_napot_lg__49__Vfuncout 
                            = ((IData)(3U) + __Vfunc_napot_lg__49__t);
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg 
                            = __Vfunc_napot_lg__49__Vfuncout;
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & ((((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[13U])) 
                                    << 0x00000025U) 
                                   | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[12U])) 
                                       << 5U) | (0x0000001ffffffffcULL 
                                                 & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[11U])) 
                                                    >> 0x0000001bU)))) 
                                  & (~ (VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg) 
                                        - 1ULL))));
                        __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__48__pa 
                                >= __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__48__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__48__sz))) 
                                  <= (__Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                      + VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg))));
                    }
                    if (__Vfunc_pmp_match__48__unnamedblk1__DOT__unnamedblk2__DOT__m) {
                        __Vfunc_pmp_match__48__nmatch 
                            = ((IData)(1U) + __Vfunc_pmp_match__48__nmatch);
                        if (VL_GTS_III(32, 0U, __Vfunc_pmp_match__48__first)) {
                            __Vfunc_pmp_match__48__first = 7U;
                        }
                    }
                    __Vfunc_pmp_match__48__Vfuncout 
                        = __Vfunc_pmp_match__48__first;
                    __Vtask_check_access__37__nm = __Vfunc_pmp_match__48__nmatch;
                    __Vtask_check_access__37__k = __Vfunc_pmp_match__48__Vfuncout;
                    if (VL_GTS_III(32, 0U, __Vtask_check_access__37__k)) {
                        if (((3U == (IData)(__Vtask_check_access__37__p)) 
                             & (~ (IData)(__Vtask_check_access__37__fault)))) {
                            __Vtask_s__50__sf = 3U;
                            __Vtask_s__50__fc = 4U;
                            __Vtask_s__50__pl = 5U;
                            __Vtask_s__50__ps = 0U;
                            __Vtask_s__50__hb = 2U;
                            __Vtask_s__50__b0 = 3U;
                            __Vtask_s__50__na4_v = 0U;
                            __Vtask_s__50__na4 = 0U;
                            __Vtask_s__50__nsz_v = 0U;
                            __Vtask_s__50__nsz = 0U;
                            __Vtask_s__50__mode_v = 0U;
                            __Vtask_s__50__mode = 0U;
                            __Vtask_s__50__ar_v = 0U;
                            __Vtask_s__50__ar = 0U;
                            __Vtask_s__50__cfg_v = 0U;
                            __Vtask_s__50__cfgr = 0U;
                            __Vtask_s__50__ent_v = 0U;
                            __Vtask_s__50__ent = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__50__ent, (IData)(__Vtask_s__50__ent_v), __Vtask_s__50__cfgr, (IData)(__Vtask_s__50__cfg_v), __Vtask_s__50__ar, (IData)(__Vtask_s__50__ar_v), __Vtask_s__50__mode, (IData)(__Vtask_s__50__mode_v), __Vtask_s__50__nsz, (IData)(__Vtask_s__50__nsz_v), __Vtask_s__50__na4, (IData)(__Vtask_s__50__na4_v), __Vtask_s__50__b0, (IData)(__Vtask_s__50__hb), __Vtask_s__50__ps, (IData)(__Vtask_s__50__pl), __Vtask_s__50__fc, (IData)(__Vtask_s__50__sf));
                        }
                        {
                            __Vfunc_any_active__52__Vfuncout = 0U;
                            if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                              >> 6U)))) {
                                __Vfunc_any_active__52__Vfuncout = 1U;
                                goto __Vlabel1;
                            }
                            if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                              >> 0x0000000eU)))) {
                                __Vfunc_any_active__52__Vfuncout = 1U;
                                goto __Vlabel1;
                            }
                            if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                              >> 0x00000016U)))) {
                                __Vfunc_any_active__52__Vfuncout = 1U;
                                goto __Vlabel1;
                            }
                            if ((0U != (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                        >> 0x0000001eU))) {
                                __Vfunc_any_active__52__Vfuncout = 1U;
                                goto __Vlabel1;
                            }
                            if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                              >> 6U)))) {
                                __Vfunc_any_active__52__Vfuncout = 1U;
                                goto __Vlabel1;
                            }
                            if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                              >> 0x0000000eU)))) {
                                __Vfunc_any_active__52__Vfuncout = 1U;
                                goto __Vlabel1;
                            }
                            if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                              >> 0x00000016U)))) {
                                __Vfunc_any_active__52__Vfuncout = 1U;
                                goto __Vlabel1;
                            }
                            if ((0U != (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                        >> 0x0000001eU))) {
                                __Vfunc_any_active__52__Vfuncout = 1U;
                                goto __Vlabel1;
                            }
                            __Vfunc_any_active__52__Vfuncout = 0U;
                            __Vlabel1: ;
                        }
                        __Vtask_check_access__37____VlefCall_7__any_active 
                            = __Vfunc_any_active__52__Vfuncout;
                        if ((((IData)(__Vtask_check_access__37____VlefCall_7__any_active) 
                              & (1U == (IData)(__Vtask_check_access__37__p))) 
                             & (IData)(__Vtask_check_access__37__fault))) {
                            __Vtask_s__53__sf = 3U;
                            __Vtask_s__53__fc = 4U;
                            __Vtask_s__53__pl = 5U;
                            __Vtask_s__53__ps = 1U;
                            __Vtask_s__53__hb = 2U;
                            __Vtask_s__53__b0 = 3U;
                            __Vtask_s__53__na4_v = 0U;
                            __Vtask_s__53__na4 = 0U;
                            __Vtask_s__53__nsz_v = 0U;
                            __Vtask_s__53__nsz = 0U;
                            __Vtask_s__53__mode_v = 0U;
                            __Vtask_s__53__mode = 0U;
                            __Vtask_s__53__ar_v = 0U;
                            __Vtask_s__53__ar = 0U;
                            __Vtask_s__53__cfg_v = 0U;
                            __Vtask_s__53__cfgr = 0U;
                            __Vtask_s__53__ent_v = 0U;
                            __Vtask_s__53__ent = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__53__ent, (IData)(__Vtask_s__53__ent_v), __Vtask_s__53__cfgr, (IData)(__Vtask_s__53__cfg_v), __Vtask_s__53__ar, (IData)(__Vtask_s__53__ar_v), __Vtask_s__53__mode, (IData)(__Vtask_s__53__mode_v), __Vtask_s__53__nsz, (IData)(__Vtask_s__53__nsz_v), __Vtask_s__53__na4, (IData)(__Vtask_s__53__na4_v), __Vtask_s__53__b0, (IData)(__Vtask_s__53__hb), __Vtask_s__53__ps, (IData)(__Vtask_s__53__pl), __Vtask_s__53__fc, (IData)(__Vtask_s__53__sf));
                        }
                        {
                            __Vfunc_any_active__55__Vfuncout = 0U;
                            if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                              >> 6U)))) {
                                __Vfunc_any_active__55__Vfuncout = 1U;
                                goto __Vlabel2;
                            }
                            if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                              >> 0x0000000eU)))) {
                                __Vfunc_any_active__55__Vfuncout = 1U;
                                goto __Vlabel2;
                            }
                            if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                              >> 0x00000016U)))) {
                                __Vfunc_any_active__55__Vfuncout = 1U;
                                goto __Vlabel2;
                            }
                            if ((0U != (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                        >> 0x0000001eU))) {
                                __Vfunc_any_active__55__Vfuncout = 1U;
                                goto __Vlabel2;
                            }
                            if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                              >> 6U)))) {
                                __Vfunc_any_active__55__Vfuncout = 1U;
                                goto __Vlabel2;
                            }
                            if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                              >> 0x0000000eU)))) {
                                __Vfunc_any_active__55__Vfuncout = 1U;
                                goto __Vlabel2;
                            }
                            if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                              >> 0x00000016U)))) {
                                __Vfunc_any_active__55__Vfuncout = 1U;
                                goto __Vlabel2;
                            }
                            if ((0U != (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                        >> 0x0000001eU))) {
                                __Vfunc_any_active__55__Vfuncout = 1U;
                                goto __Vlabel2;
                            }
                            __Vfunc_any_active__55__Vfuncout = 0U;
                            __Vlabel2: ;
                        }
                        __Vtask_check_access__37____VlefCall_8__any_active 
                            = __Vfunc_any_active__55__Vfuncout;
                        if ((((IData)(__Vtask_check_access__37____VlefCall_8__any_active) 
                              & (0U == (IData)(__Vtask_check_access__37__p))) 
                             & (IData)(__Vtask_check_access__37__fault))) {
                            __Vtask_s__56__sf = 3U;
                            __Vtask_s__56__fc = 4U;
                            __Vtask_s__56__pl = 5U;
                            __Vtask_s__56__ps = 2U;
                            __Vtask_s__56__hb = 2U;
                            __Vtask_s__56__b0 = 3U;
                            __Vtask_s__56__na4_v = 0U;
                            __Vtask_s__56__na4 = 0U;
                            __Vtask_s__56__nsz_v = 0U;
                            __Vtask_s__56__nsz = 0U;
                            __Vtask_s__56__mode_v = 0U;
                            __Vtask_s__56__mode = 0U;
                            __Vtask_s__56__ar_v = 0U;
                            __Vtask_s__56__ar = 0U;
                            __Vtask_s__56__cfg_v = 0U;
                            __Vtask_s__56__cfgr = 0U;
                            __Vtask_s__56__ent_v = 0U;
                            __Vtask_s__56__ent = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__56__ent, (IData)(__Vtask_s__56__ent_v), __Vtask_s__56__cfgr, (IData)(__Vtask_s__56__cfg_v), __Vtask_s__56__ar, (IData)(__Vtask_s__56__ar_v), __Vtask_s__56__mode, (IData)(__Vtask_s__56__mode_v), __Vtask_s__56__nsz, (IData)(__Vtask_s__56__nsz_v), __Vtask_s__56__na4, (IData)(__Vtask_s__56__na4_v), __Vtask_s__56__b0, (IData)(__Vtask_s__56__hb), __Vtask_s__56__ps, (IData)(__Vtask_s__56__pl), __Vtask_s__56__fc, (IData)(__Vtask_s__56__sf));
                        }
                        goto __Vlabel0;
                    }
                    __VExpandSel_Lsb_9 = ((IData)(0x00000363U) 
                                          + (0x0000007fU 
                                             & (__Vtask_check_access__37__k 
                                                << 3U)));
                    __Vtask_check_access__37__pr = 
                        (1U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                               [(__VExpandSel_Lsb_9 
                                 >> 5U)] >> (0x0000001fU 
                                             & __VExpandSel_Lsb_9)));
                    __VExpandSel_Lsb_10 = ((IData)(0x00000364U) 
                                           + (0x0000007fU 
                                              & (__Vtask_check_access__37__k 
                                                 << 3U)));
                    __Vtask_check_access__37__pw = 
                        (1U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                               [(__VExpandSel_Lsb_10 
                                 >> 5U)] >> (0x0000001fU 
                                             & __VExpandSel_Lsb_10)));
                    __VExpandSel_Lsb_11 = ((IData)(0x00000365U) 
                                           + (0x0000007fU 
                                              & (__Vtask_check_access__37__k 
                                                 << 3U)));
                    __Vtask_check_access__37__px = 
                        (1U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                               [(__VExpandSel_Lsb_11 
                                 >> 5U)] >> (0x0000001fU 
                                             & __VExpandSel_Lsb_11)));
                    __VExpandSel_Lsb_12 = ((IData)(0x0000036aU) 
                                           + (0x0000007fU 
                                              & (__Vtask_check_access__37__k 
                                                 << 3U)));
                    if (((3U == (IData)(__Vtask_check_access__37__p)) 
                         & (~ (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                               [(__VExpandSel_Lsb_12 
                                 >> 5U)] >> (0x0000001fU 
                                             & __VExpandSel_Lsb_12))))) {
                        goto __Vlabel0;
                    }
                    if ((((IData)(__Vtask_check_access__37__is_ld) 
                          & (IData)(__Vtask_check_access__37__pr)) 
                         & (~ (IData)(__Vtask_check_access__37__fault)))) {
                        __Vtask_s__58__sf = 3U;
                        __Vtask_s__58__fc = 4U;
                        __Vtask_s__58__pl = 5U;
                        __Vtask_s__58__ps = 3U;
                        __Vtask_s__58__hb = 2U;
                        __Vtask_s__58__b0 = 3U;
                        __Vtask_s__58__na4_v = 0U;
                        __Vtask_s__58__na4 = 0U;
                        __Vtask_s__58__nsz_v = 0U;
                        __Vtask_s__58__nsz = 0U;
                        __Vtask_s__58__mode_v = 0U;
                        __Vtask_s__58__mode = 0U;
                        __Vtask_s__58__ar_v = 0U;
                        __Vtask_s__58__ar = 0U;
                        __Vtask_s__58__cfg_v = 0U;
                        __Vtask_s__58__cfgr = 0U;
                        __Vtask_s__58__ent_v = 0U;
                        __Vtask_s__58__ent = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__58__ent, (IData)(__Vtask_s__58__ent_v), __Vtask_s__58__cfgr, (IData)(__Vtask_s__58__cfg_v), __Vtask_s__58__ar, (IData)(__Vtask_s__58__ar_v), __Vtask_s__58__mode, (IData)(__Vtask_s__58__mode_v), __Vtask_s__58__nsz, (IData)(__Vtask_s__58__nsz_v), __Vtask_s__58__na4, (IData)(__Vtask_s__58__na4_v), __Vtask_s__58__b0, (IData)(__Vtask_s__58__hb), __Vtask_s__58__ps, (IData)(__Vtask_s__58__pl), __Vtask_s__58__fc, (IData)(__Vtask_s__58__sf));
                    }
                    if ((((IData)(__Vtask_check_access__37__is_ld) 
                          & (~ (IData)(__Vtask_check_access__37__pr))) 
                         & (IData)(__Vtask_check_access__37__fault))) {
                        __Vtask_s__60__sf = 3U;
                        __Vtask_s__60__fc = 4U;
                        __Vtask_s__60__pl = 5U;
                        __Vtask_s__60__ps = 4U;
                        __Vtask_s__60__hb = 2U;
                        __Vtask_s__60__b0 = 3U;
                        __Vtask_s__60__na4_v = 0U;
                        __Vtask_s__60__na4 = 0U;
                        __Vtask_s__60__nsz_v = 0U;
                        __Vtask_s__60__nsz = 0U;
                        __Vtask_s__60__mode_v = 0U;
                        __Vtask_s__60__mode = 0U;
                        __Vtask_s__60__ar_v = 0U;
                        __Vtask_s__60__ar = 0U;
                        __Vtask_s__60__cfg_v = 0U;
                        __Vtask_s__60__cfgr = 0U;
                        __Vtask_s__60__ent_v = 0U;
                        __Vtask_s__60__ent = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__60__ent, (IData)(__Vtask_s__60__ent_v), __Vtask_s__60__cfgr, (IData)(__Vtask_s__60__cfg_v), __Vtask_s__60__ar, (IData)(__Vtask_s__60__ar_v), __Vtask_s__60__mode, (IData)(__Vtask_s__60__mode_v), __Vtask_s__60__nsz, (IData)(__Vtask_s__60__nsz_v), __Vtask_s__60__na4, (IData)(__Vtask_s__60__na4_v), __Vtask_s__60__b0, (IData)(__Vtask_s__60__hb), __Vtask_s__60__ps, (IData)(__Vtask_s__60__pl), __Vtask_s__60__fc, (IData)(__Vtask_s__60__sf));
                    }
                    if ((((IData)(__Vtask_check_access__37__is_fetch) 
                          & (IData)(__Vtask_check_access__37__px)) 
                         & (~ (IData)(__Vtask_check_access__37__fault)))) {
                        __Vtask_s__62__sf = 3U;
                        __Vtask_s__62__fc = 4U;
                        __Vtask_s__62__pl = 5U;
                        __Vtask_s__62__ps = 5U;
                        __Vtask_s__62__hb = 2U;
                        __Vtask_s__62__b0 = 3U;
                        __Vtask_s__62__na4_v = 0U;
                        __Vtask_s__62__na4 = 0U;
                        __Vtask_s__62__nsz_v = 0U;
                        __Vtask_s__62__nsz = 0U;
                        __Vtask_s__62__mode_v = 0U;
                        __Vtask_s__62__mode = 0U;
                        __Vtask_s__62__ar_v = 0U;
                        __Vtask_s__62__ar = 0U;
                        __Vtask_s__62__cfg_v = 0U;
                        __Vtask_s__62__cfgr = 0U;
                        __Vtask_s__62__ent_v = 0U;
                        __Vtask_s__62__ent = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__62__ent, (IData)(__Vtask_s__62__ent_v), __Vtask_s__62__cfgr, (IData)(__Vtask_s__62__cfg_v), __Vtask_s__62__ar, (IData)(__Vtask_s__62__ar_v), __Vtask_s__62__mode, (IData)(__Vtask_s__62__mode_v), __Vtask_s__62__nsz, (IData)(__Vtask_s__62__nsz_v), __Vtask_s__62__na4, (IData)(__Vtask_s__62__na4_v), __Vtask_s__62__b0, (IData)(__Vtask_s__62__hb), __Vtask_s__62__ps, (IData)(__Vtask_s__62__pl), __Vtask_s__62__fc, (IData)(__Vtask_s__62__sf));
                    }
                    if ((((IData)(__Vtask_check_access__37__is_fetch) 
                          & (~ (IData)(__Vtask_check_access__37__px))) 
                         & (IData)(__Vtask_check_access__37__fault))) {
                        __Vtask_s__64__sf = 3U;
                        __Vtask_s__64__fc = 4U;
                        __Vtask_s__64__pl = 5U;
                        __Vtask_s__64__ps = 6U;
                        __Vtask_s__64__hb = 2U;
                        __Vtask_s__64__b0 = 3U;
                        __Vtask_s__64__na4_v = 0U;
                        __Vtask_s__64__na4 = 0U;
                        __Vtask_s__64__nsz_v = 0U;
                        __Vtask_s__64__nsz = 0U;
                        __Vtask_s__64__mode_v = 0U;
                        __Vtask_s__64__mode = 0U;
                        __Vtask_s__64__ar_v = 0U;
                        __Vtask_s__64__ar = 0U;
                        __Vtask_s__64__cfg_v = 0U;
                        __Vtask_s__64__cfgr = 0U;
                        __Vtask_s__64__ent_v = 0U;
                        __Vtask_s__64__ent = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__64__ent, (IData)(__Vtask_s__64__ent_v), __Vtask_s__64__cfgr, (IData)(__Vtask_s__64__cfg_v), __Vtask_s__64__ar, (IData)(__Vtask_s__64__ar_v), __Vtask_s__64__mode, (IData)(__Vtask_s__64__mode_v), __Vtask_s__64__nsz, (IData)(__Vtask_s__64__nsz_v), __Vtask_s__64__na4, (IData)(__Vtask_s__64__na4_v), __Vtask_s__64__b0, (IData)(__Vtask_s__64__hb), __Vtask_s__64__ps, (IData)(__Vtask_s__64__pl), __Vtask_s__64__fc, (IData)(__Vtask_s__64__sf));
                    }
                    if ((((IData)(__Vtask_check_access__37__is_st) 
                          & (IData)(__Vtask_check_access__37__pw)) 
                         & (~ (IData)(__Vtask_check_access__37__fault)))) {
                        __Vtask_s__66__sf = 3U;
                        __Vtask_s__66__fc = 4U;
                        __Vtask_s__66__pl = 5U;
                        __Vtask_s__66__ps = 7U;
                        __Vtask_s__66__hb = 2U;
                        __Vtask_s__66__b0 = 3U;
                        __Vtask_s__66__na4_v = 0U;
                        __Vtask_s__66__na4 = 0U;
                        __Vtask_s__66__nsz_v = 0U;
                        __Vtask_s__66__nsz = 0U;
                        __Vtask_s__66__mode_v = 0U;
                        __Vtask_s__66__mode = 0U;
                        __Vtask_s__66__ar_v = 0U;
                        __Vtask_s__66__ar = 0U;
                        __Vtask_s__66__cfg_v = 0U;
                        __Vtask_s__66__cfgr = 0U;
                        __Vtask_s__66__ent_v = 0U;
                        __Vtask_s__66__ent = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__66__ent, (IData)(__Vtask_s__66__ent_v), __Vtask_s__66__cfgr, (IData)(__Vtask_s__66__cfg_v), __Vtask_s__66__ar, (IData)(__Vtask_s__66__ar_v), __Vtask_s__66__mode, (IData)(__Vtask_s__66__mode_v), __Vtask_s__66__nsz, (IData)(__Vtask_s__66__nsz_v), __Vtask_s__66__na4, (IData)(__Vtask_s__66__na4_v), __Vtask_s__66__b0, (IData)(__Vtask_s__66__hb), __Vtask_s__66__ps, (IData)(__Vtask_s__66__pl), __Vtask_s__66__fc, (IData)(__Vtask_s__66__sf));
                    }
                    if ((((IData)(__Vtask_check_access__37__is_st) 
                          & (~ (IData)(__Vtask_check_access__37__pw))) 
                         & (IData)(__Vtask_check_access__37__fault))) {
                        __Vtask_s__68__sf = 3U;
                        __Vtask_s__68__fc = 4U;
                        __Vtask_s__68__pl = 5U;
                        __Vtask_s__68__ps = 8U;
                        __Vtask_s__68__hb = 2U;
                        __Vtask_s__68__b0 = 3U;
                        __Vtask_s__68__na4_v = 0U;
                        __Vtask_s__68__na4 = 0U;
                        __Vtask_s__68__nsz_v = 0U;
                        __Vtask_s__68__nsz = 0U;
                        __Vtask_s__68__mode_v = 0U;
                        __Vtask_s__68__mode = 0U;
                        __Vtask_s__68__ar_v = 0U;
                        __Vtask_s__68__ar = 0U;
                        __Vtask_s__68__cfg_v = 0U;
                        __Vtask_s__68__cfgr = 0U;
                        __Vtask_s__68__ent_v = 0U;
                        __Vtask_s__68__ent = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__68__ent, (IData)(__Vtask_s__68__ent_v), __Vtask_s__68__cfgr, (IData)(__Vtask_s__68__cfg_v), __Vtask_s__68__ar, (IData)(__Vtask_s__68__ar_v), __Vtask_s__68__mode, (IData)(__Vtask_s__68__mode_v), __Vtask_s__68__nsz, (IData)(__Vtask_s__68__nsz_v), __Vtask_s__68__na4, (IData)(__Vtask_s__68__na4_v), __Vtask_s__68__b0, (IData)(__Vtask_s__68__hb), __Vtask_s__68__ps, (IData)(__Vtask_s__68__pl), __Vtask_s__68__fc, (IData)(__Vtask_s__68__sf));
                    }
                    __Vfunc_is_lr__70__m = (0x000001ffU 
                                            & (__Vtask_check_access__37__r[13U] 
                                               >> 0x00000014U));
                    __Vfunc_is_lr__70__Vfuncout = 0U;
                    __Vfunc_is_lr__70__Vfuncout = (
                                                   (0x004eU 
                                                    == (IData)(__Vfunc_is_lr__70__m)) 
                                                   | (0x0059U 
                                                      == (IData)(__Vfunc_is_lr__70__m)));
                    __Vtask_check_access__37____VlefCall_9__is_lr 
                        = __Vfunc_is_lr__70__Vfuncout;
                    if (((((IData)(__Vtask_check_access__37____VlefCall_9__is_lr) 
                           & (IData)(__Vtask_check_access__37__pr)) 
                          & (~ (IData)(__Vtask_check_access__37__pw))) 
                         & ((~ (IData)(__Vtask_check_access__37__trapped)) 
                            | (IData)(__Vtask_check_access__37__fault)))) {
                        if (__Vtask_check_access__37__fault) {
                            __Vtemp_2 = Variane_testharness___024unit::__Venumtab_enum_name875
                                .at((0x000001ffU & 
                                     (__Vtask_check_access__37__r[13U] 
                                      >> 0x00000014U)));
                            VL_SFORMAT_NX(vlSelfRef.__Vtask_dev_note__71__msg
                                          ,"%s @pc=0x%0h addr=0x%0h on PMP entry %0d (R=1,W=0): access fault cause %0d",5
                                          , 'S',&(__Vtemp_2)
                                          , '#',64,
                                          (((QData)((IData)(__Vtask_check_access__37__r[16U])) 
                                            << 0x00000021U) 
                                           | (((QData)((IData)(__Vtask_check_access__37__r[15U])) 
                                               << 1U) 
                                              | ((QData)((IData)(__Vtask_check_access__37__r[14U])) 
                                                 >> 0x0000001fU)))
                                          , '#',64,__Vtask_check_access__37__a
                                          , '~',32,__Vtask_check_access__37__k
                                          , '#',64,__Vtask_check_access__37__cause);
                            __Vtask_dev_note__71__d = 2U;
                            if (VL_LIKELY(((0x0aU >= 
                                            (0x0000000fU 
                                             & __Vtask_dev_note__71__d))))) {
                                vlSymsp->TOP__cva6_cov_pkg.dev_cnt[(0x0000000fU 
                                                                    & __Vtask_dev_note__71__d)] 
                                    = ((IData)(1U) 
                                       + ((0x0aU >= 
                                           (0x0000000fU 
                                            & __Vtask_dev_note__71__d))
                                           ? vlSymsp->TOP__cva6_cov_pkg.dev_cnt
                                          [(0x0000000fU 
                                            & __Vtask_dev_note__71__d)]
                                           : 0U));
                            }
                            if (VL_UNLIKELY(((3U >= 
                                              ((0x0aU 
                                                >= 
                                                (0x0000000fU 
                                                 & __Vtask_dev_note__71__d))
                                                ? vlSymsp->TOP__cva6_cov_pkg.dev_cnt
                                               [(0x0000000fU 
                                                 & __Vtask_dev_note__71__d)]
                                                : 0U))))) {
                                __Vtemp_4 = Variane_testharness___024unit::__Venumtab_enum_name905
                                    [(0x0000000fU & __Vtask_dev_note__71__d)];
                                VL_WRITEF_NX("[CVA6_COV][DEVIATION] %s #%0d @%0t: %s\n",5, 'T',-12
                                             , 'S',&(__Vtemp_4)
                                             , '#',32,
                                             ((0x0aU 
                                               >= (0x0000000fU 
                                                   & __Vtask_dev_note__71__d))
                                               ? vlSymsp->TOP__cva6_cov_pkg.dev_cnt
                                              [(0x0000000fU 
                                                & __Vtask_dev_note__71__d)]
                                               : 0U)
                                             , '#',64,VL_TIME_UNITED_Q(1)
                                             , 'S',&(vlSelfRef.__Vtask_dev_note__71__msg));
                            }
                        }
                        __Vtask_s__72__sf = 3U;
                        __Vtask_s__72__fc = 4U;
                        __Vtask_s__72__pl = 5U;
                        __Vtask_s__72__ps = 9U;
                        __Vtask_s__72__hb = 2U;
                        __Vtask_s__72__b0 = 3U;
                        __Vtask_s__72__na4_v = 0U;
                        __Vtask_s__72__na4 = 0U;
                        __Vtask_s__72__nsz_v = 0U;
                        __Vtask_s__72__nsz = 0U;
                        __Vtask_s__72__mode_v = 0U;
                        __Vtask_s__72__mode = 0U;
                        __Vtask_s__72__ar_v = 0U;
                        __Vtask_s__72__ar = 0U;
                        __Vtask_s__72__cfg_v = 0U;
                        __Vtask_s__72__cfgr = 0U;
                        __Vtask_s__72__ent_v = 0U;
                        __Vtask_s__72__ent = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__72__ent, (IData)(__Vtask_s__72__ent_v), __Vtask_s__72__cfgr, (IData)(__Vtask_s__72__cfg_v), __Vtask_s__72__ar, (IData)(__Vtask_s__72__ar_v), __Vtask_s__72__mode, (IData)(__Vtask_s__72__mode_v), __Vtask_s__72__nsz, (IData)(__Vtask_s__72__nsz_v), __Vtask_s__72__na4, (IData)(__Vtask_s__72__na4_v), __Vtask_s__72__b0, (IData)(__Vtask_s__72__hb), __Vtask_s__72__ps, (IData)(__Vtask_s__72__pl), __Vtask_s__72__fc, (IData)(__Vtask_s__72__sf));
                    }
                    __Vfunc_is_sc__74__m = (0x000001ffU 
                                            & (__Vtask_check_access__37__r[13U] 
                                               >> 0x00000014U));
                    __Vfunc_is_sc__74__Vfuncout = 0U;
                    __Vfunc_is_sc__74__Vfuncout = (
                                                   (0x004fU 
                                                    == (IData)(__Vfunc_is_sc__74__m)) 
                                                   | (0x005aU 
                                                      == (IData)(__Vfunc_is_sc__74__m)));
                    __Vtask_check_access__37____VlefCall_10__is_sc 
                        = __Vfunc_is_sc__74__Vfuncout;
                    if ((((IData)(__Vtask_check_access__37____VlefCall_10__is_sc) 
                          & (~ (IData)(__Vtask_check_access__37__pw))) 
                         & (IData)(__Vtask_check_access__37__fault))) {
                        __Vtask_s__75__sf = 3U;
                        __Vtask_s__75__fc = 4U;
                        __Vtask_s__75__pl = 5U;
                        __Vtask_s__75__ps = 0x0aU;
                        __Vtask_s__75__hb = 2U;
                        __Vtask_s__75__b0 = 3U;
                        __Vtask_s__75__na4_v = 0U;
                        __Vtask_s__75__na4 = 0U;
                        __Vtask_s__75__nsz_v = 0U;
                        __Vtask_s__75__nsz = 0U;
                        __Vtask_s__75__mode_v = 0U;
                        __Vtask_s__75__mode = 0U;
                        __Vtask_s__75__ar_v = 0U;
                        __Vtask_s__75__ar = 0U;
                        __Vtask_s__75__cfg_v = 0U;
                        __Vtask_s__75__cfgr = 0U;
                        __Vtask_s__75__ent_v = 0U;
                        __Vtask_s__75__ent = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__75__ent, (IData)(__Vtask_s__75__ent_v), __Vtask_s__75__cfgr, (IData)(__Vtask_s__75__cfg_v), __Vtask_s__75__ar, (IData)(__Vtask_s__75__ar_v), __Vtask_s__75__mode, (IData)(__Vtask_s__75__mode_v), __Vtask_s__75__nsz, (IData)(__Vtask_s__75__nsz_v), __Vtask_s__75__na4, (IData)(__Vtask_s__75__na4_v), __Vtask_s__75__b0, (IData)(__Vtask_s__75__hb), __Vtask_s__75__ps, (IData)(__Vtask_s__75__pl), __Vtask_s__75__fc, (IData)(__Vtask_s__75__sf));
                    }
                    __Vfunc_is_amo_rmw__77__m = (0x000001ffU 
                                                 & (__Vtask_check_access__37__r[13U] 
                                                    >> 0x00000014U));
                    __Vfunc_is_amo_rmw__77__Vfuncout = 0U;
                    __Vfunc_is_amo_rmw__77__Vfuncout 
                        = (((0x0050U <= (IData)(__Vfunc_is_amo_rmw__77__m)) 
                            & (0x0058U >= (IData)(__Vfunc_is_amo_rmw__77__m))) 
                           | ((0x005bU <= (IData)(__Vfunc_is_amo_rmw__77__m)) 
                              & (0x0063U >= (IData)(__Vfunc_is_amo_rmw__77__m))));
                    __Vtask_check_access__37____VlefCall_11__is_amo_rmw 
                        = __Vfunc_is_amo_rmw__77__Vfuncout;
                    if ((((IData)(__Vtask_check_access__37____VlefCall_11__is_amo_rmw) 
                          & (~ (IData)(__Vtask_check_access__37__pw))) 
                         & (IData)(__Vtask_check_access__37__fault))) {
                        __Vtask_s__78__sf = 3U;
                        __Vtask_s__78__fc = 4U;
                        __Vtask_s__78__pl = 5U;
                        __Vtask_s__78__ps = 0x0bU;
                        __Vtask_s__78__hb = 2U;
                        __Vtask_s__78__b0 = 3U;
                        __Vtask_s__78__na4_v = 0U;
                        __Vtask_s__78__na4 = 0U;
                        __Vtask_s__78__nsz_v = 0U;
                        __Vtask_s__78__nsz = 0U;
                        __Vtask_s__78__mode_v = 0U;
                        __Vtask_s__78__mode = 0U;
                        __Vtask_s__78__ar_v = 0U;
                        __Vtask_s__78__ar = 0U;
                        __Vtask_s__78__cfg_v = 0U;
                        __Vtask_s__78__cfgr = 0U;
                        __Vtask_s__78__ent_v = 0U;
                        __Vtask_s__78__ent = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__78__ent, (IData)(__Vtask_s__78__ent_v), __Vtask_s__78__cfgr, (IData)(__Vtask_s__78__cfg_v), __Vtask_s__78__ar, (IData)(__Vtask_s__78__ar_v), __Vtask_s__78__mode, (IData)(__Vtask_s__78__mode_v), __Vtask_s__78__nsz, (IData)(__Vtask_s__78__nsz_v), __Vtask_s__78__na4, (IData)(__Vtask_s__78__na4_v), __Vtask_s__78__b0, (IData)(__Vtask_s__78__hb), __Vtask_s__78__ps, (IData)(__Vtask_s__78__pl), __Vtask_s__78__fc, (IData)(__Vtask_s__78__sf));
                    }
                    if (VL_LTS_III(32, 1U, __Vtask_check_access__37__nm)) {
                        __Vtask_s__80__sf = 3U;
                        __Vtask_s__80__fc = 4U;
                        __Vtask_s__80__pl = 0U;
                        __Vtask_s__80__ps = 0x0cU;
                        __Vtask_s__80__hb = 2U;
                        __Vtask_s__80__b0 = 3U;
                        __Vtask_s__80__na4_v = 0U;
                        __Vtask_s__80__na4 = 0U;
                        __Vtask_s__80__nsz_v = 0U;
                        __Vtask_s__80__nsz = 0U;
                        __Vtask_s__80__mode_v = 0U;
                        __Vtask_s__80__mode = 0U;
                        __Vtask_s__80__ar_v = 0U;
                        __Vtask_s__80__ar = 0U;
                        __Vtask_s__80__cfg_v = 0U;
                        __Vtask_s__80__cfgr = 0U;
                        __Vtask_s__80__ent_v = 0U;
                        __Vtask_s__80__ent = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__80__ent, (IData)(__Vtask_s__80__ent_v), __Vtask_s__80__cfgr, (IData)(__Vtask_s__80__cfg_v), __Vtask_s__80__ar, (IData)(__Vtask_s__80__ar_v), __Vtask_s__80__mode, (IData)(__Vtask_s__80__mode_v), __Vtask_s__80__nsz, (IData)(__Vtask_s__80__nsz_v), __Vtask_s__80__na4, (IData)(__Vtask_s__80__na4_v), __Vtask_s__80__b0, (IData)(__Vtask_s__80__hb), __Vtask_s__80__ps, (IData)(__Vtask_s__80__pl), __Vtask_s__80__fc, (IData)(__Vtask_s__80__sf));
                    }
                    if (__Vtask_check_access__37__is_fetch) {
                        __Vtask_check_access__37____VlefCond_14 
                            = __Vtask_check_access__37__px;
                    } else {
                        __Vfunc_is_sc__82__m = (0x000001ffU 
                                                & (__Vtask_check_access__37__r[13U] 
                                                   >> 0x00000014U));
                        __Vfunc_is_sc__82__Vfuncout = 0U;
                        __Vfunc_is_sc__82__Vfuncout 
                            = ((0x004fU == (IData)(__Vfunc_is_sc__82__m)) 
                               | (0x005aU == (IData)(__Vfunc_is_sc__82__m)));
                        __Vtask_check_access__37____VlefCall_12__is_sc 
                            = __Vfunc_is_sc__82__Vfuncout;
                        __Vfunc_is_amo_rmw__83__m = 
                            (0x000001ffU & (__Vtask_check_access__37__r[13U] 
                                            >> 0x00000014U));
                        __Vfunc_is_amo_rmw__83__Vfuncout = 0U;
                        __Vfunc_is_amo_rmw__83__Vfuncout 
                            = (((0x0050U <= (IData)(__Vfunc_is_amo_rmw__83__m)) 
                                & (0x0058U >= (IData)(__Vfunc_is_amo_rmw__83__m))) 
                               | ((0x005bU <= (IData)(__Vfunc_is_amo_rmw__83__m)) 
                                  & (0x0063U >= (IData)(__Vfunc_is_amo_rmw__83__m))));
                        __Vtask_check_access__37____VlefCall_13__is_amo_rmw 
                            = __Vfunc_is_amo_rmw__83__Vfuncout;
                        __Vtask_check_access__37____VlefCond_14 
                            = ((((IData)(__Vtask_check_access__37__is_st) 
                                 | (IData)(__Vtask_check_access__37____VlefCall_12__is_sc)) 
                                | (IData)(__Vtask_check_access__37____VlefCall_13__is_amo_rmw))
                                ? (IData)(__Vtask_check_access__37__pw)
                                : (IData)(__Vtask_check_access__37__pr));
                    }
                    if ((((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                           [(((IData)(0x0000036aU) 
                              + (0x0000007fU & (__Vtask_check_access__37__k 
                                                << 3U))) 
                             >> 5U)] >> (0x0000001fU 
                                         & ((IData)(0x0000036aU) 
                                            + (0x0000007fU 
                                               & (__Vtask_check_access__37__k 
                                                  << 3U))))) 
                          & (3U == (IData)(__Vtask_check_access__37__p))) 
                         & ((IData)(__Vtask_check_access__37__fault) 
                            == (1U & (~ (IData)(__Vtask_check_access__37____VlefCond_14)))))) {
                        __Vtask_s__84__sf = 3U;
                        __Vtask_s__84__fc = 4U;
                        __Vtask_s__84__pl = 3U;
                        __Vtask_s__84__ps = 0x0cU;
                        __Vtask_s__84__hb = 2U;
                        __Vtask_s__84__b0 = 3U;
                        __Vtask_s__84__na4_v = 0U;
                        __Vtask_s__84__na4 = 0U;
                        __Vtask_s__84__nsz_v = 0U;
                        __Vtask_s__84__nsz = 0U;
                        __Vtask_s__84__mode_v = 0U;
                        __Vtask_s__84__mode = 0U;
                        __Vtask_s__84__ar_v = 0U;
                        __Vtask_s__84__ar = 0U;
                        __Vtask_s__84__cfg_v = 0U;
                        __Vtask_s__84__cfgr = 0U;
                        __Vtask_s__84__ent_v = 0U;
                        __Vtask_s__84__ent = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__84__ent, (IData)(__Vtask_s__84__ent_v), __Vtask_s__84__cfgr, (IData)(__Vtask_s__84__cfg_v), __Vtask_s__84__ar, (IData)(__Vtask_s__84__ar_v), __Vtask_s__84__mode, (IData)(__Vtask_s__84__mode_v), __Vtask_s__84__nsz, (IData)(__Vtask_s__84__nsz_v), __Vtask_s__84__na4, (IData)(__Vtask_s__84__na4_v), __Vtask_s__84__b0, (IData)(__Vtask_s__84__hb), __Vtask_s__84__ps, (IData)(__Vtask_s__84__pl), __Vtask_s__84__fc, (IData)(__Vtask_s__84__sf));
                    }
                    __Vlabel0: ;
                }
                __Vfunc_is_mem__86__m = (0x000001ffU 
                                         & (vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[13U] 
                                            >> 0x00000014U));
                vlSelfRef.__VlemCall_2__is_mem = 0U;
                __Vfunc_is_any_load__87__m = __Vfunc_is_mem__86__m;
                __Vfunc_is_any_load__87__Vfuncout = 0U;
                __Vfunc_is_load_mn__88__m = __Vfunc_is_any_load__87__m;
                __Vfunc_is_load_mn__88__Vfuncout = 0U;
                __Vfunc_is_load_mn__88__Vfuncout = 
                    (((((((0x000bU == (IData)(__Vfunc_is_load_mn__88__m)) 
                          | (0x000cU == (IData)(__Vfunc_is_load_mn__88__m))) 
                         | (0x000dU == (IData)(__Vfunc_is_load_mn__88__m))) 
                        | (0x000eU == (IData)(__Vfunc_is_load_mn__88__m))) 
                       | (0x000fU == (IData)(__Vfunc_is_load_mn__88__m))) 
                      | (0x0010U == (IData)(__Vfunc_is_load_mn__88__m))) 
                     | (0x0011U == (IData)(__Vfunc_is_load_mn__88__m)));
                __Vfunc_is_any_load__87____VlefCall_0__is_load_mn 
                    = __Vfunc_is_load_mn__88__Vfuncout;
                __Vfunc_is_fp_load__89__m = __Vfunc_is_any_load__87__m;
                __Vfunc_is_fp_load__89__Vfuncout = 0U;
                __Vfunc_is_fp_load__89__Vfuncout = 
                    ((0x0064U == (IData)(__Vfunc_is_fp_load__89__m)) 
                     | (0x0082U == (IData)(__Vfunc_is_fp_load__89__m)));
                __Vfunc_is_any_load__87____VlefCall_1__is_fp_load 
                    = __Vfunc_is_fp_load__89__Vfuncout;
                __Vfunc_is_lr__90__m = __Vfunc_is_any_load__87__m;
                __Vfunc_is_lr__90__Vfuncout = 0U;
                __Vfunc_is_lr__90__Vfuncout = ((0x004eU 
                                                == (IData)(__Vfunc_is_lr__90__m)) 
                                               | (0x0059U 
                                                  == (IData)(__Vfunc_is_lr__90__m)));
                __Vfunc_is_any_load__87____VlefCall_2__is_lr 
                    = __Vfunc_is_lr__90__Vfuncout;
                __Vfunc_is_any_load__87__Vfuncout = 
                    (((IData)(__Vfunc_is_any_load__87____VlefCall_0__is_load_mn) 
                      | (IData)(__Vfunc_is_any_load__87____VlefCall_1__is_fp_load)) 
                     | (IData)(__Vfunc_is_any_load__87____VlefCall_2__is_lr));
                __Vfunc_is_mem__86____VlefCall_0__is_any_load 
                    = __Vfunc_is_any_load__87__Vfuncout;
                __Vfunc_is_any_store__91__m = __Vfunc_is_mem__86__m;
                __Vfunc_is_any_store__91__Vfuncout = 0U;
                __Vfunc_is_store_mn__92__m = __Vfunc_is_any_store__91__m;
                __Vfunc_is_store_mn__92__Vfuncout = 0U;
                __Vfunc_is_store_mn__92__Vfuncout = 
                    ((((0x0012U == (IData)(__Vfunc_is_store_mn__92__m)) 
                       | (0x0013U == (IData)(__Vfunc_is_store_mn__92__m))) 
                      | (0x0014U == (IData)(__Vfunc_is_store_mn__92__m))) 
                     | (0x0015U == (IData)(__Vfunc_is_store_mn__92__m)));
                __Vfunc_is_any_store__91____VlefCall_0__is_store_mn 
                    = __Vfunc_is_store_mn__92__Vfuncout;
                __Vfunc_is_fp_store__93__m = __Vfunc_is_any_store__91__m;
                __Vfunc_is_fp_store__93__Vfuncout = 0U;
                __Vfunc_is_fp_store__93__Vfuncout = 
                    ((0x0065U == (IData)(__Vfunc_is_fp_store__93__m)) 
                     | (0x0083U == (IData)(__Vfunc_is_fp_store__93__m)));
                __Vfunc_is_any_store__91____VlefCall_1__is_fp_store 
                    = __Vfunc_is_fp_store__93__Vfuncout;
                __Vfunc_is_any_store__91__Vfuncout 
                    = ((IData)(__Vfunc_is_any_store__91____VlefCall_0__is_store_mn) 
                       | (IData)(__Vfunc_is_any_store__91____VlefCall_1__is_fp_store));
                __Vfunc_is_mem__86____VlefCall_1__is_any_store 
                    = __Vfunc_is_any_store__91__Vfuncout;
                __Vfunc_is_sc__94__m = __Vfunc_is_mem__86__m;
                __Vfunc_is_sc__94__Vfuncout = 0U;
                __Vfunc_is_sc__94__Vfuncout = ((0x004fU 
                                                == (IData)(__Vfunc_is_sc__94__m)) 
                                               | (0x005aU 
                                                  == (IData)(__Vfunc_is_sc__94__m)));
                __Vfunc_is_mem__86____VlefCall_2__is_sc 
                    = __Vfunc_is_sc__94__Vfuncout;
                __Vfunc_is_amo_rmw__95__m = __Vfunc_is_mem__86__m;
                __Vfunc_is_amo_rmw__95__Vfuncout = 0U;
                __Vfunc_is_amo_rmw__95__Vfuncout = 
                    (((0x0050U <= (IData)(__Vfunc_is_amo_rmw__95__m)) 
                      & (0x0058U >= (IData)(__Vfunc_is_amo_rmw__95__m))) 
                     | ((0x005bU <= (IData)(__Vfunc_is_amo_rmw__95__m)) 
                        & (0x0063U >= (IData)(__Vfunc_is_amo_rmw__95__m))));
                __Vfunc_is_mem__86____VlefCall_3__is_amo_rmw 
                    = __Vfunc_is_amo_rmw__95__Vfuncout;
                vlSelfRef.__VlemCall_2__is_mem = ((
                                                   ((IData)(__Vfunc_is_mem__86____VlefCall_0__is_any_load) 
                                                    | (IData)(__Vfunc_is_mem__86____VlefCall_1__is_any_store)) 
                                                   | (IData)(__Vfunc_is_mem__86____VlefCall_2__is_sc)) 
                                                  | (IData)(__Vfunc_is_mem__86____VlefCall_3__is_amo_rmw));
                if (((vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[12U] 
                      >> 0x00000011U) & (IData)(vlSelfRef.__VlemCall_2__is_mem))) {
                    __Vtask_check_access__96__is_fetch = 0U;
                    __Vtask_check_access__96__cause = 0ULL;
                    __Vtask_check_access__96__trapped = 0U;
                    __Vtask_check_access__96__r[0U] 
                        = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[0U];
                    __Vtask_check_access__96__r[1U] 
                        = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[1U];
                    __Vtask_check_access__96__r[2U] 
                        = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[2U];
                    __Vtask_check_access__96__r[3U] 
                        = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[3U];
                    __Vtask_check_access__96__r[4U] 
                        = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[4U];
                    __Vtask_check_access__96__r[5U] 
                        = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[5U];
                    __Vtask_check_access__96__r[6U] 
                        = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[6U];
                    __Vtask_check_access__96__r[7U] 
                        = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[7U];
                    __Vtask_check_access__96__r[8U] 
                        = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[8U];
                    __Vtask_check_access__96__r[9U] 
                        = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[9U];
                    __Vtask_check_access__96__r[10U] 
                        = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[10U];
                    __Vtask_check_access__96__r[11U] 
                        = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[11U];
                    __Vtask_check_access__96__r[12U] 
                        = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[12U];
                    __Vtask_check_access__96__r[13U] 
                        = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[13U];
                    __Vtask_check_access__96__r[14U] 
                        = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[14U];
                    __Vtask_check_access__96__r[15U] 
                        = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[15U];
                    __Vtask_check_access__96__r[16U] 
                        = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[16U];
                    __Vtask_check_access__96__r[17U] 
                        = vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r[17U];
                    {
                        __Vtask_check_access__96__a = 0;
                        __Vtask_check_access__96__sz = 0U;
                        __Vtask_check_access__96__k = 0U;
                        __Vtask_check_access__96__nm = 0U;
                        __Vtask_check_access__96__fault = 0U;
                        __Vtask_check_access__96__is_ld = 0U;
                        __Vtask_check_access__96__is_st = 0U;
                        __Vtask_check_access__96__pr = 0U;
                        __Vtask_check_access__96__pw = 0U;
                        __Vtask_check_access__96__px = 0U;
                        __Vtask_check_access__96__p = 0;
                        if ((1U & ((~ (IData)(__Vtask_check_access__96__is_fetch)) 
                                   & (__Vtask_check_access__96__r[4U] 
                                      >> 0x00000010U)))) {
                            goto __Vlabel3;
                        }
                        if (((IData)(__Vtask_check_access__96__is_fetch) 
                             & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[0U] 
                                >> 1U))) {
                            goto __Vlabel3;
                        }
                        if (__Vtask_check_access__96__is_fetch) {
                            __Vtask_check_access__96____VlefCond_1 
                                = (((QData)((IData)(__Vtask_check_access__96__r[16U])) 
                                    << 0x00000021U) 
                                   | (((QData)((IData)(__Vtask_check_access__96__r[15U])) 
                                       << 1U) | ((QData)((IData)(__Vtask_check_access__96__r[14U])) 
                                                 >> 0x0000001fU)));
                            __Vtask_check_access__96__a 
                                = __Vtask_check_access__96____VlefCond_1;
                            __Vtask_check_access__96____VlefCond_3 
                                = ((IData)((0x40000000U 
                                            == (0x60000000U 
                                                & __Vtask_check_access__96__r[13U])))
                                    ? 4U : 2U);
                        } else {
                            __Vfunc_is_atomic__97__m 
                                = (0x000001ffU & (__Vtask_check_access__96__r[13U] 
                                                  >> 0x00000014U));
                            __Vfunc_is_atomic__97__Vfuncout = 0U;
                            __Vfunc_is_lr__98__m = __Vfunc_is_atomic__97__m;
                            __Vfunc_is_lr__98__Vfuncout = 0U;
                            __Vfunc_is_lr__98__Vfuncout 
                                = ((0x004eU == (IData)(__Vfunc_is_lr__98__m)) 
                                   | (0x0059U == (IData)(__Vfunc_is_lr__98__m)));
                            __Vfunc_is_atomic__97____VlefCall_0__is_lr 
                                = __Vfunc_is_lr__98__Vfuncout;
                            __Vfunc_is_sc__99__m = __Vfunc_is_atomic__97__m;
                            __Vfunc_is_sc__99__Vfuncout = 0U;
                            __Vfunc_is_sc__99__Vfuncout 
                                = ((0x004fU == (IData)(__Vfunc_is_sc__99__m)) 
                                   | (0x005aU == (IData)(__Vfunc_is_sc__99__m)));
                            __Vfunc_is_atomic__97____VlefCall_1__is_sc 
                                = __Vfunc_is_sc__99__Vfuncout;
                            __Vfunc_is_amo_rmw__100__m 
                                = __Vfunc_is_atomic__97__m;
                            __Vfunc_is_amo_rmw__100__Vfuncout = 0U;
                            __Vfunc_is_amo_rmw__100__Vfuncout 
                                = (((0x0050U <= (IData)(__Vfunc_is_amo_rmw__100__m)) 
                                    & (0x0058U >= (IData)(__Vfunc_is_amo_rmw__100__m))) 
                                   | ((0x005bU <= (IData)(__Vfunc_is_amo_rmw__100__m)) 
                                      & (0x0063U >= (IData)(__Vfunc_is_amo_rmw__100__m))));
                            __Vfunc_is_atomic__97____VlefCall_2__is_amo_rmw 
                                = __Vfunc_is_amo_rmw__100__Vfuncout;
                            __Vfunc_is_atomic__97__Vfuncout 
                                = (((IData)(__Vfunc_is_atomic__97____VlefCall_0__is_lr) 
                                    | (IData)(__Vfunc_is_atomic__97____VlefCall_1__is_sc)) 
                                   | (IData)(__Vfunc_is_atomic__97____VlefCall_2__is_amo_rmw));
                            __Vtask_check_access__96____VlefCall_0__is_atomic 
                                = __Vfunc_is_atomic__97__Vfuncout;
                            __Vtask_check_access__96____VlefCond_1 
                                = ((IData)(__Vtask_check_access__96____VlefCall_0__is_atomic)
                                    ? (((QData)((IData)(__Vtask_check_access__96__r[12U])) 
                                        << 0x0000002fU) 
                                       | (((QData)((IData)(__Vtask_check_access__96__r[11U])) 
                                           << 0x0000000fU) 
                                          | ((QData)((IData)(__Vtask_check_access__96__r[10U])) 
                                             >> 0x00000011U)))
                                    : (((QData)((IData)(__Vtask_check_access__96__r[6U])) 
                                        << 0x0000002fU) 
                                       | (((QData)((IData)(__Vtask_check_access__96__r[5U])) 
                                           << 0x0000000fU) 
                                          | ((QData)((IData)(__Vtask_check_access__96__r[4U])) 
                                             >> 0x00000011U))));
                            __Vtask_check_access__96__a 
                                = __Vtask_check_access__96____VlefCond_1;
                            __Vfunc_mem_size_log2__101__m 
                                = (0x000001ffU & (__Vtask_check_access__96__r[13U] 
                                                  >> 0x00000014U));
                            __Vfunc_mem_size_log2__101__Vfuncout = 0U;
                            __Vfunc_mem_size_log2__101__Vfuncout 
                                = ((0x00000100U & (IData)(__Vfunc_mem_size_log2__101__m))
                                    ? 3U : ((0x00000080U 
                                             & (IData)(__Vfunc_mem_size_log2__101__m))
                                             ? 3U : 
                                            ((0x00000040U 
                                              & (IData)(__Vfunc_mem_size_log2__101__m))
                                              ? ((0x00000020U 
                                                  & (IData)(__Vfunc_mem_size_log2__101__m))
                                                  ? 
                                                 ((0x00000010U 
                                                   & (IData)(__Vfunc_mem_size_log2__101__m))
                                                   ? 3U
                                                   : 
                                                  ((8U 
                                                    & (IData)(__Vfunc_mem_size_log2__101__m))
                                                    ? 3U
                                                    : 
                                                   ((4U 
                                                     & (IData)(__Vfunc_mem_size_log2__101__m))
                                                     ? 
                                                    ((2U 
                                                      & (IData)(__Vfunc_mem_size_log2__101__m))
                                                      ? 3U
                                                      : 2U)
                                                     : 3U)))
                                                  : 
                                                 ((0x00000010U 
                                                   & (IData)(__Vfunc_mem_size_log2__101__m))
                                                   ? 
                                                  ((8U 
                                                    & (IData)(__Vfunc_mem_size_log2__101__m))
                                                    ? 
                                                   ((4U 
                                                     & (IData)(__Vfunc_mem_size_log2__101__m))
                                                     ? 3U
                                                     : 
                                                    ((2U 
                                                      & (IData)(__Vfunc_mem_size_log2__101__m))
                                                      ? 3U
                                                      : 
                                                     ((1U 
                                                       & (IData)(__Vfunc_mem_size_log2__101__m))
                                                       ? 3U
                                                       : 2U)))
                                                    : 2U)
                                                   : 
                                                  ((8U 
                                                    & (IData)(__Vfunc_mem_size_log2__101__m))
                                                    ? 
                                                   ((4U 
                                                     & (IData)(__Vfunc_mem_size_log2__101__m))
                                                     ? 
                                                    ((2U 
                                                      & (IData)(__Vfunc_mem_size_log2__101__m))
                                                      ? 2U
                                                      : 3U)
                                                     : 3U)
                                                    : 3U)))
                                              : ((0x00000020U 
                                                  & (IData)(__Vfunc_mem_size_log2__101__m))
                                                  ? 3U
                                                  : 
                                                 ((0x00000010U 
                                                   & (IData)(__Vfunc_mem_size_log2__101__m))
                                                   ? 
                                                  ((8U 
                                                    & (IData)(__Vfunc_mem_size_log2__101__m))
                                                    ? 3U
                                                    : 
                                                   ((4U 
                                                     & (IData)(__Vfunc_mem_size_log2__101__m))
                                                     ? 
                                                    ((2U 
                                                      & (IData)(__Vfunc_mem_size_log2__101__m))
                                                      ? 3U
                                                      : 
                                                     ((1U 
                                                       & (IData)(__Vfunc_mem_size_log2__101__m))
                                                       ? 3U
                                                       : 2U))
                                                     : 
                                                    ((2U 
                                                      & (IData)(__Vfunc_mem_size_log2__101__m))
                                                      ? 
                                                     ((1U 
                                                       & (IData)(__Vfunc_mem_size_log2__101__m))
                                                       ? 1U
                                                       : 0U)
                                                      : 
                                                     ((1U 
                                                       & (IData)(__Vfunc_mem_size_log2__101__m))
                                                       ? 2U
                                                       : 1U))))
                                                   : 
                                                  ((8U 
                                                    & (IData)(__Vfunc_mem_size_log2__101__m))
                                                    ? 
                                                   ((4U 
                                                     & (IData)(__Vfunc_mem_size_log2__101__m))
                                                     ? 
                                                    ((2U 
                                                      & (IData)(__Vfunc_mem_size_log2__101__m))
                                                      ? 
                                                     ((1U 
                                                       & (IData)(__Vfunc_mem_size_log2__101__m))
                                                       ? 0U
                                                       : 3U)
                                                      : 
                                                     ((1U 
                                                       & (IData)(__Vfunc_mem_size_log2__101__m))
                                                       ? 2U
                                                       : 1U))
                                                     : 
                                                    ((2U 
                                                      & (IData)(__Vfunc_mem_size_log2__101__m))
                                                      ? 
                                                     ((1U 
                                                       & (IData)(__Vfunc_mem_size_log2__101__m))
                                                       ? 0U
                                                       : 3U)
                                                      : 3U))
                                                    : 3U))))));
                            __Vtask_check_access__96____VlefCall_2__mem_size_log2 
                                = __Vfunc_mem_size_log2__101__Vfuncout;
                            __Vtask_check_access__96____VlefCond_3 
                                = VL_SHIFTL_III(32,32,32, (IData)(1U), __Vtask_check_access__96____VlefCall_2__mem_size_log2);
                        }
                        __Vtask_check_access__96__sz 
                            = __Vtask_check_access__96____VlefCond_3;
                        __Vfunc_is_load_mn__102__m 
                            = (0x000001ffU & (__Vtask_check_access__96__r[13U] 
                                              >> 0x00000014U));
                        __Vfunc_is_load_mn__102__Vfuncout = 0U;
                        __Vfunc_is_load_mn__102__Vfuncout 
                            = (((((((0x000bU == (IData)(__Vfunc_is_load_mn__102__m)) 
                                    | (0x000cU == (IData)(__Vfunc_is_load_mn__102__m))) 
                                   | (0x000dU == (IData)(__Vfunc_is_load_mn__102__m))) 
                                  | (0x000eU == (IData)(__Vfunc_is_load_mn__102__m))) 
                                 | (0x000fU == (IData)(__Vfunc_is_load_mn__102__m))) 
                                | (0x0010U == (IData)(__Vfunc_is_load_mn__102__m))) 
                               | (0x0011U == (IData)(__Vfunc_is_load_mn__102__m)));
                        __Vtask_check_access__96____VlefCall_4__is_load_mn 
                            = __Vfunc_is_load_mn__102__Vfuncout;
                        __Vfunc_is_fp_load__103__m 
                            = (0x000001ffU & (__Vtask_check_access__96__r[13U] 
                                              >> 0x00000014U));
                        __Vfunc_is_fp_load__103__Vfuncout = 0U;
                        __Vfunc_is_fp_load__103__Vfuncout 
                            = ((0x0064U == (IData)(__Vfunc_is_fp_load__103__m)) 
                               | (0x0082U == (IData)(__Vfunc_is_fp_load__103__m)));
                        __Vtask_check_access__96____VlefCall_5__is_fp_load 
                            = __Vfunc_is_fp_load__103__Vfuncout;
                        __Vtask_check_access__96__is_ld 
                            = ((~ (IData)(__Vtask_check_access__96__is_fetch)) 
                               & ((IData)(__Vtask_check_access__96____VlefCall_4__is_load_mn) 
                                  | (IData)(__Vtask_check_access__96____VlefCall_5__is_fp_load)));
                        __Vfunc_is_any_store__104__m 
                            = (0x000001ffU & (__Vtask_check_access__96__r[13U] 
                                              >> 0x00000014U));
                        __Vfunc_is_any_store__104__Vfuncout = 0U;
                        __Vfunc_is_store_mn__105__m 
                            = __Vfunc_is_any_store__104__m;
                        __Vfunc_is_store_mn__105__Vfuncout = 0U;
                        __Vfunc_is_store_mn__105__Vfuncout 
                            = ((((0x0012U == (IData)(__Vfunc_is_store_mn__105__m)) 
                                 | (0x0013U == (IData)(__Vfunc_is_store_mn__105__m))) 
                                | (0x0014U == (IData)(__Vfunc_is_store_mn__105__m))) 
                               | (0x0015U == (IData)(__Vfunc_is_store_mn__105__m)));
                        __Vfunc_is_any_store__104____VlefCall_0__is_store_mn 
                            = __Vfunc_is_store_mn__105__Vfuncout;
                        __Vfunc_is_fp_store__106__m 
                            = __Vfunc_is_any_store__104__m;
                        __Vfunc_is_fp_store__106__Vfuncout = 0U;
                        __Vfunc_is_fp_store__106__Vfuncout 
                            = ((0x0065U == (IData)(__Vfunc_is_fp_store__106__m)) 
                               | (0x0083U == (IData)(__Vfunc_is_fp_store__106__m)));
                        __Vfunc_is_any_store__104____VlefCall_1__is_fp_store 
                            = __Vfunc_is_fp_store__106__Vfuncout;
                        __Vfunc_is_any_store__104__Vfuncout 
                            = ((IData)(__Vfunc_is_any_store__104____VlefCall_0__is_store_mn) 
                               | (IData)(__Vfunc_is_any_store__104____VlefCall_1__is_fp_store));
                        __Vtask_check_access__96____VlefCall_6__is_any_store 
                            = __Vfunc_is_any_store__104__Vfuncout;
                        __Vtask_check_access__96__is_st 
                            = ((~ (IData)(__Vtask_check_access__96__is_fetch)) 
                               & (IData)(__Vtask_check_access__96____VlefCall_6__is_any_store));
                        __Vtask_check_access__96__fault 
                            = ((IData)(__Vtask_check_access__96__trapped) 
                               & (((1ULL == __Vtask_check_access__96__cause) 
                                   | (5ULL == __Vtask_check_access__96__cause)) 
                                  | (7ULL == __Vtask_check_access__96__cause)));
                        __Vtask_check_access__96__p 
                            = (3U & ((1U & ((~ (IData)(__Vtask_check_access__96__is_fetch)) 
                                            & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                               >> 0x00000014U)))
                                      ? ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                          << 0x00000012U) 
                                         | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                            >> 0x0000000eU))
                                      : ((__Vtask_check_access__96__r[0U] 
                                          << 0x0000001fU) 
                                         | (__Vtask_check_access__96__r[0U] 
                                            >> 1U))));
                        __Vfunc_pmp_match__107__sz 
                            = __Vtask_check_access__96__sz;
                        __Vfunc_pmp_match__107__pa 
                            = __Vtask_check_access__96__a;
                        __Vfunc_pmp_match__107__Vfuncout = 0U;
                        __Vfunc_pmp_match__107__nmatch = 0U;
                        __Vfunc_pmp_match__107__first = 0U;
                        __Vfunc_pmp_match__107__first = 0xffffffffU;
                        __Vfunc_pmp_match__107__nmatch = 0U;
                        __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0;
                        __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__hi = 0;
                        __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                        __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                        if ((1U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                          >> 6U)))) {
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0ULL;
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__hi 
                                = (0x00fffffffffffffcULL 
                                   & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[1U])) 
                                       << 0x0000001fU) 
                                      | (0x7ffffffffffffffcULL 
                                         & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[0U])) 
                                            >> 1U))));
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m 
                                = ((__Vfunc_pmp_match__107__pa 
                                    >= __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                                   & ((__Vfunc_pmp_match__107__pa 
                                       + (QData)((IData)(__Vfunc_pmp_match__107__sz))) 
                                      <= __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__hi));
                        } else if ((3U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                                 >> 6U)))) {
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg = 0U;
                            __Vfunc_napot_lg__108__a 
                                = (0x003fffffffffffffULL 
                                   & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[1U])) 
                                       << 0x0000001dU) 
                                      | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[0U])) 
                                         >> 3U)));
                            __Vfunc_napot_lg__108__Vfuncout = 0U;
                            __Vfunc_napot_lg__108__t = 0U;
                            __Vfunc_napot_lg__108__t = 0U;
                            while ((VL_GTS_III(32, 0x00000036U, __Vfunc_napot_lg__108__t) 
                                    & ((0x35U >= (0x0000003fU 
                                                  & __Vfunc_napot_lg__108__t)) 
                                       && (1U & (IData)(
                                                        (__Vfunc_napot_lg__108__a 
                                                         >> 
                                                         (0x0000003fU 
                                                          & __Vfunc_napot_lg__108__t))))))) {
                                __Vfunc_napot_lg__108__t 
                                    = ((IData)(1U) 
                                       + __Vfunc_napot_lg__108__t);
                            }
                            __Vfunc_napot_lg__108__Vfuncout 
                                = ((IData)(3U) + __Vfunc_napot_lg__108__t);
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg 
                                = __Vfunc_napot_lg__108__Vfuncout;
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                = (0x00fffffffffffffcULL 
                                   & ((((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[1U])) 
                                        << 0x0000001fU) 
                                       | (0x7ffffffffffffffcULL 
                                          & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[0U])) 
                                             >> 1U))) 
                                      & (~ (VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg) 
                                            - 1ULL))));
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m 
                                = ((__Vfunc_pmp_match__107__pa 
                                    >= __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                                   & ((__Vfunc_pmp_match__107__pa 
                                       + (QData)((IData)(__Vfunc_pmp_match__107__sz))) 
                                      <= (__Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                          + VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg))));
                        }
                        __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0;
                        __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__hi = 0;
                        if (__Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m) {
                            __Vfunc_pmp_match__107__nmatch 
                                = ((IData)(1U) + __Vfunc_pmp_match__107__nmatch);
                            if (VL_GTS_III(32, 0U, __Vfunc_pmp_match__107__first)) {
                                __Vfunc_pmp_match__107__first = 0U;
                            }
                        }
                        __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                        __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                        if ((1U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                          >> 0x0000000eU)))) {
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                = (0x00fffffffffffffcULL 
                                   & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[1U])) 
                                       << 0x0000001fU) 
                                      | (0x7ffffffffffffffcULL 
                                         & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[0U])) 
                                            >> 1U))));
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__hi 
                                = (0x00fffffffffffffcULL 
                                   & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[3U])) 
                                       << 0x00000029U) 
                                      | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[2U])) 
                                          << 9U) | 
                                         (0x000001fffffffffcULL 
                                          & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[1U])) 
                                             >> 0x00000017U)))));
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m 
                                = ((__Vfunc_pmp_match__107__pa 
                                    >= __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                                   & ((__Vfunc_pmp_match__107__pa 
                                       + (QData)((IData)(__Vfunc_pmp_match__107__sz))) 
                                      <= __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__hi));
                        } else if ((3U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                                 >> 0x0000000eU)))) {
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg = 0U;
                            __Vfunc_napot_lg__108__a 
                                = (0x003fffffffffffffULL 
                                   & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[3U])) 
                                       << 0x00000027U) 
                                      | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[2U])) 
                                          << 7U) | 
                                         ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[1U])) 
                                          >> 0x00000019U))));
                            __Vfunc_napot_lg__108__Vfuncout = 0U;
                            __Vfunc_napot_lg__108__t = 0U;
                            __Vfunc_napot_lg__108__t = 0U;
                            while ((VL_GTS_III(32, 0x00000036U, __Vfunc_napot_lg__108__t) 
                                    & ((0x35U >= (0x0000003fU 
                                                  & __Vfunc_napot_lg__108__t)) 
                                       && (1U & (IData)(
                                                        (__Vfunc_napot_lg__108__a 
                                                         >> 
                                                         (0x0000003fU 
                                                          & __Vfunc_napot_lg__108__t))))))) {
                                __Vfunc_napot_lg__108__t 
                                    = ((IData)(1U) 
                                       + __Vfunc_napot_lg__108__t);
                            }
                            __Vfunc_napot_lg__108__Vfuncout 
                                = ((IData)(3U) + __Vfunc_napot_lg__108__t);
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg 
                                = __Vfunc_napot_lg__108__Vfuncout;
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                = (0x00fffffffffffffcULL 
                                   & ((((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[3U])) 
                                        << 0x00000029U) 
                                       | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[2U])) 
                                           << 9U) | 
                                          (0x000001fffffffffcULL 
                                           & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[1U])) 
                                              >> 0x00000017U)))) 
                                      & (~ (VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg) 
                                            - 1ULL))));
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m 
                                = ((__Vfunc_pmp_match__107__pa 
                                    >= __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                                   & ((__Vfunc_pmp_match__107__pa 
                                       + (QData)((IData)(__Vfunc_pmp_match__107__sz))) 
                                      <= (__Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                          + VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg))));
                        }
                        __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0;
                        __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__hi = 0;
                        if (__Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m) {
                            __Vfunc_pmp_match__107__nmatch 
                                = ((IData)(1U) + __Vfunc_pmp_match__107__nmatch);
                            if (VL_GTS_III(32, 0U, __Vfunc_pmp_match__107__first)) {
                                __Vfunc_pmp_match__107__first = 1U;
                            }
                        }
                        __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                        __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                        if ((1U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                          >> 0x00000016U)))) {
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                = (0x00fffffffffffffcULL 
                                   & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[3U])) 
                                       << 0x00000029U) 
                                      | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[2U])) 
                                          << 9U) | 
                                         (0x000001fffffffffcULL 
                                          & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[1U])) 
                                             >> 0x00000017U)))));
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__hi 
                                = (0x00fffffffffffffcULL 
                                   & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[5U])) 
                                       << 0x00000033U) 
                                      | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[4U])) 
                                          << 0x00000013U) 
                                         | (0x0007fffffffffffcULL 
                                            & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[3U])) 
                                               >> 0x0000000dU)))));
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m 
                                = ((__Vfunc_pmp_match__107__pa 
                                    >= __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                                   & ((__Vfunc_pmp_match__107__pa 
                                       + (QData)((IData)(__Vfunc_pmp_match__107__sz))) 
                                      <= __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__hi));
                        } else if ((3U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                                 >> 0x00000016U)))) {
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg = 0U;
                            __Vfunc_napot_lg__108__a 
                                = (0x003fffffffffffffULL 
                                   & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[5U])) 
                                       << 0x00000031U) 
                                      | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[4U])) 
                                          << 0x00000011U) 
                                         | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[3U])) 
                                            >> 0x0000000fU))));
                            __Vfunc_napot_lg__108__Vfuncout = 0U;
                            __Vfunc_napot_lg__108__t = 0U;
                            __Vfunc_napot_lg__108__t = 0U;
                            while ((VL_GTS_III(32, 0x00000036U, __Vfunc_napot_lg__108__t) 
                                    & ((0x35U >= (0x0000003fU 
                                                  & __Vfunc_napot_lg__108__t)) 
                                       && (1U & (IData)(
                                                        (__Vfunc_napot_lg__108__a 
                                                         >> 
                                                         (0x0000003fU 
                                                          & __Vfunc_napot_lg__108__t))))))) {
                                __Vfunc_napot_lg__108__t 
                                    = ((IData)(1U) 
                                       + __Vfunc_napot_lg__108__t);
                            }
                            __Vfunc_napot_lg__108__Vfuncout 
                                = ((IData)(3U) + __Vfunc_napot_lg__108__t);
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg 
                                = __Vfunc_napot_lg__108__Vfuncout;
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                = (0x00fffffffffffffcULL 
                                   & ((((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[5U])) 
                                        << 0x00000033U) 
                                       | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[4U])) 
                                           << 0x00000013U) 
                                          | (0x0007fffffffffffcULL 
                                             & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[3U])) 
                                                >> 0x0000000dU)))) 
                                      & (~ (VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg) 
                                            - 1ULL))));
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m 
                                = ((__Vfunc_pmp_match__107__pa 
                                    >= __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                                   & ((__Vfunc_pmp_match__107__pa 
                                       + (QData)((IData)(__Vfunc_pmp_match__107__sz))) 
                                      <= (__Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                          + VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg))));
                        }
                        __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0;
                        __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__hi = 0;
                        if (__Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m) {
                            __Vfunc_pmp_match__107__nmatch 
                                = ((IData)(1U) + __Vfunc_pmp_match__107__nmatch);
                            if (VL_GTS_III(32, 0U, __Vfunc_pmp_match__107__first)) {
                                __Vfunc_pmp_match__107__first = 2U;
                            }
                        }
                        __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                        __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                        if ((1U == (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                    >> 0x0000001eU))) {
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                = (0x00fffffffffffffcULL 
                                   & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[5U])) 
                                       << 0x00000033U) 
                                      | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[4U])) 
                                          << 0x00000013U) 
                                         | (0x0007fffffffffffcULL 
                                            & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[3U])) 
                                               >> 0x0000000dU)))));
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__hi 
                                = (0x00fffffffffffffcULL 
                                   & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[6U])) 
                                       << 0x0000001dU) 
                                      | (0x1ffffffffffffffcULL 
                                         & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[5U])) 
                                            >> 3U))));
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m 
                                = ((__Vfunc_pmp_match__107__pa 
                                    >= __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                                   & ((__Vfunc_pmp_match__107__pa 
                                       + (QData)((IData)(__Vfunc_pmp_match__107__sz))) 
                                      <= __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__hi));
                        } else if ((3U == (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                           >> 0x0000001eU))) {
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg = 0U;
                            __Vfunc_napot_lg__108__a 
                                = (0x003fffffffffffffULL 
                                   & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[6U])) 
                                       << 0x0000001bU) 
                                      | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[5U])) 
                                         >> 5U)));
                            __Vfunc_napot_lg__108__Vfuncout = 0U;
                            __Vfunc_napot_lg__108__t = 0U;
                            __Vfunc_napot_lg__108__t = 0U;
                            while ((VL_GTS_III(32, 0x00000036U, __Vfunc_napot_lg__108__t) 
                                    & ((0x35U >= (0x0000003fU 
                                                  & __Vfunc_napot_lg__108__t)) 
                                       && (1U & (IData)(
                                                        (__Vfunc_napot_lg__108__a 
                                                         >> 
                                                         (0x0000003fU 
                                                          & __Vfunc_napot_lg__108__t))))))) {
                                __Vfunc_napot_lg__108__t 
                                    = ((IData)(1U) 
                                       + __Vfunc_napot_lg__108__t);
                            }
                            __Vfunc_napot_lg__108__Vfuncout 
                                = ((IData)(3U) + __Vfunc_napot_lg__108__t);
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg 
                                = __Vfunc_napot_lg__108__Vfuncout;
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                = (0x00fffffffffffffcULL 
                                   & ((((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[6U])) 
                                        << 0x0000001dU) 
                                       | (0x1ffffffffffffffcULL 
                                          & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[5U])) 
                                             >> 3U))) 
                                      & (~ (VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg) 
                                            - 1ULL))));
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m 
                                = ((__Vfunc_pmp_match__107__pa 
                                    >= __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                                   & ((__Vfunc_pmp_match__107__pa 
                                       + (QData)((IData)(__Vfunc_pmp_match__107__sz))) 
                                      <= (__Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                          + VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg))));
                        }
                        __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0;
                        __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__hi = 0;
                        if (__Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m) {
                            __Vfunc_pmp_match__107__nmatch 
                                = ((IData)(1U) + __Vfunc_pmp_match__107__nmatch);
                            if (VL_GTS_III(32, 0U, __Vfunc_pmp_match__107__first)) {
                                __Vfunc_pmp_match__107__first = 3U;
                            }
                        }
                        __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                        __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                        if ((1U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                          >> 6U)))) {
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                = (0x00fffffffffffffcULL 
                                   & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[6U])) 
                                       << 0x0000001dU) 
                                      | (0x1ffffffffffffffcULL 
                                         & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[5U])) 
                                            >> 3U))));
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__hi 
                                = (0x00fffffffffffffcULL 
                                   & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[8U])) 
                                       << 0x00000027U) 
                                      | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[7U])) 
                                          << 7U) | 
                                         (0x0000007ffffffffcULL 
                                          & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[6U])) 
                                             >> 0x00000019U)))));
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m 
                                = ((__Vfunc_pmp_match__107__pa 
                                    >= __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                                   & ((__Vfunc_pmp_match__107__pa 
                                       + (QData)((IData)(__Vfunc_pmp_match__107__sz))) 
                                      <= __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__hi));
                        } else if ((3U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                                 >> 6U)))) {
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg = 0U;
                            __Vfunc_napot_lg__108__a 
                                = (0x003fffffffffffffULL 
                                   & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[8U])) 
                                       << 0x00000025U) 
                                      | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[7U])) 
                                          << 5U) | 
                                         ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[6U])) 
                                          >> 0x0000001bU))));
                            __Vfunc_napot_lg__108__Vfuncout = 0U;
                            __Vfunc_napot_lg__108__t = 0U;
                            __Vfunc_napot_lg__108__t = 0U;
                            while ((VL_GTS_III(32, 0x00000036U, __Vfunc_napot_lg__108__t) 
                                    & ((0x35U >= (0x0000003fU 
                                                  & __Vfunc_napot_lg__108__t)) 
                                       && (1U & (IData)(
                                                        (__Vfunc_napot_lg__108__a 
                                                         >> 
                                                         (0x0000003fU 
                                                          & __Vfunc_napot_lg__108__t))))))) {
                                __Vfunc_napot_lg__108__t 
                                    = ((IData)(1U) 
                                       + __Vfunc_napot_lg__108__t);
                            }
                            __Vfunc_napot_lg__108__Vfuncout 
                                = ((IData)(3U) + __Vfunc_napot_lg__108__t);
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg 
                                = __Vfunc_napot_lg__108__Vfuncout;
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                = (0x00fffffffffffffcULL 
                                   & ((((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[8U])) 
                                        << 0x00000027U) 
                                       | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[7U])) 
                                           << 7U) | 
                                          (0x0000007ffffffffcULL 
                                           & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[6U])) 
                                              >> 0x00000019U)))) 
                                      & (~ (VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg) 
                                            - 1ULL))));
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m 
                                = ((__Vfunc_pmp_match__107__pa 
                                    >= __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                                   & ((__Vfunc_pmp_match__107__pa 
                                       + (QData)((IData)(__Vfunc_pmp_match__107__sz))) 
                                      <= (__Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                          + VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg))));
                        }
                        __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0;
                        __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__hi = 0;
                        if (__Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m) {
                            __Vfunc_pmp_match__107__nmatch 
                                = ((IData)(1U) + __Vfunc_pmp_match__107__nmatch);
                            if (VL_GTS_III(32, 0U, __Vfunc_pmp_match__107__first)) {
                                __Vfunc_pmp_match__107__first = 4U;
                            }
                        }
                        __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                        __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                        if ((1U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                          >> 0x0000000eU)))) {
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                = (0x00fffffffffffffcULL 
                                   & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[8U])) 
                                       << 0x00000027U) 
                                      | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[7U])) 
                                          << 7U) | 
                                         (0x0000007ffffffffcULL 
                                          & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[6U])) 
                                             >> 0x00000019U)))));
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__hi 
                                = (0x00fffffffffffffcULL 
                                   & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[10U])) 
                                       << 0x00000031U) 
                                      | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[9U])) 
                                          << 0x00000011U) 
                                         | (0x0001fffffffffffcULL 
                                            & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[8U])) 
                                               >> 0x0000000fU)))));
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m 
                                = ((__Vfunc_pmp_match__107__pa 
                                    >= __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                                   & ((__Vfunc_pmp_match__107__pa 
                                       + (QData)((IData)(__Vfunc_pmp_match__107__sz))) 
                                      <= __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__hi));
                        } else if ((3U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                                 >> 0x0000000eU)))) {
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg = 0U;
                            __Vfunc_napot_lg__108__a 
                                = (0x003fffffffffffffULL 
                                   & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[10U])) 
                                       << 0x0000002fU) 
                                      | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[9U])) 
                                          << 0x0000000fU) 
                                         | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[8U])) 
                                            >> 0x00000011U))));
                            __Vfunc_napot_lg__108__Vfuncout = 0U;
                            __Vfunc_napot_lg__108__t = 0U;
                            __Vfunc_napot_lg__108__t = 0U;
                            while ((VL_GTS_III(32, 0x00000036U, __Vfunc_napot_lg__108__t) 
                                    & ((0x35U >= (0x0000003fU 
                                                  & __Vfunc_napot_lg__108__t)) 
                                       && (1U & (IData)(
                                                        (__Vfunc_napot_lg__108__a 
                                                         >> 
                                                         (0x0000003fU 
                                                          & __Vfunc_napot_lg__108__t))))))) {
                                __Vfunc_napot_lg__108__t 
                                    = ((IData)(1U) 
                                       + __Vfunc_napot_lg__108__t);
                            }
                            __Vfunc_napot_lg__108__Vfuncout 
                                = ((IData)(3U) + __Vfunc_napot_lg__108__t);
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg 
                                = __Vfunc_napot_lg__108__Vfuncout;
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                = (0x00fffffffffffffcULL 
                                   & ((((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[10U])) 
                                        << 0x00000031U) 
                                       | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[9U])) 
                                           << 0x00000011U) 
                                          | (0x0001fffffffffffcULL 
                                             & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[8U])) 
                                                >> 0x0000000fU)))) 
                                      & (~ (VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg) 
                                            - 1ULL))));
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m 
                                = ((__Vfunc_pmp_match__107__pa 
                                    >= __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                                   & ((__Vfunc_pmp_match__107__pa 
                                       + (QData)((IData)(__Vfunc_pmp_match__107__sz))) 
                                      <= (__Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                          + VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg))));
                        }
                        __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0;
                        __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__hi = 0;
                        if (__Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m) {
                            __Vfunc_pmp_match__107__nmatch 
                                = ((IData)(1U) + __Vfunc_pmp_match__107__nmatch);
                            if (VL_GTS_III(32, 0U, __Vfunc_pmp_match__107__first)) {
                                __Vfunc_pmp_match__107__first = 5U;
                            }
                        }
                        __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                        __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                        if ((1U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                          >> 0x00000016U)))) {
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                = (0x00fffffffffffffcULL 
                                   & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[10U])) 
                                       << 0x00000031U) 
                                      | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[9U])) 
                                          << 0x00000011U) 
                                         | (0x0001fffffffffffcULL 
                                            & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[8U])) 
                                               >> 0x0000000fU)))));
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__hi 
                                = (0x00fffffffffffffcULL 
                                   & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[11U])) 
                                       << 0x0000001bU) 
                                      | (0x07fffffffffffffcULL 
                                         & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[10U])) 
                                            >> 5U))));
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m 
                                = ((__Vfunc_pmp_match__107__pa 
                                    >= __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                                   & ((__Vfunc_pmp_match__107__pa 
                                       + (QData)((IData)(__Vfunc_pmp_match__107__sz))) 
                                      <= __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__hi));
                        } else if ((3U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                                 >> 0x00000016U)))) {
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg = 0U;
                            __Vfunc_napot_lg__108__a 
                                = (0x003fffffffffffffULL 
                                   & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[11U])) 
                                       << 0x00000019U) 
                                      | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[10U])) 
                                         >> 7U)));
                            __Vfunc_napot_lg__108__Vfuncout = 0U;
                            __Vfunc_napot_lg__108__t = 0U;
                            __Vfunc_napot_lg__108__t = 0U;
                            while ((VL_GTS_III(32, 0x00000036U, __Vfunc_napot_lg__108__t) 
                                    & ((0x35U >= (0x0000003fU 
                                                  & __Vfunc_napot_lg__108__t)) 
                                       && (1U & (IData)(
                                                        (__Vfunc_napot_lg__108__a 
                                                         >> 
                                                         (0x0000003fU 
                                                          & __Vfunc_napot_lg__108__t))))))) {
                                __Vfunc_napot_lg__108__t 
                                    = ((IData)(1U) 
                                       + __Vfunc_napot_lg__108__t);
                            }
                            __Vfunc_napot_lg__108__Vfuncout 
                                = ((IData)(3U) + __Vfunc_napot_lg__108__t);
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg 
                                = __Vfunc_napot_lg__108__Vfuncout;
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                = (0x00fffffffffffffcULL 
                                   & ((((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[11U])) 
                                        << 0x0000001bU) 
                                       | (0x07fffffffffffffcULL 
                                          & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[10U])) 
                                             >> 5U))) 
                                      & (~ (VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg) 
                                            - 1ULL))));
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m 
                                = ((__Vfunc_pmp_match__107__pa 
                                    >= __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                                   & ((__Vfunc_pmp_match__107__pa 
                                       + (QData)((IData)(__Vfunc_pmp_match__107__sz))) 
                                      <= (__Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                          + VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg))));
                        }
                        __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0;
                        __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__hi = 0;
                        if (__Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m) {
                            __Vfunc_pmp_match__107__nmatch 
                                = ((IData)(1U) + __Vfunc_pmp_match__107__nmatch);
                            if (VL_GTS_III(32, 0U, __Vfunc_pmp_match__107__first)) {
                                __Vfunc_pmp_match__107__first = 6U;
                            }
                        }
                        __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                        __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                        if ((1U == (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                    >> 0x0000001eU))) {
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                = (0x00fffffffffffffcULL 
                                   & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[11U])) 
                                       << 0x0000001bU) 
                                      | (0x07fffffffffffffcULL 
                                         & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[10U])) 
                                            >> 5U))));
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__hi 
                                = (0x00fffffffffffffcULL 
                                   & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[13U])) 
                                       << 0x00000025U) 
                                      | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[12U])) 
                                          << 5U) | 
                                         (0x0000001ffffffffcULL 
                                          & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[11U])) 
                                             >> 0x0000001bU)))));
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m 
                                = ((__Vfunc_pmp_match__107__pa 
                                    >= __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                                   & ((__Vfunc_pmp_match__107__pa 
                                       + (QData)((IData)(__Vfunc_pmp_match__107__sz))) 
                                      <= __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__hi));
                        } else if ((3U == (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                           >> 0x0000001eU))) {
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg = 0U;
                            __Vfunc_napot_lg__108__a 
                                = (0x003fffffffffffffULL 
                                   & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[13U])) 
                                       << 0x00000023U) 
                                      | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[12U])) 
                                          << 3U) | 
                                         ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[11U])) 
                                          >> 0x0000001dU))));
                            __Vfunc_napot_lg__108__Vfuncout = 0U;
                            __Vfunc_napot_lg__108__t = 0U;
                            __Vfunc_napot_lg__108__t = 0U;
                            while ((VL_GTS_III(32, 0x00000036U, __Vfunc_napot_lg__108__t) 
                                    & ((0x35U >= (0x0000003fU 
                                                  & __Vfunc_napot_lg__108__t)) 
                                       && (1U & (IData)(
                                                        (__Vfunc_napot_lg__108__a 
                                                         >> 
                                                         (0x0000003fU 
                                                          & __Vfunc_napot_lg__108__t))))))) {
                                __Vfunc_napot_lg__108__t 
                                    = ((IData)(1U) 
                                       + __Vfunc_napot_lg__108__t);
                            }
                            __Vfunc_napot_lg__108__Vfuncout 
                                = ((IData)(3U) + __Vfunc_napot_lg__108__t);
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg 
                                = __Vfunc_napot_lg__108__Vfuncout;
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                = (0x00fffffffffffffcULL 
                                   & ((((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[13U])) 
                                        << 0x00000025U) 
                                       | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[12U])) 
                                           << 5U) | 
                                          (0x0000001ffffffffcULL 
                                           & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[11U])) 
                                              >> 0x0000001bU)))) 
                                      & (~ (VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg) 
                                            - 1ULL))));
                            __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m 
                                = ((__Vfunc_pmp_match__107__pa 
                                    >= __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                                   & ((__Vfunc_pmp_match__107__pa 
                                       + (QData)((IData)(__Vfunc_pmp_match__107__sz))) 
                                      <= (__Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                          + VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg))));
                        }
                        if (__Vfunc_pmp_match__107__unnamedblk1__DOT__unnamedblk2__DOT__m) {
                            __Vfunc_pmp_match__107__nmatch 
                                = ((IData)(1U) + __Vfunc_pmp_match__107__nmatch);
                            if (VL_GTS_III(32, 0U, __Vfunc_pmp_match__107__first)) {
                                __Vfunc_pmp_match__107__first = 7U;
                            }
                        }
                        __Vfunc_pmp_match__107__Vfuncout 
                            = __Vfunc_pmp_match__107__first;
                        __Vtask_check_access__96__nm 
                            = __Vfunc_pmp_match__107__nmatch;
                        __Vtask_check_access__96__k 
                            = __Vfunc_pmp_match__107__Vfuncout;
                        if (VL_GTS_III(32, 0U, __Vtask_check_access__96__k)) {
                            if (((3U == (IData)(__Vtask_check_access__96__p)) 
                                 & (~ (IData)(__Vtask_check_access__96__fault)))) {
                                __Vtask_s__109__sf = 3U;
                                __Vtask_s__109__fc = 4U;
                                __Vtask_s__109__pl = 5U;
                                __Vtask_s__109__ps = 0U;
                                __Vtask_s__109__hb = 2U;
                                __Vtask_s__109__b0 = 3U;
                                __Vtask_s__109__na4_v = 0U;
                                __Vtask_s__109__na4 = 0U;
                                __Vtask_s__109__nsz_v = 0U;
                                __Vtask_s__109__nsz = 0U;
                                __Vtask_s__109__mode_v = 0U;
                                __Vtask_s__109__mode = 0U;
                                __Vtask_s__109__ar_v = 0U;
                                __Vtask_s__109__ar = 0U;
                                __Vtask_s__109__cfg_v = 0U;
                                __Vtask_s__109__cfgr = 0U;
                                __Vtask_s__109__ent_v = 0U;
                                __Vtask_s__109__ent = 0U;
                                VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__109__ent, (IData)(__Vtask_s__109__ent_v), __Vtask_s__109__cfgr, (IData)(__Vtask_s__109__cfg_v), __Vtask_s__109__ar, (IData)(__Vtask_s__109__ar_v), __Vtask_s__109__mode, (IData)(__Vtask_s__109__mode_v), __Vtask_s__109__nsz, (IData)(__Vtask_s__109__nsz_v), __Vtask_s__109__na4, (IData)(__Vtask_s__109__na4_v), __Vtask_s__109__b0, (IData)(__Vtask_s__109__hb), __Vtask_s__109__ps, (IData)(__Vtask_s__109__pl), __Vtask_s__109__fc, (IData)(__Vtask_s__109__sf));
                            }
                            {
                                __Vfunc_any_active__111__Vfuncout = 0U;
                                if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                                  >> 6U)))) {
                                    __Vfunc_any_active__111__Vfuncout = 1U;
                                    goto __Vlabel4;
                                }
                                if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                                  >> 0x0000000eU)))) {
                                    __Vfunc_any_active__111__Vfuncout = 1U;
                                    goto __Vlabel4;
                                }
                                if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                                  >> 0x00000016U)))) {
                                    __Vfunc_any_active__111__Vfuncout = 1U;
                                    goto __Vlabel4;
                                }
                                if ((0U != (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                            >> 0x0000001eU))) {
                                    __Vfunc_any_active__111__Vfuncout = 1U;
                                    goto __Vlabel4;
                                }
                                if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                                  >> 6U)))) {
                                    __Vfunc_any_active__111__Vfuncout = 1U;
                                    goto __Vlabel4;
                                }
                                if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                                  >> 0x0000000eU)))) {
                                    __Vfunc_any_active__111__Vfuncout = 1U;
                                    goto __Vlabel4;
                                }
                                if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                                  >> 0x00000016U)))) {
                                    __Vfunc_any_active__111__Vfuncout = 1U;
                                    goto __Vlabel4;
                                }
                                if ((0U != (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                            >> 0x0000001eU))) {
                                    __Vfunc_any_active__111__Vfuncout = 1U;
                                    goto __Vlabel4;
                                }
                                __Vfunc_any_active__111__Vfuncout = 0U;
                                __Vlabel4: ;
                            }
                            __Vtask_check_access__96____VlefCall_7__any_active 
                                = __Vfunc_any_active__111__Vfuncout;
                            if ((((IData)(__Vtask_check_access__96____VlefCall_7__any_active) 
                                  & (1U == (IData)(__Vtask_check_access__96__p))) 
                                 & (IData)(__Vtask_check_access__96__fault))) {
                                __Vtask_s__112__sf = 3U;
                                __Vtask_s__112__fc = 4U;
                                __Vtask_s__112__pl = 5U;
                                __Vtask_s__112__ps = 1U;
                                __Vtask_s__112__hb = 2U;
                                __Vtask_s__112__b0 = 3U;
                                __Vtask_s__112__na4_v = 0U;
                                __Vtask_s__112__na4 = 0U;
                                __Vtask_s__112__nsz_v = 0U;
                                __Vtask_s__112__nsz = 0U;
                                __Vtask_s__112__mode_v = 0U;
                                __Vtask_s__112__mode = 0U;
                                __Vtask_s__112__ar_v = 0U;
                                __Vtask_s__112__ar = 0U;
                                __Vtask_s__112__cfg_v = 0U;
                                __Vtask_s__112__cfgr = 0U;
                                __Vtask_s__112__ent_v = 0U;
                                __Vtask_s__112__ent = 0U;
                                VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__112__ent, (IData)(__Vtask_s__112__ent_v), __Vtask_s__112__cfgr, (IData)(__Vtask_s__112__cfg_v), __Vtask_s__112__ar, (IData)(__Vtask_s__112__ar_v), __Vtask_s__112__mode, (IData)(__Vtask_s__112__mode_v), __Vtask_s__112__nsz, (IData)(__Vtask_s__112__nsz_v), __Vtask_s__112__na4, (IData)(__Vtask_s__112__na4_v), __Vtask_s__112__b0, (IData)(__Vtask_s__112__hb), __Vtask_s__112__ps, (IData)(__Vtask_s__112__pl), __Vtask_s__112__fc, (IData)(__Vtask_s__112__sf));
                            }
                            {
                                __Vfunc_any_active__114__Vfuncout = 0U;
                                if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                                  >> 6U)))) {
                                    __Vfunc_any_active__114__Vfuncout = 1U;
                                    goto __Vlabel5;
                                }
                                if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                                  >> 0x0000000eU)))) {
                                    __Vfunc_any_active__114__Vfuncout = 1U;
                                    goto __Vlabel5;
                                }
                                if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                                  >> 0x00000016U)))) {
                                    __Vfunc_any_active__114__Vfuncout = 1U;
                                    goto __Vlabel5;
                                }
                                if ((0U != (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                            >> 0x0000001eU))) {
                                    __Vfunc_any_active__114__Vfuncout = 1U;
                                    goto __Vlabel5;
                                }
                                if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                                  >> 6U)))) {
                                    __Vfunc_any_active__114__Vfuncout = 1U;
                                    goto __Vlabel5;
                                }
                                if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                                  >> 0x0000000eU)))) {
                                    __Vfunc_any_active__114__Vfuncout = 1U;
                                    goto __Vlabel5;
                                }
                                if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                                  >> 0x00000016U)))) {
                                    __Vfunc_any_active__114__Vfuncout = 1U;
                                    goto __Vlabel5;
                                }
                                if ((0U != (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                            >> 0x0000001eU))) {
                                    __Vfunc_any_active__114__Vfuncout = 1U;
                                    goto __Vlabel5;
                                }
                                __Vfunc_any_active__114__Vfuncout = 0U;
                                __Vlabel5: ;
                            }
                            __Vtask_check_access__96____VlefCall_8__any_active 
                                = __Vfunc_any_active__114__Vfuncout;
                            if ((((IData)(__Vtask_check_access__96____VlefCall_8__any_active) 
                                  & (0U == (IData)(__Vtask_check_access__96__p))) 
                                 & (IData)(__Vtask_check_access__96__fault))) {
                                __Vtask_s__115__sf = 3U;
                                __Vtask_s__115__fc = 4U;
                                __Vtask_s__115__pl = 5U;
                                __Vtask_s__115__ps = 2U;
                                __Vtask_s__115__hb = 2U;
                                __Vtask_s__115__b0 = 3U;
                                __Vtask_s__115__na4_v = 0U;
                                __Vtask_s__115__na4 = 0U;
                                __Vtask_s__115__nsz_v = 0U;
                                __Vtask_s__115__nsz = 0U;
                                __Vtask_s__115__mode_v = 0U;
                                __Vtask_s__115__mode = 0U;
                                __Vtask_s__115__ar_v = 0U;
                                __Vtask_s__115__ar = 0U;
                                __Vtask_s__115__cfg_v = 0U;
                                __Vtask_s__115__cfgr = 0U;
                                __Vtask_s__115__ent_v = 0U;
                                __Vtask_s__115__ent = 0U;
                                VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__115__ent, (IData)(__Vtask_s__115__ent_v), __Vtask_s__115__cfgr, (IData)(__Vtask_s__115__cfg_v), __Vtask_s__115__ar, (IData)(__Vtask_s__115__ar_v), __Vtask_s__115__mode, (IData)(__Vtask_s__115__mode_v), __Vtask_s__115__nsz, (IData)(__Vtask_s__115__nsz_v), __Vtask_s__115__na4, (IData)(__Vtask_s__115__na4_v), __Vtask_s__115__b0, (IData)(__Vtask_s__115__hb), __Vtask_s__115__ps, (IData)(__Vtask_s__115__pl), __Vtask_s__115__fc, (IData)(__Vtask_s__115__sf));
                            }
                            goto __Vlabel3;
                        }
                        __VExpandSel_Lsb_13 = ((IData)(0x00000363U) 
                                               + (0x0000007fU 
                                                  & (__Vtask_check_access__96__k 
                                                     << 3U)));
                        __Vtask_check_access__96__pr 
                            = (1U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                                     [(__VExpandSel_Lsb_13 
                                       >> 5U)] >> (0x0000001fU 
                                                   & __VExpandSel_Lsb_13)));
                        __VExpandSel_Lsb_14 = ((IData)(0x00000364U) 
                                               + (0x0000007fU 
                                                  & (__Vtask_check_access__96__k 
                                                     << 3U)));
                        __Vtask_check_access__96__pw 
                            = (1U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                                     [(__VExpandSel_Lsb_14 
                                       >> 5U)] >> (0x0000001fU 
                                                   & __VExpandSel_Lsb_14)));
                        __VExpandSel_Lsb_15 = ((IData)(0x00000365U) 
                                               + (0x0000007fU 
                                                  & (__Vtask_check_access__96__k 
                                                     << 3U)));
                        __Vtask_check_access__96__px 
                            = (1U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                                     [(__VExpandSel_Lsb_15 
                                       >> 5U)] >> (0x0000001fU 
                                                   & __VExpandSel_Lsb_15)));
                        __VExpandSel_Lsb_16 = ((IData)(0x0000036aU) 
                                               + (0x0000007fU 
                                                  & (__Vtask_check_access__96__k 
                                                     << 3U)));
                        if (((3U == (IData)(__Vtask_check_access__96__p)) 
                             & (~ (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                                   [(__VExpandSel_Lsb_16 
                                     >> 5U)] >> (0x0000001fU 
                                                 & __VExpandSel_Lsb_16))))) {
                            goto __Vlabel3;
                        }
                        if ((((IData)(__Vtask_check_access__96__is_ld) 
                              & (IData)(__Vtask_check_access__96__pr)) 
                             & (~ (IData)(__Vtask_check_access__96__fault)))) {
                            __Vtask_s__117__sf = 3U;
                            __Vtask_s__117__fc = 4U;
                            __Vtask_s__117__pl = 5U;
                            __Vtask_s__117__ps = 3U;
                            __Vtask_s__117__hb = 2U;
                            __Vtask_s__117__b0 = 3U;
                            __Vtask_s__117__na4_v = 0U;
                            __Vtask_s__117__na4 = 0U;
                            __Vtask_s__117__nsz_v = 0U;
                            __Vtask_s__117__nsz = 0U;
                            __Vtask_s__117__mode_v = 0U;
                            __Vtask_s__117__mode = 0U;
                            __Vtask_s__117__ar_v = 0U;
                            __Vtask_s__117__ar = 0U;
                            __Vtask_s__117__cfg_v = 0U;
                            __Vtask_s__117__cfgr = 0U;
                            __Vtask_s__117__ent_v = 0U;
                            __Vtask_s__117__ent = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__117__ent, (IData)(__Vtask_s__117__ent_v), __Vtask_s__117__cfgr, (IData)(__Vtask_s__117__cfg_v), __Vtask_s__117__ar, (IData)(__Vtask_s__117__ar_v), __Vtask_s__117__mode, (IData)(__Vtask_s__117__mode_v), __Vtask_s__117__nsz, (IData)(__Vtask_s__117__nsz_v), __Vtask_s__117__na4, (IData)(__Vtask_s__117__na4_v), __Vtask_s__117__b0, (IData)(__Vtask_s__117__hb), __Vtask_s__117__ps, (IData)(__Vtask_s__117__pl), __Vtask_s__117__fc, (IData)(__Vtask_s__117__sf));
                        }
                        if ((((IData)(__Vtask_check_access__96__is_ld) 
                              & (~ (IData)(__Vtask_check_access__96__pr))) 
                             & (IData)(__Vtask_check_access__96__fault))) {
                            __Vtask_s__119__sf = 3U;
                            __Vtask_s__119__fc = 4U;
                            __Vtask_s__119__pl = 5U;
                            __Vtask_s__119__ps = 4U;
                            __Vtask_s__119__hb = 2U;
                            __Vtask_s__119__b0 = 3U;
                            __Vtask_s__119__na4_v = 0U;
                            __Vtask_s__119__na4 = 0U;
                            __Vtask_s__119__nsz_v = 0U;
                            __Vtask_s__119__nsz = 0U;
                            __Vtask_s__119__mode_v = 0U;
                            __Vtask_s__119__mode = 0U;
                            __Vtask_s__119__ar_v = 0U;
                            __Vtask_s__119__ar = 0U;
                            __Vtask_s__119__cfg_v = 0U;
                            __Vtask_s__119__cfgr = 0U;
                            __Vtask_s__119__ent_v = 0U;
                            __Vtask_s__119__ent = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__119__ent, (IData)(__Vtask_s__119__ent_v), __Vtask_s__119__cfgr, (IData)(__Vtask_s__119__cfg_v), __Vtask_s__119__ar, (IData)(__Vtask_s__119__ar_v), __Vtask_s__119__mode, (IData)(__Vtask_s__119__mode_v), __Vtask_s__119__nsz, (IData)(__Vtask_s__119__nsz_v), __Vtask_s__119__na4, (IData)(__Vtask_s__119__na4_v), __Vtask_s__119__b0, (IData)(__Vtask_s__119__hb), __Vtask_s__119__ps, (IData)(__Vtask_s__119__pl), __Vtask_s__119__fc, (IData)(__Vtask_s__119__sf));
                        }
                        if ((((IData)(__Vtask_check_access__96__is_fetch) 
                              & (IData)(__Vtask_check_access__96__px)) 
                             & (~ (IData)(__Vtask_check_access__96__fault)))) {
                            __Vtask_s__121__sf = 3U;
                            __Vtask_s__121__fc = 4U;
                            __Vtask_s__121__pl = 5U;
                            __Vtask_s__121__ps = 5U;
                            __Vtask_s__121__hb = 2U;
                            __Vtask_s__121__b0 = 3U;
                            __Vtask_s__121__na4_v = 0U;
                            __Vtask_s__121__na4 = 0U;
                            __Vtask_s__121__nsz_v = 0U;
                            __Vtask_s__121__nsz = 0U;
                            __Vtask_s__121__mode_v = 0U;
                            __Vtask_s__121__mode = 0U;
                            __Vtask_s__121__ar_v = 0U;
                            __Vtask_s__121__ar = 0U;
                            __Vtask_s__121__cfg_v = 0U;
                            __Vtask_s__121__cfgr = 0U;
                            __Vtask_s__121__ent_v = 0U;
                            __Vtask_s__121__ent = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__121__ent, (IData)(__Vtask_s__121__ent_v), __Vtask_s__121__cfgr, (IData)(__Vtask_s__121__cfg_v), __Vtask_s__121__ar, (IData)(__Vtask_s__121__ar_v), __Vtask_s__121__mode, (IData)(__Vtask_s__121__mode_v), __Vtask_s__121__nsz, (IData)(__Vtask_s__121__nsz_v), __Vtask_s__121__na4, (IData)(__Vtask_s__121__na4_v), __Vtask_s__121__b0, (IData)(__Vtask_s__121__hb), __Vtask_s__121__ps, (IData)(__Vtask_s__121__pl), __Vtask_s__121__fc, (IData)(__Vtask_s__121__sf));
                        }
                        if ((((IData)(__Vtask_check_access__96__is_fetch) 
                              & (~ (IData)(__Vtask_check_access__96__px))) 
                             & (IData)(__Vtask_check_access__96__fault))) {
                            __Vtask_s__123__sf = 3U;
                            __Vtask_s__123__fc = 4U;
                            __Vtask_s__123__pl = 5U;
                            __Vtask_s__123__ps = 6U;
                            __Vtask_s__123__hb = 2U;
                            __Vtask_s__123__b0 = 3U;
                            __Vtask_s__123__na4_v = 0U;
                            __Vtask_s__123__na4 = 0U;
                            __Vtask_s__123__nsz_v = 0U;
                            __Vtask_s__123__nsz = 0U;
                            __Vtask_s__123__mode_v = 0U;
                            __Vtask_s__123__mode = 0U;
                            __Vtask_s__123__ar_v = 0U;
                            __Vtask_s__123__ar = 0U;
                            __Vtask_s__123__cfg_v = 0U;
                            __Vtask_s__123__cfgr = 0U;
                            __Vtask_s__123__ent_v = 0U;
                            __Vtask_s__123__ent = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__123__ent, (IData)(__Vtask_s__123__ent_v), __Vtask_s__123__cfgr, (IData)(__Vtask_s__123__cfg_v), __Vtask_s__123__ar, (IData)(__Vtask_s__123__ar_v), __Vtask_s__123__mode, (IData)(__Vtask_s__123__mode_v), __Vtask_s__123__nsz, (IData)(__Vtask_s__123__nsz_v), __Vtask_s__123__na4, (IData)(__Vtask_s__123__na4_v), __Vtask_s__123__b0, (IData)(__Vtask_s__123__hb), __Vtask_s__123__ps, (IData)(__Vtask_s__123__pl), __Vtask_s__123__fc, (IData)(__Vtask_s__123__sf));
                        }
                        if ((((IData)(__Vtask_check_access__96__is_st) 
                              & (IData)(__Vtask_check_access__96__pw)) 
                             & (~ (IData)(__Vtask_check_access__96__fault)))) {
                            __Vtask_s__125__sf = 3U;
                            __Vtask_s__125__fc = 4U;
                            __Vtask_s__125__pl = 5U;
                            __Vtask_s__125__ps = 7U;
                            __Vtask_s__125__hb = 2U;
                            __Vtask_s__125__b0 = 3U;
                            __Vtask_s__125__na4_v = 0U;
                            __Vtask_s__125__na4 = 0U;
                            __Vtask_s__125__nsz_v = 0U;
                            __Vtask_s__125__nsz = 0U;
                            __Vtask_s__125__mode_v = 0U;
                            __Vtask_s__125__mode = 0U;
                            __Vtask_s__125__ar_v = 0U;
                            __Vtask_s__125__ar = 0U;
                            __Vtask_s__125__cfg_v = 0U;
                            __Vtask_s__125__cfgr = 0U;
                            __Vtask_s__125__ent_v = 0U;
                            __Vtask_s__125__ent = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__125__ent, (IData)(__Vtask_s__125__ent_v), __Vtask_s__125__cfgr, (IData)(__Vtask_s__125__cfg_v), __Vtask_s__125__ar, (IData)(__Vtask_s__125__ar_v), __Vtask_s__125__mode, (IData)(__Vtask_s__125__mode_v), __Vtask_s__125__nsz, (IData)(__Vtask_s__125__nsz_v), __Vtask_s__125__na4, (IData)(__Vtask_s__125__na4_v), __Vtask_s__125__b0, (IData)(__Vtask_s__125__hb), __Vtask_s__125__ps, (IData)(__Vtask_s__125__pl), __Vtask_s__125__fc, (IData)(__Vtask_s__125__sf));
                        }
                        if ((((IData)(__Vtask_check_access__96__is_st) 
                              & (~ (IData)(__Vtask_check_access__96__pw))) 
                             & (IData)(__Vtask_check_access__96__fault))) {
                            __Vtask_s__127__sf = 3U;
                            __Vtask_s__127__fc = 4U;
                            __Vtask_s__127__pl = 5U;
                            __Vtask_s__127__ps = 8U;
                            __Vtask_s__127__hb = 2U;
                            __Vtask_s__127__b0 = 3U;
                            __Vtask_s__127__na4_v = 0U;
                            __Vtask_s__127__na4 = 0U;
                            __Vtask_s__127__nsz_v = 0U;
                            __Vtask_s__127__nsz = 0U;
                            __Vtask_s__127__mode_v = 0U;
                            __Vtask_s__127__mode = 0U;
                            __Vtask_s__127__ar_v = 0U;
                            __Vtask_s__127__ar = 0U;
                            __Vtask_s__127__cfg_v = 0U;
                            __Vtask_s__127__cfgr = 0U;
                            __Vtask_s__127__ent_v = 0U;
                            __Vtask_s__127__ent = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__127__ent, (IData)(__Vtask_s__127__ent_v), __Vtask_s__127__cfgr, (IData)(__Vtask_s__127__cfg_v), __Vtask_s__127__ar, (IData)(__Vtask_s__127__ar_v), __Vtask_s__127__mode, (IData)(__Vtask_s__127__mode_v), __Vtask_s__127__nsz, (IData)(__Vtask_s__127__nsz_v), __Vtask_s__127__na4, (IData)(__Vtask_s__127__na4_v), __Vtask_s__127__b0, (IData)(__Vtask_s__127__hb), __Vtask_s__127__ps, (IData)(__Vtask_s__127__pl), __Vtask_s__127__fc, (IData)(__Vtask_s__127__sf));
                        }
                        __Vfunc_is_lr__129__m = (0x000001ffU 
                                                 & (__Vtask_check_access__96__r[13U] 
                                                    >> 0x00000014U));
                        __Vfunc_is_lr__129__Vfuncout = 0U;
                        __Vfunc_is_lr__129__Vfuncout 
                            = ((0x004eU == (IData)(__Vfunc_is_lr__129__m)) 
                               | (0x0059U == (IData)(__Vfunc_is_lr__129__m)));
                        __Vtask_check_access__96____VlefCall_9__is_lr 
                            = __Vfunc_is_lr__129__Vfuncout;
                        if (((((IData)(__Vtask_check_access__96____VlefCall_9__is_lr) 
                               & (IData)(__Vtask_check_access__96__pr)) 
                              & (~ (IData)(__Vtask_check_access__96__pw))) 
                             & ((~ (IData)(__Vtask_check_access__96__trapped)) 
                                | (IData)(__Vtask_check_access__96__fault)))) {
                            if (__Vtask_check_access__96__fault) {
                                __Vtemp_5 = Variane_testharness___024unit::__Venumtab_enum_name875
                                    .at((0x000001ffU 
                                         & (__Vtask_check_access__96__r[13U] 
                                            >> 0x00000014U)));
                                VL_SFORMAT_NX(vlSelfRef.__Vtask_dev_note__130__msg
                                              ,"%s @pc=0x%0h addr=0x%0h on PMP entry %0d (R=1,W=0): access fault cause %0d",5
                                              , 'S',&(__Vtemp_5)
                                              , '#',64,
                                              (((QData)((IData)(__Vtask_check_access__96__r[16U])) 
                                                << 0x00000021U) 
                                               | (((QData)((IData)(__Vtask_check_access__96__r[15U])) 
                                                   << 1U) 
                                                  | ((QData)((IData)(__Vtask_check_access__96__r[14U])) 
                                                     >> 0x0000001fU)))
                                              , '#',64,__Vtask_check_access__96__a
                                              , '~',32,__Vtask_check_access__96__k
                                              , '#',64,__Vtask_check_access__96__cause);
                                __Vtask_dev_note__130__d = 2U;
                                if (VL_LIKELY(((0x0aU 
                                                >= 
                                                (0x0000000fU 
                                                 & __Vtask_dev_note__130__d))))) {
                                    vlSymsp->TOP__cva6_cov_pkg.dev_cnt[(0x0000000fU 
                                                                        & __Vtask_dev_note__130__d)] 
                                        = ((IData)(1U) 
                                           + ((0x0aU 
                                               >= (0x0000000fU 
                                                   & __Vtask_dev_note__130__d))
                                               ? vlSymsp->TOP__cva6_cov_pkg.dev_cnt
                                              [(0x0000000fU 
                                                & __Vtask_dev_note__130__d)]
                                               : 0U));
                                }
                                if (VL_UNLIKELY(((3U 
                                                  >= 
                                                  ((0x0aU 
                                                    >= 
                                                    (0x0000000fU 
                                                     & __Vtask_dev_note__130__d))
                                                    ? vlSymsp->TOP__cva6_cov_pkg.dev_cnt
                                                   [
                                                   (0x0000000fU 
                                                    & __Vtask_dev_note__130__d)]
                                                    : 0U))))) {
                                    __Vtemp_7 = Variane_testharness___024unit::__Venumtab_enum_name905
                                        [(0x0000000fU 
                                          & __Vtask_dev_note__130__d)];
                                    VL_WRITEF_NX("[CVA6_COV][DEVIATION] %s #%0d @%0t: %s\n",5, 'T',-12
                                                 , 'S',&(__Vtemp_7)
                                                 , '#',32,
                                                 ((0x0aU 
                                                   >= 
                                                   (0x0000000fU 
                                                    & __Vtask_dev_note__130__d))
                                                   ? vlSymsp->TOP__cva6_cov_pkg.dev_cnt
                                                  [
                                                  (0x0000000fU 
                                                   & __Vtask_dev_note__130__d)]
                                                   : 0U)
                                                 , '#',64,VL_TIME_UNITED_Q(1)
                                                 , 'S',&(vlSelfRef.__Vtask_dev_note__130__msg));
                                }
                            }
                            __Vtask_s__131__sf = 3U;
                            __Vtask_s__131__fc = 4U;
                            __Vtask_s__131__pl = 5U;
                            __Vtask_s__131__ps = 9U;
                            __Vtask_s__131__hb = 2U;
                            __Vtask_s__131__b0 = 3U;
                            __Vtask_s__131__na4_v = 0U;
                            __Vtask_s__131__na4 = 0U;
                            __Vtask_s__131__nsz_v = 0U;
                            __Vtask_s__131__nsz = 0U;
                            __Vtask_s__131__mode_v = 0U;
                            __Vtask_s__131__mode = 0U;
                            __Vtask_s__131__ar_v = 0U;
                            __Vtask_s__131__ar = 0U;
                            __Vtask_s__131__cfg_v = 0U;
                            __Vtask_s__131__cfgr = 0U;
                            __Vtask_s__131__ent_v = 0U;
                            __Vtask_s__131__ent = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__131__ent, (IData)(__Vtask_s__131__ent_v), __Vtask_s__131__cfgr, (IData)(__Vtask_s__131__cfg_v), __Vtask_s__131__ar, (IData)(__Vtask_s__131__ar_v), __Vtask_s__131__mode, (IData)(__Vtask_s__131__mode_v), __Vtask_s__131__nsz, (IData)(__Vtask_s__131__nsz_v), __Vtask_s__131__na4, (IData)(__Vtask_s__131__na4_v), __Vtask_s__131__b0, (IData)(__Vtask_s__131__hb), __Vtask_s__131__ps, (IData)(__Vtask_s__131__pl), __Vtask_s__131__fc, (IData)(__Vtask_s__131__sf));
                        }
                        __Vfunc_is_sc__133__m = (0x000001ffU 
                                                 & (__Vtask_check_access__96__r[13U] 
                                                    >> 0x00000014U));
                        __Vfunc_is_sc__133__Vfuncout = 0U;
                        __Vfunc_is_sc__133__Vfuncout 
                            = ((0x004fU == (IData)(__Vfunc_is_sc__133__m)) 
                               | (0x005aU == (IData)(__Vfunc_is_sc__133__m)));
                        __Vtask_check_access__96____VlefCall_10__is_sc 
                            = __Vfunc_is_sc__133__Vfuncout;
                        if ((((IData)(__Vtask_check_access__96____VlefCall_10__is_sc) 
                              & (~ (IData)(__Vtask_check_access__96__pw))) 
                             & (IData)(__Vtask_check_access__96__fault))) {
                            __Vtask_s__134__sf = 3U;
                            __Vtask_s__134__fc = 4U;
                            __Vtask_s__134__pl = 5U;
                            __Vtask_s__134__ps = 0x0aU;
                            __Vtask_s__134__hb = 2U;
                            __Vtask_s__134__b0 = 3U;
                            __Vtask_s__134__na4_v = 0U;
                            __Vtask_s__134__na4 = 0U;
                            __Vtask_s__134__nsz_v = 0U;
                            __Vtask_s__134__nsz = 0U;
                            __Vtask_s__134__mode_v = 0U;
                            __Vtask_s__134__mode = 0U;
                            __Vtask_s__134__ar_v = 0U;
                            __Vtask_s__134__ar = 0U;
                            __Vtask_s__134__cfg_v = 0U;
                            __Vtask_s__134__cfgr = 0U;
                            __Vtask_s__134__ent_v = 0U;
                            __Vtask_s__134__ent = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__134__ent, (IData)(__Vtask_s__134__ent_v), __Vtask_s__134__cfgr, (IData)(__Vtask_s__134__cfg_v), __Vtask_s__134__ar, (IData)(__Vtask_s__134__ar_v), __Vtask_s__134__mode, (IData)(__Vtask_s__134__mode_v), __Vtask_s__134__nsz, (IData)(__Vtask_s__134__nsz_v), __Vtask_s__134__na4, (IData)(__Vtask_s__134__na4_v), __Vtask_s__134__b0, (IData)(__Vtask_s__134__hb), __Vtask_s__134__ps, (IData)(__Vtask_s__134__pl), __Vtask_s__134__fc, (IData)(__Vtask_s__134__sf));
                        }
                        __Vfunc_is_amo_rmw__136__m 
                            = (0x000001ffU & (__Vtask_check_access__96__r[13U] 
                                              >> 0x00000014U));
                        __Vfunc_is_amo_rmw__136__Vfuncout = 0U;
                        __Vfunc_is_amo_rmw__136__Vfuncout 
                            = (((0x0050U <= (IData)(__Vfunc_is_amo_rmw__136__m)) 
                                & (0x0058U >= (IData)(__Vfunc_is_amo_rmw__136__m))) 
                               | ((0x005bU <= (IData)(__Vfunc_is_amo_rmw__136__m)) 
                                  & (0x0063U >= (IData)(__Vfunc_is_amo_rmw__136__m))));
                        __Vtask_check_access__96____VlefCall_11__is_amo_rmw 
                            = __Vfunc_is_amo_rmw__136__Vfuncout;
                        if ((((IData)(__Vtask_check_access__96____VlefCall_11__is_amo_rmw) 
                              & (~ (IData)(__Vtask_check_access__96__pw))) 
                             & (IData)(__Vtask_check_access__96__fault))) {
                            __Vtask_s__137__sf = 3U;
                            __Vtask_s__137__fc = 4U;
                            __Vtask_s__137__pl = 5U;
                            __Vtask_s__137__ps = 0x0bU;
                            __Vtask_s__137__hb = 2U;
                            __Vtask_s__137__b0 = 3U;
                            __Vtask_s__137__na4_v = 0U;
                            __Vtask_s__137__na4 = 0U;
                            __Vtask_s__137__nsz_v = 0U;
                            __Vtask_s__137__nsz = 0U;
                            __Vtask_s__137__mode_v = 0U;
                            __Vtask_s__137__mode = 0U;
                            __Vtask_s__137__ar_v = 0U;
                            __Vtask_s__137__ar = 0U;
                            __Vtask_s__137__cfg_v = 0U;
                            __Vtask_s__137__cfgr = 0U;
                            __Vtask_s__137__ent_v = 0U;
                            __Vtask_s__137__ent = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__137__ent, (IData)(__Vtask_s__137__ent_v), __Vtask_s__137__cfgr, (IData)(__Vtask_s__137__cfg_v), __Vtask_s__137__ar, (IData)(__Vtask_s__137__ar_v), __Vtask_s__137__mode, (IData)(__Vtask_s__137__mode_v), __Vtask_s__137__nsz, (IData)(__Vtask_s__137__nsz_v), __Vtask_s__137__na4, (IData)(__Vtask_s__137__na4_v), __Vtask_s__137__b0, (IData)(__Vtask_s__137__hb), __Vtask_s__137__ps, (IData)(__Vtask_s__137__pl), __Vtask_s__137__fc, (IData)(__Vtask_s__137__sf));
                        }
                        if (VL_LTS_III(32, 1U, __Vtask_check_access__96__nm)) {
                            __Vtask_s__139__sf = 3U;
                            __Vtask_s__139__fc = 4U;
                            __Vtask_s__139__pl = 0U;
                            __Vtask_s__139__ps = 0x0cU;
                            __Vtask_s__139__hb = 2U;
                            __Vtask_s__139__b0 = 3U;
                            __Vtask_s__139__na4_v = 0U;
                            __Vtask_s__139__na4 = 0U;
                            __Vtask_s__139__nsz_v = 0U;
                            __Vtask_s__139__nsz = 0U;
                            __Vtask_s__139__mode_v = 0U;
                            __Vtask_s__139__mode = 0U;
                            __Vtask_s__139__ar_v = 0U;
                            __Vtask_s__139__ar = 0U;
                            __Vtask_s__139__cfg_v = 0U;
                            __Vtask_s__139__cfgr = 0U;
                            __Vtask_s__139__ent_v = 0U;
                            __Vtask_s__139__ent = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__139__ent, (IData)(__Vtask_s__139__ent_v), __Vtask_s__139__cfgr, (IData)(__Vtask_s__139__cfg_v), __Vtask_s__139__ar, (IData)(__Vtask_s__139__ar_v), __Vtask_s__139__mode, (IData)(__Vtask_s__139__mode_v), __Vtask_s__139__nsz, (IData)(__Vtask_s__139__nsz_v), __Vtask_s__139__na4, (IData)(__Vtask_s__139__na4_v), __Vtask_s__139__b0, (IData)(__Vtask_s__139__hb), __Vtask_s__139__ps, (IData)(__Vtask_s__139__pl), __Vtask_s__139__fc, (IData)(__Vtask_s__139__sf));
                        }
                        if (__Vtask_check_access__96__is_fetch) {
                            __Vtask_check_access__96____VlefCond_14 
                                = __Vtask_check_access__96__px;
                        } else {
                            __Vfunc_is_sc__141__m = 
                                (0x000001ffU & (__Vtask_check_access__96__r[13U] 
                                                >> 0x00000014U));
                            __Vfunc_is_sc__141__Vfuncout = 0U;
                            __Vfunc_is_sc__141__Vfuncout 
                                = ((0x004fU == (IData)(__Vfunc_is_sc__141__m)) 
                                   | (0x005aU == (IData)(__Vfunc_is_sc__141__m)));
                            __Vtask_check_access__96____VlefCall_12__is_sc 
                                = __Vfunc_is_sc__141__Vfuncout;
                            __Vfunc_is_amo_rmw__142__m 
                                = (0x000001ffU & (__Vtask_check_access__96__r[13U] 
                                                  >> 0x00000014U));
                            __Vfunc_is_amo_rmw__142__Vfuncout = 0U;
                            __Vfunc_is_amo_rmw__142__Vfuncout 
                                = (((0x0050U <= (IData)(__Vfunc_is_amo_rmw__142__m)) 
                                    & (0x0058U >= (IData)(__Vfunc_is_amo_rmw__142__m))) 
                                   | ((0x005bU <= (IData)(__Vfunc_is_amo_rmw__142__m)) 
                                      & (0x0063U >= (IData)(__Vfunc_is_amo_rmw__142__m))));
                            __Vtask_check_access__96____VlefCall_13__is_amo_rmw 
                                = __Vfunc_is_amo_rmw__142__Vfuncout;
                            __Vtask_check_access__96____VlefCond_14 
                                = ((((IData)(__Vtask_check_access__96__is_st) 
                                     | (IData)(__Vtask_check_access__96____VlefCall_12__is_sc)) 
                                    | (IData)(__Vtask_check_access__96____VlefCall_13__is_amo_rmw))
                                    ? (IData)(__Vtask_check_access__96__pw)
                                    : (IData)(__Vtask_check_access__96__pr));
                        }
                        if ((((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                               [(((IData)(0x0000036aU) 
                                  + (0x0000007fU & 
                                     (__Vtask_check_access__96__k 
                                      << 3U))) >> 5U)] 
                               >> (0x0000001fU & ((IData)(0x0000036aU) 
                                                  + 
                                                  (0x0000007fU 
                                                   & (__Vtask_check_access__96__k 
                                                      << 3U))))) 
                              & (3U == (IData)(__Vtask_check_access__96__p))) 
                             & ((IData)(__Vtask_check_access__96__fault) 
                                == (1U & (~ (IData)(__Vtask_check_access__96____VlefCond_14)))))) {
                            __Vtask_s__143__sf = 3U;
                            __Vtask_s__143__fc = 4U;
                            __Vtask_s__143__pl = 3U;
                            __Vtask_s__143__ps = 0x0cU;
                            __Vtask_s__143__hb = 2U;
                            __Vtask_s__143__b0 = 3U;
                            __Vtask_s__143__na4_v = 0U;
                            __Vtask_s__143__na4 = 0U;
                            __Vtask_s__143__nsz_v = 0U;
                            __Vtask_s__143__nsz = 0U;
                            __Vtask_s__143__mode_v = 0U;
                            __Vtask_s__143__mode = 0U;
                            __Vtask_s__143__ar_v = 0U;
                            __Vtask_s__143__ar = 0U;
                            __Vtask_s__143__cfg_v = 0U;
                            __Vtask_s__143__cfgr = 0U;
                            __Vtask_s__143__ent_v = 0U;
                            __Vtask_s__143__ent = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__143__ent, (IData)(__Vtask_s__143__ent_v), __Vtask_s__143__cfgr, (IData)(__Vtask_s__143__cfg_v), __Vtask_s__143__ar, (IData)(__Vtask_s__143__ar_v), __Vtask_s__143__mode, (IData)(__Vtask_s__143__mode_v), __Vtask_s__143__nsz, (IData)(__Vtask_s__143__nsz_v), __Vtask_s__143__na4, (IData)(__Vtask_s__143__na4_v), __Vtask_s__143__b0, (IData)(__Vtask_s__143__hb), __Vtask_s__143__ps, (IData)(__Vtask_s__143__pl), __Vtask_s__143__fc, (IData)(__Vtask_s__143__sf));
                        }
                        __Vlabel3: ;
                    }
                }
            }
            vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__i 
                = ((IData)(1U) + vlSelfRef.__PVT__unnamedblk5__DOT__unnamedblk12__DOT__i);
        }
        if ((IData)(((0U == (0x00010020U & vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U])) 
                     & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U] 
                        >> 0x00000012U)))) {
            if ((1ULL == (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U])) 
                           << 0x0000002fU) | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[20U])) 
                                               << 0x0000000fU) 
                                              | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[19U])) 
                                                 >> 0x00000011U))))) {
                __Vtask_check_access__145__is_fetch = 1U;
                __Vtask_check_access__145__cause = 
                    (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U])) 
                      << 0x0000002fU) | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[20U])) 
                                          << 0x0000000fU) 
                                         | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[19U])) 
                                            >> 0x00000011U)));
                __Vtask_check_access__145__trapped = 1U;
                __Vtask_check_access__145__r[0U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[0U];
                __Vtask_check_access__145__r[1U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[1U];
                __Vtask_check_access__145__r[2U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[2U];
                __Vtask_check_access__145__r[3U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[3U];
                __Vtask_check_access__145__r[4U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[4U];
                __Vtask_check_access__145__r[5U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[5U];
                __Vtask_check_access__145__r[6U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[6U];
                __Vtask_check_access__145__r[7U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[7U];
                __Vtask_check_access__145__r[8U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[8U];
                __Vtask_check_access__145__r[9U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[9U];
                __Vtask_check_access__145__r[10U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[10U];
                __Vtask_check_access__145__r[11U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[11U];
                __Vtask_check_access__145__r[12U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[12U];
                __Vtask_check_access__145__r[13U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[13U];
                __Vtask_check_access__145__r[14U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[14U];
                __Vtask_check_access__145__r[15U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[15U];
                __Vtask_check_access__145__r[16U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[16U];
                __Vtask_check_access__145__r[17U] = 
                    (0x0000000fU & vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U]);
                {
                    __Vtask_check_access__145__a = 0;
                    __Vtask_check_access__145__sz = 0U;
                    __Vtask_check_access__145__k = 0U;
                    __Vtask_check_access__145__nm = 0U;
                    __Vtask_check_access__145__fault = 0U;
                    __Vtask_check_access__145__is_ld = 0U;
                    __Vtask_check_access__145__is_st = 0U;
                    __Vtask_check_access__145__pr = 0U;
                    __Vtask_check_access__145__pw = 0U;
                    __Vtask_check_access__145__px = 0U;
                    __Vtask_check_access__145__p = 0;
                    if ((1U & ((~ (IData)(__Vtask_check_access__145__is_fetch)) 
                               & (__Vtask_check_access__145__r[4U] 
                                  >> 0x00000010U)))) {
                        goto __Vlabel6;
                    }
                    if (((IData)(__Vtask_check_access__145__is_fetch) 
                         & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[0U] 
                            >> 1U))) {
                        goto __Vlabel6;
                    }
                    if (__Vtask_check_access__145__is_fetch) {
                        __Vtask_check_access__145____VlefCond_1 
                            = (((QData)((IData)(__Vtask_check_access__145__r[16U])) 
                                << 0x00000021U) | (
                                                   ((QData)((IData)(__Vtask_check_access__145__r[15U])) 
                                                    << 1U) 
                                                   | ((QData)((IData)(__Vtask_check_access__145__r[14U])) 
                                                      >> 0x0000001fU)));
                        __Vtask_check_access__145__a 
                            = __Vtask_check_access__145____VlefCond_1;
                        __Vtask_check_access__145____VlefCond_3 
                            = ((IData)((0x40000000U 
                                        == (0x60000000U 
                                            & __Vtask_check_access__145__r[13U])))
                                ? 4U : 2U);
                    } else {
                        __Vfunc_is_atomic__146__m = 
                            (0x000001ffU & (__Vtask_check_access__145__r[13U] 
                                            >> 0x00000014U));
                        __Vfunc_is_atomic__146__Vfuncout = 0U;
                        __Vfunc_is_lr__147__m = __Vfunc_is_atomic__146__m;
                        __Vfunc_is_lr__147__Vfuncout = 0U;
                        __Vfunc_is_lr__147__Vfuncout 
                            = ((0x004eU == (IData)(__Vfunc_is_lr__147__m)) 
                               | (0x0059U == (IData)(__Vfunc_is_lr__147__m)));
                        __Vfunc_is_atomic__146____VlefCall_0__is_lr 
                            = __Vfunc_is_lr__147__Vfuncout;
                        __Vfunc_is_sc__148__m = __Vfunc_is_atomic__146__m;
                        __Vfunc_is_sc__148__Vfuncout = 0U;
                        __Vfunc_is_sc__148__Vfuncout 
                            = ((0x004fU == (IData)(__Vfunc_is_sc__148__m)) 
                               | (0x005aU == (IData)(__Vfunc_is_sc__148__m)));
                        __Vfunc_is_atomic__146____VlefCall_1__is_sc 
                            = __Vfunc_is_sc__148__Vfuncout;
                        __Vfunc_is_amo_rmw__149__m 
                            = __Vfunc_is_atomic__146__m;
                        __Vfunc_is_amo_rmw__149__Vfuncout = 0U;
                        __Vfunc_is_amo_rmw__149__Vfuncout 
                            = (((0x0050U <= (IData)(__Vfunc_is_amo_rmw__149__m)) 
                                & (0x0058U >= (IData)(__Vfunc_is_amo_rmw__149__m))) 
                               | ((0x005bU <= (IData)(__Vfunc_is_amo_rmw__149__m)) 
                                  & (0x0063U >= (IData)(__Vfunc_is_amo_rmw__149__m))));
                        __Vfunc_is_atomic__146____VlefCall_2__is_amo_rmw 
                            = __Vfunc_is_amo_rmw__149__Vfuncout;
                        __Vfunc_is_atomic__146__Vfuncout 
                            = (((IData)(__Vfunc_is_atomic__146____VlefCall_0__is_lr) 
                                | (IData)(__Vfunc_is_atomic__146____VlefCall_1__is_sc)) 
                               | (IData)(__Vfunc_is_atomic__146____VlefCall_2__is_amo_rmw));
                        __Vtask_check_access__145____VlefCall_0__is_atomic 
                            = __Vfunc_is_atomic__146__Vfuncout;
                        __Vtask_check_access__145____VlefCond_1 
                            = ((IData)(__Vtask_check_access__145____VlefCall_0__is_atomic)
                                ? (((QData)((IData)(__Vtask_check_access__145__r[12U])) 
                                    << 0x0000002fU) 
                                   | (((QData)((IData)(__Vtask_check_access__145__r[11U])) 
                                       << 0x0000000fU) 
                                      | ((QData)((IData)(__Vtask_check_access__145__r[10U])) 
                                         >> 0x00000011U)))
                                : (((QData)((IData)(__Vtask_check_access__145__r[6U])) 
                                    << 0x0000002fU) 
                                   | (((QData)((IData)(__Vtask_check_access__145__r[5U])) 
                                       << 0x0000000fU) 
                                      | ((QData)((IData)(__Vtask_check_access__145__r[4U])) 
                                         >> 0x00000011U))));
                        __Vtask_check_access__145__a 
                            = __Vtask_check_access__145____VlefCond_1;
                        __Vfunc_mem_size_log2__150__m 
                            = (0x000001ffU & (__Vtask_check_access__145__r[13U] 
                                              >> 0x00000014U));
                        __Vfunc_mem_size_log2__150__Vfuncout = 0U;
                        __Vfunc_mem_size_log2__150__Vfuncout 
                            = ((0x00000100U & (IData)(__Vfunc_mem_size_log2__150__m))
                                ? 3U : ((0x00000080U 
                                         & (IData)(__Vfunc_mem_size_log2__150__m))
                                         ? 3U : ((0x00000040U 
                                                  & (IData)(__Vfunc_mem_size_log2__150__m))
                                                  ? 
                                                 ((0x00000020U 
                                                   & (IData)(__Vfunc_mem_size_log2__150__m))
                                                   ? 
                                                  ((0x00000010U 
                                                    & (IData)(__Vfunc_mem_size_log2__150__m))
                                                    ? 3U
                                                    : 
                                                   ((8U 
                                                     & (IData)(__Vfunc_mem_size_log2__150__m))
                                                     ? 3U
                                                     : 
                                                    ((4U 
                                                      & (IData)(__Vfunc_mem_size_log2__150__m))
                                                      ? 
                                                     ((2U 
                                                       & (IData)(__Vfunc_mem_size_log2__150__m))
                                                       ? 3U
                                                       : 2U)
                                                      : 3U)))
                                                   : 
                                                  ((0x00000010U 
                                                    & (IData)(__Vfunc_mem_size_log2__150__m))
                                                    ? 
                                                   ((8U 
                                                     & (IData)(__Vfunc_mem_size_log2__150__m))
                                                     ? 
                                                    ((4U 
                                                      & (IData)(__Vfunc_mem_size_log2__150__m))
                                                      ? 3U
                                                      : 
                                                     ((2U 
                                                       & (IData)(__Vfunc_mem_size_log2__150__m))
                                                       ? 3U
                                                       : 
                                                      ((1U 
                                                        & (IData)(__Vfunc_mem_size_log2__150__m))
                                                        ? 3U
                                                        : 2U)))
                                                     : 2U)
                                                    : 
                                                   ((8U 
                                                     & (IData)(__Vfunc_mem_size_log2__150__m))
                                                     ? 
                                                    ((4U 
                                                      & (IData)(__Vfunc_mem_size_log2__150__m))
                                                      ? 
                                                     ((2U 
                                                       & (IData)(__Vfunc_mem_size_log2__150__m))
                                                       ? 2U
                                                       : 3U)
                                                      : 3U)
                                                     : 3U)))
                                                  : 
                                                 ((0x00000020U 
                                                   & (IData)(__Vfunc_mem_size_log2__150__m))
                                                   ? 3U
                                                   : 
                                                  ((0x00000010U 
                                                    & (IData)(__Vfunc_mem_size_log2__150__m))
                                                    ? 
                                                   ((8U 
                                                     & (IData)(__Vfunc_mem_size_log2__150__m))
                                                     ? 3U
                                                     : 
                                                    ((4U 
                                                      & (IData)(__Vfunc_mem_size_log2__150__m))
                                                      ? 
                                                     ((2U 
                                                       & (IData)(__Vfunc_mem_size_log2__150__m))
                                                       ? 3U
                                                       : 
                                                      ((1U 
                                                        & (IData)(__Vfunc_mem_size_log2__150__m))
                                                        ? 3U
                                                        : 2U))
                                                      : 
                                                     ((2U 
                                                       & (IData)(__Vfunc_mem_size_log2__150__m))
                                                       ? 
                                                      ((1U 
                                                        & (IData)(__Vfunc_mem_size_log2__150__m))
                                                        ? 1U
                                                        : 0U)
                                                       : 
                                                      ((1U 
                                                        & (IData)(__Vfunc_mem_size_log2__150__m))
                                                        ? 2U
                                                        : 1U))))
                                                    : 
                                                   ((8U 
                                                     & (IData)(__Vfunc_mem_size_log2__150__m))
                                                     ? 
                                                    ((4U 
                                                      & (IData)(__Vfunc_mem_size_log2__150__m))
                                                      ? 
                                                     ((2U 
                                                       & (IData)(__Vfunc_mem_size_log2__150__m))
                                                       ? 
                                                      ((1U 
                                                        & (IData)(__Vfunc_mem_size_log2__150__m))
                                                        ? 0U
                                                        : 3U)
                                                       : 
                                                      ((1U 
                                                        & (IData)(__Vfunc_mem_size_log2__150__m))
                                                        ? 2U
                                                        : 1U))
                                                      : 
                                                     ((2U 
                                                       & (IData)(__Vfunc_mem_size_log2__150__m))
                                                       ? 
                                                      ((1U 
                                                        & (IData)(__Vfunc_mem_size_log2__150__m))
                                                        ? 0U
                                                        : 3U)
                                                       : 3U))
                                                     : 3U))))));
                        __Vtask_check_access__145____VlefCall_2__mem_size_log2 
                            = __Vfunc_mem_size_log2__150__Vfuncout;
                        __Vtask_check_access__145____VlefCond_3 
                            = VL_SHIFTL_III(32,32,32, (IData)(1U), __Vtask_check_access__145____VlefCall_2__mem_size_log2);
                    }
                    __Vtask_check_access__145__sz = __Vtask_check_access__145____VlefCond_3;
                    __Vfunc_is_load_mn__151__m = (0x000001ffU 
                                                  & (__Vtask_check_access__145__r[13U] 
                                                     >> 0x00000014U));
                    __Vfunc_is_load_mn__151__Vfuncout = 0U;
                    __Vfunc_is_load_mn__151__Vfuncout 
                        = (((((((0x000bU == (IData)(__Vfunc_is_load_mn__151__m)) 
                                | (0x000cU == (IData)(__Vfunc_is_load_mn__151__m))) 
                               | (0x000dU == (IData)(__Vfunc_is_load_mn__151__m))) 
                              | (0x000eU == (IData)(__Vfunc_is_load_mn__151__m))) 
                             | (0x000fU == (IData)(__Vfunc_is_load_mn__151__m))) 
                            | (0x0010U == (IData)(__Vfunc_is_load_mn__151__m))) 
                           | (0x0011U == (IData)(__Vfunc_is_load_mn__151__m)));
                    __Vtask_check_access__145____VlefCall_4__is_load_mn 
                        = __Vfunc_is_load_mn__151__Vfuncout;
                    __Vfunc_is_fp_load__152__m = (0x000001ffU 
                                                  & (__Vtask_check_access__145__r[13U] 
                                                     >> 0x00000014U));
                    __Vfunc_is_fp_load__152__Vfuncout = 0U;
                    __Vfunc_is_fp_load__152__Vfuncout 
                        = ((0x0064U == (IData)(__Vfunc_is_fp_load__152__m)) 
                           | (0x0082U == (IData)(__Vfunc_is_fp_load__152__m)));
                    __Vtask_check_access__145____VlefCall_5__is_fp_load 
                        = __Vfunc_is_fp_load__152__Vfuncout;
                    __Vtask_check_access__145__is_ld 
                        = ((~ (IData)(__Vtask_check_access__145__is_fetch)) 
                           & ((IData)(__Vtask_check_access__145____VlefCall_4__is_load_mn) 
                              | (IData)(__Vtask_check_access__145____VlefCall_5__is_fp_load)));
                    __Vfunc_is_any_store__153__m = 
                        (0x000001ffU & (__Vtask_check_access__145__r[13U] 
                                        >> 0x00000014U));
                    __Vfunc_is_any_store__153__Vfuncout = 0U;
                    __Vfunc_is_store_mn__154__m = __Vfunc_is_any_store__153__m;
                    __Vfunc_is_store_mn__154__Vfuncout = 0U;
                    __Vfunc_is_store_mn__154__Vfuncout 
                        = ((((0x0012U == (IData)(__Vfunc_is_store_mn__154__m)) 
                             | (0x0013U == (IData)(__Vfunc_is_store_mn__154__m))) 
                            | (0x0014U == (IData)(__Vfunc_is_store_mn__154__m))) 
                           | (0x0015U == (IData)(__Vfunc_is_store_mn__154__m)));
                    __Vfunc_is_any_store__153____VlefCall_0__is_store_mn 
                        = __Vfunc_is_store_mn__154__Vfuncout;
                    __Vfunc_is_fp_store__155__m = __Vfunc_is_any_store__153__m;
                    __Vfunc_is_fp_store__155__Vfuncout = 0U;
                    __Vfunc_is_fp_store__155__Vfuncout 
                        = ((0x0065U == (IData)(__Vfunc_is_fp_store__155__m)) 
                           | (0x0083U == (IData)(__Vfunc_is_fp_store__155__m)));
                    __Vfunc_is_any_store__153____VlefCall_1__is_fp_store 
                        = __Vfunc_is_fp_store__155__Vfuncout;
                    __Vfunc_is_any_store__153__Vfuncout 
                        = ((IData)(__Vfunc_is_any_store__153____VlefCall_0__is_store_mn) 
                           | (IData)(__Vfunc_is_any_store__153____VlefCall_1__is_fp_store));
                    __Vtask_check_access__145____VlefCall_6__is_any_store 
                        = __Vfunc_is_any_store__153__Vfuncout;
                    __Vtask_check_access__145__is_st 
                        = ((~ (IData)(__Vtask_check_access__145__is_fetch)) 
                           & (IData)(__Vtask_check_access__145____VlefCall_6__is_any_store));
                    __Vtask_check_access__145__fault 
                        = ((IData)(__Vtask_check_access__145__trapped) 
                           & (((1ULL == __Vtask_check_access__145__cause) 
                               | (5ULL == __Vtask_check_access__145__cause)) 
                              | (7ULL == __Vtask_check_access__145__cause)));
                    __Vtask_check_access__145__p = 
                        (3U & ((1U & ((~ (IData)(__Vtask_check_access__145__is_fetch)) 
                                      & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                         >> 0x00000014U)))
                                ? ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                    << 0x00000012U) 
                                   | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                      >> 0x0000000eU))
                                : ((__Vtask_check_access__145__r[0U] 
                                    << 0x0000001fU) 
                                   | (__Vtask_check_access__145__r[0U] 
                                      >> 1U))));
                    __Vfunc_pmp_match__156__sz = __Vtask_check_access__145__sz;
                    __Vfunc_pmp_match__156__pa = __Vtask_check_access__145__a;
                    __Vfunc_pmp_match__156__Vfuncout = 0U;
                    __Vfunc_pmp_match__156__nmatch = 0U;
                    __Vfunc_pmp_match__156__first = 0U;
                    __Vfunc_pmp_match__156__first = 0xffffffffU;
                    __Vfunc_pmp_match__156__nmatch = 0U;
                    __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0;
                    __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__hi = 0;
                    __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    if ((1U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                      >> 6U)))) {
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0ULL;
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__hi 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[1U])) 
                                   << 0x0000001fU) 
                                  | (0x7ffffffffffffffcULL 
                                     & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[0U])) 
                                        >> 1U))));
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__156__pa 
                                >= __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__156__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__156__sz))) 
                                  <= __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__hi));
                    } else if ((3U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                             >> 6U)))) {
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg = 0U;
                        __Vfunc_napot_lg__157__a = 
                            (0x003fffffffffffffULL 
                             & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[1U])) 
                                 << 0x0000001dU) | 
                                ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[0U])) 
                                 >> 3U)));
                        __Vfunc_napot_lg__157__Vfuncout = 0U;
                        __Vfunc_napot_lg__157__t = 0U;
                        __Vfunc_napot_lg__157__t = 0U;
                        while ((VL_GTS_III(32, 0x00000036U, __Vfunc_napot_lg__157__t) 
                                & ((0x35U >= (0x0000003fU 
                                              & __Vfunc_napot_lg__157__t)) 
                                   && (1U & (IData)(
                                                    (__Vfunc_napot_lg__157__a 
                                                     >> 
                                                     (0x0000003fU 
                                                      & __Vfunc_napot_lg__157__t))))))) {
                            __Vfunc_napot_lg__157__t 
                                = ((IData)(1U) + __Vfunc_napot_lg__157__t);
                        }
                        __Vfunc_napot_lg__157__Vfuncout 
                            = ((IData)(3U) + __Vfunc_napot_lg__157__t);
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg 
                            = __Vfunc_napot_lg__157__Vfuncout;
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & ((((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[1U])) 
                                    << 0x0000001fU) 
                                   | (0x7ffffffffffffffcULL 
                                      & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[0U])) 
                                         >> 1U))) & 
                                  (~ (VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg) 
                                      - 1ULL))));
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__156__pa 
                                >= __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__156__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__156__sz))) 
                                  <= (__Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                      + VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg))));
                    }
                    __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0;
                    __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__hi = 0;
                    if (__Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m) {
                        __Vfunc_pmp_match__156__nmatch 
                            = ((IData)(1U) + __Vfunc_pmp_match__156__nmatch);
                        if (VL_GTS_III(32, 0U, __Vfunc_pmp_match__156__first)) {
                            __Vfunc_pmp_match__156__first = 0U;
                        }
                    }
                    __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    if ((1U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                      >> 0x0000000eU)))) {
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[1U])) 
                                   << 0x0000001fU) 
                                  | (0x7ffffffffffffffcULL 
                                     & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[0U])) 
                                        >> 1U))));
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__hi 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[3U])) 
                                   << 0x00000029U) 
                                  | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[2U])) 
                                      << 9U) | (0x000001fffffffffcULL 
                                                & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[1U])) 
                                                   >> 0x00000017U)))));
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__156__pa 
                                >= __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__156__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__156__sz))) 
                                  <= __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__hi));
                    } else if ((3U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                             >> 0x0000000eU)))) {
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg = 0U;
                        __Vfunc_napot_lg__157__a = 
                            (0x003fffffffffffffULL 
                             & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[3U])) 
                                 << 0x00000027U) | 
                                (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[2U])) 
                                  << 7U) | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[1U])) 
                                            >> 0x00000019U))));
                        __Vfunc_napot_lg__157__Vfuncout = 0U;
                        __Vfunc_napot_lg__157__t = 0U;
                        __Vfunc_napot_lg__157__t = 0U;
                        while ((VL_GTS_III(32, 0x00000036U, __Vfunc_napot_lg__157__t) 
                                & ((0x35U >= (0x0000003fU 
                                              & __Vfunc_napot_lg__157__t)) 
                                   && (1U & (IData)(
                                                    (__Vfunc_napot_lg__157__a 
                                                     >> 
                                                     (0x0000003fU 
                                                      & __Vfunc_napot_lg__157__t))))))) {
                            __Vfunc_napot_lg__157__t 
                                = ((IData)(1U) + __Vfunc_napot_lg__157__t);
                        }
                        __Vfunc_napot_lg__157__Vfuncout 
                            = ((IData)(3U) + __Vfunc_napot_lg__157__t);
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg 
                            = __Vfunc_napot_lg__157__Vfuncout;
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & ((((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[3U])) 
                                    << 0x00000029U) 
                                   | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[2U])) 
                                       << 9U) | (0x000001fffffffffcULL 
                                                 & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[1U])) 
                                                    >> 0x00000017U)))) 
                                  & (~ (VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg) 
                                        - 1ULL))));
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__156__pa 
                                >= __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__156__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__156__sz))) 
                                  <= (__Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                      + VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg))));
                    }
                    __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0;
                    __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__hi = 0;
                    if (__Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m) {
                        __Vfunc_pmp_match__156__nmatch 
                            = ((IData)(1U) + __Vfunc_pmp_match__156__nmatch);
                        if (VL_GTS_III(32, 0U, __Vfunc_pmp_match__156__first)) {
                            __Vfunc_pmp_match__156__first = 1U;
                        }
                    }
                    __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    if ((1U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                      >> 0x00000016U)))) {
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[3U])) 
                                   << 0x00000029U) 
                                  | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[2U])) 
                                      << 9U) | (0x000001fffffffffcULL 
                                                & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[1U])) 
                                                   >> 0x00000017U)))));
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__hi 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[5U])) 
                                   << 0x00000033U) 
                                  | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[4U])) 
                                      << 0x00000013U) 
                                     | (0x0007fffffffffffcULL 
                                        & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[3U])) 
                                           >> 0x0000000dU)))));
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__156__pa 
                                >= __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__156__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__156__sz))) 
                                  <= __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__hi));
                    } else if ((3U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                             >> 0x00000016U)))) {
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg = 0U;
                        __Vfunc_napot_lg__157__a = 
                            (0x003fffffffffffffULL 
                             & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[5U])) 
                                 << 0x00000031U) | 
                                (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[4U])) 
                                  << 0x00000011U) | 
                                 ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[3U])) 
                                  >> 0x0000000fU))));
                        __Vfunc_napot_lg__157__Vfuncout = 0U;
                        __Vfunc_napot_lg__157__t = 0U;
                        __Vfunc_napot_lg__157__t = 0U;
                        while ((VL_GTS_III(32, 0x00000036U, __Vfunc_napot_lg__157__t) 
                                & ((0x35U >= (0x0000003fU 
                                              & __Vfunc_napot_lg__157__t)) 
                                   && (1U & (IData)(
                                                    (__Vfunc_napot_lg__157__a 
                                                     >> 
                                                     (0x0000003fU 
                                                      & __Vfunc_napot_lg__157__t))))))) {
                            __Vfunc_napot_lg__157__t 
                                = ((IData)(1U) + __Vfunc_napot_lg__157__t);
                        }
                        __Vfunc_napot_lg__157__Vfuncout 
                            = ((IData)(3U) + __Vfunc_napot_lg__157__t);
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg 
                            = __Vfunc_napot_lg__157__Vfuncout;
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & ((((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[5U])) 
                                    << 0x00000033U) 
                                   | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[4U])) 
                                       << 0x00000013U) 
                                      | (0x0007fffffffffffcULL 
                                         & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[3U])) 
                                            >> 0x0000000dU)))) 
                                  & (~ (VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg) 
                                        - 1ULL))));
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__156__pa 
                                >= __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__156__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__156__sz))) 
                                  <= (__Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                      + VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg))));
                    }
                    __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0;
                    __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__hi = 0;
                    if (__Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m) {
                        __Vfunc_pmp_match__156__nmatch 
                            = ((IData)(1U) + __Vfunc_pmp_match__156__nmatch);
                        if (VL_GTS_III(32, 0U, __Vfunc_pmp_match__156__first)) {
                            __Vfunc_pmp_match__156__first = 2U;
                        }
                    }
                    __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    if ((1U == (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                >> 0x0000001eU))) {
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[5U])) 
                                   << 0x00000033U) 
                                  | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[4U])) 
                                      << 0x00000013U) 
                                     | (0x0007fffffffffffcULL 
                                        & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[3U])) 
                                           >> 0x0000000dU)))));
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__hi 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[6U])) 
                                   << 0x0000001dU) 
                                  | (0x1ffffffffffffffcULL 
                                     & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[5U])) 
                                        >> 3U))));
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__156__pa 
                                >= __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__156__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__156__sz))) 
                                  <= __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__hi));
                    } else if ((3U == (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                       >> 0x0000001eU))) {
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg = 0U;
                        __Vfunc_napot_lg__157__a = 
                            (0x003fffffffffffffULL 
                             & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[6U])) 
                                 << 0x0000001bU) | 
                                ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[5U])) 
                                 >> 5U)));
                        __Vfunc_napot_lg__157__Vfuncout = 0U;
                        __Vfunc_napot_lg__157__t = 0U;
                        __Vfunc_napot_lg__157__t = 0U;
                        while ((VL_GTS_III(32, 0x00000036U, __Vfunc_napot_lg__157__t) 
                                & ((0x35U >= (0x0000003fU 
                                              & __Vfunc_napot_lg__157__t)) 
                                   && (1U & (IData)(
                                                    (__Vfunc_napot_lg__157__a 
                                                     >> 
                                                     (0x0000003fU 
                                                      & __Vfunc_napot_lg__157__t))))))) {
                            __Vfunc_napot_lg__157__t 
                                = ((IData)(1U) + __Vfunc_napot_lg__157__t);
                        }
                        __Vfunc_napot_lg__157__Vfuncout 
                            = ((IData)(3U) + __Vfunc_napot_lg__157__t);
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg 
                            = __Vfunc_napot_lg__157__Vfuncout;
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & ((((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[6U])) 
                                    << 0x0000001dU) 
                                   | (0x1ffffffffffffffcULL 
                                      & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[5U])) 
                                         >> 3U))) & 
                                  (~ (VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg) 
                                      - 1ULL))));
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__156__pa 
                                >= __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__156__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__156__sz))) 
                                  <= (__Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                      + VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg))));
                    }
                    __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0;
                    __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__hi = 0;
                    if (__Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m) {
                        __Vfunc_pmp_match__156__nmatch 
                            = ((IData)(1U) + __Vfunc_pmp_match__156__nmatch);
                        if (VL_GTS_III(32, 0U, __Vfunc_pmp_match__156__first)) {
                            __Vfunc_pmp_match__156__first = 3U;
                        }
                    }
                    __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    if ((1U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                      >> 6U)))) {
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[6U])) 
                                   << 0x0000001dU) 
                                  | (0x1ffffffffffffffcULL 
                                     & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[5U])) 
                                        >> 3U))));
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__hi 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[8U])) 
                                   << 0x00000027U) 
                                  | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[7U])) 
                                      << 7U) | (0x0000007ffffffffcULL 
                                                & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[6U])) 
                                                   >> 0x00000019U)))));
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__156__pa 
                                >= __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__156__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__156__sz))) 
                                  <= __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__hi));
                    } else if ((3U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                             >> 6U)))) {
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg = 0U;
                        __Vfunc_napot_lg__157__a = 
                            (0x003fffffffffffffULL 
                             & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[8U])) 
                                 << 0x00000025U) | 
                                (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[7U])) 
                                  << 5U) | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[6U])) 
                                            >> 0x0000001bU))));
                        __Vfunc_napot_lg__157__Vfuncout = 0U;
                        __Vfunc_napot_lg__157__t = 0U;
                        __Vfunc_napot_lg__157__t = 0U;
                        while ((VL_GTS_III(32, 0x00000036U, __Vfunc_napot_lg__157__t) 
                                & ((0x35U >= (0x0000003fU 
                                              & __Vfunc_napot_lg__157__t)) 
                                   && (1U & (IData)(
                                                    (__Vfunc_napot_lg__157__a 
                                                     >> 
                                                     (0x0000003fU 
                                                      & __Vfunc_napot_lg__157__t))))))) {
                            __Vfunc_napot_lg__157__t 
                                = ((IData)(1U) + __Vfunc_napot_lg__157__t);
                        }
                        __Vfunc_napot_lg__157__Vfuncout 
                            = ((IData)(3U) + __Vfunc_napot_lg__157__t);
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg 
                            = __Vfunc_napot_lg__157__Vfuncout;
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & ((((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[8U])) 
                                    << 0x00000027U) 
                                   | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[7U])) 
                                       << 7U) | (0x0000007ffffffffcULL 
                                                 & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[6U])) 
                                                    >> 0x00000019U)))) 
                                  & (~ (VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg) 
                                        - 1ULL))));
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__156__pa 
                                >= __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__156__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__156__sz))) 
                                  <= (__Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                      + VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg))));
                    }
                    __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0;
                    __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__hi = 0;
                    if (__Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m) {
                        __Vfunc_pmp_match__156__nmatch 
                            = ((IData)(1U) + __Vfunc_pmp_match__156__nmatch);
                        if (VL_GTS_III(32, 0U, __Vfunc_pmp_match__156__first)) {
                            __Vfunc_pmp_match__156__first = 4U;
                        }
                    }
                    __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    if ((1U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                      >> 0x0000000eU)))) {
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[8U])) 
                                   << 0x00000027U) 
                                  | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[7U])) 
                                      << 7U) | (0x0000007ffffffffcULL 
                                                & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[6U])) 
                                                   >> 0x00000019U)))));
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__hi 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[10U])) 
                                   << 0x00000031U) 
                                  | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[9U])) 
                                      << 0x00000011U) 
                                     | (0x0001fffffffffffcULL 
                                        & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[8U])) 
                                           >> 0x0000000fU)))));
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__156__pa 
                                >= __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__156__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__156__sz))) 
                                  <= __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__hi));
                    } else if ((3U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                             >> 0x0000000eU)))) {
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg = 0U;
                        __Vfunc_napot_lg__157__a = 
                            (0x003fffffffffffffULL 
                             & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[10U])) 
                                 << 0x0000002fU) | 
                                (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[9U])) 
                                  << 0x0000000fU) | 
                                 ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[8U])) 
                                  >> 0x00000011U))));
                        __Vfunc_napot_lg__157__Vfuncout = 0U;
                        __Vfunc_napot_lg__157__t = 0U;
                        __Vfunc_napot_lg__157__t = 0U;
                        while ((VL_GTS_III(32, 0x00000036U, __Vfunc_napot_lg__157__t) 
                                & ((0x35U >= (0x0000003fU 
                                              & __Vfunc_napot_lg__157__t)) 
                                   && (1U & (IData)(
                                                    (__Vfunc_napot_lg__157__a 
                                                     >> 
                                                     (0x0000003fU 
                                                      & __Vfunc_napot_lg__157__t))))))) {
                            __Vfunc_napot_lg__157__t 
                                = ((IData)(1U) + __Vfunc_napot_lg__157__t);
                        }
                        __Vfunc_napot_lg__157__Vfuncout 
                            = ((IData)(3U) + __Vfunc_napot_lg__157__t);
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg 
                            = __Vfunc_napot_lg__157__Vfuncout;
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & ((((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[10U])) 
                                    << 0x00000031U) 
                                   | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[9U])) 
                                       << 0x00000011U) 
                                      | (0x0001fffffffffffcULL 
                                         & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[8U])) 
                                            >> 0x0000000fU)))) 
                                  & (~ (VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg) 
                                        - 1ULL))));
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__156__pa 
                                >= __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__156__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__156__sz))) 
                                  <= (__Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                      + VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg))));
                    }
                    __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0;
                    __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__hi = 0;
                    if (__Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m) {
                        __Vfunc_pmp_match__156__nmatch 
                            = ((IData)(1U) + __Vfunc_pmp_match__156__nmatch);
                        if (VL_GTS_III(32, 0U, __Vfunc_pmp_match__156__first)) {
                            __Vfunc_pmp_match__156__first = 5U;
                        }
                    }
                    __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    if ((1U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                      >> 0x00000016U)))) {
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[10U])) 
                                   << 0x00000031U) 
                                  | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[9U])) 
                                      << 0x00000011U) 
                                     | (0x0001fffffffffffcULL 
                                        & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[8U])) 
                                           >> 0x0000000fU)))));
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__hi 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[11U])) 
                                   << 0x0000001bU) 
                                  | (0x07fffffffffffffcULL 
                                     & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[10U])) 
                                        >> 5U))));
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__156__pa 
                                >= __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__156__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__156__sz))) 
                                  <= __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__hi));
                    } else if ((3U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                             >> 0x00000016U)))) {
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg = 0U;
                        __Vfunc_napot_lg__157__a = 
                            (0x003fffffffffffffULL 
                             & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[11U])) 
                                 << 0x00000019U) | 
                                ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[10U])) 
                                 >> 7U)));
                        __Vfunc_napot_lg__157__Vfuncout = 0U;
                        __Vfunc_napot_lg__157__t = 0U;
                        __Vfunc_napot_lg__157__t = 0U;
                        while ((VL_GTS_III(32, 0x00000036U, __Vfunc_napot_lg__157__t) 
                                & ((0x35U >= (0x0000003fU 
                                              & __Vfunc_napot_lg__157__t)) 
                                   && (1U & (IData)(
                                                    (__Vfunc_napot_lg__157__a 
                                                     >> 
                                                     (0x0000003fU 
                                                      & __Vfunc_napot_lg__157__t))))))) {
                            __Vfunc_napot_lg__157__t 
                                = ((IData)(1U) + __Vfunc_napot_lg__157__t);
                        }
                        __Vfunc_napot_lg__157__Vfuncout 
                            = ((IData)(3U) + __Vfunc_napot_lg__157__t);
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg 
                            = __Vfunc_napot_lg__157__Vfuncout;
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & ((((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[11U])) 
                                    << 0x0000001bU) 
                                   | (0x07fffffffffffffcULL 
                                      & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[10U])) 
                                         >> 5U))) & 
                                  (~ (VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg) 
                                      - 1ULL))));
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__156__pa 
                                >= __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__156__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__156__sz))) 
                                  <= (__Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                      + VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg))));
                    }
                    __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0;
                    __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__hi = 0;
                    if (__Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m) {
                        __Vfunc_pmp_match__156__nmatch 
                            = ((IData)(1U) + __Vfunc_pmp_match__156__nmatch);
                        if (VL_GTS_III(32, 0U, __Vfunc_pmp_match__156__first)) {
                            __Vfunc_pmp_match__156__first = 6U;
                        }
                    }
                    __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    if ((1U == (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                >> 0x0000001eU))) {
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[11U])) 
                                   << 0x0000001bU) 
                                  | (0x07fffffffffffffcULL 
                                     & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[10U])) 
                                        >> 5U))));
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__hi 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[13U])) 
                                   << 0x00000025U) 
                                  | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[12U])) 
                                      << 5U) | (0x0000001ffffffffcULL 
                                                & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[11U])) 
                                                   >> 0x0000001bU)))));
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__156__pa 
                                >= __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__156__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__156__sz))) 
                                  <= __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__hi));
                    } else if ((3U == (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                       >> 0x0000001eU))) {
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg = 0U;
                        __Vfunc_napot_lg__157__a = 
                            (0x003fffffffffffffULL 
                             & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[13U])) 
                                 << 0x00000023U) | 
                                (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[12U])) 
                                  << 3U) | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[11U])) 
                                            >> 0x0000001dU))));
                        __Vfunc_napot_lg__157__Vfuncout = 0U;
                        __Vfunc_napot_lg__157__t = 0U;
                        __Vfunc_napot_lg__157__t = 0U;
                        while ((VL_GTS_III(32, 0x00000036U, __Vfunc_napot_lg__157__t) 
                                & ((0x35U >= (0x0000003fU 
                                              & __Vfunc_napot_lg__157__t)) 
                                   && (1U & (IData)(
                                                    (__Vfunc_napot_lg__157__a 
                                                     >> 
                                                     (0x0000003fU 
                                                      & __Vfunc_napot_lg__157__t))))))) {
                            __Vfunc_napot_lg__157__t 
                                = ((IData)(1U) + __Vfunc_napot_lg__157__t);
                        }
                        __Vfunc_napot_lg__157__Vfuncout 
                            = ((IData)(3U) + __Vfunc_napot_lg__157__t);
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg 
                            = __Vfunc_napot_lg__157__Vfuncout;
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & ((((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[13U])) 
                                    << 0x00000025U) 
                                   | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[12U])) 
                                       << 5U) | (0x0000001ffffffffcULL 
                                                 & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[11U])) 
                                                    >> 0x0000001bU)))) 
                                  & (~ (VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg) 
                                        - 1ULL))));
                        __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__156__pa 
                                >= __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__156__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__156__sz))) 
                                  <= (__Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                      + VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg))));
                    }
                    if (__Vfunc_pmp_match__156__unnamedblk1__DOT__unnamedblk2__DOT__m) {
                        __Vfunc_pmp_match__156__nmatch 
                            = ((IData)(1U) + __Vfunc_pmp_match__156__nmatch);
                        if (VL_GTS_III(32, 0U, __Vfunc_pmp_match__156__first)) {
                            __Vfunc_pmp_match__156__first = 7U;
                        }
                    }
                    __Vfunc_pmp_match__156__Vfuncout 
                        = __Vfunc_pmp_match__156__first;
                    __Vtask_check_access__145__nm = __Vfunc_pmp_match__156__nmatch;
                    __Vtask_check_access__145__k = __Vfunc_pmp_match__156__Vfuncout;
                    if (VL_GTS_III(32, 0U, __Vtask_check_access__145__k)) {
                        if (((3U == (IData)(__Vtask_check_access__145__p)) 
                             & (~ (IData)(__Vtask_check_access__145__fault)))) {
                            __Vtask_s__158__sf = 3U;
                            __Vtask_s__158__fc = 4U;
                            __Vtask_s__158__pl = 5U;
                            __Vtask_s__158__ps = 0U;
                            __Vtask_s__158__hb = 2U;
                            __Vtask_s__158__b0 = 3U;
                            __Vtask_s__158__na4_v = 0U;
                            __Vtask_s__158__na4 = 0U;
                            __Vtask_s__158__nsz_v = 0U;
                            __Vtask_s__158__nsz = 0U;
                            __Vtask_s__158__mode_v = 0U;
                            __Vtask_s__158__mode = 0U;
                            __Vtask_s__158__ar_v = 0U;
                            __Vtask_s__158__ar = 0U;
                            __Vtask_s__158__cfg_v = 0U;
                            __Vtask_s__158__cfgr = 0U;
                            __Vtask_s__158__ent_v = 0U;
                            __Vtask_s__158__ent = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__158__ent, (IData)(__Vtask_s__158__ent_v), __Vtask_s__158__cfgr, (IData)(__Vtask_s__158__cfg_v), __Vtask_s__158__ar, (IData)(__Vtask_s__158__ar_v), __Vtask_s__158__mode, (IData)(__Vtask_s__158__mode_v), __Vtask_s__158__nsz, (IData)(__Vtask_s__158__nsz_v), __Vtask_s__158__na4, (IData)(__Vtask_s__158__na4_v), __Vtask_s__158__b0, (IData)(__Vtask_s__158__hb), __Vtask_s__158__ps, (IData)(__Vtask_s__158__pl), __Vtask_s__158__fc, (IData)(__Vtask_s__158__sf));
                        }
                        {
                            __Vfunc_any_active__160__Vfuncout = 0U;
                            if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                              >> 6U)))) {
                                __Vfunc_any_active__160__Vfuncout = 1U;
                                goto __Vlabel7;
                            }
                            if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                              >> 0x0000000eU)))) {
                                __Vfunc_any_active__160__Vfuncout = 1U;
                                goto __Vlabel7;
                            }
                            if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                              >> 0x00000016U)))) {
                                __Vfunc_any_active__160__Vfuncout = 1U;
                                goto __Vlabel7;
                            }
                            if ((0U != (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                        >> 0x0000001eU))) {
                                __Vfunc_any_active__160__Vfuncout = 1U;
                                goto __Vlabel7;
                            }
                            if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                              >> 6U)))) {
                                __Vfunc_any_active__160__Vfuncout = 1U;
                                goto __Vlabel7;
                            }
                            if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                              >> 0x0000000eU)))) {
                                __Vfunc_any_active__160__Vfuncout = 1U;
                                goto __Vlabel7;
                            }
                            if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                              >> 0x00000016U)))) {
                                __Vfunc_any_active__160__Vfuncout = 1U;
                                goto __Vlabel7;
                            }
                            if ((0U != (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                        >> 0x0000001eU))) {
                                __Vfunc_any_active__160__Vfuncout = 1U;
                                goto __Vlabel7;
                            }
                            __Vfunc_any_active__160__Vfuncout = 0U;
                            __Vlabel7: ;
                        }
                        __Vtask_check_access__145____VlefCall_7__any_active 
                            = __Vfunc_any_active__160__Vfuncout;
                        if ((((IData)(__Vtask_check_access__145____VlefCall_7__any_active) 
                              & (1U == (IData)(__Vtask_check_access__145__p))) 
                             & (IData)(__Vtask_check_access__145__fault))) {
                            __Vtask_s__161__sf = 3U;
                            __Vtask_s__161__fc = 4U;
                            __Vtask_s__161__pl = 5U;
                            __Vtask_s__161__ps = 1U;
                            __Vtask_s__161__hb = 2U;
                            __Vtask_s__161__b0 = 3U;
                            __Vtask_s__161__na4_v = 0U;
                            __Vtask_s__161__na4 = 0U;
                            __Vtask_s__161__nsz_v = 0U;
                            __Vtask_s__161__nsz = 0U;
                            __Vtask_s__161__mode_v = 0U;
                            __Vtask_s__161__mode = 0U;
                            __Vtask_s__161__ar_v = 0U;
                            __Vtask_s__161__ar = 0U;
                            __Vtask_s__161__cfg_v = 0U;
                            __Vtask_s__161__cfgr = 0U;
                            __Vtask_s__161__ent_v = 0U;
                            __Vtask_s__161__ent = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__161__ent, (IData)(__Vtask_s__161__ent_v), __Vtask_s__161__cfgr, (IData)(__Vtask_s__161__cfg_v), __Vtask_s__161__ar, (IData)(__Vtask_s__161__ar_v), __Vtask_s__161__mode, (IData)(__Vtask_s__161__mode_v), __Vtask_s__161__nsz, (IData)(__Vtask_s__161__nsz_v), __Vtask_s__161__na4, (IData)(__Vtask_s__161__na4_v), __Vtask_s__161__b0, (IData)(__Vtask_s__161__hb), __Vtask_s__161__ps, (IData)(__Vtask_s__161__pl), __Vtask_s__161__fc, (IData)(__Vtask_s__161__sf));
                        }
                        {
                            __Vfunc_any_active__163__Vfuncout = 0U;
                            if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                              >> 6U)))) {
                                __Vfunc_any_active__163__Vfuncout = 1U;
                                goto __Vlabel8;
                            }
                            if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                              >> 0x0000000eU)))) {
                                __Vfunc_any_active__163__Vfuncout = 1U;
                                goto __Vlabel8;
                            }
                            if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                              >> 0x00000016U)))) {
                                __Vfunc_any_active__163__Vfuncout = 1U;
                                goto __Vlabel8;
                            }
                            if ((0U != (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                        >> 0x0000001eU))) {
                                __Vfunc_any_active__163__Vfuncout = 1U;
                                goto __Vlabel8;
                            }
                            if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                              >> 6U)))) {
                                __Vfunc_any_active__163__Vfuncout = 1U;
                                goto __Vlabel8;
                            }
                            if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                              >> 0x0000000eU)))) {
                                __Vfunc_any_active__163__Vfuncout = 1U;
                                goto __Vlabel8;
                            }
                            if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                              >> 0x00000016U)))) {
                                __Vfunc_any_active__163__Vfuncout = 1U;
                                goto __Vlabel8;
                            }
                            if ((0U != (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                        >> 0x0000001eU))) {
                                __Vfunc_any_active__163__Vfuncout = 1U;
                                goto __Vlabel8;
                            }
                            __Vfunc_any_active__163__Vfuncout = 0U;
                            __Vlabel8: ;
                        }
                        __Vtask_check_access__145____VlefCall_8__any_active 
                            = __Vfunc_any_active__163__Vfuncout;
                        if ((((IData)(__Vtask_check_access__145____VlefCall_8__any_active) 
                              & (0U == (IData)(__Vtask_check_access__145__p))) 
                             & (IData)(__Vtask_check_access__145__fault))) {
                            __Vtask_s__164__sf = 3U;
                            __Vtask_s__164__fc = 4U;
                            __Vtask_s__164__pl = 5U;
                            __Vtask_s__164__ps = 2U;
                            __Vtask_s__164__hb = 2U;
                            __Vtask_s__164__b0 = 3U;
                            __Vtask_s__164__na4_v = 0U;
                            __Vtask_s__164__na4 = 0U;
                            __Vtask_s__164__nsz_v = 0U;
                            __Vtask_s__164__nsz = 0U;
                            __Vtask_s__164__mode_v = 0U;
                            __Vtask_s__164__mode = 0U;
                            __Vtask_s__164__ar_v = 0U;
                            __Vtask_s__164__ar = 0U;
                            __Vtask_s__164__cfg_v = 0U;
                            __Vtask_s__164__cfgr = 0U;
                            __Vtask_s__164__ent_v = 0U;
                            __Vtask_s__164__ent = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__164__ent, (IData)(__Vtask_s__164__ent_v), __Vtask_s__164__cfgr, (IData)(__Vtask_s__164__cfg_v), __Vtask_s__164__ar, (IData)(__Vtask_s__164__ar_v), __Vtask_s__164__mode, (IData)(__Vtask_s__164__mode_v), __Vtask_s__164__nsz, (IData)(__Vtask_s__164__nsz_v), __Vtask_s__164__na4, (IData)(__Vtask_s__164__na4_v), __Vtask_s__164__b0, (IData)(__Vtask_s__164__hb), __Vtask_s__164__ps, (IData)(__Vtask_s__164__pl), __Vtask_s__164__fc, (IData)(__Vtask_s__164__sf));
                        }
                        goto __Vlabel6;
                    }
                    __VExpandSel_Lsb_17 = ((IData)(0x00000363U) 
                                           + (0x0000007fU 
                                              & (__Vtask_check_access__145__k 
                                                 << 3U)));
                    __Vtask_check_access__145__pr = 
                        (1U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                               [(__VExpandSel_Lsb_17 
                                 >> 5U)] >> (0x0000001fU 
                                             & __VExpandSel_Lsb_17)));
                    __VExpandSel_Lsb_18 = ((IData)(0x00000364U) 
                                           + (0x0000007fU 
                                              & (__Vtask_check_access__145__k 
                                                 << 3U)));
                    __Vtask_check_access__145__pw = 
                        (1U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                               [(__VExpandSel_Lsb_18 
                                 >> 5U)] >> (0x0000001fU 
                                             & __VExpandSel_Lsb_18)));
                    __VExpandSel_Lsb_19 = ((IData)(0x00000365U) 
                                           + (0x0000007fU 
                                              & (__Vtask_check_access__145__k 
                                                 << 3U)));
                    __Vtask_check_access__145__px = 
                        (1U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                               [(__VExpandSel_Lsb_19 
                                 >> 5U)] >> (0x0000001fU 
                                             & __VExpandSel_Lsb_19)));
                    __VExpandSel_Lsb_20 = ((IData)(0x0000036aU) 
                                           + (0x0000007fU 
                                              & (__Vtask_check_access__145__k 
                                                 << 3U)));
                    if (((3U == (IData)(__Vtask_check_access__145__p)) 
                         & (~ (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                               [(__VExpandSel_Lsb_20 
                                 >> 5U)] >> (0x0000001fU 
                                             & __VExpandSel_Lsb_20))))) {
                        goto __Vlabel6;
                    }
                    if ((((IData)(__Vtask_check_access__145__is_ld) 
                          & (IData)(__Vtask_check_access__145__pr)) 
                         & (~ (IData)(__Vtask_check_access__145__fault)))) {
                        __Vtask_s__166__sf = 3U;
                        __Vtask_s__166__fc = 4U;
                        __Vtask_s__166__pl = 5U;
                        __Vtask_s__166__ps = 3U;
                        __Vtask_s__166__hb = 2U;
                        __Vtask_s__166__b0 = 3U;
                        __Vtask_s__166__na4_v = 0U;
                        __Vtask_s__166__na4 = 0U;
                        __Vtask_s__166__nsz_v = 0U;
                        __Vtask_s__166__nsz = 0U;
                        __Vtask_s__166__mode_v = 0U;
                        __Vtask_s__166__mode = 0U;
                        __Vtask_s__166__ar_v = 0U;
                        __Vtask_s__166__ar = 0U;
                        __Vtask_s__166__cfg_v = 0U;
                        __Vtask_s__166__cfgr = 0U;
                        __Vtask_s__166__ent_v = 0U;
                        __Vtask_s__166__ent = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__166__ent, (IData)(__Vtask_s__166__ent_v), __Vtask_s__166__cfgr, (IData)(__Vtask_s__166__cfg_v), __Vtask_s__166__ar, (IData)(__Vtask_s__166__ar_v), __Vtask_s__166__mode, (IData)(__Vtask_s__166__mode_v), __Vtask_s__166__nsz, (IData)(__Vtask_s__166__nsz_v), __Vtask_s__166__na4, (IData)(__Vtask_s__166__na4_v), __Vtask_s__166__b0, (IData)(__Vtask_s__166__hb), __Vtask_s__166__ps, (IData)(__Vtask_s__166__pl), __Vtask_s__166__fc, (IData)(__Vtask_s__166__sf));
                    }
                    if ((((IData)(__Vtask_check_access__145__is_ld) 
                          & (~ (IData)(__Vtask_check_access__145__pr))) 
                         & (IData)(__Vtask_check_access__145__fault))) {
                        __Vtask_s__168__sf = 3U;
                        __Vtask_s__168__fc = 4U;
                        __Vtask_s__168__pl = 5U;
                        __Vtask_s__168__ps = 4U;
                        __Vtask_s__168__hb = 2U;
                        __Vtask_s__168__b0 = 3U;
                        __Vtask_s__168__na4_v = 0U;
                        __Vtask_s__168__na4 = 0U;
                        __Vtask_s__168__nsz_v = 0U;
                        __Vtask_s__168__nsz = 0U;
                        __Vtask_s__168__mode_v = 0U;
                        __Vtask_s__168__mode = 0U;
                        __Vtask_s__168__ar_v = 0U;
                        __Vtask_s__168__ar = 0U;
                        __Vtask_s__168__cfg_v = 0U;
                        __Vtask_s__168__cfgr = 0U;
                        __Vtask_s__168__ent_v = 0U;
                        __Vtask_s__168__ent = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__168__ent, (IData)(__Vtask_s__168__ent_v), __Vtask_s__168__cfgr, (IData)(__Vtask_s__168__cfg_v), __Vtask_s__168__ar, (IData)(__Vtask_s__168__ar_v), __Vtask_s__168__mode, (IData)(__Vtask_s__168__mode_v), __Vtask_s__168__nsz, (IData)(__Vtask_s__168__nsz_v), __Vtask_s__168__na4, (IData)(__Vtask_s__168__na4_v), __Vtask_s__168__b0, (IData)(__Vtask_s__168__hb), __Vtask_s__168__ps, (IData)(__Vtask_s__168__pl), __Vtask_s__168__fc, (IData)(__Vtask_s__168__sf));
                    }
                    if ((((IData)(__Vtask_check_access__145__is_fetch) 
                          & (IData)(__Vtask_check_access__145__px)) 
                         & (~ (IData)(__Vtask_check_access__145__fault)))) {
                        __Vtask_s__170__sf = 3U;
                        __Vtask_s__170__fc = 4U;
                        __Vtask_s__170__pl = 5U;
                        __Vtask_s__170__ps = 5U;
                        __Vtask_s__170__hb = 2U;
                        __Vtask_s__170__b0 = 3U;
                        __Vtask_s__170__na4_v = 0U;
                        __Vtask_s__170__na4 = 0U;
                        __Vtask_s__170__nsz_v = 0U;
                        __Vtask_s__170__nsz = 0U;
                        __Vtask_s__170__mode_v = 0U;
                        __Vtask_s__170__mode = 0U;
                        __Vtask_s__170__ar_v = 0U;
                        __Vtask_s__170__ar = 0U;
                        __Vtask_s__170__cfg_v = 0U;
                        __Vtask_s__170__cfgr = 0U;
                        __Vtask_s__170__ent_v = 0U;
                        __Vtask_s__170__ent = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__170__ent, (IData)(__Vtask_s__170__ent_v), __Vtask_s__170__cfgr, (IData)(__Vtask_s__170__cfg_v), __Vtask_s__170__ar, (IData)(__Vtask_s__170__ar_v), __Vtask_s__170__mode, (IData)(__Vtask_s__170__mode_v), __Vtask_s__170__nsz, (IData)(__Vtask_s__170__nsz_v), __Vtask_s__170__na4, (IData)(__Vtask_s__170__na4_v), __Vtask_s__170__b0, (IData)(__Vtask_s__170__hb), __Vtask_s__170__ps, (IData)(__Vtask_s__170__pl), __Vtask_s__170__fc, (IData)(__Vtask_s__170__sf));
                    }
                    if ((((IData)(__Vtask_check_access__145__is_fetch) 
                          & (~ (IData)(__Vtask_check_access__145__px))) 
                         & (IData)(__Vtask_check_access__145__fault))) {
                        __Vtask_s__172__sf = 3U;
                        __Vtask_s__172__fc = 4U;
                        __Vtask_s__172__pl = 5U;
                        __Vtask_s__172__ps = 6U;
                        __Vtask_s__172__hb = 2U;
                        __Vtask_s__172__b0 = 3U;
                        __Vtask_s__172__na4_v = 0U;
                        __Vtask_s__172__na4 = 0U;
                        __Vtask_s__172__nsz_v = 0U;
                        __Vtask_s__172__nsz = 0U;
                        __Vtask_s__172__mode_v = 0U;
                        __Vtask_s__172__mode = 0U;
                        __Vtask_s__172__ar_v = 0U;
                        __Vtask_s__172__ar = 0U;
                        __Vtask_s__172__cfg_v = 0U;
                        __Vtask_s__172__cfgr = 0U;
                        __Vtask_s__172__ent_v = 0U;
                        __Vtask_s__172__ent = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__172__ent, (IData)(__Vtask_s__172__ent_v), __Vtask_s__172__cfgr, (IData)(__Vtask_s__172__cfg_v), __Vtask_s__172__ar, (IData)(__Vtask_s__172__ar_v), __Vtask_s__172__mode, (IData)(__Vtask_s__172__mode_v), __Vtask_s__172__nsz, (IData)(__Vtask_s__172__nsz_v), __Vtask_s__172__na4, (IData)(__Vtask_s__172__na4_v), __Vtask_s__172__b0, (IData)(__Vtask_s__172__hb), __Vtask_s__172__ps, (IData)(__Vtask_s__172__pl), __Vtask_s__172__fc, (IData)(__Vtask_s__172__sf));
                    }
                    if ((((IData)(__Vtask_check_access__145__is_st) 
                          & (IData)(__Vtask_check_access__145__pw)) 
                         & (~ (IData)(__Vtask_check_access__145__fault)))) {
                        __Vtask_s__174__sf = 3U;
                        __Vtask_s__174__fc = 4U;
                        __Vtask_s__174__pl = 5U;
                        __Vtask_s__174__ps = 7U;
                        __Vtask_s__174__hb = 2U;
                        __Vtask_s__174__b0 = 3U;
                        __Vtask_s__174__na4_v = 0U;
                        __Vtask_s__174__na4 = 0U;
                        __Vtask_s__174__nsz_v = 0U;
                        __Vtask_s__174__nsz = 0U;
                        __Vtask_s__174__mode_v = 0U;
                        __Vtask_s__174__mode = 0U;
                        __Vtask_s__174__ar_v = 0U;
                        __Vtask_s__174__ar = 0U;
                        __Vtask_s__174__cfg_v = 0U;
                        __Vtask_s__174__cfgr = 0U;
                        __Vtask_s__174__ent_v = 0U;
                        __Vtask_s__174__ent = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__174__ent, (IData)(__Vtask_s__174__ent_v), __Vtask_s__174__cfgr, (IData)(__Vtask_s__174__cfg_v), __Vtask_s__174__ar, (IData)(__Vtask_s__174__ar_v), __Vtask_s__174__mode, (IData)(__Vtask_s__174__mode_v), __Vtask_s__174__nsz, (IData)(__Vtask_s__174__nsz_v), __Vtask_s__174__na4, (IData)(__Vtask_s__174__na4_v), __Vtask_s__174__b0, (IData)(__Vtask_s__174__hb), __Vtask_s__174__ps, (IData)(__Vtask_s__174__pl), __Vtask_s__174__fc, (IData)(__Vtask_s__174__sf));
                    }
                    if ((((IData)(__Vtask_check_access__145__is_st) 
                          & (~ (IData)(__Vtask_check_access__145__pw))) 
                         & (IData)(__Vtask_check_access__145__fault))) {
                        __Vtask_s__176__sf = 3U;
                        __Vtask_s__176__fc = 4U;
                        __Vtask_s__176__pl = 5U;
                        __Vtask_s__176__ps = 8U;
                        __Vtask_s__176__hb = 2U;
                        __Vtask_s__176__b0 = 3U;
                        __Vtask_s__176__na4_v = 0U;
                        __Vtask_s__176__na4 = 0U;
                        __Vtask_s__176__nsz_v = 0U;
                        __Vtask_s__176__nsz = 0U;
                        __Vtask_s__176__mode_v = 0U;
                        __Vtask_s__176__mode = 0U;
                        __Vtask_s__176__ar_v = 0U;
                        __Vtask_s__176__ar = 0U;
                        __Vtask_s__176__cfg_v = 0U;
                        __Vtask_s__176__cfgr = 0U;
                        __Vtask_s__176__ent_v = 0U;
                        __Vtask_s__176__ent = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__176__ent, (IData)(__Vtask_s__176__ent_v), __Vtask_s__176__cfgr, (IData)(__Vtask_s__176__cfg_v), __Vtask_s__176__ar, (IData)(__Vtask_s__176__ar_v), __Vtask_s__176__mode, (IData)(__Vtask_s__176__mode_v), __Vtask_s__176__nsz, (IData)(__Vtask_s__176__nsz_v), __Vtask_s__176__na4, (IData)(__Vtask_s__176__na4_v), __Vtask_s__176__b0, (IData)(__Vtask_s__176__hb), __Vtask_s__176__ps, (IData)(__Vtask_s__176__pl), __Vtask_s__176__fc, (IData)(__Vtask_s__176__sf));
                    }
                    __Vfunc_is_lr__178__m = (0x000001ffU 
                                             & (__Vtask_check_access__145__r[13U] 
                                                >> 0x00000014U));
                    __Vfunc_is_lr__178__Vfuncout = 0U;
                    __Vfunc_is_lr__178__Vfuncout = 
                        ((0x004eU == (IData)(__Vfunc_is_lr__178__m)) 
                         | (0x0059U == (IData)(__Vfunc_is_lr__178__m)));
                    __Vtask_check_access__145____VlefCall_9__is_lr 
                        = __Vfunc_is_lr__178__Vfuncout;
                    if (((((IData)(__Vtask_check_access__145____VlefCall_9__is_lr) 
                           & (IData)(__Vtask_check_access__145__pr)) 
                          & (~ (IData)(__Vtask_check_access__145__pw))) 
                         & ((~ (IData)(__Vtask_check_access__145__trapped)) 
                            | (IData)(__Vtask_check_access__145__fault)))) {
                        if (__Vtask_check_access__145__fault) {
                            __Vtemp_9 = Variane_testharness___024unit::__Venumtab_enum_name875
                                .at((0x000001ffU & 
                                     (__Vtask_check_access__145__r[13U] 
                                      >> 0x00000014U)));
                            VL_SFORMAT_NX(vlSelfRef.__Vtask_dev_note__179__msg
                                          ,"%s @pc=0x%0h addr=0x%0h on PMP entry %0d (R=1,W=0): access fault cause %0d",5
                                          , 'S',&(__Vtemp_9)
                                          , '#',64,
                                          (((QData)((IData)(__Vtask_check_access__145__r[16U])) 
                                            << 0x00000021U) 
                                           | (((QData)((IData)(__Vtask_check_access__145__r[15U])) 
                                               << 1U) 
                                              | ((QData)((IData)(__Vtask_check_access__145__r[14U])) 
                                                 >> 0x0000001fU)))
                                          , '#',64,__Vtask_check_access__145__a
                                          , '~',32,__Vtask_check_access__145__k
                                          , '#',64,__Vtask_check_access__145__cause);
                            __Vtask_dev_note__179__d = 2U;
                            if (VL_LIKELY(((0x0aU >= 
                                            (0x0000000fU 
                                             & __Vtask_dev_note__179__d))))) {
                                vlSymsp->TOP__cva6_cov_pkg.dev_cnt[(0x0000000fU 
                                                                    & __Vtask_dev_note__179__d)] 
                                    = ((IData)(1U) 
                                       + ((0x0aU >= 
                                           (0x0000000fU 
                                            & __Vtask_dev_note__179__d))
                                           ? vlSymsp->TOP__cva6_cov_pkg.dev_cnt
                                          [(0x0000000fU 
                                            & __Vtask_dev_note__179__d)]
                                           : 0U));
                            }
                            if (VL_UNLIKELY(((3U >= 
                                              ((0x0aU 
                                                >= 
                                                (0x0000000fU 
                                                 & __Vtask_dev_note__179__d))
                                                ? vlSymsp->TOP__cva6_cov_pkg.dev_cnt
                                               [(0x0000000fU 
                                                 & __Vtask_dev_note__179__d)]
                                                : 0U))))) {
                                __Vtemp_11 = Variane_testharness___024unit::__Venumtab_enum_name905
                                    [(0x0000000fU & __Vtask_dev_note__179__d)];
                                VL_WRITEF_NX("[CVA6_COV][DEVIATION] %s #%0d @%0t: %s\n",5, 'T',-12
                                             , 'S',&(__Vtemp_11)
                                             , '#',32,
                                             ((0x0aU 
                                               >= (0x0000000fU 
                                                   & __Vtask_dev_note__179__d))
                                               ? vlSymsp->TOP__cva6_cov_pkg.dev_cnt
                                              [(0x0000000fU 
                                                & __Vtask_dev_note__179__d)]
                                               : 0U)
                                             , '#',64,VL_TIME_UNITED_Q(1)
                                             , 'S',&(vlSelfRef.__Vtask_dev_note__179__msg));
                            }
                        }
                        __Vtask_s__180__sf = 3U;
                        __Vtask_s__180__fc = 4U;
                        __Vtask_s__180__pl = 5U;
                        __Vtask_s__180__ps = 9U;
                        __Vtask_s__180__hb = 2U;
                        __Vtask_s__180__b0 = 3U;
                        __Vtask_s__180__na4_v = 0U;
                        __Vtask_s__180__na4 = 0U;
                        __Vtask_s__180__nsz_v = 0U;
                        __Vtask_s__180__nsz = 0U;
                        __Vtask_s__180__mode_v = 0U;
                        __Vtask_s__180__mode = 0U;
                        __Vtask_s__180__ar_v = 0U;
                        __Vtask_s__180__ar = 0U;
                        __Vtask_s__180__cfg_v = 0U;
                        __Vtask_s__180__cfgr = 0U;
                        __Vtask_s__180__ent_v = 0U;
                        __Vtask_s__180__ent = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__180__ent, (IData)(__Vtask_s__180__ent_v), __Vtask_s__180__cfgr, (IData)(__Vtask_s__180__cfg_v), __Vtask_s__180__ar, (IData)(__Vtask_s__180__ar_v), __Vtask_s__180__mode, (IData)(__Vtask_s__180__mode_v), __Vtask_s__180__nsz, (IData)(__Vtask_s__180__nsz_v), __Vtask_s__180__na4, (IData)(__Vtask_s__180__na4_v), __Vtask_s__180__b0, (IData)(__Vtask_s__180__hb), __Vtask_s__180__ps, (IData)(__Vtask_s__180__pl), __Vtask_s__180__fc, (IData)(__Vtask_s__180__sf));
                    }
                    __Vfunc_is_sc__182__m = (0x000001ffU 
                                             & (__Vtask_check_access__145__r[13U] 
                                                >> 0x00000014U));
                    __Vfunc_is_sc__182__Vfuncout = 0U;
                    __Vfunc_is_sc__182__Vfuncout = 
                        ((0x004fU == (IData)(__Vfunc_is_sc__182__m)) 
                         | (0x005aU == (IData)(__Vfunc_is_sc__182__m)));
                    __Vtask_check_access__145____VlefCall_10__is_sc 
                        = __Vfunc_is_sc__182__Vfuncout;
                    if ((((IData)(__Vtask_check_access__145____VlefCall_10__is_sc) 
                          & (~ (IData)(__Vtask_check_access__145__pw))) 
                         & (IData)(__Vtask_check_access__145__fault))) {
                        __Vtask_s__183__sf = 3U;
                        __Vtask_s__183__fc = 4U;
                        __Vtask_s__183__pl = 5U;
                        __Vtask_s__183__ps = 0x0aU;
                        __Vtask_s__183__hb = 2U;
                        __Vtask_s__183__b0 = 3U;
                        __Vtask_s__183__na4_v = 0U;
                        __Vtask_s__183__na4 = 0U;
                        __Vtask_s__183__nsz_v = 0U;
                        __Vtask_s__183__nsz = 0U;
                        __Vtask_s__183__mode_v = 0U;
                        __Vtask_s__183__mode = 0U;
                        __Vtask_s__183__ar_v = 0U;
                        __Vtask_s__183__ar = 0U;
                        __Vtask_s__183__cfg_v = 0U;
                        __Vtask_s__183__cfgr = 0U;
                        __Vtask_s__183__ent_v = 0U;
                        __Vtask_s__183__ent = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__183__ent, (IData)(__Vtask_s__183__ent_v), __Vtask_s__183__cfgr, (IData)(__Vtask_s__183__cfg_v), __Vtask_s__183__ar, (IData)(__Vtask_s__183__ar_v), __Vtask_s__183__mode, (IData)(__Vtask_s__183__mode_v), __Vtask_s__183__nsz, (IData)(__Vtask_s__183__nsz_v), __Vtask_s__183__na4, (IData)(__Vtask_s__183__na4_v), __Vtask_s__183__b0, (IData)(__Vtask_s__183__hb), __Vtask_s__183__ps, (IData)(__Vtask_s__183__pl), __Vtask_s__183__fc, (IData)(__Vtask_s__183__sf));
                    }
                    __Vfunc_is_amo_rmw__185__m = (0x000001ffU 
                                                  & (__Vtask_check_access__145__r[13U] 
                                                     >> 0x00000014U));
                    __Vfunc_is_amo_rmw__185__Vfuncout = 0U;
                    __Vfunc_is_amo_rmw__185__Vfuncout 
                        = (((0x0050U <= (IData)(__Vfunc_is_amo_rmw__185__m)) 
                            & (0x0058U >= (IData)(__Vfunc_is_amo_rmw__185__m))) 
                           | ((0x005bU <= (IData)(__Vfunc_is_amo_rmw__185__m)) 
                              & (0x0063U >= (IData)(__Vfunc_is_amo_rmw__185__m))));
                    __Vtask_check_access__145____VlefCall_11__is_amo_rmw 
                        = __Vfunc_is_amo_rmw__185__Vfuncout;
                    if ((((IData)(__Vtask_check_access__145____VlefCall_11__is_amo_rmw) 
                          & (~ (IData)(__Vtask_check_access__145__pw))) 
                         & (IData)(__Vtask_check_access__145__fault))) {
                        __Vtask_s__186__sf = 3U;
                        __Vtask_s__186__fc = 4U;
                        __Vtask_s__186__pl = 5U;
                        __Vtask_s__186__ps = 0x0bU;
                        __Vtask_s__186__hb = 2U;
                        __Vtask_s__186__b0 = 3U;
                        __Vtask_s__186__na4_v = 0U;
                        __Vtask_s__186__na4 = 0U;
                        __Vtask_s__186__nsz_v = 0U;
                        __Vtask_s__186__nsz = 0U;
                        __Vtask_s__186__mode_v = 0U;
                        __Vtask_s__186__mode = 0U;
                        __Vtask_s__186__ar_v = 0U;
                        __Vtask_s__186__ar = 0U;
                        __Vtask_s__186__cfg_v = 0U;
                        __Vtask_s__186__cfgr = 0U;
                        __Vtask_s__186__ent_v = 0U;
                        __Vtask_s__186__ent = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__186__ent, (IData)(__Vtask_s__186__ent_v), __Vtask_s__186__cfgr, (IData)(__Vtask_s__186__cfg_v), __Vtask_s__186__ar, (IData)(__Vtask_s__186__ar_v), __Vtask_s__186__mode, (IData)(__Vtask_s__186__mode_v), __Vtask_s__186__nsz, (IData)(__Vtask_s__186__nsz_v), __Vtask_s__186__na4, (IData)(__Vtask_s__186__na4_v), __Vtask_s__186__b0, (IData)(__Vtask_s__186__hb), __Vtask_s__186__ps, (IData)(__Vtask_s__186__pl), __Vtask_s__186__fc, (IData)(__Vtask_s__186__sf));
                    }
                    if (VL_LTS_III(32, 1U, __Vtask_check_access__145__nm)) {
                        __Vtask_s__188__sf = 3U;
                        __Vtask_s__188__fc = 4U;
                        __Vtask_s__188__pl = 0U;
                        __Vtask_s__188__ps = 0x0cU;
                        __Vtask_s__188__hb = 2U;
                        __Vtask_s__188__b0 = 3U;
                        __Vtask_s__188__na4_v = 0U;
                        __Vtask_s__188__na4 = 0U;
                        __Vtask_s__188__nsz_v = 0U;
                        __Vtask_s__188__nsz = 0U;
                        __Vtask_s__188__mode_v = 0U;
                        __Vtask_s__188__mode = 0U;
                        __Vtask_s__188__ar_v = 0U;
                        __Vtask_s__188__ar = 0U;
                        __Vtask_s__188__cfg_v = 0U;
                        __Vtask_s__188__cfgr = 0U;
                        __Vtask_s__188__ent_v = 0U;
                        __Vtask_s__188__ent = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__188__ent, (IData)(__Vtask_s__188__ent_v), __Vtask_s__188__cfgr, (IData)(__Vtask_s__188__cfg_v), __Vtask_s__188__ar, (IData)(__Vtask_s__188__ar_v), __Vtask_s__188__mode, (IData)(__Vtask_s__188__mode_v), __Vtask_s__188__nsz, (IData)(__Vtask_s__188__nsz_v), __Vtask_s__188__na4, (IData)(__Vtask_s__188__na4_v), __Vtask_s__188__b0, (IData)(__Vtask_s__188__hb), __Vtask_s__188__ps, (IData)(__Vtask_s__188__pl), __Vtask_s__188__fc, (IData)(__Vtask_s__188__sf));
                    }
                    if (__Vtask_check_access__145__is_fetch) {
                        __Vtask_check_access__145____VlefCond_14 
                            = __Vtask_check_access__145__px;
                    } else {
                        __Vfunc_is_sc__190__m = (0x000001ffU 
                                                 & (__Vtask_check_access__145__r[13U] 
                                                    >> 0x00000014U));
                        __Vfunc_is_sc__190__Vfuncout = 0U;
                        __Vfunc_is_sc__190__Vfuncout 
                            = ((0x004fU == (IData)(__Vfunc_is_sc__190__m)) 
                               | (0x005aU == (IData)(__Vfunc_is_sc__190__m)));
                        __Vtask_check_access__145____VlefCall_12__is_sc 
                            = __Vfunc_is_sc__190__Vfuncout;
                        __Vfunc_is_amo_rmw__191__m 
                            = (0x000001ffU & (__Vtask_check_access__145__r[13U] 
                                              >> 0x00000014U));
                        __Vfunc_is_amo_rmw__191__Vfuncout = 0U;
                        __Vfunc_is_amo_rmw__191__Vfuncout 
                            = (((0x0050U <= (IData)(__Vfunc_is_amo_rmw__191__m)) 
                                & (0x0058U >= (IData)(__Vfunc_is_amo_rmw__191__m))) 
                               | ((0x005bU <= (IData)(__Vfunc_is_amo_rmw__191__m)) 
                                  & (0x0063U >= (IData)(__Vfunc_is_amo_rmw__191__m))));
                        __Vtask_check_access__145____VlefCall_13__is_amo_rmw 
                            = __Vfunc_is_amo_rmw__191__Vfuncout;
                        __Vtask_check_access__145____VlefCond_14 
                            = ((((IData)(__Vtask_check_access__145__is_st) 
                                 | (IData)(__Vtask_check_access__145____VlefCall_12__is_sc)) 
                                | (IData)(__Vtask_check_access__145____VlefCall_13__is_amo_rmw))
                                ? (IData)(__Vtask_check_access__145__pw)
                                : (IData)(__Vtask_check_access__145__pr));
                    }
                    if ((((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                           [(((IData)(0x0000036aU) 
                              + (0x0000007fU & (__Vtask_check_access__145__k 
                                                << 3U))) 
                             >> 5U)] >> (0x0000001fU 
                                         & ((IData)(0x0000036aU) 
                                            + (0x0000007fU 
                                               & (__Vtask_check_access__145__k 
                                                  << 3U))))) 
                          & (3U == (IData)(__Vtask_check_access__145__p))) 
                         & ((IData)(__Vtask_check_access__145__fault) 
                            == (1U & (~ (IData)(__Vtask_check_access__145____VlefCond_14)))))) {
                        __Vtask_s__192__sf = 3U;
                        __Vtask_s__192__fc = 4U;
                        __Vtask_s__192__pl = 3U;
                        __Vtask_s__192__ps = 0x0cU;
                        __Vtask_s__192__hb = 2U;
                        __Vtask_s__192__b0 = 3U;
                        __Vtask_s__192__na4_v = 0U;
                        __Vtask_s__192__na4 = 0U;
                        __Vtask_s__192__nsz_v = 0U;
                        __Vtask_s__192__nsz = 0U;
                        __Vtask_s__192__mode_v = 0U;
                        __Vtask_s__192__mode = 0U;
                        __Vtask_s__192__ar_v = 0U;
                        __Vtask_s__192__ar = 0U;
                        __Vtask_s__192__cfg_v = 0U;
                        __Vtask_s__192__cfgr = 0U;
                        __Vtask_s__192__ent_v = 0U;
                        __Vtask_s__192__ent = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__192__ent, (IData)(__Vtask_s__192__ent_v), __Vtask_s__192__cfgr, (IData)(__Vtask_s__192__cfg_v), __Vtask_s__192__ar, (IData)(__Vtask_s__192__ar_v), __Vtask_s__192__mode, (IData)(__Vtask_s__192__mode_v), __Vtask_s__192__nsz, (IData)(__Vtask_s__192__nsz_v), __Vtask_s__192__na4, (IData)(__Vtask_s__192__na4_v), __Vtask_s__192__b0, (IData)(__Vtask_s__192__hb), __Vtask_s__192__ps, (IData)(__Vtask_s__192__pl), __Vtask_s__192__fc, (IData)(__Vtask_s__192__sf));
                    }
                    __Vlabel6: ;
                }
            }
            __Vfunc_is_mem__194__m = (0x000001ffU & 
                                      (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[13U] 
                                       >> 0x00000014U));
            vlSelfRef.__VlemCall_3__is_mem = 0U;
            __Vfunc_is_any_load__195__m = __Vfunc_is_mem__194__m;
            __Vfunc_is_any_load__195__Vfuncout = 0U;
            __Vfunc_is_load_mn__196__m = __Vfunc_is_any_load__195__m;
            __Vfunc_is_load_mn__196__Vfuncout = 0U;
            __Vfunc_is_load_mn__196__Vfuncout = (((
                                                   ((((0x000bU 
                                                       == (IData)(__Vfunc_is_load_mn__196__m)) 
                                                      | (0x000cU 
                                                         == (IData)(__Vfunc_is_load_mn__196__m))) 
                                                     | (0x000dU 
                                                        == (IData)(__Vfunc_is_load_mn__196__m))) 
                                                    | (0x000eU 
                                                       == (IData)(__Vfunc_is_load_mn__196__m))) 
                                                   | (0x000fU 
                                                      == (IData)(__Vfunc_is_load_mn__196__m))) 
                                                  | (0x0010U 
                                                     == (IData)(__Vfunc_is_load_mn__196__m))) 
                                                 | (0x0011U 
                                                    == (IData)(__Vfunc_is_load_mn__196__m)));
            __Vfunc_is_any_load__195____VlefCall_0__is_load_mn 
                = __Vfunc_is_load_mn__196__Vfuncout;
            __Vfunc_is_fp_load__197__m = __Vfunc_is_any_load__195__m;
            __Vfunc_is_fp_load__197__Vfuncout = 0U;
            __Vfunc_is_fp_load__197__Vfuncout = ((0x0064U 
                                                  == (IData)(__Vfunc_is_fp_load__197__m)) 
                                                 | (0x0082U 
                                                    == (IData)(__Vfunc_is_fp_load__197__m)));
            __Vfunc_is_any_load__195____VlefCall_1__is_fp_load 
                = __Vfunc_is_fp_load__197__Vfuncout;
            __Vfunc_is_lr__198__m = __Vfunc_is_any_load__195__m;
            __Vfunc_is_lr__198__Vfuncout = 0U;
            __Vfunc_is_lr__198__Vfuncout = ((0x004eU 
                                             == (IData)(__Vfunc_is_lr__198__m)) 
                                            | (0x0059U 
                                               == (IData)(__Vfunc_is_lr__198__m)));
            __Vfunc_is_any_load__195____VlefCall_2__is_lr 
                = __Vfunc_is_lr__198__Vfuncout;
            __Vfunc_is_any_load__195__Vfuncout = (((IData)(__Vfunc_is_any_load__195____VlefCall_0__is_load_mn) 
                                                   | (IData)(__Vfunc_is_any_load__195____VlefCall_1__is_fp_load)) 
                                                  | (IData)(__Vfunc_is_any_load__195____VlefCall_2__is_lr));
            __Vfunc_is_mem__194____VlefCall_0__is_any_load 
                = __Vfunc_is_any_load__195__Vfuncout;
            __Vfunc_is_any_store__199__m = __Vfunc_is_mem__194__m;
            __Vfunc_is_any_store__199__Vfuncout = 0U;
            __Vfunc_is_store_mn__200__m = __Vfunc_is_any_store__199__m;
            __Vfunc_is_store_mn__200__Vfuncout = 0U;
            __Vfunc_is_store_mn__200__Vfuncout = ((
                                                   ((0x0012U 
                                                     == (IData)(__Vfunc_is_store_mn__200__m)) 
                                                    | (0x0013U 
                                                       == (IData)(__Vfunc_is_store_mn__200__m))) 
                                                   | (0x0014U 
                                                      == (IData)(__Vfunc_is_store_mn__200__m))) 
                                                  | (0x0015U 
                                                     == (IData)(__Vfunc_is_store_mn__200__m)));
            __Vfunc_is_any_store__199____VlefCall_0__is_store_mn 
                = __Vfunc_is_store_mn__200__Vfuncout;
            __Vfunc_is_fp_store__201__m = __Vfunc_is_any_store__199__m;
            __Vfunc_is_fp_store__201__Vfuncout = 0U;
            __Vfunc_is_fp_store__201__Vfuncout = ((0x0065U 
                                                   == (IData)(__Vfunc_is_fp_store__201__m)) 
                                                  | (0x0083U 
                                                     == (IData)(__Vfunc_is_fp_store__201__m)));
            __Vfunc_is_any_store__199____VlefCall_1__is_fp_store 
                = __Vfunc_is_fp_store__201__Vfuncout;
            __Vfunc_is_any_store__199__Vfuncout = ((IData)(__Vfunc_is_any_store__199____VlefCall_0__is_store_mn) 
                                                   | (IData)(__Vfunc_is_any_store__199____VlefCall_1__is_fp_store));
            __Vfunc_is_mem__194____VlefCall_1__is_any_store 
                = __Vfunc_is_any_store__199__Vfuncout;
            __Vfunc_is_sc__202__m = __Vfunc_is_mem__194__m;
            __Vfunc_is_sc__202__Vfuncout = 0U;
            __Vfunc_is_sc__202__Vfuncout = ((0x004fU 
                                             == (IData)(__Vfunc_is_sc__202__m)) 
                                            | (0x005aU 
                                               == (IData)(__Vfunc_is_sc__202__m)));
            __Vfunc_is_mem__194____VlefCall_2__is_sc 
                = __Vfunc_is_sc__202__Vfuncout;
            __Vfunc_is_amo_rmw__203__m = __Vfunc_is_mem__194__m;
            __Vfunc_is_amo_rmw__203__Vfuncout = 0U;
            __Vfunc_is_amo_rmw__203__Vfuncout = (((0x0050U 
                                                   <= (IData)(__Vfunc_is_amo_rmw__203__m)) 
                                                  & (0x0058U 
                                                     >= (IData)(__Vfunc_is_amo_rmw__203__m))) 
                                                 | ((0x005bU 
                                                     <= (IData)(__Vfunc_is_amo_rmw__203__m)) 
                                                    & (0x0063U 
                                                       >= (IData)(__Vfunc_is_amo_rmw__203__m))));
            __Vfunc_is_mem__194____VlefCall_3__is_amo_rmw 
                = __Vfunc_is_amo_rmw__203__Vfuncout;
            vlSelfRef.__VlemCall_3__is_mem = ((((IData)(__Vfunc_is_mem__194____VlefCall_0__is_any_load) 
                                                | (IData)(__Vfunc_is_mem__194____VlefCall_1__is_any_store)) 
                                               | (IData)(__Vfunc_is_mem__194____VlefCall_2__is_sc)) 
                                              | (IData)(__Vfunc_is_mem__194____VlefCall_3__is_amo_rmw));
            if ((((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[13U] 
                   >> 0x0000001eU) & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[12U] 
                                      >> 0x00000011U)) 
                 & (IData)(vlSelfRef.__VlemCall_3__is_mem))) {
                __Vtask_check_access__204__is_fetch = 0U;
                __Vtask_check_access__204__cause = 
                    (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U])) 
                      << 0x0000002fU) | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[20U])) 
                                          << 0x0000000fU) 
                                         | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[19U])) 
                                            >> 0x00000011U)));
                __Vtask_check_access__204__trapped = 1U;
                __Vtask_check_access__204__r[0U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[0U];
                __Vtask_check_access__204__r[1U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[1U];
                __Vtask_check_access__204__r[2U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[2U];
                __Vtask_check_access__204__r[3U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[3U];
                __Vtask_check_access__204__r[4U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[4U];
                __Vtask_check_access__204__r[5U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[5U];
                __Vtask_check_access__204__r[6U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[6U];
                __Vtask_check_access__204__r[7U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[7U];
                __Vtask_check_access__204__r[8U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[8U];
                __Vtask_check_access__204__r[9U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[9U];
                __Vtask_check_access__204__r[10U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[10U];
                __Vtask_check_access__204__r[11U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[11U];
                __Vtask_check_access__204__r[12U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[12U];
                __Vtask_check_access__204__r[13U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[13U];
                __Vtask_check_access__204__r[14U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[14U];
                __Vtask_check_access__204__r[15U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[15U];
                __Vtask_check_access__204__r[16U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[16U];
                __Vtask_check_access__204__r[17U] = 
                    (0x0000000fU & vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U]);
                {
                    __Vtask_check_access__204__a = 0;
                    __Vtask_check_access__204__sz = 0U;
                    __Vtask_check_access__204__k = 0U;
                    __Vtask_check_access__204__nm = 0U;
                    __Vtask_check_access__204__fault = 0U;
                    __Vtask_check_access__204__is_ld = 0U;
                    __Vtask_check_access__204__is_st = 0U;
                    __Vtask_check_access__204__pr = 0U;
                    __Vtask_check_access__204__pw = 0U;
                    __Vtask_check_access__204__px = 0U;
                    __Vtask_check_access__204__p = 0;
                    if ((1U & ((~ (IData)(__Vtask_check_access__204__is_fetch)) 
                               & (__Vtask_check_access__204__r[4U] 
                                  >> 0x00000010U)))) {
                        goto __Vlabel9;
                    }
                    if (((IData)(__Vtask_check_access__204__is_fetch) 
                         & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[0U] 
                            >> 1U))) {
                        goto __Vlabel9;
                    }
                    if (__Vtask_check_access__204__is_fetch) {
                        __Vtask_check_access__204____VlefCond_1 
                            = (((QData)((IData)(__Vtask_check_access__204__r[16U])) 
                                << 0x00000021U) | (
                                                   ((QData)((IData)(__Vtask_check_access__204__r[15U])) 
                                                    << 1U) 
                                                   | ((QData)((IData)(__Vtask_check_access__204__r[14U])) 
                                                      >> 0x0000001fU)));
                        __Vtask_check_access__204__a 
                            = __Vtask_check_access__204____VlefCond_1;
                        __Vtask_check_access__204____VlefCond_3 
                            = ((IData)((0x40000000U 
                                        == (0x60000000U 
                                            & __Vtask_check_access__204__r[13U])))
                                ? 4U : 2U);
                    } else {
                        __Vfunc_is_atomic__205__m = 
                            (0x000001ffU & (__Vtask_check_access__204__r[13U] 
                                            >> 0x00000014U));
                        __Vfunc_is_atomic__205__Vfuncout = 0U;
                        __Vfunc_is_lr__206__m = __Vfunc_is_atomic__205__m;
                        __Vfunc_is_lr__206__Vfuncout = 0U;
                        __Vfunc_is_lr__206__Vfuncout 
                            = ((0x004eU == (IData)(__Vfunc_is_lr__206__m)) 
                               | (0x0059U == (IData)(__Vfunc_is_lr__206__m)));
                        __Vfunc_is_atomic__205____VlefCall_0__is_lr 
                            = __Vfunc_is_lr__206__Vfuncout;
                        __Vfunc_is_sc__207__m = __Vfunc_is_atomic__205__m;
                        __Vfunc_is_sc__207__Vfuncout = 0U;
                        __Vfunc_is_sc__207__Vfuncout 
                            = ((0x004fU == (IData)(__Vfunc_is_sc__207__m)) 
                               | (0x005aU == (IData)(__Vfunc_is_sc__207__m)));
                        __Vfunc_is_atomic__205____VlefCall_1__is_sc 
                            = __Vfunc_is_sc__207__Vfuncout;
                        __Vfunc_is_amo_rmw__208__m 
                            = __Vfunc_is_atomic__205__m;
                        __Vfunc_is_amo_rmw__208__Vfuncout = 0U;
                        __Vfunc_is_amo_rmw__208__Vfuncout 
                            = (((0x0050U <= (IData)(__Vfunc_is_amo_rmw__208__m)) 
                                & (0x0058U >= (IData)(__Vfunc_is_amo_rmw__208__m))) 
                               | ((0x005bU <= (IData)(__Vfunc_is_amo_rmw__208__m)) 
                                  & (0x0063U >= (IData)(__Vfunc_is_amo_rmw__208__m))));
                        __Vfunc_is_atomic__205____VlefCall_2__is_amo_rmw 
                            = __Vfunc_is_amo_rmw__208__Vfuncout;
                        __Vfunc_is_atomic__205__Vfuncout 
                            = (((IData)(__Vfunc_is_atomic__205____VlefCall_0__is_lr) 
                                | (IData)(__Vfunc_is_atomic__205____VlefCall_1__is_sc)) 
                               | (IData)(__Vfunc_is_atomic__205____VlefCall_2__is_amo_rmw));
                        __Vtask_check_access__204____VlefCall_0__is_atomic 
                            = __Vfunc_is_atomic__205__Vfuncout;
                        __Vtask_check_access__204____VlefCond_1 
                            = ((IData)(__Vtask_check_access__204____VlefCall_0__is_atomic)
                                ? (((QData)((IData)(__Vtask_check_access__204__r[12U])) 
                                    << 0x0000002fU) 
                                   | (((QData)((IData)(__Vtask_check_access__204__r[11U])) 
                                       << 0x0000000fU) 
                                      | ((QData)((IData)(__Vtask_check_access__204__r[10U])) 
                                         >> 0x00000011U)))
                                : (((QData)((IData)(__Vtask_check_access__204__r[6U])) 
                                    << 0x0000002fU) 
                                   | (((QData)((IData)(__Vtask_check_access__204__r[5U])) 
                                       << 0x0000000fU) 
                                      | ((QData)((IData)(__Vtask_check_access__204__r[4U])) 
                                         >> 0x00000011U))));
                        __Vtask_check_access__204__a 
                            = __Vtask_check_access__204____VlefCond_1;
                        __Vfunc_mem_size_log2__209__m 
                            = (0x000001ffU & (__Vtask_check_access__204__r[13U] 
                                              >> 0x00000014U));
                        __Vfunc_mem_size_log2__209__Vfuncout = 0U;
                        __Vfunc_mem_size_log2__209__Vfuncout 
                            = ((0x00000100U & (IData)(__Vfunc_mem_size_log2__209__m))
                                ? 3U : ((0x00000080U 
                                         & (IData)(__Vfunc_mem_size_log2__209__m))
                                         ? 3U : ((0x00000040U 
                                                  & (IData)(__Vfunc_mem_size_log2__209__m))
                                                  ? 
                                                 ((0x00000020U 
                                                   & (IData)(__Vfunc_mem_size_log2__209__m))
                                                   ? 
                                                  ((0x00000010U 
                                                    & (IData)(__Vfunc_mem_size_log2__209__m))
                                                    ? 3U
                                                    : 
                                                   ((8U 
                                                     & (IData)(__Vfunc_mem_size_log2__209__m))
                                                     ? 3U
                                                     : 
                                                    ((4U 
                                                      & (IData)(__Vfunc_mem_size_log2__209__m))
                                                      ? 
                                                     ((2U 
                                                       & (IData)(__Vfunc_mem_size_log2__209__m))
                                                       ? 3U
                                                       : 2U)
                                                      : 3U)))
                                                   : 
                                                  ((0x00000010U 
                                                    & (IData)(__Vfunc_mem_size_log2__209__m))
                                                    ? 
                                                   ((8U 
                                                     & (IData)(__Vfunc_mem_size_log2__209__m))
                                                     ? 
                                                    ((4U 
                                                      & (IData)(__Vfunc_mem_size_log2__209__m))
                                                      ? 3U
                                                      : 
                                                     ((2U 
                                                       & (IData)(__Vfunc_mem_size_log2__209__m))
                                                       ? 3U
                                                       : 
                                                      ((1U 
                                                        & (IData)(__Vfunc_mem_size_log2__209__m))
                                                        ? 3U
                                                        : 2U)))
                                                     : 2U)
                                                    : 
                                                   ((8U 
                                                     & (IData)(__Vfunc_mem_size_log2__209__m))
                                                     ? 
                                                    ((4U 
                                                      & (IData)(__Vfunc_mem_size_log2__209__m))
                                                      ? 
                                                     ((2U 
                                                       & (IData)(__Vfunc_mem_size_log2__209__m))
                                                       ? 2U
                                                       : 3U)
                                                      : 3U)
                                                     : 3U)))
                                                  : 
                                                 ((0x00000020U 
                                                   & (IData)(__Vfunc_mem_size_log2__209__m))
                                                   ? 3U
                                                   : 
                                                  ((0x00000010U 
                                                    & (IData)(__Vfunc_mem_size_log2__209__m))
                                                    ? 
                                                   ((8U 
                                                     & (IData)(__Vfunc_mem_size_log2__209__m))
                                                     ? 3U
                                                     : 
                                                    ((4U 
                                                      & (IData)(__Vfunc_mem_size_log2__209__m))
                                                      ? 
                                                     ((2U 
                                                       & (IData)(__Vfunc_mem_size_log2__209__m))
                                                       ? 3U
                                                       : 
                                                      ((1U 
                                                        & (IData)(__Vfunc_mem_size_log2__209__m))
                                                        ? 3U
                                                        : 2U))
                                                      : 
                                                     ((2U 
                                                       & (IData)(__Vfunc_mem_size_log2__209__m))
                                                       ? 
                                                      ((1U 
                                                        & (IData)(__Vfunc_mem_size_log2__209__m))
                                                        ? 1U
                                                        : 0U)
                                                       : 
                                                      ((1U 
                                                        & (IData)(__Vfunc_mem_size_log2__209__m))
                                                        ? 2U
                                                        : 1U))))
                                                    : 
                                                   ((8U 
                                                     & (IData)(__Vfunc_mem_size_log2__209__m))
                                                     ? 
                                                    ((4U 
                                                      & (IData)(__Vfunc_mem_size_log2__209__m))
                                                      ? 
                                                     ((2U 
                                                       & (IData)(__Vfunc_mem_size_log2__209__m))
                                                       ? 
                                                      ((1U 
                                                        & (IData)(__Vfunc_mem_size_log2__209__m))
                                                        ? 0U
                                                        : 3U)
                                                       : 
                                                      ((1U 
                                                        & (IData)(__Vfunc_mem_size_log2__209__m))
                                                        ? 2U
                                                        : 1U))
                                                      : 
                                                     ((2U 
                                                       & (IData)(__Vfunc_mem_size_log2__209__m))
                                                       ? 
                                                      ((1U 
                                                        & (IData)(__Vfunc_mem_size_log2__209__m))
                                                        ? 0U
                                                        : 3U)
                                                       : 3U))
                                                     : 3U))))));
                        __Vtask_check_access__204____VlefCall_2__mem_size_log2 
                            = __Vfunc_mem_size_log2__209__Vfuncout;
                        __Vtask_check_access__204____VlefCond_3 
                            = VL_SHIFTL_III(32,32,32, (IData)(1U), __Vtask_check_access__204____VlefCall_2__mem_size_log2);
                    }
                    __Vtask_check_access__204__sz = __Vtask_check_access__204____VlefCond_3;
                    __Vfunc_is_load_mn__210__m = (0x000001ffU 
                                                  & (__Vtask_check_access__204__r[13U] 
                                                     >> 0x00000014U));
                    __Vfunc_is_load_mn__210__Vfuncout = 0U;
                    __Vfunc_is_load_mn__210__Vfuncout 
                        = (((((((0x000bU == (IData)(__Vfunc_is_load_mn__210__m)) 
                                | (0x000cU == (IData)(__Vfunc_is_load_mn__210__m))) 
                               | (0x000dU == (IData)(__Vfunc_is_load_mn__210__m))) 
                              | (0x000eU == (IData)(__Vfunc_is_load_mn__210__m))) 
                             | (0x000fU == (IData)(__Vfunc_is_load_mn__210__m))) 
                            | (0x0010U == (IData)(__Vfunc_is_load_mn__210__m))) 
                           | (0x0011U == (IData)(__Vfunc_is_load_mn__210__m)));
                    __Vtask_check_access__204____VlefCall_4__is_load_mn 
                        = __Vfunc_is_load_mn__210__Vfuncout;
                    __Vfunc_is_fp_load__211__m = (0x000001ffU 
                                                  & (__Vtask_check_access__204__r[13U] 
                                                     >> 0x00000014U));
                    __Vfunc_is_fp_load__211__Vfuncout = 0U;
                    __Vfunc_is_fp_load__211__Vfuncout 
                        = ((0x0064U == (IData)(__Vfunc_is_fp_load__211__m)) 
                           | (0x0082U == (IData)(__Vfunc_is_fp_load__211__m)));
                    __Vtask_check_access__204____VlefCall_5__is_fp_load 
                        = __Vfunc_is_fp_load__211__Vfuncout;
                    __Vtask_check_access__204__is_ld 
                        = ((~ (IData)(__Vtask_check_access__204__is_fetch)) 
                           & ((IData)(__Vtask_check_access__204____VlefCall_4__is_load_mn) 
                              | (IData)(__Vtask_check_access__204____VlefCall_5__is_fp_load)));
                    __Vfunc_is_any_store__212__m = 
                        (0x000001ffU & (__Vtask_check_access__204__r[13U] 
                                        >> 0x00000014U));
                    __Vfunc_is_any_store__212__Vfuncout = 0U;
                    __Vfunc_is_store_mn__213__m = __Vfunc_is_any_store__212__m;
                    __Vfunc_is_store_mn__213__Vfuncout = 0U;
                    __Vfunc_is_store_mn__213__Vfuncout 
                        = ((((0x0012U == (IData)(__Vfunc_is_store_mn__213__m)) 
                             | (0x0013U == (IData)(__Vfunc_is_store_mn__213__m))) 
                            | (0x0014U == (IData)(__Vfunc_is_store_mn__213__m))) 
                           | (0x0015U == (IData)(__Vfunc_is_store_mn__213__m)));
                    __Vfunc_is_any_store__212____VlefCall_0__is_store_mn 
                        = __Vfunc_is_store_mn__213__Vfuncout;
                    __Vfunc_is_fp_store__214__m = __Vfunc_is_any_store__212__m;
                    __Vfunc_is_fp_store__214__Vfuncout = 0U;
                    __Vfunc_is_fp_store__214__Vfuncout 
                        = ((0x0065U == (IData)(__Vfunc_is_fp_store__214__m)) 
                           | (0x0083U == (IData)(__Vfunc_is_fp_store__214__m)));
                    __Vfunc_is_any_store__212____VlefCall_1__is_fp_store 
                        = __Vfunc_is_fp_store__214__Vfuncout;
                    __Vfunc_is_any_store__212__Vfuncout 
                        = ((IData)(__Vfunc_is_any_store__212____VlefCall_0__is_store_mn) 
                           | (IData)(__Vfunc_is_any_store__212____VlefCall_1__is_fp_store));
                    __Vtask_check_access__204____VlefCall_6__is_any_store 
                        = __Vfunc_is_any_store__212__Vfuncout;
                    __Vtask_check_access__204__is_st 
                        = ((~ (IData)(__Vtask_check_access__204__is_fetch)) 
                           & (IData)(__Vtask_check_access__204____VlefCall_6__is_any_store));
                    __Vtask_check_access__204__fault 
                        = ((IData)(__Vtask_check_access__204__trapped) 
                           & (((1ULL == __Vtask_check_access__204__cause) 
                               | (5ULL == __Vtask_check_access__204__cause)) 
                              | (7ULL == __Vtask_check_access__204__cause)));
                    __Vtask_check_access__204__p = 
                        (3U & ((1U & ((~ (IData)(__Vtask_check_access__204__is_fetch)) 
                                      & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                         >> 0x00000014U)))
                                ? ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                    << 0x00000012U) 
                                   | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                      >> 0x0000000eU))
                                : ((__Vtask_check_access__204__r[0U] 
                                    << 0x0000001fU) 
                                   | (__Vtask_check_access__204__r[0U] 
                                      >> 1U))));
                    __Vfunc_pmp_match__215__sz = __Vtask_check_access__204__sz;
                    __Vfunc_pmp_match__215__pa = __Vtask_check_access__204__a;
                    __Vfunc_pmp_match__215__Vfuncout = 0U;
                    __Vfunc_pmp_match__215__nmatch = 0U;
                    __Vfunc_pmp_match__215__first = 0U;
                    __Vfunc_pmp_match__215__first = 0xffffffffU;
                    __Vfunc_pmp_match__215__nmatch = 0U;
                    __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0;
                    __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__hi = 0;
                    __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    if ((1U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                      >> 6U)))) {
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0ULL;
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__hi 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[1U])) 
                                   << 0x0000001fU) 
                                  | (0x7ffffffffffffffcULL 
                                     & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[0U])) 
                                        >> 1U))));
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__215__pa 
                                >= __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__215__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__215__sz))) 
                                  <= __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__hi));
                    } else if ((3U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                             >> 6U)))) {
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg = 0U;
                        __Vfunc_napot_lg__216__a = 
                            (0x003fffffffffffffULL 
                             & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[1U])) 
                                 << 0x0000001dU) | 
                                ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[0U])) 
                                 >> 3U)));
                        __Vfunc_napot_lg__216__Vfuncout = 0U;
                        __Vfunc_napot_lg__216__t = 0U;
                        __Vfunc_napot_lg__216__t = 0U;
                        while ((VL_GTS_III(32, 0x00000036U, __Vfunc_napot_lg__216__t) 
                                & ((0x35U >= (0x0000003fU 
                                              & __Vfunc_napot_lg__216__t)) 
                                   && (1U & (IData)(
                                                    (__Vfunc_napot_lg__216__a 
                                                     >> 
                                                     (0x0000003fU 
                                                      & __Vfunc_napot_lg__216__t))))))) {
                            __Vfunc_napot_lg__216__t 
                                = ((IData)(1U) + __Vfunc_napot_lg__216__t);
                        }
                        __Vfunc_napot_lg__216__Vfuncout 
                            = ((IData)(3U) + __Vfunc_napot_lg__216__t);
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg 
                            = __Vfunc_napot_lg__216__Vfuncout;
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & ((((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[1U])) 
                                    << 0x0000001fU) 
                                   | (0x7ffffffffffffffcULL 
                                      & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[0U])) 
                                         >> 1U))) & 
                                  (~ (VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg) 
                                      - 1ULL))));
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__215__pa 
                                >= __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__215__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__215__sz))) 
                                  <= (__Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                      + VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg))));
                    }
                    __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0;
                    __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__hi = 0;
                    if (__Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m) {
                        __Vfunc_pmp_match__215__nmatch 
                            = ((IData)(1U) + __Vfunc_pmp_match__215__nmatch);
                        if (VL_GTS_III(32, 0U, __Vfunc_pmp_match__215__first)) {
                            __Vfunc_pmp_match__215__first = 0U;
                        }
                    }
                    __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    if ((1U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                      >> 0x0000000eU)))) {
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[1U])) 
                                   << 0x0000001fU) 
                                  | (0x7ffffffffffffffcULL 
                                     & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[0U])) 
                                        >> 1U))));
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__hi 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[3U])) 
                                   << 0x00000029U) 
                                  | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[2U])) 
                                      << 9U) | (0x000001fffffffffcULL 
                                                & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[1U])) 
                                                   >> 0x00000017U)))));
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__215__pa 
                                >= __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__215__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__215__sz))) 
                                  <= __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__hi));
                    } else if ((3U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                             >> 0x0000000eU)))) {
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg = 0U;
                        __Vfunc_napot_lg__216__a = 
                            (0x003fffffffffffffULL 
                             & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[3U])) 
                                 << 0x00000027U) | 
                                (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[2U])) 
                                  << 7U) | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[1U])) 
                                            >> 0x00000019U))));
                        __Vfunc_napot_lg__216__Vfuncout = 0U;
                        __Vfunc_napot_lg__216__t = 0U;
                        __Vfunc_napot_lg__216__t = 0U;
                        while ((VL_GTS_III(32, 0x00000036U, __Vfunc_napot_lg__216__t) 
                                & ((0x35U >= (0x0000003fU 
                                              & __Vfunc_napot_lg__216__t)) 
                                   && (1U & (IData)(
                                                    (__Vfunc_napot_lg__216__a 
                                                     >> 
                                                     (0x0000003fU 
                                                      & __Vfunc_napot_lg__216__t))))))) {
                            __Vfunc_napot_lg__216__t 
                                = ((IData)(1U) + __Vfunc_napot_lg__216__t);
                        }
                        __Vfunc_napot_lg__216__Vfuncout 
                            = ((IData)(3U) + __Vfunc_napot_lg__216__t);
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg 
                            = __Vfunc_napot_lg__216__Vfuncout;
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & ((((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[3U])) 
                                    << 0x00000029U) 
                                   | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[2U])) 
                                       << 9U) | (0x000001fffffffffcULL 
                                                 & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[1U])) 
                                                    >> 0x00000017U)))) 
                                  & (~ (VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg) 
                                        - 1ULL))));
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__215__pa 
                                >= __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__215__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__215__sz))) 
                                  <= (__Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                      + VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg))));
                    }
                    __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0;
                    __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__hi = 0;
                    if (__Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m) {
                        __Vfunc_pmp_match__215__nmatch 
                            = ((IData)(1U) + __Vfunc_pmp_match__215__nmatch);
                        if (VL_GTS_III(32, 0U, __Vfunc_pmp_match__215__first)) {
                            __Vfunc_pmp_match__215__first = 1U;
                        }
                    }
                    __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    if ((1U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                      >> 0x00000016U)))) {
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[3U])) 
                                   << 0x00000029U) 
                                  | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[2U])) 
                                      << 9U) | (0x000001fffffffffcULL 
                                                & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[1U])) 
                                                   >> 0x00000017U)))));
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__hi 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[5U])) 
                                   << 0x00000033U) 
                                  | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[4U])) 
                                      << 0x00000013U) 
                                     | (0x0007fffffffffffcULL 
                                        & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[3U])) 
                                           >> 0x0000000dU)))));
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__215__pa 
                                >= __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__215__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__215__sz))) 
                                  <= __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__hi));
                    } else if ((3U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                             >> 0x00000016U)))) {
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg = 0U;
                        __Vfunc_napot_lg__216__a = 
                            (0x003fffffffffffffULL 
                             & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[5U])) 
                                 << 0x00000031U) | 
                                (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[4U])) 
                                  << 0x00000011U) | 
                                 ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[3U])) 
                                  >> 0x0000000fU))));
                        __Vfunc_napot_lg__216__Vfuncout = 0U;
                        __Vfunc_napot_lg__216__t = 0U;
                        __Vfunc_napot_lg__216__t = 0U;
                        while ((VL_GTS_III(32, 0x00000036U, __Vfunc_napot_lg__216__t) 
                                & ((0x35U >= (0x0000003fU 
                                              & __Vfunc_napot_lg__216__t)) 
                                   && (1U & (IData)(
                                                    (__Vfunc_napot_lg__216__a 
                                                     >> 
                                                     (0x0000003fU 
                                                      & __Vfunc_napot_lg__216__t))))))) {
                            __Vfunc_napot_lg__216__t 
                                = ((IData)(1U) + __Vfunc_napot_lg__216__t);
                        }
                        __Vfunc_napot_lg__216__Vfuncout 
                            = ((IData)(3U) + __Vfunc_napot_lg__216__t);
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg 
                            = __Vfunc_napot_lg__216__Vfuncout;
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & ((((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[5U])) 
                                    << 0x00000033U) 
                                   | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[4U])) 
                                       << 0x00000013U) 
                                      | (0x0007fffffffffffcULL 
                                         & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[3U])) 
                                            >> 0x0000000dU)))) 
                                  & (~ (VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg) 
                                        - 1ULL))));
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__215__pa 
                                >= __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__215__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__215__sz))) 
                                  <= (__Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                      + VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg))));
                    }
                    __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0;
                    __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__hi = 0;
                    if (__Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m) {
                        __Vfunc_pmp_match__215__nmatch 
                            = ((IData)(1U) + __Vfunc_pmp_match__215__nmatch);
                        if (VL_GTS_III(32, 0U, __Vfunc_pmp_match__215__first)) {
                            __Vfunc_pmp_match__215__first = 2U;
                        }
                    }
                    __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    if ((1U == (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                >> 0x0000001eU))) {
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[5U])) 
                                   << 0x00000033U) 
                                  | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[4U])) 
                                      << 0x00000013U) 
                                     | (0x0007fffffffffffcULL 
                                        & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[3U])) 
                                           >> 0x0000000dU)))));
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__hi 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[6U])) 
                                   << 0x0000001dU) 
                                  | (0x1ffffffffffffffcULL 
                                     & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[5U])) 
                                        >> 3U))));
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__215__pa 
                                >= __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__215__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__215__sz))) 
                                  <= __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__hi));
                    } else if ((3U == (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                       >> 0x0000001eU))) {
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg = 0U;
                        __Vfunc_napot_lg__216__a = 
                            (0x003fffffffffffffULL 
                             & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[6U])) 
                                 << 0x0000001bU) | 
                                ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[5U])) 
                                 >> 5U)));
                        __Vfunc_napot_lg__216__Vfuncout = 0U;
                        __Vfunc_napot_lg__216__t = 0U;
                        __Vfunc_napot_lg__216__t = 0U;
                        while ((VL_GTS_III(32, 0x00000036U, __Vfunc_napot_lg__216__t) 
                                & ((0x35U >= (0x0000003fU 
                                              & __Vfunc_napot_lg__216__t)) 
                                   && (1U & (IData)(
                                                    (__Vfunc_napot_lg__216__a 
                                                     >> 
                                                     (0x0000003fU 
                                                      & __Vfunc_napot_lg__216__t))))))) {
                            __Vfunc_napot_lg__216__t 
                                = ((IData)(1U) + __Vfunc_napot_lg__216__t);
                        }
                        __Vfunc_napot_lg__216__Vfuncout 
                            = ((IData)(3U) + __Vfunc_napot_lg__216__t);
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg 
                            = __Vfunc_napot_lg__216__Vfuncout;
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & ((((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[6U])) 
                                    << 0x0000001dU) 
                                   | (0x1ffffffffffffffcULL 
                                      & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[5U])) 
                                         >> 3U))) & 
                                  (~ (VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg) 
                                      - 1ULL))));
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__215__pa 
                                >= __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__215__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__215__sz))) 
                                  <= (__Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                      + VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg))));
                    }
                    __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0;
                    __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__hi = 0;
                    if (__Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m) {
                        __Vfunc_pmp_match__215__nmatch 
                            = ((IData)(1U) + __Vfunc_pmp_match__215__nmatch);
                        if (VL_GTS_III(32, 0U, __Vfunc_pmp_match__215__first)) {
                            __Vfunc_pmp_match__215__first = 3U;
                        }
                    }
                    __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    if ((1U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                      >> 6U)))) {
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[6U])) 
                                   << 0x0000001dU) 
                                  | (0x1ffffffffffffffcULL 
                                     & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[5U])) 
                                        >> 3U))));
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__hi 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[8U])) 
                                   << 0x00000027U) 
                                  | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[7U])) 
                                      << 7U) | (0x0000007ffffffffcULL 
                                                & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[6U])) 
                                                   >> 0x00000019U)))));
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__215__pa 
                                >= __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__215__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__215__sz))) 
                                  <= __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__hi));
                    } else if ((3U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                             >> 6U)))) {
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg = 0U;
                        __Vfunc_napot_lg__216__a = 
                            (0x003fffffffffffffULL 
                             & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[8U])) 
                                 << 0x00000025U) | 
                                (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[7U])) 
                                  << 5U) | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[6U])) 
                                            >> 0x0000001bU))));
                        __Vfunc_napot_lg__216__Vfuncout = 0U;
                        __Vfunc_napot_lg__216__t = 0U;
                        __Vfunc_napot_lg__216__t = 0U;
                        while ((VL_GTS_III(32, 0x00000036U, __Vfunc_napot_lg__216__t) 
                                & ((0x35U >= (0x0000003fU 
                                              & __Vfunc_napot_lg__216__t)) 
                                   && (1U & (IData)(
                                                    (__Vfunc_napot_lg__216__a 
                                                     >> 
                                                     (0x0000003fU 
                                                      & __Vfunc_napot_lg__216__t))))))) {
                            __Vfunc_napot_lg__216__t 
                                = ((IData)(1U) + __Vfunc_napot_lg__216__t);
                        }
                        __Vfunc_napot_lg__216__Vfuncout 
                            = ((IData)(3U) + __Vfunc_napot_lg__216__t);
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg 
                            = __Vfunc_napot_lg__216__Vfuncout;
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & ((((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[8U])) 
                                    << 0x00000027U) 
                                   | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[7U])) 
                                       << 7U) | (0x0000007ffffffffcULL 
                                                 & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[6U])) 
                                                    >> 0x00000019U)))) 
                                  & (~ (VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg) 
                                        - 1ULL))));
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__215__pa 
                                >= __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__215__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__215__sz))) 
                                  <= (__Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                      + VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg))));
                    }
                    __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0;
                    __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__hi = 0;
                    if (__Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m) {
                        __Vfunc_pmp_match__215__nmatch 
                            = ((IData)(1U) + __Vfunc_pmp_match__215__nmatch);
                        if (VL_GTS_III(32, 0U, __Vfunc_pmp_match__215__first)) {
                            __Vfunc_pmp_match__215__first = 4U;
                        }
                    }
                    __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    if ((1U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                      >> 0x0000000eU)))) {
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[8U])) 
                                   << 0x00000027U) 
                                  | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[7U])) 
                                      << 7U) | (0x0000007ffffffffcULL 
                                                & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[6U])) 
                                                   >> 0x00000019U)))));
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__hi 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[10U])) 
                                   << 0x00000031U) 
                                  | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[9U])) 
                                      << 0x00000011U) 
                                     | (0x0001fffffffffffcULL 
                                        & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[8U])) 
                                           >> 0x0000000fU)))));
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__215__pa 
                                >= __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__215__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__215__sz))) 
                                  <= __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__hi));
                    } else if ((3U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                             >> 0x0000000eU)))) {
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg = 0U;
                        __Vfunc_napot_lg__216__a = 
                            (0x003fffffffffffffULL 
                             & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[10U])) 
                                 << 0x0000002fU) | 
                                (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[9U])) 
                                  << 0x0000000fU) | 
                                 ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[8U])) 
                                  >> 0x00000011U))));
                        __Vfunc_napot_lg__216__Vfuncout = 0U;
                        __Vfunc_napot_lg__216__t = 0U;
                        __Vfunc_napot_lg__216__t = 0U;
                        while ((VL_GTS_III(32, 0x00000036U, __Vfunc_napot_lg__216__t) 
                                & ((0x35U >= (0x0000003fU 
                                              & __Vfunc_napot_lg__216__t)) 
                                   && (1U & (IData)(
                                                    (__Vfunc_napot_lg__216__a 
                                                     >> 
                                                     (0x0000003fU 
                                                      & __Vfunc_napot_lg__216__t))))))) {
                            __Vfunc_napot_lg__216__t 
                                = ((IData)(1U) + __Vfunc_napot_lg__216__t);
                        }
                        __Vfunc_napot_lg__216__Vfuncout 
                            = ((IData)(3U) + __Vfunc_napot_lg__216__t);
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg 
                            = __Vfunc_napot_lg__216__Vfuncout;
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & ((((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[10U])) 
                                    << 0x00000031U) 
                                   | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[9U])) 
                                       << 0x00000011U) 
                                      | (0x0001fffffffffffcULL 
                                         & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[8U])) 
                                            >> 0x0000000fU)))) 
                                  & (~ (VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg) 
                                        - 1ULL))));
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__215__pa 
                                >= __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__215__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__215__sz))) 
                                  <= (__Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                      + VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg))));
                    }
                    __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0;
                    __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__hi = 0;
                    if (__Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m) {
                        __Vfunc_pmp_match__215__nmatch 
                            = ((IData)(1U) + __Vfunc_pmp_match__215__nmatch);
                        if (VL_GTS_III(32, 0U, __Vfunc_pmp_match__215__first)) {
                            __Vfunc_pmp_match__215__first = 5U;
                        }
                    }
                    __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    if ((1U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                      >> 0x00000016U)))) {
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[10U])) 
                                   << 0x00000031U) 
                                  | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[9U])) 
                                      << 0x00000011U) 
                                     | (0x0001fffffffffffcULL 
                                        & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[8U])) 
                                           >> 0x0000000fU)))));
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__hi 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[11U])) 
                                   << 0x0000001bU) 
                                  | (0x07fffffffffffffcULL 
                                     & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[10U])) 
                                        >> 5U))));
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__215__pa 
                                >= __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__215__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__215__sz))) 
                                  <= __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__hi));
                    } else if ((3U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                             >> 0x00000016U)))) {
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg = 0U;
                        __Vfunc_napot_lg__216__a = 
                            (0x003fffffffffffffULL 
                             & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[11U])) 
                                 << 0x00000019U) | 
                                ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[10U])) 
                                 >> 7U)));
                        __Vfunc_napot_lg__216__Vfuncout = 0U;
                        __Vfunc_napot_lg__216__t = 0U;
                        __Vfunc_napot_lg__216__t = 0U;
                        while ((VL_GTS_III(32, 0x00000036U, __Vfunc_napot_lg__216__t) 
                                & ((0x35U >= (0x0000003fU 
                                              & __Vfunc_napot_lg__216__t)) 
                                   && (1U & (IData)(
                                                    (__Vfunc_napot_lg__216__a 
                                                     >> 
                                                     (0x0000003fU 
                                                      & __Vfunc_napot_lg__216__t))))))) {
                            __Vfunc_napot_lg__216__t 
                                = ((IData)(1U) + __Vfunc_napot_lg__216__t);
                        }
                        __Vfunc_napot_lg__216__Vfuncout 
                            = ((IData)(3U) + __Vfunc_napot_lg__216__t);
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg 
                            = __Vfunc_napot_lg__216__Vfuncout;
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & ((((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[11U])) 
                                    << 0x0000001bU) 
                                   | (0x07fffffffffffffcULL 
                                      & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[10U])) 
                                         >> 5U))) & 
                                  (~ (VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg) 
                                      - 1ULL))));
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__215__pa 
                                >= __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__215__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__215__sz))) 
                                  <= (__Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                      + VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg))));
                    }
                    __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo = 0;
                    __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__hi = 0;
                    if (__Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m) {
                        __Vfunc_pmp_match__215__nmatch 
                            = ((IData)(1U) + __Vfunc_pmp_match__215__nmatch);
                        if (VL_GTS_III(32, 0U, __Vfunc_pmp_match__215__first)) {
                            __Vfunc_pmp_match__215__first = 6U;
                        }
                    }
                    __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m = 0U;
                    if ((1U == (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                >> 0x0000001eU))) {
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[11U])) 
                                   << 0x0000001bU) 
                                  | (0x07fffffffffffffcULL 
                                     & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[10U])) 
                                        >> 5U))));
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__hi 
                            = (0x00fffffffffffffcULL 
                               & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[13U])) 
                                   << 0x00000025U) 
                                  | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[12U])) 
                                      << 5U) | (0x0000001ffffffffcULL 
                                                & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[11U])) 
                                                   >> 0x0000001bU)))));
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__215__pa 
                                >= __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__215__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__215__sz))) 
                                  <= __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__hi));
                    } else if ((3U == (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                       >> 0x0000001eU))) {
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg = 0U;
                        __Vfunc_napot_lg__216__a = 
                            (0x003fffffffffffffULL 
                             & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[13U])) 
                                 << 0x00000023U) | 
                                (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[12U])) 
                                  << 3U) | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[11U])) 
                                            >> 0x0000001dU))));
                        __Vfunc_napot_lg__216__Vfuncout = 0U;
                        __Vfunc_napot_lg__216__t = 0U;
                        __Vfunc_napot_lg__216__t = 0U;
                        while ((VL_GTS_III(32, 0x00000036U, __Vfunc_napot_lg__216__t) 
                                & ((0x35U >= (0x0000003fU 
                                              & __Vfunc_napot_lg__216__t)) 
                                   && (1U & (IData)(
                                                    (__Vfunc_napot_lg__216__a 
                                                     >> 
                                                     (0x0000003fU 
                                                      & __Vfunc_napot_lg__216__t))))))) {
                            __Vfunc_napot_lg__216__t 
                                = ((IData)(1U) + __Vfunc_napot_lg__216__t);
                        }
                        __Vfunc_napot_lg__216__Vfuncout 
                            = ((IData)(3U) + __Vfunc_napot_lg__216__t);
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg 
                            = __Vfunc_napot_lg__216__Vfuncout;
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                            = (0x00fffffffffffffcULL 
                               & ((((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[13U])) 
                                    << 0x00000025U) 
                                   | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[12U])) 
                                       << 5U) | (0x0000001ffffffffcULL 
                                                 & ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[11U])) 
                                                    >> 0x0000001bU)))) 
                                  & (~ (VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg) 
                                        - 1ULL))));
                        __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m 
                            = ((__Vfunc_pmp_match__215__pa 
                                >= __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo) 
                               & ((__Vfunc_pmp_match__215__pa 
                                   + (QData)((IData)(__Vfunc_pmp_match__215__sz))) 
                                  <= (__Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__lo 
                                      + VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__lg))));
                    }
                    if (__Vfunc_pmp_match__215__unnamedblk1__DOT__unnamedblk2__DOT__m) {
                        __Vfunc_pmp_match__215__nmatch 
                            = ((IData)(1U) + __Vfunc_pmp_match__215__nmatch);
                        if (VL_GTS_III(32, 0U, __Vfunc_pmp_match__215__first)) {
                            __Vfunc_pmp_match__215__first = 7U;
                        }
                    }
                    __Vfunc_pmp_match__215__Vfuncout 
                        = __Vfunc_pmp_match__215__first;
                    __Vtask_check_access__204__nm = __Vfunc_pmp_match__215__nmatch;
                    __Vtask_check_access__204__k = __Vfunc_pmp_match__215__Vfuncout;
                    if (VL_GTS_III(32, 0U, __Vtask_check_access__204__k)) {
                        if (((3U == (IData)(__Vtask_check_access__204__p)) 
                             & (~ (IData)(__Vtask_check_access__204__fault)))) {
                            __Vtask_s__217__sf = 3U;
                            __Vtask_s__217__fc = 4U;
                            __Vtask_s__217__pl = 5U;
                            __Vtask_s__217__ps = 0U;
                            __Vtask_s__217__hb = 2U;
                            __Vtask_s__217__b0 = 3U;
                            __Vtask_s__217__na4_v = 0U;
                            __Vtask_s__217__na4 = 0U;
                            __Vtask_s__217__nsz_v = 0U;
                            __Vtask_s__217__nsz = 0U;
                            __Vtask_s__217__mode_v = 0U;
                            __Vtask_s__217__mode = 0U;
                            __Vtask_s__217__ar_v = 0U;
                            __Vtask_s__217__ar = 0U;
                            __Vtask_s__217__cfg_v = 0U;
                            __Vtask_s__217__cfgr = 0U;
                            __Vtask_s__217__ent_v = 0U;
                            __Vtask_s__217__ent = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__217__ent, (IData)(__Vtask_s__217__ent_v), __Vtask_s__217__cfgr, (IData)(__Vtask_s__217__cfg_v), __Vtask_s__217__ar, (IData)(__Vtask_s__217__ar_v), __Vtask_s__217__mode, (IData)(__Vtask_s__217__mode_v), __Vtask_s__217__nsz, (IData)(__Vtask_s__217__nsz_v), __Vtask_s__217__na4, (IData)(__Vtask_s__217__na4_v), __Vtask_s__217__b0, (IData)(__Vtask_s__217__hb), __Vtask_s__217__ps, (IData)(__Vtask_s__217__pl), __Vtask_s__217__fc, (IData)(__Vtask_s__217__sf));
                        }
                        {
                            __Vfunc_any_active__219__Vfuncout = 0U;
                            if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                              >> 6U)))) {
                                __Vfunc_any_active__219__Vfuncout = 1U;
                                goto __Vlabel10;
                            }
                            if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                              >> 0x0000000eU)))) {
                                __Vfunc_any_active__219__Vfuncout = 1U;
                                goto __Vlabel10;
                            }
                            if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                              >> 0x00000016U)))) {
                                __Vfunc_any_active__219__Vfuncout = 1U;
                                goto __Vlabel10;
                            }
                            if ((0U != (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                        >> 0x0000001eU))) {
                                __Vfunc_any_active__219__Vfuncout = 1U;
                                goto __Vlabel10;
                            }
                            if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                              >> 6U)))) {
                                __Vfunc_any_active__219__Vfuncout = 1U;
                                goto __Vlabel10;
                            }
                            if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                              >> 0x0000000eU)))) {
                                __Vfunc_any_active__219__Vfuncout = 1U;
                                goto __Vlabel10;
                            }
                            if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                              >> 0x00000016U)))) {
                                __Vfunc_any_active__219__Vfuncout = 1U;
                                goto __Vlabel10;
                            }
                            if ((0U != (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                        >> 0x0000001eU))) {
                                __Vfunc_any_active__219__Vfuncout = 1U;
                                goto __Vlabel10;
                            }
                            __Vfunc_any_active__219__Vfuncout = 0U;
                            __Vlabel10: ;
                        }
                        __Vtask_check_access__204____VlefCall_7__any_active 
                            = __Vfunc_any_active__219__Vfuncout;
                        if ((((IData)(__Vtask_check_access__204____VlefCall_7__any_active) 
                              & (1U == (IData)(__Vtask_check_access__204__p))) 
                             & (IData)(__Vtask_check_access__204__fault))) {
                            __Vtask_s__220__sf = 3U;
                            __Vtask_s__220__fc = 4U;
                            __Vtask_s__220__pl = 5U;
                            __Vtask_s__220__ps = 1U;
                            __Vtask_s__220__hb = 2U;
                            __Vtask_s__220__b0 = 3U;
                            __Vtask_s__220__na4_v = 0U;
                            __Vtask_s__220__na4 = 0U;
                            __Vtask_s__220__nsz_v = 0U;
                            __Vtask_s__220__nsz = 0U;
                            __Vtask_s__220__mode_v = 0U;
                            __Vtask_s__220__mode = 0U;
                            __Vtask_s__220__ar_v = 0U;
                            __Vtask_s__220__ar = 0U;
                            __Vtask_s__220__cfg_v = 0U;
                            __Vtask_s__220__cfgr = 0U;
                            __Vtask_s__220__ent_v = 0U;
                            __Vtask_s__220__ent = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__220__ent, (IData)(__Vtask_s__220__ent_v), __Vtask_s__220__cfgr, (IData)(__Vtask_s__220__cfg_v), __Vtask_s__220__ar, (IData)(__Vtask_s__220__ar_v), __Vtask_s__220__mode, (IData)(__Vtask_s__220__mode_v), __Vtask_s__220__nsz, (IData)(__Vtask_s__220__nsz_v), __Vtask_s__220__na4, (IData)(__Vtask_s__220__na4_v), __Vtask_s__220__b0, (IData)(__Vtask_s__220__hb), __Vtask_s__220__ps, (IData)(__Vtask_s__220__pl), __Vtask_s__220__fc, (IData)(__Vtask_s__220__sf));
                        }
                        {
                            __Vfunc_any_active__222__Vfuncout = 0U;
                            if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                              >> 6U)))) {
                                __Vfunc_any_active__222__Vfuncout = 1U;
                                goto __Vlabel11;
                            }
                            if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                              >> 0x0000000eU)))) {
                                __Vfunc_any_active__222__Vfuncout = 1U;
                                goto __Vlabel11;
                            }
                            if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                              >> 0x00000016U)))) {
                                __Vfunc_any_active__222__Vfuncout = 1U;
                                goto __Vlabel11;
                            }
                            if ((0U != (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[27U] 
                                        >> 0x0000001eU))) {
                                __Vfunc_any_active__222__Vfuncout = 1U;
                                goto __Vlabel11;
                            }
                            if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                              >> 6U)))) {
                                __Vfunc_any_active__222__Vfuncout = 1U;
                                goto __Vlabel11;
                            }
                            if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                              >> 0x0000000eU)))) {
                                __Vfunc_any_active__222__Vfuncout = 1U;
                                goto __Vlabel11;
                            }
                            if ((0U != (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                              >> 0x00000016U)))) {
                                __Vfunc_any_active__222__Vfuncout = 1U;
                                goto __Vlabel11;
                            }
                            if ((0U != (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[28U] 
                                        >> 0x0000001eU))) {
                                __Vfunc_any_active__222__Vfuncout = 1U;
                                goto __Vlabel11;
                            }
                            __Vfunc_any_active__222__Vfuncout = 0U;
                            __Vlabel11: ;
                        }
                        __Vtask_check_access__204____VlefCall_8__any_active 
                            = __Vfunc_any_active__222__Vfuncout;
                        if ((((IData)(__Vtask_check_access__204____VlefCall_8__any_active) 
                              & (0U == (IData)(__Vtask_check_access__204__p))) 
                             & (IData)(__Vtask_check_access__204__fault))) {
                            __Vtask_s__223__sf = 3U;
                            __Vtask_s__223__fc = 4U;
                            __Vtask_s__223__pl = 5U;
                            __Vtask_s__223__ps = 2U;
                            __Vtask_s__223__hb = 2U;
                            __Vtask_s__223__b0 = 3U;
                            __Vtask_s__223__na4_v = 0U;
                            __Vtask_s__223__na4 = 0U;
                            __Vtask_s__223__nsz_v = 0U;
                            __Vtask_s__223__nsz = 0U;
                            __Vtask_s__223__mode_v = 0U;
                            __Vtask_s__223__mode = 0U;
                            __Vtask_s__223__ar_v = 0U;
                            __Vtask_s__223__ar = 0U;
                            __Vtask_s__223__cfg_v = 0U;
                            __Vtask_s__223__cfgr = 0U;
                            __Vtask_s__223__ent_v = 0U;
                            __Vtask_s__223__ent = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__223__ent, (IData)(__Vtask_s__223__ent_v), __Vtask_s__223__cfgr, (IData)(__Vtask_s__223__cfg_v), __Vtask_s__223__ar, (IData)(__Vtask_s__223__ar_v), __Vtask_s__223__mode, (IData)(__Vtask_s__223__mode_v), __Vtask_s__223__nsz, (IData)(__Vtask_s__223__nsz_v), __Vtask_s__223__na4, (IData)(__Vtask_s__223__na4_v), __Vtask_s__223__b0, (IData)(__Vtask_s__223__hb), __Vtask_s__223__ps, (IData)(__Vtask_s__223__pl), __Vtask_s__223__fc, (IData)(__Vtask_s__223__sf));
                        }
                        goto __Vlabel9;
                    }
                    __VExpandSel_Lsb_21 = ((IData)(0x00000363U) 
                                           + (0x0000007fU 
                                              & (__Vtask_check_access__204__k 
                                                 << 3U)));
                    __Vtask_check_access__204__pr = 
                        (1U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                               [(__VExpandSel_Lsb_21 
                                 >> 5U)] >> (0x0000001fU 
                                             & __VExpandSel_Lsb_21)));
                    __VExpandSel_Lsb_22 = ((IData)(0x00000364U) 
                                           + (0x0000007fU 
                                              & (__Vtask_check_access__204__k 
                                                 << 3U)));
                    __Vtask_check_access__204__pw = 
                        (1U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                               [(__VExpandSel_Lsb_22 
                                 >> 5U)] >> (0x0000001fU 
                                             & __VExpandSel_Lsb_22)));
                    __VExpandSel_Lsb_23 = ((IData)(0x00000365U) 
                                           + (0x0000007fU 
                                              & (__Vtask_check_access__204__k 
                                                 << 3U)));
                    __Vtask_check_access__204__px = 
                        (1U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                               [(__VExpandSel_Lsb_23 
                                 >> 5U)] >> (0x0000001fU 
                                             & __VExpandSel_Lsb_23)));
                    __VExpandSel_Lsb_24 = ((IData)(0x0000036aU) 
                                           + (0x0000007fU 
                                              & (__Vtask_check_access__204__k 
                                                 << 3U)));
                    if (((3U == (IData)(__Vtask_check_access__204__p)) 
                         & (~ (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                               [(__VExpandSel_Lsb_24 
                                 >> 5U)] >> (0x0000001fU 
                                             & __VExpandSel_Lsb_24))))) {
                        goto __Vlabel9;
                    }
                    if ((((IData)(__Vtask_check_access__204__is_ld) 
                          & (IData)(__Vtask_check_access__204__pr)) 
                         & (~ (IData)(__Vtask_check_access__204__fault)))) {
                        __Vtask_s__225__sf = 3U;
                        __Vtask_s__225__fc = 4U;
                        __Vtask_s__225__pl = 5U;
                        __Vtask_s__225__ps = 3U;
                        __Vtask_s__225__hb = 2U;
                        __Vtask_s__225__b0 = 3U;
                        __Vtask_s__225__na4_v = 0U;
                        __Vtask_s__225__na4 = 0U;
                        __Vtask_s__225__nsz_v = 0U;
                        __Vtask_s__225__nsz = 0U;
                        __Vtask_s__225__mode_v = 0U;
                        __Vtask_s__225__mode = 0U;
                        __Vtask_s__225__ar_v = 0U;
                        __Vtask_s__225__ar = 0U;
                        __Vtask_s__225__cfg_v = 0U;
                        __Vtask_s__225__cfgr = 0U;
                        __Vtask_s__225__ent_v = 0U;
                        __Vtask_s__225__ent = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__225__ent, (IData)(__Vtask_s__225__ent_v), __Vtask_s__225__cfgr, (IData)(__Vtask_s__225__cfg_v), __Vtask_s__225__ar, (IData)(__Vtask_s__225__ar_v), __Vtask_s__225__mode, (IData)(__Vtask_s__225__mode_v), __Vtask_s__225__nsz, (IData)(__Vtask_s__225__nsz_v), __Vtask_s__225__na4, (IData)(__Vtask_s__225__na4_v), __Vtask_s__225__b0, (IData)(__Vtask_s__225__hb), __Vtask_s__225__ps, (IData)(__Vtask_s__225__pl), __Vtask_s__225__fc, (IData)(__Vtask_s__225__sf));
                    }
                    if ((((IData)(__Vtask_check_access__204__is_ld) 
                          & (~ (IData)(__Vtask_check_access__204__pr))) 
                         & (IData)(__Vtask_check_access__204__fault))) {
                        __Vtask_s__227__sf = 3U;
                        __Vtask_s__227__fc = 4U;
                        __Vtask_s__227__pl = 5U;
                        __Vtask_s__227__ps = 4U;
                        __Vtask_s__227__hb = 2U;
                        __Vtask_s__227__b0 = 3U;
                        __Vtask_s__227__na4_v = 0U;
                        __Vtask_s__227__na4 = 0U;
                        __Vtask_s__227__nsz_v = 0U;
                        __Vtask_s__227__nsz = 0U;
                        __Vtask_s__227__mode_v = 0U;
                        __Vtask_s__227__mode = 0U;
                        __Vtask_s__227__ar_v = 0U;
                        __Vtask_s__227__ar = 0U;
                        __Vtask_s__227__cfg_v = 0U;
                        __Vtask_s__227__cfgr = 0U;
                        __Vtask_s__227__ent_v = 0U;
                        __Vtask_s__227__ent = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__227__ent, (IData)(__Vtask_s__227__ent_v), __Vtask_s__227__cfgr, (IData)(__Vtask_s__227__cfg_v), __Vtask_s__227__ar, (IData)(__Vtask_s__227__ar_v), __Vtask_s__227__mode, (IData)(__Vtask_s__227__mode_v), __Vtask_s__227__nsz, (IData)(__Vtask_s__227__nsz_v), __Vtask_s__227__na4, (IData)(__Vtask_s__227__na4_v), __Vtask_s__227__b0, (IData)(__Vtask_s__227__hb), __Vtask_s__227__ps, (IData)(__Vtask_s__227__pl), __Vtask_s__227__fc, (IData)(__Vtask_s__227__sf));
                    }
                    if ((((IData)(__Vtask_check_access__204__is_fetch) 
                          & (IData)(__Vtask_check_access__204__px)) 
                         & (~ (IData)(__Vtask_check_access__204__fault)))) {
                        __Vtask_s__229__sf = 3U;
                        __Vtask_s__229__fc = 4U;
                        __Vtask_s__229__pl = 5U;
                        __Vtask_s__229__ps = 5U;
                        __Vtask_s__229__hb = 2U;
                        __Vtask_s__229__b0 = 3U;
                        __Vtask_s__229__na4_v = 0U;
                        __Vtask_s__229__na4 = 0U;
                        __Vtask_s__229__nsz_v = 0U;
                        __Vtask_s__229__nsz = 0U;
                        __Vtask_s__229__mode_v = 0U;
                        __Vtask_s__229__mode = 0U;
                        __Vtask_s__229__ar_v = 0U;
                        __Vtask_s__229__ar = 0U;
                        __Vtask_s__229__cfg_v = 0U;
                        __Vtask_s__229__cfgr = 0U;
                        __Vtask_s__229__ent_v = 0U;
                        __Vtask_s__229__ent = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__229__ent, (IData)(__Vtask_s__229__ent_v), __Vtask_s__229__cfgr, (IData)(__Vtask_s__229__cfg_v), __Vtask_s__229__ar, (IData)(__Vtask_s__229__ar_v), __Vtask_s__229__mode, (IData)(__Vtask_s__229__mode_v), __Vtask_s__229__nsz, (IData)(__Vtask_s__229__nsz_v), __Vtask_s__229__na4, (IData)(__Vtask_s__229__na4_v), __Vtask_s__229__b0, (IData)(__Vtask_s__229__hb), __Vtask_s__229__ps, (IData)(__Vtask_s__229__pl), __Vtask_s__229__fc, (IData)(__Vtask_s__229__sf));
                    }
                    if ((((IData)(__Vtask_check_access__204__is_fetch) 
                          & (~ (IData)(__Vtask_check_access__204__px))) 
                         & (IData)(__Vtask_check_access__204__fault))) {
                        __Vtask_s__231__sf = 3U;
                        __Vtask_s__231__fc = 4U;
                        __Vtask_s__231__pl = 5U;
                        __Vtask_s__231__ps = 6U;
                        __Vtask_s__231__hb = 2U;
                        __Vtask_s__231__b0 = 3U;
                        __Vtask_s__231__na4_v = 0U;
                        __Vtask_s__231__na4 = 0U;
                        __Vtask_s__231__nsz_v = 0U;
                        __Vtask_s__231__nsz = 0U;
                        __Vtask_s__231__mode_v = 0U;
                        __Vtask_s__231__mode = 0U;
                        __Vtask_s__231__ar_v = 0U;
                        __Vtask_s__231__ar = 0U;
                        __Vtask_s__231__cfg_v = 0U;
                        __Vtask_s__231__cfgr = 0U;
                        __Vtask_s__231__ent_v = 0U;
                        __Vtask_s__231__ent = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__231__ent, (IData)(__Vtask_s__231__ent_v), __Vtask_s__231__cfgr, (IData)(__Vtask_s__231__cfg_v), __Vtask_s__231__ar, (IData)(__Vtask_s__231__ar_v), __Vtask_s__231__mode, (IData)(__Vtask_s__231__mode_v), __Vtask_s__231__nsz, (IData)(__Vtask_s__231__nsz_v), __Vtask_s__231__na4, (IData)(__Vtask_s__231__na4_v), __Vtask_s__231__b0, (IData)(__Vtask_s__231__hb), __Vtask_s__231__ps, (IData)(__Vtask_s__231__pl), __Vtask_s__231__fc, (IData)(__Vtask_s__231__sf));
                    }
                    if ((((IData)(__Vtask_check_access__204__is_st) 
                          & (IData)(__Vtask_check_access__204__pw)) 
                         & (~ (IData)(__Vtask_check_access__204__fault)))) {
                        __Vtask_s__233__sf = 3U;
                        __Vtask_s__233__fc = 4U;
                        __Vtask_s__233__pl = 5U;
                        __Vtask_s__233__ps = 7U;
                        __Vtask_s__233__hb = 2U;
                        __Vtask_s__233__b0 = 3U;
                        __Vtask_s__233__na4_v = 0U;
                        __Vtask_s__233__na4 = 0U;
                        __Vtask_s__233__nsz_v = 0U;
                        __Vtask_s__233__nsz = 0U;
                        __Vtask_s__233__mode_v = 0U;
                        __Vtask_s__233__mode = 0U;
                        __Vtask_s__233__ar_v = 0U;
                        __Vtask_s__233__ar = 0U;
                        __Vtask_s__233__cfg_v = 0U;
                        __Vtask_s__233__cfgr = 0U;
                        __Vtask_s__233__ent_v = 0U;
                        __Vtask_s__233__ent = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__233__ent, (IData)(__Vtask_s__233__ent_v), __Vtask_s__233__cfgr, (IData)(__Vtask_s__233__cfg_v), __Vtask_s__233__ar, (IData)(__Vtask_s__233__ar_v), __Vtask_s__233__mode, (IData)(__Vtask_s__233__mode_v), __Vtask_s__233__nsz, (IData)(__Vtask_s__233__nsz_v), __Vtask_s__233__na4, (IData)(__Vtask_s__233__na4_v), __Vtask_s__233__b0, (IData)(__Vtask_s__233__hb), __Vtask_s__233__ps, (IData)(__Vtask_s__233__pl), __Vtask_s__233__fc, (IData)(__Vtask_s__233__sf));
                    }
                    if ((((IData)(__Vtask_check_access__204__is_st) 
                          & (~ (IData)(__Vtask_check_access__204__pw))) 
                         & (IData)(__Vtask_check_access__204__fault))) {
                        __Vtask_s__235__sf = 3U;
                        __Vtask_s__235__fc = 4U;
                        __Vtask_s__235__pl = 5U;
                        __Vtask_s__235__ps = 8U;
                        __Vtask_s__235__hb = 2U;
                        __Vtask_s__235__b0 = 3U;
                        __Vtask_s__235__na4_v = 0U;
                        __Vtask_s__235__na4 = 0U;
                        __Vtask_s__235__nsz_v = 0U;
                        __Vtask_s__235__nsz = 0U;
                        __Vtask_s__235__mode_v = 0U;
                        __Vtask_s__235__mode = 0U;
                        __Vtask_s__235__ar_v = 0U;
                        __Vtask_s__235__ar = 0U;
                        __Vtask_s__235__cfg_v = 0U;
                        __Vtask_s__235__cfgr = 0U;
                        __Vtask_s__235__ent_v = 0U;
                        __Vtask_s__235__ent = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__235__ent, (IData)(__Vtask_s__235__ent_v), __Vtask_s__235__cfgr, (IData)(__Vtask_s__235__cfg_v), __Vtask_s__235__ar, (IData)(__Vtask_s__235__ar_v), __Vtask_s__235__mode, (IData)(__Vtask_s__235__mode_v), __Vtask_s__235__nsz, (IData)(__Vtask_s__235__nsz_v), __Vtask_s__235__na4, (IData)(__Vtask_s__235__na4_v), __Vtask_s__235__b0, (IData)(__Vtask_s__235__hb), __Vtask_s__235__ps, (IData)(__Vtask_s__235__pl), __Vtask_s__235__fc, (IData)(__Vtask_s__235__sf));
                    }
                    __Vfunc_is_lr__237__m = (0x000001ffU 
                                             & (__Vtask_check_access__204__r[13U] 
                                                >> 0x00000014U));
                    __Vfunc_is_lr__237__Vfuncout = 0U;
                    __Vfunc_is_lr__237__Vfuncout = 
                        ((0x004eU == (IData)(__Vfunc_is_lr__237__m)) 
                         | (0x0059U == (IData)(__Vfunc_is_lr__237__m)));
                    __Vtask_check_access__204____VlefCall_9__is_lr 
                        = __Vfunc_is_lr__237__Vfuncout;
                    if (((((IData)(__Vtask_check_access__204____VlefCall_9__is_lr) 
                           & (IData)(__Vtask_check_access__204__pr)) 
                          & (~ (IData)(__Vtask_check_access__204__pw))) 
                         & ((~ (IData)(__Vtask_check_access__204__trapped)) 
                            | (IData)(__Vtask_check_access__204__fault)))) {
                        if (__Vtask_check_access__204__fault) {
                            __Vtemp_13 = Variane_testharness___024unit::__Venumtab_enum_name875
                                .at((0x000001ffU & 
                                     (__Vtask_check_access__204__r[13U] 
                                      >> 0x00000014U)));
                            VL_SFORMAT_NX(vlSelfRef.__Vtask_dev_note__238__msg
                                          ,"%s @pc=0x%0h addr=0x%0h on PMP entry %0d (R=1,W=0): access fault cause %0d",5
                                          , 'S',&(__Vtemp_13)
                                          , '#',64,
                                          (((QData)((IData)(__Vtask_check_access__204__r[16U])) 
                                            << 0x00000021U) 
                                           | (((QData)((IData)(__Vtask_check_access__204__r[15U])) 
                                               << 1U) 
                                              | ((QData)((IData)(__Vtask_check_access__204__r[14U])) 
                                                 >> 0x0000001fU)))
                                          , '#',64,__Vtask_check_access__204__a
                                          , '~',32,__Vtask_check_access__204__k
                                          , '#',64,__Vtask_check_access__204__cause);
                            __Vtask_dev_note__238__d = 2U;
                            if (VL_LIKELY(((0x0aU >= 
                                            (0x0000000fU 
                                             & __Vtask_dev_note__238__d))))) {
                                vlSymsp->TOP__cva6_cov_pkg.dev_cnt[(0x0000000fU 
                                                                    & __Vtask_dev_note__238__d)] 
                                    = ((IData)(1U) 
                                       + ((0x0aU >= 
                                           (0x0000000fU 
                                            & __Vtask_dev_note__238__d))
                                           ? vlSymsp->TOP__cva6_cov_pkg.dev_cnt
                                          [(0x0000000fU 
                                            & __Vtask_dev_note__238__d)]
                                           : 0U));
                            }
                            if (VL_UNLIKELY(((3U >= 
                                              ((0x0aU 
                                                >= 
                                                (0x0000000fU 
                                                 & __Vtask_dev_note__238__d))
                                                ? vlSymsp->TOP__cva6_cov_pkg.dev_cnt
                                               [(0x0000000fU 
                                                 & __Vtask_dev_note__238__d)]
                                                : 0U))))) {
                                __Vtemp_15 = Variane_testharness___024unit::__Venumtab_enum_name905
                                    [(0x0000000fU & __Vtask_dev_note__238__d)];
                                VL_WRITEF_NX("[CVA6_COV][DEVIATION] %s #%0d @%0t: %s\n",5, 'T',-12
                                             , 'S',&(__Vtemp_15)
                                             , '#',32,
                                             ((0x0aU 
                                               >= (0x0000000fU 
                                                   & __Vtask_dev_note__238__d))
                                               ? vlSymsp->TOP__cva6_cov_pkg.dev_cnt
                                              [(0x0000000fU 
                                                & __Vtask_dev_note__238__d)]
                                               : 0U)
                                             , '#',64,VL_TIME_UNITED_Q(1)
                                             , 'S',&(vlSelfRef.__Vtask_dev_note__238__msg));
                            }
                        }
                        __Vtask_s__239__sf = 3U;
                        __Vtask_s__239__fc = 4U;
                        __Vtask_s__239__pl = 5U;
                        __Vtask_s__239__ps = 9U;
                        __Vtask_s__239__hb = 2U;
                        __Vtask_s__239__b0 = 3U;
                        __Vtask_s__239__na4_v = 0U;
                        __Vtask_s__239__na4 = 0U;
                        __Vtask_s__239__nsz_v = 0U;
                        __Vtask_s__239__nsz = 0U;
                        __Vtask_s__239__mode_v = 0U;
                        __Vtask_s__239__mode = 0U;
                        __Vtask_s__239__ar_v = 0U;
                        __Vtask_s__239__ar = 0U;
                        __Vtask_s__239__cfg_v = 0U;
                        __Vtask_s__239__cfgr = 0U;
                        __Vtask_s__239__ent_v = 0U;
                        __Vtask_s__239__ent = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__239__ent, (IData)(__Vtask_s__239__ent_v), __Vtask_s__239__cfgr, (IData)(__Vtask_s__239__cfg_v), __Vtask_s__239__ar, (IData)(__Vtask_s__239__ar_v), __Vtask_s__239__mode, (IData)(__Vtask_s__239__mode_v), __Vtask_s__239__nsz, (IData)(__Vtask_s__239__nsz_v), __Vtask_s__239__na4, (IData)(__Vtask_s__239__na4_v), __Vtask_s__239__b0, (IData)(__Vtask_s__239__hb), __Vtask_s__239__ps, (IData)(__Vtask_s__239__pl), __Vtask_s__239__fc, (IData)(__Vtask_s__239__sf));
                    }
                    __Vfunc_is_sc__241__m = (0x000001ffU 
                                             & (__Vtask_check_access__204__r[13U] 
                                                >> 0x00000014U));
                    __Vfunc_is_sc__241__Vfuncout = 0U;
                    __Vfunc_is_sc__241__Vfuncout = 
                        ((0x004fU == (IData)(__Vfunc_is_sc__241__m)) 
                         | (0x005aU == (IData)(__Vfunc_is_sc__241__m)));
                    __Vtask_check_access__204____VlefCall_10__is_sc 
                        = __Vfunc_is_sc__241__Vfuncout;
                    if ((((IData)(__Vtask_check_access__204____VlefCall_10__is_sc) 
                          & (~ (IData)(__Vtask_check_access__204__pw))) 
                         & (IData)(__Vtask_check_access__204__fault))) {
                        __Vtask_s__242__sf = 3U;
                        __Vtask_s__242__fc = 4U;
                        __Vtask_s__242__pl = 5U;
                        __Vtask_s__242__ps = 0x0aU;
                        __Vtask_s__242__hb = 2U;
                        __Vtask_s__242__b0 = 3U;
                        __Vtask_s__242__na4_v = 0U;
                        __Vtask_s__242__na4 = 0U;
                        __Vtask_s__242__nsz_v = 0U;
                        __Vtask_s__242__nsz = 0U;
                        __Vtask_s__242__mode_v = 0U;
                        __Vtask_s__242__mode = 0U;
                        __Vtask_s__242__ar_v = 0U;
                        __Vtask_s__242__ar = 0U;
                        __Vtask_s__242__cfg_v = 0U;
                        __Vtask_s__242__cfgr = 0U;
                        __Vtask_s__242__ent_v = 0U;
                        __Vtask_s__242__ent = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__242__ent, (IData)(__Vtask_s__242__ent_v), __Vtask_s__242__cfgr, (IData)(__Vtask_s__242__cfg_v), __Vtask_s__242__ar, (IData)(__Vtask_s__242__ar_v), __Vtask_s__242__mode, (IData)(__Vtask_s__242__mode_v), __Vtask_s__242__nsz, (IData)(__Vtask_s__242__nsz_v), __Vtask_s__242__na4, (IData)(__Vtask_s__242__na4_v), __Vtask_s__242__b0, (IData)(__Vtask_s__242__hb), __Vtask_s__242__ps, (IData)(__Vtask_s__242__pl), __Vtask_s__242__fc, (IData)(__Vtask_s__242__sf));
                    }
                    __Vfunc_is_amo_rmw__244__m = (0x000001ffU 
                                                  & (__Vtask_check_access__204__r[13U] 
                                                     >> 0x00000014U));
                    __Vfunc_is_amo_rmw__244__Vfuncout = 0U;
                    __Vfunc_is_amo_rmw__244__Vfuncout 
                        = (((0x0050U <= (IData)(__Vfunc_is_amo_rmw__244__m)) 
                            & (0x0058U >= (IData)(__Vfunc_is_amo_rmw__244__m))) 
                           | ((0x005bU <= (IData)(__Vfunc_is_amo_rmw__244__m)) 
                              & (0x0063U >= (IData)(__Vfunc_is_amo_rmw__244__m))));
                    __Vtask_check_access__204____VlefCall_11__is_amo_rmw 
                        = __Vfunc_is_amo_rmw__244__Vfuncout;
                    if ((((IData)(__Vtask_check_access__204____VlefCall_11__is_amo_rmw) 
                          & (~ (IData)(__Vtask_check_access__204__pw))) 
                         & (IData)(__Vtask_check_access__204__fault))) {
                        __Vtask_s__245__sf = 3U;
                        __Vtask_s__245__fc = 4U;
                        __Vtask_s__245__pl = 5U;
                        __Vtask_s__245__ps = 0x0bU;
                        __Vtask_s__245__hb = 2U;
                        __Vtask_s__245__b0 = 3U;
                        __Vtask_s__245__na4_v = 0U;
                        __Vtask_s__245__na4 = 0U;
                        __Vtask_s__245__nsz_v = 0U;
                        __Vtask_s__245__nsz = 0U;
                        __Vtask_s__245__mode_v = 0U;
                        __Vtask_s__245__mode = 0U;
                        __Vtask_s__245__ar_v = 0U;
                        __Vtask_s__245__ar = 0U;
                        __Vtask_s__245__cfg_v = 0U;
                        __Vtask_s__245__cfgr = 0U;
                        __Vtask_s__245__ent_v = 0U;
                        __Vtask_s__245__ent = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__245__ent, (IData)(__Vtask_s__245__ent_v), __Vtask_s__245__cfgr, (IData)(__Vtask_s__245__cfg_v), __Vtask_s__245__ar, (IData)(__Vtask_s__245__ar_v), __Vtask_s__245__mode, (IData)(__Vtask_s__245__mode_v), __Vtask_s__245__nsz, (IData)(__Vtask_s__245__nsz_v), __Vtask_s__245__na4, (IData)(__Vtask_s__245__na4_v), __Vtask_s__245__b0, (IData)(__Vtask_s__245__hb), __Vtask_s__245__ps, (IData)(__Vtask_s__245__pl), __Vtask_s__245__fc, (IData)(__Vtask_s__245__sf));
                    }
                    if (VL_LTS_III(32, 1U, __Vtask_check_access__204__nm)) {
                        __Vtask_s__247__sf = 3U;
                        __Vtask_s__247__fc = 4U;
                        __Vtask_s__247__pl = 0U;
                        __Vtask_s__247__ps = 0x0cU;
                        __Vtask_s__247__hb = 2U;
                        __Vtask_s__247__b0 = 3U;
                        __Vtask_s__247__na4_v = 0U;
                        __Vtask_s__247__na4 = 0U;
                        __Vtask_s__247__nsz_v = 0U;
                        __Vtask_s__247__nsz = 0U;
                        __Vtask_s__247__mode_v = 0U;
                        __Vtask_s__247__mode = 0U;
                        __Vtask_s__247__ar_v = 0U;
                        __Vtask_s__247__ar = 0U;
                        __Vtask_s__247__cfg_v = 0U;
                        __Vtask_s__247__cfgr = 0U;
                        __Vtask_s__247__ent_v = 0U;
                        __Vtask_s__247__ent = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__247__ent, (IData)(__Vtask_s__247__ent_v), __Vtask_s__247__cfgr, (IData)(__Vtask_s__247__cfg_v), __Vtask_s__247__ar, (IData)(__Vtask_s__247__ar_v), __Vtask_s__247__mode, (IData)(__Vtask_s__247__mode_v), __Vtask_s__247__nsz, (IData)(__Vtask_s__247__nsz_v), __Vtask_s__247__na4, (IData)(__Vtask_s__247__na4_v), __Vtask_s__247__b0, (IData)(__Vtask_s__247__hb), __Vtask_s__247__ps, (IData)(__Vtask_s__247__pl), __Vtask_s__247__fc, (IData)(__Vtask_s__247__sf));
                    }
                    if (__Vtask_check_access__204__is_fetch) {
                        __Vtask_check_access__204____VlefCond_14 
                            = __Vtask_check_access__204__px;
                    } else {
                        __Vfunc_is_sc__249__m = (0x000001ffU 
                                                 & (__Vtask_check_access__204__r[13U] 
                                                    >> 0x00000014U));
                        __Vfunc_is_sc__249__Vfuncout = 0U;
                        __Vfunc_is_sc__249__Vfuncout 
                            = ((0x004fU == (IData)(__Vfunc_is_sc__249__m)) 
                               | (0x005aU == (IData)(__Vfunc_is_sc__249__m)));
                        __Vtask_check_access__204____VlefCall_12__is_sc 
                            = __Vfunc_is_sc__249__Vfuncout;
                        __Vfunc_is_amo_rmw__250__m 
                            = (0x000001ffU & (__Vtask_check_access__204__r[13U] 
                                              >> 0x00000014U));
                        __Vfunc_is_amo_rmw__250__Vfuncout = 0U;
                        __Vfunc_is_amo_rmw__250__Vfuncout 
                            = (((0x0050U <= (IData)(__Vfunc_is_amo_rmw__250__m)) 
                                & (0x0058U >= (IData)(__Vfunc_is_amo_rmw__250__m))) 
                               | ((0x005bU <= (IData)(__Vfunc_is_amo_rmw__250__m)) 
                                  & (0x0063U >= (IData)(__Vfunc_is_amo_rmw__250__m))));
                        __Vtask_check_access__204____VlefCall_13__is_amo_rmw 
                            = __Vfunc_is_amo_rmw__250__Vfuncout;
                        __Vtask_check_access__204____VlefCond_14 
                            = ((((IData)(__Vtask_check_access__204__is_st) 
                                 | (IData)(__Vtask_check_access__204____VlefCall_12__is_sc)) 
                                | (IData)(__Vtask_check_access__204____VlefCall_13__is_amo_rmw))
                                ? (IData)(__Vtask_check_access__204__pw)
                                : (IData)(__Vtask_check_access__204__pr));
                    }
                    if ((((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                           [(((IData)(0x0000036aU) 
                              + (0x0000007fU & (__Vtask_check_access__204__k 
                                                << 3U))) 
                             >> 5U)] >> (0x0000001fU 
                                         & ((IData)(0x0000036aU) 
                                            + (0x0000007fU 
                                               & (__Vtask_check_access__204__k 
                                                  << 3U))))) 
                          & (3U == (IData)(__Vtask_check_access__204__p))) 
                         & ((IData)(__Vtask_check_access__204__fault) 
                            == (1U & (~ (IData)(__Vtask_check_access__204____VlefCond_14)))))) {
                        __Vtask_s__251__sf = 3U;
                        __Vtask_s__251__fc = 4U;
                        __Vtask_s__251__pl = 3U;
                        __Vtask_s__251__ps = 0x0cU;
                        __Vtask_s__251__hb = 2U;
                        __Vtask_s__251__b0 = 3U;
                        __Vtask_s__251__na4_v = 0U;
                        __Vtask_s__251__na4 = 0U;
                        __Vtask_s__251__nsz_v = 0U;
                        __Vtask_s__251__nsz = 0U;
                        __Vtask_s__251__mode_v = 0U;
                        __Vtask_s__251__mode = 0U;
                        __Vtask_s__251__ar_v = 0U;
                        __Vtask_s__251__ar = 0U;
                        __Vtask_s__251__cfg_v = 0U;
                        __Vtask_s__251__cfgr = 0U;
                        __Vtask_s__251__ent_v = 0U;
                        __Vtask_s__251__ent = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__251__ent, (IData)(__Vtask_s__251__ent_v), __Vtask_s__251__cfgr, (IData)(__Vtask_s__251__cfg_v), __Vtask_s__251__ar, (IData)(__Vtask_s__251__ar_v), __Vtask_s__251__mode, (IData)(__Vtask_s__251__mode_v), __Vtask_s__251__nsz, (IData)(__Vtask_s__251__nsz_v), __Vtask_s__251__na4, (IData)(__Vtask_s__251__na4_v), __Vtask_s__251__b0, (IData)(__Vtask_s__251__hb), __Vtask_s__251__ps, (IData)(__Vtask_s__251__pl), __Vtask_s__251__fc, (IData)(__Vtask_s__251__sf));
                    }
                    __Vlabel9: ;
                }
                __Vtask_fault_order__253__t[0U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[0U];
                __Vtask_fault_order__253__t[1U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[1U];
                __Vtask_fault_order__253__t[2U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[2U];
                __Vtask_fault_order__253__t[3U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[3U];
                __Vtask_fault_order__253__t[4U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[4U];
                __Vtask_fault_order__253__t[5U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[5U];
                __Vtask_fault_order__253__t[6U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[6U];
                __Vtask_fault_order__253__t[7U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[7U];
                __Vtask_fault_order__253__t[8U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[8U];
                __Vtask_fault_order__253__t[9U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[9U];
                __Vtask_fault_order__253__t[10U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[10U];
                __Vtask_fault_order__253__t[11U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[11U];
                __Vtask_fault_order__253__t[12U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[12U];
                __Vtask_fault_order__253__t[13U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[13U];
                __Vtask_fault_order__253__t[14U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[14U];
                __Vtask_fault_order__253__t[15U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[15U];
                __Vtask_fault_order__253__t[16U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[16U];
                __Vtask_fault_order__253__t[17U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U];
                __Vtask_fault_order__253__t[18U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[18U];
                __Vtask_fault_order__253__t[19U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[19U];
                __Vtask_fault_order__253__t[20U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[20U];
                __Vtask_fault_order__253__t[21U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U];
                __Vtask_fault_order__253__mis = 0U;
                __Vtask_fault_order__253__page = 0U;
                __Vtask_fault_order__253__acc = 0U;
                __Vtask_fault_order__253__pmpd = 0U;
                __Vtask_fault_order__253__mmapd = 0U;
                __Vtask_fault_order__253__sf = 0;
                __Vtask_fault_order__253__hook = 0;
                __Vtask_fault_order__253__sz = 0U;
                __Vfunc_mem_size_log2__254__m = (0x000001ffU 
                                                 & (__Vtask_fault_order__253__t[13U] 
                                                    >> 0x00000014U));
                __Vfunc_mem_size_log2__254__Vfuncout = 0U;
                __Vfunc_mem_size_log2__254__Vfuncout 
                    = ((0x00000100U & (IData)(__Vfunc_mem_size_log2__254__m))
                        ? 3U : ((0x00000080U & (IData)(__Vfunc_mem_size_log2__254__m))
                                 ? 3U : ((0x00000040U 
                                          & (IData)(__Vfunc_mem_size_log2__254__m))
                                          ? ((0x00000020U 
                                              & (IData)(__Vfunc_mem_size_log2__254__m))
                                              ? ((0x00000010U 
                                                  & (IData)(__Vfunc_mem_size_log2__254__m))
                                                  ? 3U
                                                  : 
                                                 ((8U 
                                                   & (IData)(__Vfunc_mem_size_log2__254__m))
                                                   ? 3U
                                                   : 
                                                  ((4U 
                                                    & (IData)(__Vfunc_mem_size_log2__254__m))
                                                    ? 
                                                   ((2U 
                                                     & (IData)(__Vfunc_mem_size_log2__254__m))
                                                     ? 3U
                                                     : 2U)
                                                    : 3U)))
                                              : ((0x00000010U 
                                                  & (IData)(__Vfunc_mem_size_log2__254__m))
                                                  ? 
                                                 ((8U 
                                                   & (IData)(__Vfunc_mem_size_log2__254__m))
                                                   ? 
                                                  ((4U 
                                                    & (IData)(__Vfunc_mem_size_log2__254__m))
                                                    ? 3U
                                                    : 
                                                   ((2U 
                                                     & (IData)(__Vfunc_mem_size_log2__254__m))
                                                     ? 3U
                                                     : 
                                                    ((1U 
                                                      & (IData)(__Vfunc_mem_size_log2__254__m))
                                                      ? 3U
                                                      : 2U)))
                                                   : 2U)
                                                  : 
                                                 ((8U 
                                                   & (IData)(__Vfunc_mem_size_log2__254__m))
                                                   ? 
                                                  ((4U 
                                                    & (IData)(__Vfunc_mem_size_log2__254__m))
                                                    ? 
                                                   ((2U 
                                                     & (IData)(__Vfunc_mem_size_log2__254__m))
                                                     ? 2U
                                                     : 3U)
                                                    : 3U)
                                                   : 3U)))
                                          : ((0x00000020U 
                                              & (IData)(__Vfunc_mem_size_log2__254__m))
                                              ? 3U : 
                                             ((0x00000010U 
                                               & (IData)(__Vfunc_mem_size_log2__254__m))
                                               ? ((8U 
                                                   & (IData)(__Vfunc_mem_size_log2__254__m))
                                                   ? 3U
                                                   : 
                                                  ((4U 
                                                    & (IData)(__Vfunc_mem_size_log2__254__m))
                                                    ? 
                                                   ((2U 
                                                     & (IData)(__Vfunc_mem_size_log2__254__m))
                                                     ? 3U
                                                     : 
                                                    ((1U 
                                                      & (IData)(__Vfunc_mem_size_log2__254__m))
                                                      ? 3U
                                                      : 2U))
                                                    : 
                                                   ((2U 
                                                     & (IData)(__Vfunc_mem_size_log2__254__m))
                                                     ? 
                                                    ((1U 
                                                      & (IData)(__Vfunc_mem_size_log2__254__m))
                                                      ? 1U
                                                      : 0U)
                                                     : 
                                                    ((1U 
                                                      & (IData)(__Vfunc_mem_size_log2__254__m))
                                                      ? 2U
                                                      : 1U))))
                                               : ((8U 
                                                   & (IData)(__Vfunc_mem_size_log2__254__m))
                                                   ? 
                                                  ((4U 
                                                    & (IData)(__Vfunc_mem_size_log2__254__m))
                                                    ? 
                                                   ((2U 
                                                     & (IData)(__Vfunc_mem_size_log2__254__m))
                                                     ? 
                                                    ((1U 
                                                      & (IData)(__Vfunc_mem_size_log2__254__m))
                                                      ? 0U
                                                      : 3U)
                                                     : 
                                                    ((1U 
                                                      & (IData)(__Vfunc_mem_size_log2__254__m))
                                                      ? 2U
                                                      : 1U))
                                                    : 
                                                   ((2U 
                                                     & (IData)(__Vfunc_mem_size_log2__254__m))
                                                     ? 
                                                    ((1U 
                                                      & (IData)(__Vfunc_mem_size_log2__254__m))
                                                      ? 0U
                                                      : 3U)
                                                     : 3U))
                                                   : 3U))))));
                __Vtask_fault_order__253____VlefCall_0__mem_size_log2 
                    = __Vfunc_mem_size_log2__254__Vfuncout;
                __Vtask_fault_order__253__sz = VL_SHIFTL_III(32,32,32, (IData)(1U), __Vtask_fault_order__253____VlefCall_0__mem_size_log2);
                __Vtask_fault_order__253__hook = ((0ULL 
                                                   == 
                                                   (((QData)((IData)(__Vtask_fault_order__253__t[16U])) 
                                                     << 0x00000021U) 
                                                    | (((QData)((IData)(__Vtask_fault_order__253__t[15U])) 
                                                        << 1U) 
                                                       | ((QData)((IData)(__Vtask_fault_order__253__t[14U])) 
                                                          >> 0x0000001fU))))
                                                   ? (IData)(vlSymsp->TOP__cva6_cov_pkg.__PVT__tb_fault_setup_mask)
                                                   : 0U);
                __Vtask_fault_order__253__mis = (1U 
                                                 & (((__Vtask_fault_order__253__t[12U] 
                                                      >> 0x00000011U) 
                                                     & (0ULL 
                                                        != 
                                                        ((((QData)((IData)(__Vtask_fault_order__253__t[6U])) 
                                                           << 0x0000002fU) 
                                                          | (((QData)((IData)(__Vtask_fault_order__253__t[5U])) 
                                                              << 0x0000000fU) 
                                                             | ((QData)((IData)(__Vtask_fault_order__253__t[4U])) 
                                                                >> 0x00000011U))) 
                                                         & ((QData)((IData)(__Vtask_fault_order__253__sz)) 
                                                            - 1ULL)))) 
                                                    | (IData)(__Vtask_fault_order__253__hook)));
                __Vtask_fault_order__253__page = (1U 
                                                  & ((IData)(__Vtask_fault_order__253__hook) 
                                                     >> 1U));
                __Vtask_fault_order__253__pmpd = (1U 
                                                  & ((IData)(__Vtask_fault_order__253__hook) 
                                                     >> 3U));
                __Vtask_fault_order__253__mmapd = (1U 
                                                   & ((IData)(__Vtask_fault_order__253__hook) 
                                                      >> 4U));
                __Vtask_fault_order__253__acc = (1U 
                                                 & ((((IData)(__Vtask_fault_order__253__hook) 
                                                      >> 2U) 
                                                     | (IData)(__Vtask_fault_order__253__pmpd)) 
                                                    | (IData)(__Vtask_fault_order__253__mmapd)));
                __Vtemp_16 = VL_MATCHMASKED_Q(64, (
                                                   ((QData)((IData)(__Vtask_fault_order__253__t[21U])) 
                                                    << 0x0000002fU) 
                                                   | (((QData)((IData)(__Vtask_fault_order__253__t[20U])) 
                                                       << 0x0000000fU) 
                                                      | ((QData)((IData)(__Vtask_fault_order__253__t[19U])) 
                                                         >> 0x00000011U))), Variane_testharness__ConstPool__CONST_hb40ea03a_0);
                __Vtask_fault_order__253__sf = Variane_testharness__ConstPool__TABLE_h4207e6fa_0
                    [__Vtemp_16];
                if ((((IData)(__Vtask_fault_order__253__mis) 
                      & (IData)(__Vtask_fault_order__253__page)) 
                     & (0U == (IData)(__Vtask_fault_order__253__sf)))) {
                    __Vtask_s__255__sf = __Vtask_fault_order__253__sf;
                    __Vtask_s__255__fc = 0U;
                    __Vtask_s__255__pl = 5U;
                    __Vtask_s__255__ps = 0x0cU;
                    __Vtask_s__255__hb = 2U;
                    __Vtask_s__255__b0 = 3U;
                    __Vtask_s__255__na4_v = 0U;
                    __Vtask_s__255__na4 = 0U;
                    __Vtask_s__255__nsz_v = 0U;
                    __Vtask_s__255__nsz = 0U;
                    __Vtask_s__255__mode_v = 0U;
                    __Vtask_s__255__mode = 0U;
                    __Vtask_s__255__ar_v = 0U;
                    __Vtask_s__255__ar = 0U;
                    __Vtask_s__255__cfg_v = 0U;
                    __Vtask_s__255__cfgr = 0U;
                    __Vtask_s__255__ent_v = 0U;
                    __Vtask_s__255__ent = 0U;
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__255__ent, (IData)(__Vtask_s__255__ent_v), __Vtask_s__255__cfgr, (IData)(__Vtask_s__255__cfg_v), __Vtask_s__255__ar, (IData)(__Vtask_s__255__ar_v), __Vtask_s__255__mode, (IData)(__Vtask_s__255__mode_v), __Vtask_s__255__nsz, (IData)(__Vtask_s__255__nsz_v), __Vtask_s__255__na4, (IData)(__Vtask_s__255__na4_v), __Vtask_s__255__b0, (IData)(__Vtask_s__255__hb), __Vtask_s__255__ps, (IData)(__Vtask_s__255__pl), __Vtask_s__255__fc, (IData)(__Vtask_s__255__sf));
                }
                if ((((IData)(__Vtask_fault_order__253__page) 
                      & (IData)(__Vtask_fault_order__253__acc)) 
                     & (1U == (IData)(__Vtask_fault_order__253__sf)))) {
                    __Vtask_s__257__sf = __Vtask_fault_order__253__sf;
                    __Vtask_s__257__fc = 1U;
                    __Vtask_s__257__pl = 5U;
                    __Vtask_s__257__ps = 0x0cU;
                    __Vtask_s__257__hb = 2U;
                    __Vtask_s__257__b0 = 3U;
                    __Vtask_s__257__na4_v = 0U;
                    __Vtask_s__257__na4 = 0U;
                    __Vtask_s__257__nsz_v = 0U;
                    __Vtask_s__257__nsz = 0U;
                    __Vtask_s__257__mode_v = 0U;
                    __Vtask_s__257__mode = 0U;
                    __Vtask_s__257__ar_v = 0U;
                    __Vtask_s__257__ar = 0U;
                    __Vtask_s__257__cfg_v = 0U;
                    __Vtask_s__257__cfgr = 0U;
                    __Vtask_s__257__ent_v = 0U;
                    __Vtask_s__257__ent = 0U;
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__257__ent, (IData)(__Vtask_s__257__ent_v), __Vtask_s__257__cfgr, (IData)(__Vtask_s__257__cfg_v), __Vtask_s__257__ar, (IData)(__Vtask_s__257__ar_v), __Vtask_s__257__mode, (IData)(__Vtask_s__257__mode_v), __Vtask_s__257__nsz, (IData)(__Vtask_s__257__nsz_v), __Vtask_s__257__na4, (IData)(__Vtask_s__257__na4_v), __Vtask_s__257__b0, (IData)(__Vtask_s__257__hb), __Vtask_s__257__ps, (IData)(__Vtask_s__257__pl), __Vtask_s__257__fc, (IData)(__Vtask_s__257__sf));
                }
                if ((((IData)(__Vtask_fault_order__253__mis) 
                      & (IData)(__Vtask_fault_order__253__acc)) 
                     & (0U == (IData)(__Vtask_fault_order__253__sf)))) {
                    __Vtask_s__259__sf = __Vtask_fault_order__253__sf;
                    __Vtask_s__259__fc = 2U;
                    __Vtask_s__259__pl = 5U;
                    __Vtask_s__259__ps = 0x0cU;
                    __Vtask_s__259__hb = 2U;
                    __Vtask_s__259__b0 = 3U;
                    __Vtask_s__259__na4_v = 0U;
                    __Vtask_s__259__na4 = 0U;
                    __Vtask_s__259__nsz_v = 0U;
                    __Vtask_s__259__nsz = 0U;
                    __Vtask_s__259__mode_v = 0U;
                    __Vtask_s__259__mode = 0U;
                    __Vtask_s__259__ar_v = 0U;
                    __Vtask_s__259__ar = 0U;
                    __Vtask_s__259__cfg_v = 0U;
                    __Vtask_s__259__cfgr = 0U;
                    __Vtask_s__259__ent_v = 0U;
                    __Vtask_s__259__ent = 0U;
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__259__ent, (IData)(__Vtask_s__259__ent_v), __Vtask_s__259__cfgr, (IData)(__Vtask_s__259__cfg_v), __Vtask_s__259__ar, (IData)(__Vtask_s__259__ar_v), __Vtask_s__259__mode, (IData)(__Vtask_s__259__mode_v), __Vtask_s__259__nsz, (IData)(__Vtask_s__259__nsz_v), __Vtask_s__259__na4, (IData)(__Vtask_s__259__na4_v), __Vtask_s__259__b0, (IData)(__Vtask_s__259__hb), __Vtask_s__259__ps, (IData)(__Vtask_s__259__pl), __Vtask_s__259__fc, (IData)(__Vtask_s__259__sf));
                }
                if ((((IData)(__Vtask_fault_order__253__pmpd) 
                      & (IData)(__Vtask_fault_order__253__mmapd)) 
                     & (2U == (IData)(__Vtask_fault_order__253__sf)))) {
                    __Vtask_s__261__sf = __Vtask_fault_order__253__sf;
                    __Vtask_s__261__fc = 3U;
                    __Vtask_s__261__pl = 5U;
                    __Vtask_s__261__ps = 0x0cU;
                    __Vtask_s__261__hb = 2U;
                    __Vtask_s__261__b0 = 3U;
                    __Vtask_s__261__na4_v = 0U;
                    __Vtask_s__261__na4 = 0U;
                    __Vtask_s__261__nsz_v = 0U;
                    __Vtask_s__261__nsz = 0U;
                    __Vtask_s__261__mode_v = 0U;
                    __Vtask_s__261__mode = 0U;
                    __Vtask_s__261__ar_v = 0U;
                    __Vtask_s__261__ar = 0U;
                    __Vtask_s__261__cfg_v = 0U;
                    __Vtask_s__261__cfgr = 0U;
                    __Vtask_s__261__ent_v = 0U;
                    __Vtask_s__261__ent = 0U;
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_pmp_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/pmp_cov.sv", 106)->__VnoInFunc_sample(vlSymsp, __Vtask_s__261__ent, (IData)(__Vtask_s__261__ent_v), __Vtask_s__261__cfgr, (IData)(__Vtask_s__261__cfg_v), __Vtask_s__261__ar, (IData)(__Vtask_s__261__ar_v), __Vtask_s__261__mode, (IData)(__Vtask_s__261__mode_v), __Vtask_s__261__nsz, (IData)(__Vtask_s__261__nsz_v), __Vtask_s__261__na4, (IData)(__Vtask_s__261__na4_v), __Vtask_s__261__b0, (IData)(__Vtask_s__261__hb), __Vtask_s__261__ps, (IData)(__Vtask_s__261__pl), __Vtask_s__261__fc, (IData)(__Vtask_s__261__sf));
                }
            }
        }
    } else {
        vlSelfRef.__PVT__wr_cfg_v = 0U;
        vlSelfRef.__PVT__wr_addr_v = 0U;
        vlSelfRef.__PVT__rb_v = 0U;
    }
}
