// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

extern const VlWide<64>/*2047:0*/ Variane_testharness__ConstPool__CONST_hfec1e1ad_0;

void Variane_testharness_exception_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_exception_cov__0(Variane_testharness_exception_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_exception_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_exception_cov__0\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    IData/*31:0*/ __Vincrement1;
    __Vincrement1 = 0;
    SData/*8:0*/ __Vfunc_is_mem__3__m;
    __Vfunc_is_mem__3__m = 0;
    CData/*0:0*/ __Vfunc_is_mem__3____VlefCall_3__is_amo_rmw;
    __Vfunc_is_mem__3____VlefCall_3__is_amo_rmw = 0;
    CData/*0:0*/ __Vfunc_is_mem__3____VlefCall_2__is_sc;
    __Vfunc_is_mem__3____VlefCall_2__is_sc = 0;
    CData/*0:0*/ __Vfunc_is_mem__3____VlefCall_1__is_any_store;
    __Vfunc_is_mem__3____VlefCall_1__is_any_store = 0;
    CData/*0:0*/ __Vfunc_is_mem__3____VlefCall_0__is_any_load;
    __Vfunc_is_mem__3____VlefCall_0__is_any_load = 0;
    CData/*0:0*/ __Vfunc_is_any_load__4__Vfuncout;
    __Vfunc_is_any_load__4__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_any_load__4__m;
    __Vfunc_is_any_load__4__m = 0;
    CData/*0:0*/ __Vfunc_is_any_load__4____VlefCall_2__is_lr;
    __Vfunc_is_any_load__4____VlefCall_2__is_lr = 0;
    CData/*0:0*/ __Vfunc_is_any_load__4____VlefCall_1__is_fp_load;
    __Vfunc_is_any_load__4____VlefCall_1__is_fp_load = 0;
    CData/*0:0*/ __Vfunc_is_any_load__4____VlefCall_0__is_load_mn;
    __Vfunc_is_any_load__4____VlefCall_0__is_load_mn = 0;
    CData/*0:0*/ __Vfunc_is_load_mn__5__Vfuncout;
    __Vfunc_is_load_mn__5__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_load_mn__5__m;
    __Vfunc_is_load_mn__5__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_load__6__Vfuncout;
    __Vfunc_is_fp_load__6__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_load__6__m;
    __Vfunc_is_fp_load__6__m = 0;
    CData/*0:0*/ __Vfunc_is_lr__7__Vfuncout;
    __Vfunc_is_lr__7__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_lr__7__m;
    __Vfunc_is_lr__7__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__8__Vfuncout;
    __Vfunc_is_any_store__8__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_any_store__8__m;
    __Vfunc_is_any_store__8__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__8____VlefCall_1__is_fp_store;
    __Vfunc_is_any_store__8____VlefCall_1__is_fp_store = 0;
    CData/*0:0*/ __Vfunc_is_any_store__8____VlefCall_0__is_store_mn;
    __Vfunc_is_any_store__8____VlefCall_0__is_store_mn = 0;
    CData/*0:0*/ __Vfunc_is_store_mn__9__Vfuncout;
    __Vfunc_is_store_mn__9__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_store_mn__9__m;
    __Vfunc_is_store_mn__9__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_store__10__Vfuncout;
    __Vfunc_is_fp_store__10__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_store__10__m;
    __Vfunc_is_fp_store__10__m = 0;
    CData/*0:0*/ __Vfunc_is_sc__11__Vfuncout;
    __Vfunc_is_sc__11__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_sc__11__m;
    __Vfunc_is_sc__11__m = 0;
    CData/*0:0*/ __Vfunc_is_amo_rmw__12__Vfuncout;
    __Vfunc_is_amo_rmw__12__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_amo_rmw__12__m;
    __Vfunc_is_amo_rmw__12__m = 0;
    SData/*8:0*/ __Vfunc_is_atomic__13__m;
    __Vfunc_is_atomic__13__m = 0;
    CData/*0:0*/ __Vfunc_is_atomic__13____VlefCall_2__is_amo_rmw;
    __Vfunc_is_atomic__13____VlefCall_2__is_amo_rmw = 0;
    CData/*0:0*/ __Vfunc_is_atomic__13____VlefCall_1__is_sc;
    __Vfunc_is_atomic__13____VlefCall_1__is_sc = 0;
    CData/*0:0*/ __Vfunc_is_atomic__13____VlefCall_0__is_lr;
    __Vfunc_is_atomic__13____VlefCall_0__is_lr = 0;
    CData/*0:0*/ __Vfunc_is_lr__14__Vfuncout;
    __Vfunc_is_lr__14__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_lr__14__m;
    __Vfunc_is_lr__14__m = 0;
    CData/*0:0*/ __Vfunc_is_sc__15__Vfuncout;
    __Vfunc_is_sc__15__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_sc__15__m;
    __Vfunc_is_sc__15__m = 0;
    CData/*0:0*/ __Vfunc_is_amo_rmw__16__Vfuncout;
    __Vfunc_is_amo_rmw__16__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_amo_rmw__16__m;
    __Vfunc_is_amo_rmw__16__m = 0;
    IData/*31:0*/ __Vtask_dev_note__17__d;
    __Vtask_dev_note__17__d = 0;
    IData/*31:0*/ __Vtask_dev_note__18__d;
    __Vtask_dev_note__18__d = 0;
    IData/*31:0*/ __Vtask_dev_note__19__d;
    __Vtask_dev_note__19__d = 0;
    CData/*5:0*/ __Vtask_s__20__icause;
    __Vtask_s__20__icause = 0;
    CData/*0:0*/ __Vtask_s__20__ie_v;
    __Vtask_s__20__ie_v = 0;
    CData/*2:0*/ __Vtask_s__20__le;
    __Vtask_s__20__le = 0;
    CData/*3:0*/ __Vtask_s__20__se;
    __Vtask_s__20__se = 0;
    CData/*0:0*/ __Vtask_s__20__sidefx;
    __Vtask_s__20__sidefx = 0;
    CData/*1:0*/ __Vtask_s__20__esrc;
    __Vtask_s__20__esrc = 0;
    CData/*5:0*/ __Vtask_s__20__ecause;
    __Vtask_s__20__ecause = 0;
    CData/*1:0*/ __Vtask_s__20__etgt;
    __Vtask_s__20__etgt = 0;
    CData/*0:0*/ __Vtask_s__20__ec_v;
    __Vtask_s__20__ec_v = 0;
    CData/*2:0*/ __Vtask_s__20__tc;
    __Vtask_s__20__tc = 0;
    CData/*2:0*/ __Vtask_s__20__pr;
    __Vtask_s__20__pr = 0;
    CData/*5:0*/ __Vtask_s__22__icause;
    __Vtask_s__22__icause = 0;
    CData/*0:0*/ __Vtask_s__22__ie_v;
    __Vtask_s__22__ie_v = 0;
    CData/*2:0*/ __Vtask_s__22__le;
    __Vtask_s__22__le = 0;
    CData/*3:0*/ __Vtask_s__22__se;
    __Vtask_s__22__se = 0;
    CData/*0:0*/ __Vtask_s__22__sidefx;
    __Vtask_s__22__sidefx = 0;
    CData/*1:0*/ __Vtask_s__22__esrc;
    __Vtask_s__22__esrc = 0;
    CData/*5:0*/ __Vtask_s__22__ecause;
    __Vtask_s__22__ecause = 0;
    CData/*1:0*/ __Vtask_s__22__etgt;
    __Vtask_s__22__etgt = 0;
    CData/*0:0*/ __Vtask_s__22__ec_v;
    __Vtask_s__22__ec_v = 0;
    CData/*2:0*/ __Vtask_s__22__tc;
    __Vtask_s__22__tc = 0;
    CData/*2:0*/ __Vtask_s__22__pr;
    __Vtask_s__22__pr = 0;
    CData/*5:0*/ __Vtask_s__24__icause;
    __Vtask_s__24__icause = 0;
    CData/*0:0*/ __Vtask_s__24__ie_v;
    __Vtask_s__24__ie_v = 0;
    CData/*2:0*/ __Vtask_s__24__le;
    __Vtask_s__24__le = 0;
    CData/*3:0*/ __Vtask_s__24__se;
    __Vtask_s__24__se = 0;
    CData/*0:0*/ __Vtask_s__24__sidefx;
    __Vtask_s__24__sidefx = 0;
    CData/*1:0*/ __Vtask_s__24__esrc;
    __Vtask_s__24__esrc = 0;
    CData/*5:0*/ __Vtask_s__24__ecause;
    __Vtask_s__24__ecause = 0;
    CData/*1:0*/ __Vtask_s__24__etgt;
    __Vtask_s__24__etgt = 0;
    CData/*0:0*/ __Vtask_s__24__ec_v;
    __Vtask_s__24__ec_v = 0;
    CData/*2:0*/ __Vtask_s__24__tc;
    __Vtask_s__24__tc = 0;
    CData/*2:0*/ __Vtask_s__24__pr;
    __Vtask_s__24__pr = 0;
    SData/*8:0*/ __Vfunc_is_lr__26__m;
    __Vfunc_is_lr__26__m = 0;
    SData/*8:0*/ __Vfunc_is_load_mn__27__m;
    __Vfunc_is_load_mn__27__m = 0;
    SData/*8:0*/ __Vfunc_is_fp_load__28__m;
    __Vfunc_is_fp_load__28__m = 0;
    SData/*8:0*/ __Vfunc_is_lr__29__m;
    __Vfunc_is_lr__29__m = 0;
    IData/*31:0*/ __Vtask_dev_note__30__d;
    __Vtask_dev_note__30__d = 0;
    CData/*5:0*/ __Vtask_s__31__icause;
    __Vtask_s__31__icause = 0;
    CData/*0:0*/ __Vtask_s__31__ie_v;
    __Vtask_s__31__ie_v = 0;
    CData/*2:0*/ __Vtask_s__31__le;
    __Vtask_s__31__le = 0;
    CData/*3:0*/ __Vtask_s__31__se;
    __Vtask_s__31__se = 0;
    CData/*0:0*/ __Vtask_s__31__sidefx;
    __Vtask_s__31__sidefx = 0;
    CData/*1:0*/ __Vtask_s__31__esrc;
    __Vtask_s__31__esrc = 0;
    CData/*5:0*/ __Vtask_s__31__ecause;
    __Vtask_s__31__ecause = 0;
    CData/*1:0*/ __Vtask_s__31__etgt;
    __Vtask_s__31__etgt = 0;
    CData/*0:0*/ __Vtask_s__31__ec_v;
    __Vtask_s__31__ec_v = 0;
    CData/*2:0*/ __Vtask_s__31__tc;
    __Vtask_s__31__tc = 0;
    CData/*2:0*/ __Vtask_s__31__pr;
    __Vtask_s__31__pr = 0;
    SData/*8:0*/ __Vfunc_is_any_store__33__m;
    __Vfunc_is_any_store__33__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__33____VlefCall_1__is_fp_store;
    __Vfunc_is_any_store__33____VlefCall_1__is_fp_store = 0;
    CData/*0:0*/ __Vfunc_is_any_store__33____VlefCall_0__is_store_mn;
    __Vfunc_is_any_store__33____VlefCall_0__is_store_mn = 0;
    CData/*0:0*/ __Vfunc_is_store_mn__34__Vfuncout;
    __Vfunc_is_store_mn__34__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_store_mn__34__m;
    __Vfunc_is_store_mn__34__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_store__35__Vfuncout;
    __Vfunc_is_fp_store__35__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_store__35__m;
    __Vfunc_is_fp_store__35__m = 0;
    SData/*8:0*/ __Vfunc_is_sc__36__m;
    __Vfunc_is_sc__36__m = 0;
    SData/*8:0*/ __Vfunc_is_amo_rmw__37__m;
    __Vfunc_is_amo_rmw__37__m = 0;
    SData/*8:0*/ __Vfunc_is_any_store__38__m;
    __Vfunc_is_any_store__38__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__38____VlefCall_1__is_fp_store;
    __Vfunc_is_any_store__38____VlefCall_1__is_fp_store = 0;
    CData/*0:0*/ __Vfunc_is_any_store__38____VlefCall_0__is_store_mn;
    __Vfunc_is_any_store__38____VlefCall_0__is_store_mn = 0;
    CData/*0:0*/ __Vfunc_is_store_mn__39__Vfuncout;
    __Vfunc_is_store_mn__39__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_store_mn__39__m;
    __Vfunc_is_store_mn__39__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_store__40__Vfuncout;
    __Vfunc_is_fp_store__40__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_store__40__m;
    __Vfunc_is_fp_store__40__m = 0;
    SData/*8:0*/ __Vfunc_is_sc__41__m;
    __Vfunc_is_sc__41__m = 0;
    CData/*5:0*/ __Vtask_s__42__icause;
    __Vtask_s__42__icause = 0;
    CData/*0:0*/ __Vtask_s__42__ie_v;
    __Vtask_s__42__ie_v = 0;
    CData/*2:0*/ __Vtask_s__42__le;
    __Vtask_s__42__le = 0;
    CData/*3:0*/ __Vtask_s__42__se;
    __Vtask_s__42__se = 0;
    CData/*0:0*/ __Vtask_s__42__sidefx;
    __Vtask_s__42__sidefx = 0;
    CData/*1:0*/ __Vtask_s__42__esrc;
    __Vtask_s__42__esrc = 0;
    CData/*5:0*/ __Vtask_s__42__ecause;
    __Vtask_s__42__ecause = 0;
    CData/*1:0*/ __Vtask_s__42__etgt;
    __Vtask_s__42__etgt = 0;
    CData/*0:0*/ __Vtask_s__42__ec_v;
    __Vtask_s__42__ec_v = 0;
    CData/*2:0*/ __Vtask_s__42__tc;
    __Vtask_s__42__tc = 0;
    CData/*2:0*/ __Vtask_s__42__pr;
    __Vtask_s__42__pr = 0;
    SData/*8:0*/ __Vfunc_is_atomic__44__m;
    __Vfunc_is_atomic__44__m = 0;
    CData/*0:0*/ __Vfunc_is_atomic__44____VlefCall_2__is_amo_rmw;
    __Vfunc_is_atomic__44____VlefCall_2__is_amo_rmw = 0;
    CData/*0:0*/ __Vfunc_is_atomic__44____VlefCall_1__is_sc;
    __Vfunc_is_atomic__44____VlefCall_1__is_sc = 0;
    CData/*0:0*/ __Vfunc_is_atomic__44____VlefCall_0__is_lr;
    __Vfunc_is_atomic__44____VlefCall_0__is_lr = 0;
    CData/*0:0*/ __Vfunc_is_lr__45__Vfuncout;
    __Vfunc_is_lr__45__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_lr__45__m;
    __Vfunc_is_lr__45__m = 0;
    CData/*0:0*/ __Vfunc_is_sc__46__Vfuncout;
    __Vfunc_is_sc__46__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_sc__46__m;
    __Vfunc_is_sc__46__m = 0;
    CData/*0:0*/ __Vfunc_is_amo_rmw__47__Vfuncout;
    __Vfunc_is_amo_rmw__47__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_amo_rmw__47__m;
    __Vfunc_is_amo_rmw__47__m = 0;
    SData/*8:0*/ __Vfunc_mem_size_log2__48__m;
    __Vfunc_mem_size_log2__48__m = 0;
    SData/*8:0*/ __Vfunc_is_mem__49__m;
    __Vfunc_is_mem__49__m = 0;
    CData/*0:0*/ __Vfunc_is_mem__49____VlefCall_3__is_amo_rmw;
    __Vfunc_is_mem__49____VlefCall_3__is_amo_rmw = 0;
    CData/*0:0*/ __Vfunc_is_mem__49____VlefCall_2__is_sc;
    __Vfunc_is_mem__49____VlefCall_2__is_sc = 0;
    CData/*0:0*/ __Vfunc_is_mem__49____VlefCall_1__is_any_store;
    __Vfunc_is_mem__49____VlefCall_1__is_any_store = 0;
    CData/*0:0*/ __Vfunc_is_mem__49____VlefCall_0__is_any_load;
    __Vfunc_is_mem__49____VlefCall_0__is_any_load = 0;
    CData/*0:0*/ __Vfunc_is_any_load__50__Vfuncout;
    __Vfunc_is_any_load__50__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_any_load__50__m;
    __Vfunc_is_any_load__50__m = 0;
    CData/*0:0*/ __Vfunc_is_any_load__50____VlefCall_2__is_lr;
    __Vfunc_is_any_load__50____VlefCall_2__is_lr = 0;
    CData/*0:0*/ __Vfunc_is_any_load__50____VlefCall_1__is_fp_load;
    __Vfunc_is_any_load__50____VlefCall_1__is_fp_load = 0;
    CData/*0:0*/ __Vfunc_is_any_load__50____VlefCall_0__is_load_mn;
    __Vfunc_is_any_load__50____VlefCall_0__is_load_mn = 0;
    CData/*0:0*/ __Vfunc_is_load_mn__51__Vfuncout;
    __Vfunc_is_load_mn__51__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_load_mn__51__m;
    __Vfunc_is_load_mn__51__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_load__52__Vfuncout;
    __Vfunc_is_fp_load__52__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_load__52__m;
    __Vfunc_is_fp_load__52__m = 0;
    CData/*0:0*/ __Vfunc_is_lr__53__Vfuncout;
    __Vfunc_is_lr__53__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_lr__53__m;
    __Vfunc_is_lr__53__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__54__Vfuncout;
    __Vfunc_is_any_store__54__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_any_store__54__m;
    __Vfunc_is_any_store__54__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__54____VlefCall_1__is_fp_store;
    __Vfunc_is_any_store__54____VlefCall_1__is_fp_store = 0;
    CData/*0:0*/ __Vfunc_is_any_store__54____VlefCall_0__is_store_mn;
    __Vfunc_is_any_store__54____VlefCall_0__is_store_mn = 0;
    CData/*0:0*/ __Vfunc_is_store_mn__55__Vfuncout;
    __Vfunc_is_store_mn__55__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_store_mn__55__m;
    __Vfunc_is_store_mn__55__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_store__56__Vfuncout;
    __Vfunc_is_fp_store__56__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_store__56__m;
    __Vfunc_is_fp_store__56__m = 0;
    CData/*0:0*/ __Vfunc_is_sc__57__Vfuncout;
    __Vfunc_is_sc__57__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_sc__57__m;
    __Vfunc_is_sc__57__m = 0;
    CData/*0:0*/ __Vfunc_is_amo_rmw__58__Vfuncout;
    __Vfunc_is_amo_rmw__58__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_amo_rmw__58__m;
    __Vfunc_is_amo_rmw__58__m = 0;
    SData/*8:0*/ __Vfunc_is_mem__59__m;
    __Vfunc_is_mem__59__m = 0;
    CData/*0:0*/ __Vfunc_is_mem__59____VlefCall_3__is_amo_rmw;
    __Vfunc_is_mem__59____VlefCall_3__is_amo_rmw = 0;
    CData/*0:0*/ __Vfunc_is_mem__59____VlefCall_2__is_sc;
    __Vfunc_is_mem__59____VlefCall_2__is_sc = 0;
    CData/*0:0*/ __Vfunc_is_mem__59____VlefCall_1__is_any_store;
    __Vfunc_is_mem__59____VlefCall_1__is_any_store = 0;
    CData/*0:0*/ __Vfunc_is_mem__59____VlefCall_0__is_any_load;
    __Vfunc_is_mem__59____VlefCall_0__is_any_load = 0;
    CData/*0:0*/ __Vfunc_is_any_load__60__Vfuncout;
    __Vfunc_is_any_load__60__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_any_load__60__m;
    __Vfunc_is_any_load__60__m = 0;
    CData/*0:0*/ __Vfunc_is_any_load__60____VlefCall_2__is_lr;
    __Vfunc_is_any_load__60____VlefCall_2__is_lr = 0;
    CData/*0:0*/ __Vfunc_is_any_load__60____VlefCall_1__is_fp_load;
    __Vfunc_is_any_load__60____VlefCall_1__is_fp_load = 0;
    CData/*0:0*/ __Vfunc_is_any_load__60____VlefCall_0__is_load_mn;
    __Vfunc_is_any_load__60____VlefCall_0__is_load_mn = 0;
    CData/*0:0*/ __Vfunc_is_load_mn__61__Vfuncout;
    __Vfunc_is_load_mn__61__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_load_mn__61__m;
    __Vfunc_is_load_mn__61__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_load__62__Vfuncout;
    __Vfunc_is_fp_load__62__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_load__62__m;
    __Vfunc_is_fp_load__62__m = 0;
    CData/*0:0*/ __Vfunc_is_lr__63__Vfuncout;
    __Vfunc_is_lr__63__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_lr__63__m;
    __Vfunc_is_lr__63__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__64__Vfuncout;
    __Vfunc_is_any_store__64__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_any_store__64__m;
    __Vfunc_is_any_store__64__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__64____VlefCall_1__is_fp_store;
    __Vfunc_is_any_store__64____VlefCall_1__is_fp_store = 0;
    CData/*0:0*/ __Vfunc_is_any_store__64____VlefCall_0__is_store_mn;
    __Vfunc_is_any_store__64____VlefCall_0__is_store_mn = 0;
    CData/*0:0*/ __Vfunc_is_store_mn__65__Vfuncout;
    __Vfunc_is_store_mn__65__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_store_mn__65__m;
    __Vfunc_is_store_mn__65__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_store__66__Vfuncout;
    __Vfunc_is_fp_store__66__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_store__66__m;
    __Vfunc_is_fp_store__66__m = 0;
    CData/*0:0*/ __Vfunc_is_sc__67__Vfuncout;
    __Vfunc_is_sc__67__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_sc__67__m;
    __Vfunc_is_sc__67__m = 0;
    CData/*0:0*/ __Vfunc_is_amo_rmw__68__Vfuncout;
    __Vfunc_is_amo_rmw__68__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_amo_rmw__68__m;
    __Vfunc_is_amo_rmw__68__m = 0;
    SData/*8:0*/ __Vfunc_is_mem__69__m;
    __Vfunc_is_mem__69__m = 0;
    CData/*0:0*/ __Vfunc_is_mem__69____VlefCall_3__is_amo_rmw;
    __Vfunc_is_mem__69____VlefCall_3__is_amo_rmw = 0;
    CData/*0:0*/ __Vfunc_is_mem__69____VlefCall_2__is_sc;
    __Vfunc_is_mem__69____VlefCall_2__is_sc = 0;
    CData/*0:0*/ __Vfunc_is_mem__69____VlefCall_1__is_any_store;
    __Vfunc_is_mem__69____VlefCall_1__is_any_store = 0;
    CData/*0:0*/ __Vfunc_is_mem__69____VlefCall_0__is_any_load;
    __Vfunc_is_mem__69____VlefCall_0__is_any_load = 0;
    CData/*0:0*/ __Vfunc_is_any_load__70__Vfuncout;
    __Vfunc_is_any_load__70__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_any_load__70__m;
    __Vfunc_is_any_load__70__m = 0;
    CData/*0:0*/ __Vfunc_is_any_load__70____VlefCall_2__is_lr;
    __Vfunc_is_any_load__70____VlefCall_2__is_lr = 0;
    CData/*0:0*/ __Vfunc_is_any_load__70____VlefCall_1__is_fp_load;
    __Vfunc_is_any_load__70____VlefCall_1__is_fp_load = 0;
    CData/*0:0*/ __Vfunc_is_any_load__70____VlefCall_0__is_load_mn;
    __Vfunc_is_any_load__70____VlefCall_0__is_load_mn = 0;
    CData/*0:0*/ __Vfunc_is_load_mn__71__Vfuncout;
    __Vfunc_is_load_mn__71__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_load_mn__71__m;
    __Vfunc_is_load_mn__71__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_load__72__Vfuncout;
    __Vfunc_is_fp_load__72__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_load__72__m;
    __Vfunc_is_fp_load__72__m = 0;
    CData/*0:0*/ __Vfunc_is_lr__73__Vfuncout;
    __Vfunc_is_lr__73__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_lr__73__m;
    __Vfunc_is_lr__73__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__74__Vfuncout;
    __Vfunc_is_any_store__74__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_any_store__74__m;
    __Vfunc_is_any_store__74__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__74____VlefCall_1__is_fp_store;
    __Vfunc_is_any_store__74____VlefCall_1__is_fp_store = 0;
    CData/*0:0*/ __Vfunc_is_any_store__74____VlefCall_0__is_store_mn;
    __Vfunc_is_any_store__74____VlefCall_0__is_store_mn = 0;
    CData/*0:0*/ __Vfunc_is_store_mn__75__Vfuncout;
    __Vfunc_is_store_mn__75__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_store_mn__75__m;
    __Vfunc_is_store_mn__75__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_store__76__Vfuncout;
    __Vfunc_is_fp_store__76__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_store__76__m;
    __Vfunc_is_fp_store__76__m = 0;
    CData/*0:0*/ __Vfunc_is_sc__77__Vfuncout;
    __Vfunc_is_sc__77__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_sc__77__m;
    __Vfunc_is_sc__77__m = 0;
    CData/*0:0*/ __Vfunc_is_amo_rmw__78__Vfuncout;
    __Vfunc_is_amo_rmw__78__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_amo_rmw__78__m;
    __Vfunc_is_amo_rmw__78__m = 0;
    CData/*5:0*/ __Vtask_s__79__icause;
    __Vtask_s__79__icause = 0;
    CData/*0:0*/ __Vtask_s__79__ie_v;
    __Vtask_s__79__ie_v = 0;
    CData/*2:0*/ __Vtask_s__79__le;
    __Vtask_s__79__le = 0;
    CData/*3:0*/ __Vtask_s__79__se;
    __Vtask_s__79__se = 0;
    CData/*0:0*/ __Vtask_s__79__sidefx;
    __Vtask_s__79__sidefx = 0;
    CData/*1:0*/ __Vtask_s__79__esrc;
    __Vtask_s__79__esrc = 0;
    CData/*5:0*/ __Vtask_s__79__ecause;
    __Vtask_s__79__ecause = 0;
    CData/*1:0*/ __Vtask_s__79__etgt;
    __Vtask_s__79__etgt = 0;
    CData/*0:0*/ __Vtask_s__79__ec_v;
    __Vtask_s__79__ec_v = 0;
    CData/*2:0*/ __Vtask_s__79__tc;
    __Vtask_s__79__tc = 0;
    CData/*2:0*/ __Vtask_s__79__pr;
    __Vtask_s__79__pr = 0;
    SData/*8:0*/ __Vfunc_is_mem__81__m;
    __Vfunc_is_mem__81__m = 0;
    CData/*0:0*/ __Vfunc_is_mem__81____VlefCall_3__is_amo_rmw;
    __Vfunc_is_mem__81____VlefCall_3__is_amo_rmw = 0;
    CData/*0:0*/ __Vfunc_is_mem__81____VlefCall_2__is_sc;
    __Vfunc_is_mem__81____VlefCall_2__is_sc = 0;
    CData/*0:0*/ __Vfunc_is_mem__81____VlefCall_1__is_any_store;
    __Vfunc_is_mem__81____VlefCall_1__is_any_store = 0;
    CData/*0:0*/ __Vfunc_is_mem__81____VlefCall_0__is_any_load;
    __Vfunc_is_mem__81____VlefCall_0__is_any_load = 0;
    CData/*0:0*/ __Vfunc_is_any_load__82__Vfuncout;
    __Vfunc_is_any_load__82__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_any_load__82__m;
    __Vfunc_is_any_load__82__m = 0;
    CData/*0:0*/ __Vfunc_is_any_load__82____VlefCall_2__is_lr;
    __Vfunc_is_any_load__82____VlefCall_2__is_lr = 0;
    CData/*0:0*/ __Vfunc_is_any_load__82____VlefCall_1__is_fp_load;
    __Vfunc_is_any_load__82____VlefCall_1__is_fp_load = 0;
    CData/*0:0*/ __Vfunc_is_any_load__82____VlefCall_0__is_load_mn;
    __Vfunc_is_any_load__82____VlefCall_0__is_load_mn = 0;
    CData/*0:0*/ __Vfunc_is_load_mn__83__Vfuncout;
    __Vfunc_is_load_mn__83__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_load_mn__83__m;
    __Vfunc_is_load_mn__83__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_load__84__Vfuncout;
    __Vfunc_is_fp_load__84__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_load__84__m;
    __Vfunc_is_fp_load__84__m = 0;
    CData/*0:0*/ __Vfunc_is_lr__85__Vfuncout;
    __Vfunc_is_lr__85__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_lr__85__m;
    __Vfunc_is_lr__85__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__86__Vfuncout;
    __Vfunc_is_any_store__86__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_any_store__86__m;
    __Vfunc_is_any_store__86__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__86____VlefCall_1__is_fp_store;
    __Vfunc_is_any_store__86____VlefCall_1__is_fp_store = 0;
    CData/*0:0*/ __Vfunc_is_any_store__86____VlefCall_0__is_store_mn;
    __Vfunc_is_any_store__86____VlefCall_0__is_store_mn = 0;
    CData/*0:0*/ __Vfunc_is_store_mn__87__Vfuncout;
    __Vfunc_is_store_mn__87__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_store_mn__87__m;
    __Vfunc_is_store_mn__87__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_store__88__Vfuncout;
    __Vfunc_is_fp_store__88__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_store__88__m;
    __Vfunc_is_fp_store__88__m = 0;
    CData/*0:0*/ __Vfunc_is_sc__89__Vfuncout;
    __Vfunc_is_sc__89__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_sc__89__m;
    __Vfunc_is_sc__89__m = 0;
    CData/*0:0*/ __Vfunc_is_amo_rmw__90__Vfuncout;
    __Vfunc_is_amo_rmw__90__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_amo_rmw__90__m;
    __Vfunc_is_amo_rmw__90__m = 0;
    CData/*5:0*/ __Vtask_s__91__icause;
    __Vtask_s__91__icause = 0;
    CData/*0:0*/ __Vtask_s__91__ie_v;
    __Vtask_s__91__ie_v = 0;
    CData/*2:0*/ __Vtask_s__91__le;
    __Vtask_s__91__le = 0;
    CData/*3:0*/ __Vtask_s__91__se;
    __Vtask_s__91__se = 0;
    CData/*0:0*/ __Vtask_s__91__sidefx;
    __Vtask_s__91__sidefx = 0;
    CData/*1:0*/ __Vtask_s__91__esrc;
    __Vtask_s__91__esrc = 0;
    CData/*5:0*/ __Vtask_s__91__ecause;
    __Vtask_s__91__ecause = 0;
    CData/*1:0*/ __Vtask_s__91__etgt;
    __Vtask_s__91__etgt = 0;
    CData/*0:0*/ __Vtask_s__91__ec_v;
    __Vtask_s__91__ec_v = 0;
    CData/*2:0*/ __Vtask_s__91__tc;
    __Vtask_s__91__tc = 0;
    CData/*2:0*/ __Vtask_s__91__pr;
    __Vtask_s__91__pr = 0;
    SData/*8:0*/ __Vfunc_is_mem__93__m;
    __Vfunc_is_mem__93__m = 0;
    CData/*0:0*/ __Vfunc_is_mem__93____VlefCall_3__is_amo_rmw;
    __Vfunc_is_mem__93____VlefCall_3__is_amo_rmw = 0;
    CData/*0:0*/ __Vfunc_is_mem__93____VlefCall_2__is_sc;
    __Vfunc_is_mem__93____VlefCall_2__is_sc = 0;
    CData/*0:0*/ __Vfunc_is_mem__93____VlefCall_1__is_any_store;
    __Vfunc_is_mem__93____VlefCall_1__is_any_store = 0;
    CData/*0:0*/ __Vfunc_is_mem__93____VlefCall_0__is_any_load;
    __Vfunc_is_mem__93____VlefCall_0__is_any_load = 0;
    CData/*0:0*/ __Vfunc_is_any_load__94__Vfuncout;
    __Vfunc_is_any_load__94__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_any_load__94__m;
    __Vfunc_is_any_load__94__m = 0;
    CData/*0:0*/ __Vfunc_is_any_load__94____VlefCall_2__is_lr;
    __Vfunc_is_any_load__94____VlefCall_2__is_lr = 0;
    CData/*0:0*/ __Vfunc_is_any_load__94____VlefCall_1__is_fp_load;
    __Vfunc_is_any_load__94____VlefCall_1__is_fp_load = 0;
    CData/*0:0*/ __Vfunc_is_any_load__94____VlefCall_0__is_load_mn;
    __Vfunc_is_any_load__94____VlefCall_0__is_load_mn = 0;
    CData/*0:0*/ __Vfunc_is_load_mn__95__Vfuncout;
    __Vfunc_is_load_mn__95__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_load_mn__95__m;
    __Vfunc_is_load_mn__95__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_load__96__Vfuncout;
    __Vfunc_is_fp_load__96__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_load__96__m;
    __Vfunc_is_fp_load__96__m = 0;
    CData/*0:0*/ __Vfunc_is_lr__97__Vfuncout;
    __Vfunc_is_lr__97__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_lr__97__m;
    __Vfunc_is_lr__97__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__98__Vfuncout;
    __Vfunc_is_any_store__98__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_any_store__98__m;
    __Vfunc_is_any_store__98__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__98____VlefCall_1__is_fp_store;
    __Vfunc_is_any_store__98____VlefCall_1__is_fp_store = 0;
    CData/*0:0*/ __Vfunc_is_any_store__98____VlefCall_0__is_store_mn;
    __Vfunc_is_any_store__98____VlefCall_0__is_store_mn = 0;
    CData/*0:0*/ __Vfunc_is_store_mn__99__Vfuncout;
    __Vfunc_is_store_mn__99__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_store_mn__99__m;
    __Vfunc_is_store_mn__99__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_store__100__Vfuncout;
    __Vfunc_is_fp_store__100__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_store__100__m;
    __Vfunc_is_fp_store__100__m = 0;
    CData/*0:0*/ __Vfunc_is_sc__101__Vfuncout;
    __Vfunc_is_sc__101__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_sc__101__m;
    __Vfunc_is_sc__101__m = 0;
    CData/*0:0*/ __Vfunc_is_amo_rmw__102__Vfuncout;
    __Vfunc_is_amo_rmw__102__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_amo_rmw__102__m;
    __Vfunc_is_amo_rmw__102__m = 0;
    CData/*5:0*/ __Vtask_s__103__icause;
    __Vtask_s__103__icause = 0;
    CData/*0:0*/ __Vtask_s__103__ie_v;
    __Vtask_s__103__ie_v = 0;
    CData/*2:0*/ __Vtask_s__103__le;
    __Vtask_s__103__le = 0;
    CData/*3:0*/ __Vtask_s__103__se;
    __Vtask_s__103__se = 0;
    CData/*0:0*/ __Vtask_s__103__sidefx;
    __Vtask_s__103__sidefx = 0;
    CData/*1:0*/ __Vtask_s__103__esrc;
    __Vtask_s__103__esrc = 0;
    CData/*5:0*/ __Vtask_s__103__ecause;
    __Vtask_s__103__ecause = 0;
    CData/*1:0*/ __Vtask_s__103__etgt;
    __Vtask_s__103__etgt = 0;
    CData/*0:0*/ __Vtask_s__103__ec_v;
    __Vtask_s__103__ec_v = 0;
    CData/*2:0*/ __Vtask_s__103__tc;
    __Vtask_s__103__tc = 0;
    CData/*2:0*/ __Vtask_s__103__pr;
    __Vtask_s__103__pr = 0;
    CData/*5:0*/ __Vtask_s__105__icause;
    __Vtask_s__105__icause = 0;
    CData/*0:0*/ __Vtask_s__105__ie_v;
    __Vtask_s__105__ie_v = 0;
    CData/*2:0*/ __Vtask_s__105__le;
    __Vtask_s__105__le = 0;
    CData/*3:0*/ __Vtask_s__105__se;
    __Vtask_s__105__se = 0;
    CData/*0:0*/ __Vtask_s__105__sidefx;
    __Vtask_s__105__sidefx = 0;
    CData/*1:0*/ __Vtask_s__105__esrc;
    __Vtask_s__105__esrc = 0;
    CData/*5:0*/ __Vtask_s__105__ecause;
    __Vtask_s__105__ecause = 0;
    CData/*1:0*/ __Vtask_s__105__etgt;
    __Vtask_s__105__etgt = 0;
    CData/*0:0*/ __Vtask_s__105__ec_v;
    __Vtask_s__105__ec_v = 0;
    CData/*2:0*/ __Vtask_s__105__tc;
    __Vtask_s__105__tc = 0;
    CData/*2:0*/ __Vtask_s__105__pr;
    __Vtask_s__105__pr = 0;
    CData/*5:0*/ __Vtask_s__107__icause;
    __Vtask_s__107__icause = 0;
    CData/*0:0*/ __Vtask_s__107__ie_v;
    __Vtask_s__107__ie_v = 0;
    CData/*2:0*/ __Vtask_s__107__le;
    __Vtask_s__107__le = 0;
    CData/*3:0*/ __Vtask_s__107__se;
    __Vtask_s__107__se = 0;
    CData/*0:0*/ __Vtask_s__107__sidefx;
    __Vtask_s__107__sidefx = 0;
    CData/*1:0*/ __Vtask_s__107__esrc;
    __Vtask_s__107__esrc = 0;
    CData/*5:0*/ __Vtask_s__107__ecause;
    __Vtask_s__107__ecause = 0;
    CData/*1:0*/ __Vtask_s__107__etgt;
    __Vtask_s__107__etgt = 0;
    CData/*0:0*/ __Vtask_s__107__ec_v;
    __Vtask_s__107__ec_v = 0;
    CData/*2:0*/ __Vtask_s__107__tc;
    __Vtask_s__107__tc = 0;
    CData/*2:0*/ __Vtask_s__107__pr;
    __Vtask_s__107__pr = 0;
    std::string __Vtemp_2;
    std::string __Vtemp_4;
    std::string __Vtemp_6;
    std::string __Vtemp_7;
    std::string __Vtemp_9;
    // Body
    if ((8U & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_rstgen_main__DOT__i_rstgen_bypass__DOT__synch_regs_q))) {
        if (vlSelfRef.__PVT__sfx_v) {
            if ((IData)((((0x00018000U == (0x00018000U 
                                           & vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2063)) 
                          & (IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_568)) 
                         & ((0x001fffffffffffffULL 
                             & (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__commit_queue_q
                                                 [vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__commit_read_pointer_q][4U])) 
                                 << 0x00000032U) | 
                                (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__commit_queue_q
                                                  [vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__commit_read_pointer_q][3U])) 
                                  << 0x00000012U) | 
                                 ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__commit_queue_q
                                                  [vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__commit_read_pointer_q][2U])) 
                                  >> 0x0000000eU)))) 
                            == vlSelfRef.__PVT__sfx_gran)))) {
                vlSelfRef.__PVT__sfx_hit = 1U;
            }
            if (((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__amo_req[4U] 
                  >> 6U) & ((0x001fffffffffffffULL 
                             & (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__amo_req[3U])) 
                                 << 0x0000001dU) | 
                                ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__amo_req[2U])) 
                                 >> 3U))) == vlSelfRef.__PVT__sfx_gran))) {
                vlSelfRef.__PVT__sfx_hit = 1U;
            }
            __Vincrement1 = ((IData)(1U) + vlSelfRef.__PVT__sfx_cnt);
            vlSelfRef.__PVT__sfx_cnt = __Vincrement1;
            if ((0x00000020U <= __Vincrement1)) {
                if ((1U & (~ (IData)(vlSelfRef.__PVT__sfx_hit)))) {
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_exception_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 103)->__VnoInFunc_sample(vlSymsp, 0U, 0U, 6U, 9U, 1U, 3U, 0U, 3U, 0U, 7U, 5U);
                }
                vlSelfRef.__PVT__sfx_v = 0U;
            }
        }
        if (vlSelfRef.__PVT__post_v) {
            vlSelfRef.__PVT__unnamedblk1__DOT__to_s 
                = (1U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[88U] 
                                >> 4U)));
            vlSelfRef.__PVT__unnamedblk1__DOT__tv = 
                ((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__to_s)
                  ? (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[62U])) 
                      << 0x0000003dU) | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[61U])) 
                                          << 0x0000001dU) 
                                         | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[60U])) 
                                            >> 3U)))
                  : (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[68U])) 
                      << 0x0000003dU) | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[67U])) 
                                          << 0x0000001dU) 
                                         | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[66U])) 
                                            >> 3U))));
            vlSelfRef.__PVT__unnamedblk1__DOT__enc 
                = ((0x20000000U & vlSelfRef.__PVT__pt[13U])
                    ? (QData)((IData)((0x0000ffffU 
                                       & ((vlSelfRef.__PVT__pt[14U] 
                                           << 1U) | 
                                          (vlSelfRef.__PVT__pt[13U] 
                                           >> 0x0000001fU)))))
                    : (QData)((IData)(((vlSelfRef.__PVT__pt[14U] 
                                        << 1U) | (vlSelfRef.__PVT__pt[13U] 
                                                  >> 0x0000001fU)))));
            __Vfunc_is_mem__3__m = (0x000001ffU & (vlSelfRef.__PVT__pt[13U] 
                                                   >> 0x00000014U));
            vlSelfRef.__VlemCall_0__is_mem = 0U;
            __Vfunc_is_any_load__4__m = __Vfunc_is_mem__3__m;
            __Vfunc_is_any_load__4__Vfuncout = 0U;
            __Vfunc_is_load_mn__5__m = __Vfunc_is_any_load__4__m;
            __Vfunc_is_load_mn__5__Vfuncout = 0U;
            __Vfunc_is_load_mn__5__Vfuncout = (((((
                                                   ((0x000bU 
                                                     == (IData)(__Vfunc_is_load_mn__5__m)) 
                                                    | (0x000cU 
                                                       == (IData)(__Vfunc_is_load_mn__5__m))) 
                                                   | (0x000dU 
                                                      == (IData)(__Vfunc_is_load_mn__5__m))) 
                                                  | (0x000eU 
                                                     == (IData)(__Vfunc_is_load_mn__5__m))) 
                                                 | (0x000fU 
                                                    == (IData)(__Vfunc_is_load_mn__5__m))) 
                                                | (0x0010U 
                                                   == (IData)(__Vfunc_is_load_mn__5__m))) 
                                               | (0x0011U 
                                                  == (IData)(__Vfunc_is_load_mn__5__m)));
            __Vfunc_is_any_load__4____VlefCall_0__is_load_mn 
                = __Vfunc_is_load_mn__5__Vfuncout;
            __Vfunc_is_fp_load__6__m = __Vfunc_is_any_load__4__m;
            __Vfunc_is_fp_load__6__Vfuncout = 0U;
            __Vfunc_is_fp_load__6__Vfuncout = ((0x0064U 
                                                == (IData)(__Vfunc_is_fp_load__6__m)) 
                                               | (0x0082U 
                                                  == (IData)(__Vfunc_is_fp_load__6__m)));
            __Vfunc_is_any_load__4____VlefCall_1__is_fp_load 
                = __Vfunc_is_fp_load__6__Vfuncout;
            __Vfunc_is_lr__7__m = __Vfunc_is_any_load__4__m;
            __Vfunc_is_lr__7__Vfuncout = 0U;
            __Vfunc_is_lr__7__Vfuncout = ((0x004eU 
                                           == (IData)(__Vfunc_is_lr__7__m)) 
                                          | (0x0059U 
                                             == (IData)(__Vfunc_is_lr__7__m)));
            __Vfunc_is_any_load__4____VlefCall_2__is_lr 
                = __Vfunc_is_lr__7__Vfuncout;
            __Vfunc_is_any_load__4__Vfuncout = (((IData)(__Vfunc_is_any_load__4____VlefCall_0__is_load_mn) 
                                                 | (IData)(__Vfunc_is_any_load__4____VlefCall_1__is_fp_load)) 
                                                | (IData)(__Vfunc_is_any_load__4____VlefCall_2__is_lr));
            __Vfunc_is_mem__3____VlefCall_0__is_any_load 
                = __Vfunc_is_any_load__4__Vfuncout;
            __Vfunc_is_any_store__8__m = __Vfunc_is_mem__3__m;
            __Vfunc_is_any_store__8__Vfuncout = 0U;
            __Vfunc_is_store_mn__9__m = __Vfunc_is_any_store__8__m;
            __Vfunc_is_store_mn__9__Vfuncout = 0U;
            __Vfunc_is_store_mn__9__Vfuncout = ((((0x0012U 
                                                   == (IData)(__Vfunc_is_store_mn__9__m)) 
                                                  | (0x0013U 
                                                     == (IData)(__Vfunc_is_store_mn__9__m))) 
                                                 | (0x0014U 
                                                    == (IData)(__Vfunc_is_store_mn__9__m))) 
                                                | (0x0015U 
                                                   == (IData)(__Vfunc_is_store_mn__9__m)));
            __Vfunc_is_any_store__8____VlefCall_0__is_store_mn 
                = __Vfunc_is_store_mn__9__Vfuncout;
            __Vfunc_is_fp_store__10__m = __Vfunc_is_any_store__8__m;
            __Vfunc_is_fp_store__10__Vfuncout = 0U;
            __Vfunc_is_fp_store__10__Vfuncout = ((0x0065U 
                                                  == (IData)(__Vfunc_is_fp_store__10__m)) 
                                                 | (0x0083U 
                                                    == (IData)(__Vfunc_is_fp_store__10__m)));
            __Vfunc_is_any_store__8____VlefCall_1__is_fp_store 
                = __Vfunc_is_fp_store__10__Vfuncout;
            __Vfunc_is_any_store__8__Vfuncout = ((IData)(__Vfunc_is_any_store__8____VlefCall_0__is_store_mn) 
                                                 | (IData)(__Vfunc_is_any_store__8____VlefCall_1__is_fp_store));
            __Vfunc_is_mem__3____VlefCall_1__is_any_store 
                = __Vfunc_is_any_store__8__Vfuncout;
            __Vfunc_is_sc__11__m = __Vfunc_is_mem__3__m;
            __Vfunc_is_sc__11__Vfuncout = 0U;
            __Vfunc_is_sc__11__Vfuncout = ((0x004fU 
                                            == (IData)(__Vfunc_is_sc__11__m)) 
                                           | (0x005aU 
                                              == (IData)(__Vfunc_is_sc__11__m)));
            __Vfunc_is_mem__3____VlefCall_2__is_sc 
                = __Vfunc_is_sc__11__Vfuncout;
            __Vfunc_is_amo_rmw__12__m = __Vfunc_is_mem__3__m;
            __Vfunc_is_amo_rmw__12__Vfuncout = 0U;
            __Vfunc_is_amo_rmw__12__Vfuncout = (((0x0050U 
                                                  <= (IData)(__Vfunc_is_amo_rmw__12__m)) 
                                                 & (0x0058U 
                                                    >= (IData)(__Vfunc_is_amo_rmw__12__m))) 
                                                | ((0x005bU 
                                                    <= (IData)(__Vfunc_is_amo_rmw__12__m)) 
                                                   & (0x0063U 
                                                      >= (IData)(__Vfunc_is_amo_rmw__12__m))));
            __Vfunc_is_mem__3____VlefCall_3__is_amo_rmw 
                = __Vfunc_is_amo_rmw__12__Vfuncout;
            vlSelfRef.__VlemCall_0__is_mem = ((((IData)(__Vfunc_is_mem__3____VlefCall_0__is_any_load) 
                                                | (IData)(__Vfunc_is_mem__3____VlefCall_1__is_any_store)) 
                                               | (IData)(__Vfunc_is_mem__3____VlefCall_2__is_sc)) 
                                              | (IData)(__Vfunc_is_mem__3____VlefCall_3__is_amo_rmw));
            if (((vlSelfRef.__PVT__pt[12U] >> 0x00000011U) 
                 & (IData)(vlSelfRef.__VlemCall_0__is_mem))) {
                __Vfunc_is_atomic__13__m = (0x000001ffU 
                                            & (vlSelfRef.__PVT__pt[13U] 
                                               >> 0x00000014U));
                vlSelfRef.__VlemCall_1__is_atomic = 0U;
                __Vfunc_is_lr__14__m = __Vfunc_is_atomic__13__m;
                __Vfunc_is_lr__14__Vfuncout = 0U;
                __Vfunc_is_lr__14__Vfuncout = ((0x004eU 
                                                == (IData)(__Vfunc_is_lr__14__m)) 
                                               | (0x0059U 
                                                  == (IData)(__Vfunc_is_lr__14__m)));
                __Vfunc_is_atomic__13____VlefCall_0__is_lr 
                    = __Vfunc_is_lr__14__Vfuncout;
                __Vfunc_is_sc__15__m = __Vfunc_is_atomic__13__m;
                __Vfunc_is_sc__15__Vfuncout = 0U;
                __Vfunc_is_sc__15__Vfuncout = ((0x004fU 
                                                == (IData)(__Vfunc_is_sc__15__m)) 
                                               | (0x005aU 
                                                  == (IData)(__Vfunc_is_sc__15__m)));
                __Vfunc_is_atomic__13____VlefCall_1__is_sc 
                    = __Vfunc_is_sc__15__Vfuncout;
                __Vfunc_is_amo_rmw__16__m = __Vfunc_is_atomic__13__m;
                __Vfunc_is_amo_rmw__16__Vfuncout = 0U;
                __Vfunc_is_amo_rmw__16__Vfuncout = 
                    (((0x0050U <= (IData)(__Vfunc_is_amo_rmw__16__m)) 
                      & (0x0058U >= (IData)(__Vfunc_is_amo_rmw__16__m))) 
                     | ((0x005bU <= (IData)(__Vfunc_is_amo_rmw__16__m)) 
                        & (0x0063U >= (IData)(__Vfunc_is_amo_rmw__16__m))));
                __Vfunc_is_atomic__13____VlefCall_2__is_amo_rmw 
                    = __Vfunc_is_amo_rmw__16__Vfuncout;
                vlSelfRef.__VlemCall_1__is_atomic = 
                    (((IData)(__Vfunc_is_atomic__13____VlefCall_0__is_lr) 
                      | (IData)(__Vfunc_is_atomic__13____VlefCall_1__is_sc)) 
                     | (IData)(__Vfunc_is_atomic__13____VlefCall_2__is_amo_rmw));
                vlSelfRef.__VlemCond_2 = ((IData)(vlSelfRef.__VlemCall_1__is_atomic)
                                           ? (((QData)((IData)(vlSelfRef.__PVT__pt[12U])) 
                                               << 0x0000002fU) 
                                              | (((QData)((IData)(vlSelfRef.__PVT__pt[11U])) 
                                                  << 0x0000000fU) 
                                                 | ((QData)((IData)(vlSelfRef.__PVT__pt[10U])) 
                                                    >> 0x00000011U)))
                                           : (((QData)((IData)(vlSelfRef.__PVT__pt[6U])) 
                                               << 0x0000002fU) 
                                              | (((QData)((IData)(vlSelfRef.__PVT__pt[5U])) 
                                                  << 0x0000000fU) 
                                                 | ((QData)((IData)(vlSelfRef.__PVT__pt[4U])) 
                                                    >> 0x00000011U))));
            } else {
                vlSelfRef.__VlemCond_2 = (((QData)((IData)(vlSelfRef.__PVT__pt[19U])) 
                                           << 0x0000002fU) 
                                          | (((QData)((IData)(vlSelfRef.__PVT__pt[18U])) 
                                              << 0x0000000fU) 
                                             | ((QData)((IData)(vlSelfRef.__PVT__pt[17U])) 
                                                >> 0x00000011U)));
            }
            vlSelfRef.__PVT__unnamedblk1__DOT__va = vlSelfRef.__VlemCond_2;
            vlSelfRef.__PVT__unnamedblk1__DOT__tc = 7U;
            if ((0x00010000U & vlSelfRef.__PVT__pt[17U])) {
                if ((0ULL != vlSelfRef.__PVT__unnamedblk1__DOT__tv)) {
                    VL_SFORMAT_NX(vlSelfRef.__Vtask_dev_note__17__msg
                                  ,"interrupt cause %0d: xtval=0x%0h (expected 0)",2
                                  , '#',6,(0x0000003fU 
                                           & (vlSelfRef.__PVT__pt[17U] 
                                              >> 0x0000000aU))
                                  , '#',64,vlSelfRef.__PVT__unnamedblk1__DOT__tv);
                    __Vtask_dev_note__17__d = 7U;
                    if ((0x0aU >= (0x0000000fU & __Vtask_dev_note__17__d))) {
                        vlSymsp->TOP__cva6_cov_pkg.dev_cnt[(0x0000000fU 
                                                            & __Vtask_dev_note__17__d)] 
                            = ((IData)(1U) + ((0x0aU 
                                               >= (0x0000000fU 
                                                   & __Vtask_dev_note__17__d))
                                               ? vlSymsp->TOP__cva6_cov_pkg.dev_cnt
                                              [(0x0000000fU 
                                                & __Vtask_dev_note__17__d)]
                                               : 0U));
                    }
                    if (VL_UNLIKELY(((3U >= ((0x0aU 
                                              >= (0x0000000fU 
                                                  & __Vtask_dev_note__17__d))
                                              ? vlSymsp->TOP__cva6_cov_pkg.dev_cnt
                                             [(0x0000000fU 
                                               & __Vtask_dev_note__17__d)]
                                              : 0U))))) {
                        __Vtemp_2 = Variane_testharness___024unit::__Venumtab_enum_name905
                            [(0x0000000fU & __Vtask_dev_note__17__d)];
                        VL_WRITEF_NX("[CVA6_COV][DEVIATION] %s #%0d @%0t: %s\n",5, 'T',-12
                                     , 'S',&(__Vtemp_2)
                                     , '#',32,((0x0aU 
                                                >= 
                                                (0x0000000fU 
                                                 & __Vtask_dev_note__17__d))
                                                ? vlSymsp->TOP__cva6_cov_pkg.dev_cnt
                                               [(0x0000000fU 
                                                 & __Vtask_dev_note__17__d)]
                                                : 0U)
                                     , '#',64,VL_TIME_UNITED_Q(1)
                                     , 'S',&(vlSelfRef.__Vtask_dev_note__17__msg));
                    }
                }
                vlSelfRef.__PVT__unnamedblk1__DOT__tc = 6U;
            } else if (((((((((1ULL == (((QData)((IData)(vlSelfRef.__PVT__pt[21U])) 
                                         << 0x0000002fU) 
                                        | (((QData)((IData)(vlSelfRef.__PVT__pt[20U])) 
                                            << 0x0000000fU) 
                                           | ((QData)((IData)(vlSelfRef.__PVT__pt[19U])) 
                                              >> 0x00000011U)))) 
                              | ((5ULL == (((QData)((IData)(vlSelfRef.__PVT__pt[21U])) 
                                            << 0x0000002fU) 
                                           | (((QData)((IData)(vlSelfRef.__PVT__pt[20U])) 
                                               << 0x0000000fU) 
                                              | ((QData)((IData)(vlSelfRef.__PVT__pt[19U])) 
                                                 >> 0x00000011U)))) 
                                 || (7ULL == (((QData)((IData)(vlSelfRef.__PVT__pt[21U])) 
                                               << 0x0000002fU) 
                                              | (((QData)((IData)(vlSelfRef.__PVT__pt[20U])) 
                                                  << 0x0000000fU) 
                                                 | ((QData)((IData)(vlSelfRef.__PVT__pt[19U])) 
                                                    >> 0x00000011U)))))) 
                             | (0x000000000000000cULL 
                                == (((QData)((IData)(vlSelfRef.__PVT__pt[21U])) 
                                     << 0x0000002fU) 
                                    | (((QData)((IData)(vlSelfRef.__PVT__pt[20U])) 
                                        << 0x0000000fU) 
                                       | ((QData)((IData)(vlSelfRef.__PVT__pt[19U])) 
                                          >> 0x00000011U))))) 
                            | ((0x000000000000000dULL 
                                == (((QData)((IData)(vlSelfRef.__PVT__pt[21U])) 
                                     << 0x0000002fU) 
                                    | (((QData)((IData)(vlSelfRef.__PVT__pt[20U])) 
                                        << 0x0000000fU) 
                                       | ((QData)((IData)(vlSelfRef.__PVT__pt[19U])) 
                                          >> 0x00000011U)))) 
                               || (0x000000000000000fULL 
                                   == (((QData)((IData)(vlSelfRef.__PVT__pt[21U])) 
                                        << 0x0000002fU) 
                                       | (((QData)((IData)(vlSelfRef.__PVT__pt[20U])) 
                                           << 0x0000000fU) 
                                          | ((QData)((IData)(vlSelfRef.__PVT__pt[19U])) 
                                             >> 0x00000011U)))))) 
                           | (((0ULL == (((QData)((IData)(vlSelfRef.__PVT__pt[21U])) 
                                          << 0x0000002fU) 
                                         | (((QData)((IData)(vlSelfRef.__PVT__pt[20U])) 
                                             << 0x0000000fU) 
                                            | ((QData)((IData)(vlSelfRef.__PVT__pt[19U])) 
                                               >> 0x00000011U)))) 
                               || (4ULL == (((QData)((IData)(vlSelfRef.__PVT__pt[21U])) 
                                             << 0x0000002fU) 
                                            | (((QData)((IData)(vlSelfRef.__PVT__pt[20U])) 
                                                << 0x0000000fU) 
                                               | ((QData)((IData)(vlSelfRef.__PVT__pt[19U])) 
                                                  >> 0x00000011U))))) 
                              || (6ULL == (((QData)((IData)(vlSelfRef.__PVT__pt[21U])) 
                                            << 0x0000002fU) 
                                           | (((QData)((IData)(vlSelfRef.__PVT__pt[20U])) 
                                               << 0x0000000fU) 
                                              | ((QData)((IData)(vlSelfRef.__PVT__pt[19U])) 
                                                 >> 0x00000011U)))))) 
                          | (2ULL == (((QData)((IData)(vlSelfRef.__PVT__pt[21U])) 
                                       << 0x0000002fU) 
                                      | (((QData)((IData)(vlSelfRef.__PVT__pt[20U])) 
                                          << 0x0000000fU) 
                                         | ((QData)((IData)(vlSelfRef.__PVT__pt[19U])) 
                                            >> 0x00000011U))))) 
                         | (3ULL == (((QData)((IData)(vlSelfRef.__PVT__pt[21U])) 
                                      << 0x0000002fU) 
                                     | (((QData)((IData)(vlSelfRef.__PVT__pt[20U])) 
                                         << 0x0000000fU) 
                                        | ((QData)((IData)(vlSelfRef.__PVT__pt[19U])) 
                                           >> 0x00000011U))))) 
                        | (((8ULL == (((QData)((IData)(vlSelfRef.__PVT__pt[21U])) 
                                       << 0x0000002fU) 
                                      | (((QData)((IData)(vlSelfRef.__PVT__pt[20U])) 
                                          << 0x0000000fU) 
                                         | ((QData)((IData)(vlSelfRef.__PVT__pt[19U])) 
                                            >> 0x00000011U)))) 
                            || (9ULL == (((QData)((IData)(vlSelfRef.__PVT__pt[21U])) 
                                          << 0x0000002fU) 
                                         | (((QData)((IData)(vlSelfRef.__PVT__pt[20U])) 
                                             << 0x0000000fU) 
                                            | ((QData)((IData)(vlSelfRef.__PVT__pt[19U])) 
                                               >> 0x00000011U))))) 
                           || (0x000000000000000bULL 
                               == (((QData)((IData)(vlSelfRef.__PVT__pt[21U])) 
                                    << 0x0000002fU) 
                                   | (((QData)((IData)(vlSelfRef.__PVT__pt[20U])) 
                                       << 0x0000000fU) 
                                      | ((QData)((IData)(vlSelfRef.__PVT__pt[19U])) 
                                         >> 0x00000011U))))))) {
                if ((1ULL == (((QData)((IData)(vlSelfRef.__PVT__pt[21U])) 
                               << 0x0000002fU) | (((QData)((IData)(vlSelfRef.__PVT__pt[20U])) 
                                                   << 0x0000000fU) 
                                                  | ((QData)((IData)(vlSelfRef.__PVT__pt[19U])) 
                                                     >> 0x00000011U))))) {
                    if (((vlSelfRef.__PVT__unnamedblk1__DOT__tv 
                          == (((QData)((IData)(vlSelfRef.__PVT__pt[19U])) 
                               << 0x0000002fU) | (((QData)((IData)(vlSelfRef.__PVT__pt[18U])) 
                                                   << 0x0000000fU) 
                                                  | ((QData)((IData)(vlSelfRef.__PVT__pt[17U])) 
                                                     >> 0x00000011U)))) 
                         & ((vlSelfRef.__PVT__unnamedblk1__DOT__tv 
                             == (((QData)((IData)(vlSelfRef.__PVT__pt[16U])) 
                                  << 0x00000021U) | 
                                 (((QData)((IData)(vlSelfRef.__PVT__pt[15U])) 
                                   << 1U) | ((QData)((IData)(vlSelfRef.__PVT__pt[14U])) 
                                             >> 0x0000001fU)))) 
                            | (vlSelfRef.__PVT__unnamedblk1__DOT__tv 
                               == (2ULL + (((QData)((IData)(vlSelfRef.__PVT__pt[16U])) 
                                            << 0x00000021U) 
                                           | (((QData)((IData)(vlSelfRef.__PVT__pt[15U])) 
                                               << 1U) 
                                              | ((QData)((IData)(vlSelfRef.__PVT__pt[14U])) 
                                                 >> 0x0000001fU)))))))) {
                        vlSelfRef.__PVT__unnamedblk1__DOT__tc = 0U;
                    }
                } else if (((5ULL == (((QData)((IData)(vlSelfRef.__PVT__pt[21U])) 
                                       << 0x0000002fU) 
                                      | (((QData)((IData)(vlSelfRef.__PVT__pt[20U])) 
                                          << 0x0000000fU) 
                                         | ((QData)((IData)(vlSelfRef.__PVT__pt[19U])) 
                                            >> 0x00000011U)))) 
                            || (7ULL == (((QData)((IData)(vlSelfRef.__PVT__pt[21U])) 
                                          << 0x0000002fU) 
                                         | (((QData)((IData)(vlSelfRef.__PVT__pt[20U])) 
                                             << 0x0000000fU) 
                                            | ((QData)((IData)(vlSelfRef.__PVT__pt[19U])) 
                                               >> 0x00000011U)))))) {
                    if ((vlSelfRef.__PVT__unnamedblk1__DOT__tv 
                         == vlSelfRef.__PVT__unnamedblk1__DOT__va)) {
                        vlSelfRef.__PVT__unnamedblk1__DOT__tc = 0U;
                    }
                } else if ((0x000000000000000cULL == 
                            (((QData)((IData)(vlSelfRef.__PVT__pt[21U])) 
                              << 0x0000002fU) | (((QData)((IData)(vlSelfRef.__PVT__pt[20U])) 
                                                  << 0x0000000fU) 
                                                 | ((QData)((IData)(vlSelfRef.__PVT__pt[19U])) 
                                                    >> 0x00000011U))))) {
                    if (((vlSelfRef.__PVT__unnamedblk1__DOT__tv 
                          == (((QData)((IData)(vlSelfRef.__PVT__pt[16U])) 
                               << 0x00000021U) | (((QData)((IData)(vlSelfRef.__PVT__pt[15U])) 
                                                   << 1U) 
                                                  | ((QData)((IData)(vlSelfRef.__PVT__pt[14U])) 
                                                     >> 0x0000001fU)))) 
                         | (vlSelfRef.__PVT__unnamedblk1__DOT__tv 
                            == (2ULL + (((QData)((IData)(vlSelfRef.__PVT__pt[16U])) 
                                         << 0x00000021U) 
                                        | (((QData)((IData)(vlSelfRef.__PVT__pt[15U])) 
                                            << 1U) 
                                           | ((QData)((IData)(vlSelfRef.__PVT__pt[14U])) 
                                              >> 0x0000001fU))))))) {
                        vlSelfRef.__PVT__unnamedblk1__DOT__tc = 1U;
                    }
                } else if (((0x000000000000000dULL 
                             == (((QData)((IData)(vlSelfRef.__PVT__pt[21U])) 
                                  << 0x0000002fU) | 
                                 (((QData)((IData)(vlSelfRef.__PVT__pt[20U])) 
                                   << 0x0000000fU) 
                                  | ((QData)((IData)(vlSelfRef.__PVT__pt[19U])) 
                                     >> 0x00000011U)))) 
                            || (0x000000000000000fULL 
                                == (((QData)((IData)(vlSelfRef.__PVT__pt[21U])) 
                                     << 0x0000002fU) 
                                    | (((QData)((IData)(vlSelfRef.__PVT__pt[20U])) 
                                        << 0x0000000fU) 
                                       | ((QData)((IData)(vlSelfRef.__PVT__pt[19U])) 
                                          >> 0x00000011U)))))) {
                    if ((vlSelfRef.__PVT__unnamedblk1__DOT__tv 
                         == vlSelfRef.__PVT__unnamedblk1__DOT__va)) {
                        vlSelfRef.__PVT__unnamedblk1__DOT__tc = 1U;
                    }
                } else if ((((0ULL == (((QData)((IData)(vlSelfRef.__PVT__pt[21U])) 
                                        << 0x0000002fU) 
                                       | (((QData)((IData)(vlSelfRef.__PVT__pt[20U])) 
                                           << 0x0000000fU) 
                                          | ((QData)((IData)(vlSelfRef.__PVT__pt[19U])) 
                                             >> 0x00000011U)))) 
                             || (4ULL == (((QData)((IData)(vlSelfRef.__PVT__pt[21U])) 
                                           << 0x0000002fU) 
                                          | (((QData)((IData)(vlSelfRef.__PVT__pt[20U])) 
                                              << 0x0000000fU) 
                                             | ((QData)((IData)(vlSelfRef.__PVT__pt[19U])) 
                                                >> 0x00000011U))))) 
                            || (6ULL == (((QData)((IData)(vlSelfRef.__PVT__pt[21U])) 
                                          << 0x0000002fU) 
                                         | (((QData)((IData)(vlSelfRef.__PVT__pt[20U])) 
                                             << 0x0000000fU) 
                                            | ((QData)((IData)(vlSelfRef.__PVT__pt[19U])) 
                                               >> 0x00000011U)))))) {
                    if ((vlSelfRef.__PVT__unnamedblk1__DOT__tv 
                         == vlSelfRef.__PVT__unnamedblk1__DOT__va)) {
                        vlSelfRef.__PVT__unnamedblk1__DOT__tc = 2U;
                    }
                } else if ((2ULL == (((QData)((IData)(vlSelfRef.__PVT__pt[21U])) 
                                      << 0x0000002fU) 
                                     | (((QData)((IData)(vlSelfRef.__PVT__pt[20U])) 
                                         << 0x0000000fU) 
                                        | ((QData)((IData)(vlSelfRef.__PVT__pt[19U])) 
                                           >> 0x00000011U))))) {
                    if (((vlSelfRef.__PVT__pt[13U] 
                          >> 0x0000001eU) & (vlSelfRef.__PVT__unnamedblk1__DOT__tv 
                                             == vlSelfRef.__PVT__unnamedblk1__DOT__enc))) {
                        vlSelfRef.__PVT__unnamedblk1__DOT__tc = 3U;
                    }
                } else if ((3ULL == (((QData)((IData)(vlSelfRef.__PVT__pt[21U])) 
                                      << 0x0000002fU) 
                                     | (((QData)((IData)(vlSelfRef.__PVT__pt[20U])) 
                                         << 0x0000000fU) 
                                        | ((QData)((IData)(vlSelfRef.__PVT__pt[19U])) 
                                           >> 0x00000011U))))) {
                    if ((vlSelfRef.__PVT__unnamedblk1__DOT__tv 
                         != (((QData)((IData)(vlSelfRef.__PVT__pt[16U])) 
                              << 0x00000021U) | (((QData)((IData)(vlSelfRef.__PVT__pt[15U])) 
                                                  << 1U) 
                                                 | ((QData)((IData)(vlSelfRef.__PVT__pt[14U])) 
                                                    >> 0x0000001fU))))) {
                        VL_SFORMAT_NX(vlSelfRef.__Vtask_dev_note__18__msg
                                      ,"EBREAK @pc=0x%0h: xtval=0x%0h (expected PC)",2
                                      , '#',64,(((QData)((IData)(vlSelfRef.__PVT__pt[16U])) 
                                                 << 0x00000021U) 
                                                | (((QData)((IData)(vlSelfRef.__PVT__pt[15U])) 
                                                    << 1U) 
                                                   | ((QData)((IData)(vlSelfRef.__PVT__pt[14U])) 
                                                      >> 0x0000001fU)))
                                      , '#',64,vlSelfRef.__PVT__unnamedblk1__DOT__tv);
                        __Vtask_dev_note__18__d = 5U;
                        if ((0x0aU >= (0x0000000fU 
                                       & __Vtask_dev_note__18__d))) {
                            vlSymsp->TOP__cva6_cov_pkg.dev_cnt[(0x0000000fU 
                                                                & __Vtask_dev_note__18__d)] 
                                = ((IData)(1U) + ((0x0aU 
                                                   >= 
                                                   (0x0000000fU 
                                                    & __Vtask_dev_note__18__d))
                                                   ? vlSymsp->TOP__cva6_cov_pkg.dev_cnt
                                                  [
                                                  (0x0000000fU 
                                                   & __Vtask_dev_note__18__d)]
                                                   : 0U));
                        }
                        if (VL_UNLIKELY(((3U >= ((0x0aU 
                                                  >= 
                                                  (0x0000000fU 
                                                   & __Vtask_dev_note__18__d))
                                                  ? vlSymsp->TOP__cva6_cov_pkg.dev_cnt
                                                 [(0x0000000fU 
                                                   & __Vtask_dev_note__18__d)]
                                                  : 0U))))) {
                            __Vtemp_4 = Variane_testharness___024unit::__Venumtab_enum_name905
                                [(0x0000000fU & __Vtask_dev_note__18__d)];
                            VL_WRITEF_NX("[CVA6_COV][DEVIATION] %s #%0d @%0t: %s\n",5, 'T',-12
                                         , 'S',&(__Vtemp_4)
                                         , '#',32,(
                                                   (0x0aU 
                                                    >= 
                                                    (0x0000000fU 
                                                     & __Vtask_dev_note__18__d))
                                                    ? vlSymsp->TOP__cva6_cov_pkg.dev_cnt
                                                   [
                                                   (0x0000000fU 
                                                    & __Vtask_dev_note__18__d)]
                                                    : 0U)
                                         , '#',64,VL_TIME_UNITED_Q(1)
                                         , 'S',&(vlSelfRef.__Vtask_dev_note__18__msg));
                        }
                    }
                    vlSelfRef.__PVT__unnamedblk1__DOT__tc = 4U;
                } else {
                    if ((0ULL != vlSelfRef.__PVT__unnamedblk1__DOT__tv)) {
                        VL_SFORMAT_NX(vlSelfRef.__Vtask_dev_note__19__msg
                                      ,"ECALL @pc=0x%0h: xtval=0x%0h (expected 0)",2
                                      , '#',64,(((QData)((IData)(vlSelfRef.__PVT__pt[16U])) 
                                                 << 0x00000021U) 
                                                | (((QData)((IData)(vlSelfRef.__PVT__pt[15U])) 
                                                    << 1U) 
                                                   | ((QData)((IData)(vlSelfRef.__PVT__pt[14U])) 
                                                      >> 0x0000001fU)))
                                      , '#',64,vlSelfRef.__PVT__unnamedblk1__DOT__tv);
                        __Vtask_dev_note__19__d = 6U;
                        if ((0x0aU >= (0x0000000fU 
                                       & __Vtask_dev_note__19__d))) {
                            vlSymsp->TOP__cva6_cov_pkg.dev_cnt[(0x0000000fU 
                                                                & __Vtask_dev_note__19__d)] 
                                = ((IData)(1U) + ((0x0aU 
                                                   >= 
                                                   (0x0000000fU 
                                                    & __Vtask_dev_note__19__d))
                                                   ? vlSymsp->TOP__cva6_cov_pkg.dev_cnt
                                                  [
                                                  (0x0000000fU 
                                                   & __Vtask_dev_note__19__d)]
                                                   : 0U));
                        }
                        if (VL_UNLIKELY(((3U >= ((0x0aU 
                                                  >= 
                                                  (0x0000000fU 
                                                   & __Vtask_dev_note__19__d))
                                                  ? vlSymsp->TOP__cva6_cov_pkg.dev_cnt
                                                 [(0x0000000fU 
                                                   & __Vtask_dev_note__19__d)]
                                                  : 0U))))) {
                            __Vtemp_6 = Variane_testharness___024unit::__Venumtab_enum_name905
                                [(0x0000000fU & __Vtask_dev_note__19__d)];
                            VL_WRITEF_NX("[CVA6_COV][DEVIATION] %s #%0d @%0t: %s\n",5, 'T',-12
                                         , 'S',&(__Vtemp_6)
                                         , '#',32,(
                                                   (0x0aU 
                                                    >= 
                                                    (0x0000000fU 
                                                     & __Vtask_dev_note__19__d))
                                                    ? vlSymsp->TOP__cva6_cov_pkg.dev_cnt
                                                   [
                                                   (0x0000000fU 
                                                    & __Vtask_dev_note__19__d)]
                                                    : 0U)
                                         , '#',64,VL_TIME_UNITED_Q(1)
                                         , 'S',&(vlSelfRef.__Vtask_dev_note__19__msg));
                        }
                    }
                    vlSelfRef.__PVT__unnamedblk1__DOT__tc = 5U;
                }
            }
            __Vtask_s__20__pr = 5U;
            __Vtask_s__20__tc = vlSelfRef.__PVT__unnamedblk1__DOT__tc;
            __Vtask_s__20__ec_v = 0U;
            __Vtask_s__20__etgt = 3U;
            __Vtask_s__20__ecause = 0U;
            __Vtask_s__20__esrc = 3U;
            __Vtask_s__20__sidefx = 0U;
            __Vtask_s__20__se = 9U;
            __Vtask_s__20__le = 6U;
            __Vtask_s__20__ie_v = 0U;
            __Vtask_s__20__icause = 0U;
            VL_NULL_CHECK(vlSelfRef.__PVT__cg_exception_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 103)->__VnoInFunc_sample(vlSymsp, __Vtask_s__20__icause, (IData)(__Vtask_s__20__ie_v), __Vtask_s__20__le, (IData)(__Vtask_s__20__se), __Vtask_s__20__sidefx, (IData)(__Vtask_s__20__esrc), __Vtask_s__20__ecause, (IData)(__Vtask_s__20__etgt), __Vtask_s__20__ec_v, (IData)(__Vtask_s__20__tc), __Vtask_s__20__pr);
            if (((~ (vlSelfRef.__PVT__pt[17U] >> 0x00000010U)) 
                 & (((8ULL == (((QData)((IData)(vlSelfRef.__PVT__pt[21U])) 
                                << 0x0000002fU) | (
                                                   ((QData)((IData)(vlSelfRef.__PVT__pt[20U])) 
                                                    << 0x0000000fU) 
                                                   | ((QData)((IData)(vlSelfRef.__PVT__pt[19U])) 
                                                      >> 0x00000011U)))) 
                     | (9ULL == (((QData)((IData)(vlSelfRef.__PVT__pt[21U])) 
                                  << 0x0000002fU) | 
                                 (((QData)((IData)(vlSelfRef.__PVT__pt[20U])) 
                                   << 0x0000000fU) 
                                  | ((QData)((IData)(vlSelfRef.__PVT__pt[19U])) 
                                     >> 0x00000011U))))) 
                    | (0x000000000000000bULL == (((QData)((IData)(vlSelfRef.__PVT__pt[21U])) 
                                                  << 0x0000002fU) 
                                                 | (((QData)((IData)(vlSelfRef.__PVT__pt[20U])) 
                                                     << 0x0000000fU) 
                                                    | ((QData)((IData)(vlSelfRef.__PVT__pt[19U])) 
                                                       >> 0x00000011U))))))) {
                __Vtask_s__22__pr = 5U;
                __Vtask_s__22__tc = 7U;
                __Vtask_s__22__ec_v = 1U;
                __Vtask_s__22__etgt = (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[88U] 
                                             >> 4U));
                __Vtask_s__22__ecause = (0x0000003fU 
                                         & (vlSelfRef.__PVT__pt[17U] 
                                            >> 0x0000000aU));
                __Vtask_s__22__esrc = (3U & (vlSelfRef.__PVT__pt[17U] 
                                             >> 8U));
                __Vtask_s__22__sidefx = 0U;
                __Vtask_s__22__se = 9U;
                __Vtask_s__22__le = 6U;
                __Vtask_s__22__ie_v = 0U;
                __Vtask_s__22__icause = 0U;
                VL_NULL_CHECK(vlSelfRef.__PVT__cg_exception_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 103)->__VnoInFunc_sample(vlSymsp, __Vtask_s__22__icause, (IData)(__Vtask_s__22__ie_v), __Vtask_s__22__le, (IData)(__Vtask_s__22__se), __Vtask_s__22__sidefx, (IData)(__Vtask_s__22__esrc), __Vtask_s__22__ecause, (IData)(__Vtask_s__22__etgt), __Vtask_s__22__ec_v, (IData)(__Vtask_s__22__tc), __Vtask_s__22__pr);
            }
            vlSelfRef.__PVT__post_v = 0U;
        }
        if ((IData)(((0U == (0x00000030U & vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U])) 
                     & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U] 
                        >> 0x00000012U)))) {
            vlSelfRef.__PVT__unnamedblk2__DOT__t[0U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[0U];
            vlSelfRef.__PVT__unnamedblk2__DOT__t[1U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[1U];
            vlSelfRef.__PVT__unnamedblk2__DOT__t[2U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[2U];
            vlSelfRef.__PVT__unnamedblk2__DOT__t[3U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[3U];
            vlSelfRef.__PVT__unnamedblk2__DOT__t[4U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[4U];
            vlSelfRef.__PVT__unnamedblk2__DOT__t[5U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[5U];
            vlSelfRef.__PVT__unnamedblk2__DOT__t[6U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[6U];
            vlSelfRef.__PVT__unnamedblk2__DOT__t[7U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[7U];
            vlSelfRef.__PVT__unnamedblk2__DOT__t[8U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[8U];
            vlSelfRef.__PVT__unnamedblk2__DOT__t[9U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[9U];
            vlSelfRef.__PVT__unnamedblk2__DOT__t[10U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[10U];
            vlSelfRef.__PVT__unnamedblk2__DOT__t[11U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[11U];
            vlSelfRef.__PVT__unnamedblk2__DOT__t[12U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[12U];
            vlSelfRef.__PVT__unnamedblk2__DOT__t[13U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[13U];
            vlSelfRef.__PVT__unnamedblk2__DOT__t[14U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[14U];
            vlSelfRef.__PVT__unnamedblk2__DOT__t[15U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[15U];
            vlSelfRef.__PVT__unnamedblk2__DOT__t[16U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[16U];
            vlSelfRef.__PVT__unnamedblk2__DOT__t[17U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U];
            vlSelfRef.__PVT__unnamedblk2__DOT__t[18U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[18U];
            vlSelfRef.__PVT__unnamedblk2__DOT__t[19U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[19U];
            vlSelfRef.__PVT__unnamedblk2__DOT__t[20U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[20U];
            vlSelfRef.__PVT__unnamedblk2__DOT__t[21U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U];
            vlSelfRef.__PVT__unnamedblk2__DOT__m = 
                (0x000001ffU & (vlSelfRef.__PVT__unnamedblk2__DOT__t[13U] 
                                >> 0x00000014U));
            vlSelfRef.__PVT__post_v = 1U;
            vlSelfRef.__PVT__pt[0U] = vlSelfRef.__PVT__unnamedblk2__DOT__t[0U];
            vlSelfRef.__PVT__pt[1U] = vlSelfRef.__PVT__unnamedblk2__DOT__t[1U];
            vlSelfRef.__PVT__pt[2U] = vlSelfRef.__PVT__unnamedblk2__DOT__t[2U];
            vlSelfRef.__PVT__pt[3U] = vlSelfRef.__PVT__unnamedblk2__DOT__t[3U];
            vlSelfRef.__PVT__pt[4U] = vlSelfRef.__PVT__unnamedblk2__DOT__t[4U];
            vlSelfRef.__PVT__pt[5U] = vlSelfRef.__PVT__unnamedblk2__DOT__t[5U];
            vlSelfRef.__PVT__pt[6U] = vlSelfRef.__PVT__unnamedblk2__DOT__t[6U];
            vlSelfRef.__PVT__pt[7U] = vlSelfRef.__PVT__unnamedblk2__DOT__t[7U];
            vlSelfRef.__PVT__pt[8U] = vlSelfRef.__PVT__unnamedblk2__DOT__t[8U];
            vlSelfRef.__PVT__pt[9U] = vlSelfRef.__PVT__unnamedblk2__DOT__t[9U];
            vlSelfRef.__PVT__pt[10U] = vlSelfRef.__PVT__unnamedblk2__DOT__t[10U];
            vlSelfRef.__PVT__pt[11U] = vlSelfRef.__PVT__unnamedblk2__DOT__t[11U];
            vlSelfRef.__PVT__pt[12U] = vlSelfRef.__PVT__unnamedblk2__DOT__t[12U];
            vlSelfRef.__PVT__pt[13U] = vlSelfRef.__PVT__unnamedblk2__DOT__t[13U];
            vlSelfRef.__PVT__pt[14U] = vlSelfRef.__PVT__unnamedblk2__DOT__t[14U];
            vlSelfRef.__PVT__pt[15U] = vlSelfRef.__PVT__unnamedblk2__DOT__t[15U];
            vlSelfRef.__PVT__pt[16U] = vlSelfRef.__PVT__unnamedblk2__DOT__t[16U];
            vlSelfRef.__PVT__pt[17U] = vlSelfRef.__PVT__unnamedblk2__DOT__t[17U];
            vlSelfRef.__PVT__pt[18U] = vlSelfRef.__PVT__unnamedblk2__DOT__t[18U];
            vlSelfRef.__PVT__pt[19U] = vlSelfRef.__PVT__unnamedblk2__DOT__t[19U];
            vlSelfRef.__PVT__pt[20U] = vlSelfRef.__PVT__unnamedblk2__DOT__t[20U];
            vlSelfRef.__PVT__pt[21U] = vlSelfRef.__PVT__unnamedblk2__DOT__t[21U];
            if ((1U & (~ (vlSelfRef.__PVT__unnamedblk2__DOT__t[17U] 
                          >> 0x00000010U)))) {
                if ((((((0U == (0x0000003fU & (vlSelfRef.__PVT__unnamedblk2__DOT__t[17U] 
                                               >> 0x0000000aU))) 
                        | (1U == (0x0000003fU & (vlSelfRef.__PVT__unnamedblk2__DOT__t[17U] 
                                                 >> 0x0000000aU)))) 
                       | (2U == (0x0000003fU & (vlSelfRef.__PVT__unnamedblk2__DOT__t[17U] 
                                                >> 0x0000000aU)))) 
                      | (3U == (0x0000003fU & (vlSelfRef.__PVT__unnamedblk2__DOT__t[17U] 
                                               >> 0x0000000aU)))) 
                     | (0x0cU == (0x0000003fU & (vlSelfRef.__PVT__unnamedblk2__DOT__t[17U] 
                                                 >> 0x0000000aU))))) {
                    __Vtask_s__24__pr = 5U;
                    __Vtask_s__24__tc = 7U;
                    __Vtask_s__24__ec_v = 0U;
                    __Vtask_s__24__etgt = 3U;
                    __Vtask_s__24__ecause = 0U;
                    __Vtask_s__24__esrc = 3U;
                    __Vtask_s__24__sidefx = 0U;
                    __Vtask_s__24__se = 9U;
                    __Vtask_s__24__le = 6U;
                    __Vtask_s__24__ie_v = 1U;
                    __Vtask_s__24__icause = (0x0000003fU 
                                             & (vlSelfRef.__PVT__unnamedblk2__DOT__t[17U] 
                                                >> 0x0000000aU));
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_exception_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 103)->__VnoInFunc_sample(vlSymsp, __Vtask_s__24__icause, (IData)(__Vtask_s__24__ie_v), __Vtask_s__24__le, (IData)(__Vtask_s__24__se), __Vtask_s__24__sidefx, (IData)(__Vtask_s__24__esrc), __Vtask_s__24__ecause, (IData)(__Vtask_s__24__etgt), __Vtask_s__24__ec_v, (IData)(__Vtask_s__24__tc), __Vtask_s__24__pr);
                }
                __Vfunc_is_lr__26__m = vlSelfRef.__PVT__unnamedblk2__DOT__m;
                vlSelfRef.__VlemCall_3__is_lr = 0U;
                vlSelfRef.__VlemCall_3__is_lr = ((0x004eU 
                                                  == (IData)(__Vfunc_is_lr__26__m)) 
                                                 | (0x0059U 
                                                    == (IData)(__Vfunc_is_lr__26__m)));
                if (((((4U == (0x0000003fU & (vlSelfRef.__PVT__unnamedblk2__DOT__t[17U] 
                                              >> 0x0000000aU))) 
                       | (5U == (0x0000003fU & (vlSelfRef.__PVT__unnamedblk2__DOT__t[17U] 
                                                >> 0x0000000aU)))) 
                      | (0x0dU == (0x0000003fU & (vlSelfRef.__PVT__unnamedblk2__DOT__t[17U] 
                                                  >> 0x0000000aU)))) 
                     | ((IData)(vlSelfRef.__VlemCall_3__is_lr) 
                        & (((6U == (0x0000003fU & (vlSelfRef.__PVT__unnamedblk2__DOT__t[17U] 
                                                   >> 0x0000000aU))) 
                            | (7U == (0x0000003fU & 
                                      (vlSelfRef.__PVT__unnamedblk2__DOT__t[17U] 
                                       >> 0x0000000aU)))) 
                           | (0x0fU == (0x0000003fU 
                                        & (vlSelfRef.__PVT__unnamedblk2__DOT__t[17U] 
                                           >> 0x0000000aU))))))) {
                    vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__le = 6U;
                    __Vfunc_is_load_mn__27__m = vlSelfRef.__PVT__unnamedblk2__DOT__m;
                    vlSelfRef.__VlemCall_4__is_load_mn = 0U;
                    vlSelfRef.__VlemCall_4__is_load_mn 
                        = (((((((0x000bU == (IData)(__Vfunc_is_load_mn__27__m)) 
                                | (0x000cU == (IData)(__Vfunc_is_load_mn__27__m))) 
                               | (0x000dU == (IData)(__Vfunc_is_load_mn__27__m))) 
                              | (0x000eU == (IData)(__Vfunc_is_load_mn__27__m))) 
                             | (0x000fU == (IData)(__Vfunc_is_load_mn__27__m))) 
                            | (0x0010U == (IData)(__Vfunc_is_load_mn__27__m))) 
                           | (0x0011U == (IData)(__Vfunc_is_load_mn__27__m)));
                    __Vfunc_is_fp_load__28__m = vlSelfRef.__PVT__unnamedblk2__DOT__m;
                    vlSelfRef.__VlemCall_5__is_fp_load = 0U;
                    vlSelfRef.__VlemCall_5__is_fp_load 
                        = ((0x0064U == (IData)(__Vfunc_is_fp_load__28__m)) 
                           | (0x0082U == (IData)(__Vfunc_is_fp_load__28__m)));
                    if (((IData)(vlSelfRef.__VlemCall_4__is_load_mn) 
                         | (IData)(vlSelfRef.__VlemCall_5__is_fp_load))) {
                        vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__le 
                            = ((4U == (0x0000003fU 
                                       & (vlSelfRef.__PVT__unnamedblk2__DOT__t[17U] 
                                          >> 0x0000000aU)))
                                ? 0U : ((5U == (0x0000003fU 
                                                & (vlSelfRef.__PVT__unnamedblk2__DOT__t[17U] 
                                                   >> 0x0000000aU)))
                                         ? 1U : 2U));
                    }
                    __Vfunc_is_lr__29__m = vlSelfRef.__PVT__unnamedblk2__DOT__m;
                    vlSelfRef.__VlemCall_6__is_lr = 0U;
                    vlSelfRef.__VlemCall_6__is_lr = 
                        ((0x004eU == (IData)(__Vfunc_is_lr__29__m)) 
                         | (0x0059U == (IData)(__Vfunc_is_lr__29__m)));
                    if (vlSelfRef.__VlemCall_6__is_lr) {
                        vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__le 
                            = (7U & Variane_testharness__ConstPool__CONST_hfec1e1ad_0
                               [(0x0000003fU & (vlSelfRef.__PVT__unnamedblk2__DOT__t[17U] 
                                                >> 0x0000000aU))]);
                        if ((((6U == (0x0000003fU & 
                                      (vlSelfRef.__PVT__unnamedblk2__DOT__t[17U] 
                                       >> 0x0000000aU))) 
                              | (7U == (0x0000003fU 
                                        & (vlSelfRef.__PVT__unnamedblk2__DOT__t[17U] 
                                           >> 0x0000000aU)))) 
                             | (0x0fU == (0x0000003fU 
                                          & (vlSelfRef.__PVT__unnamedblk2__DOT__t[17U] 
                                             >> 0x0000000aU))))) {
                            __Vtemp_7 = Variane_testharness___024unit::__Venumtab_enum_name875
                                .at((IData)(vlSelfRef.__PVT__unnamedblk2__DOT__m));
                            VL_SFORMAT_NX(vlSelfRef.__Vtask_dev_note__30__msg
                                          ,"%s @pc=0x%0h faulted with cause %0d (expected %0d)",4
                                          , 'S',&(__Vtemp_7)
                                          , '#',64,
                                          (((QData)((IData)(vlSelfRef.__PVT__unnamedblk2__DOT__t[16U])) 
                                            << 0x00000021U) 
                                           | (((QData)((IData)(vlSelfRef.__PVT__unnamedblk2__DOT__t[15U])) 
                                               << 1U) 
                                              | ((QData)((IData)(vlSelfRef.__PVT__unnamedblk2__DOT__t[14U])) 
                                                 >> 0x0000001fU)))
                                          , '#',6,(0x0000003fU 
                                                   & (vlSelfRef.__PVT__unnamedblk2__DOT__t[17U] 
                                                      >> 0x0000000aU))
                                          , '~',32,
                                          ((6U == (0x0000003fU 
                                                   & (vlSelfRef.__PVT__unnamedblk2__DOT__t[17U] 
                                                      >> 0x0000000aU)))
                                            ? 4U : 
                                           ((7U == 
                                             (0x0000003fU 
                                              & (vlSelfRef.__PVT__unnamedblk2__DOT__t[17U] 
                                                 >> 0x0000000aU)))
                                             ? 5U : 0x0000000dU)));
                            __Vtask_dev_note__30__d = 4U;
                            if ((0x0aU >= (0x0000000fU 
                                           & __Vtask_dev_note__30__d))) {
                                vlSymsp->TOP__cva6_cov_pkg.dev_cnt[(0x0000000fU 
                                                                    & __Vtask_dev_note__30__d)] 
                                    = ((IData)(1U) 
                                       + ((0x0aU >= 
                                           (0x0000000fU 
                                            & __Vtask_dev_note__30__d))
                                           ? vlSymsp->TOP__cva6_cov_pkg.dev_cnt
                                          [(0x0000000fU 
                                            & __Vtask_dev_note__30__d)]
                                           : 0U));
                            }
                            if (VL_UNLIKELY(((3U >= 
                                              ((0x0aU 
                                                >= 
                                                (0x0000000fU 
                                                 & __Vtask_dev_note__30__d))
                                                ? vlSymsp->TOP__cva6_cov_pkg.dev_cnt
                                               [(0x0000000fU 
                                                 & __Vtask_dev_note__30__d)]
                                                : 0U))))) {
                                __Vtemp_9 = Variane_testharness___024unit::__Venumtab_enum_name905
                                    [(0x0000000fU & __Vtask_dev_note__30__d)];
                                VL_WRITEF_NX("[CVA6_COV][DEVIATION] %s #%0d @%0t: %s\n",5, 'T',-12
                                             , 'S',&(__Vtemp_9)
                                             , '#',32,
                                             ((0x0aU 
                                               >= (0x0000000fU 
                                                   & __Vtask_dev_note__30__d))
                                               ? vlSymsp->TOP__cva6_cov_pkg.dev_cnt
                                              [(0x0000000fU 
                                                & __Vtask_dev_note__30__d)]
                                               : 0U)
                                             , '#',64,VL_TIME_UNITED_Q(1)
                                             , 'S',&(vlSelfRef.__Vtask_dev_note__30__msg));
                            }
                        }
                    }
                    __Vtask_s__31__pr = 5U;
                    __Vtask_s__31__tc = 7U;
                    __Vtask_s__31__ec_v = 0U;
                    __Vtask_s__31__etgt = 3U;
                    __Vtask_s__31__ecause = 0U;
                    __Vtask_s__31__esrc = 3U;
                    __Vtask_s__31__sidefx = 0U;
                    __Vtask_s__31__se = 9U;
                    __Vtask_s__31__le = vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__le;
                    __Vtask_s__31__ie_v = 0U;
                    __Vtask_s__31__icause = 0U;
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_exception_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 103)->__VnoInFunc_sample(vlSymsp, __Vtask_s__31__icause, (IData)(__Vtask_s__31__ie_v), __Vtask_s__31__le, (IData)(__Vtask_s__31__se), __Vtask_s__31__sidefx, (IData)(__Vtask_s__31__esrc), __Vtask_s__31__ecause, (IData)(__Vtask_s__31__etgt), __Vtask_s__31__ec_v, (IData)(__Vtask_s__31__tc), __Vtask_s__31__pr);
                }
                __Vfunc_is_any_store__33__m = vlSelfRef.__PVT__unnamedblk2__DOT__m;
                vlSelfRef.__VlemCall_7__is_any_store = 0U;
                __Vfunc_is_store_mn__34__m = __Vfunc_is_any_store__33__m;
                __Vfunc_is_store_mn__34__Vfuncout = 0U;
                __Vfunc_is_store_mn__34__Vfuncout = 
                    ((((0x0012U == (IData)(__Vfunc_is_store_mn__34__m)) 
                       | (0x0013U == (IData)(__Vfunc_is_store_mn__34__m))) 
                      | (0x0014U == (IData)(__Vfunc_is_store_mn__34__m))) 
                     | (0x0015U == (IData)(__Vfunc_is_store_mn__34__m)));
                __Vfunc_is_any_store__33____VlefCall_0__is_store_mn 
                    = __Vfunc_is_store_mn__34__Vfuncout;
                __Vfunc_is_fp_store__35__m = __Vfunc_is_any_store__33__m;
                __Vfunc_is_fp_store__35__Vfuncout = 0U;
                __Vfunc_is_fp_store__35__Vfuncout = 
                    ((0x0065U == (IData)(__Vfunc_is_fp_store__35__m)) 
                     | (0x0083U == (IData)(__Vfunc_is_fp_store__35__m)));
                __Vfunc_is_any_store__33____VlefCall_1__is_fp_store 
                    = __Vfunc_is_fp_store__35__Vfuncout;
                vlSelfRef.__VlemCall_7__is_any_store 
                    = ((IData)(__Vfunc_is_any_store__33____VlefCall_0__is_store_mn) 
                       | (IData)(__Vfunc_is_any_store__33____VlefCall_1__is_fp_store));
                __Vfunc_is_sc__36__m = vlSelfRef.__PVT__unnamedblk2__DOT__m;
                vlSelfRef.__VlemCall_8__is_sc = 0U;
                vlSelfRef.__VlemCall_8__is_sc = ((0x004fU 
                                                  == (IData)(__Vfunc_is_sc__36__m)) 
                                                 | (0x005aU 
                                                    == (IData)(__Vfunc_is_sc__36__m)));
                __Vfunc_is_amo_rmw__37__m = vlSelfRef.__PVT__unnamedblk2__DOT__m;
                vlSelfRef.__VlemCall_9__is_amo_rmw = 0U;
                vlSelfRef.__VlemCall_9__is_amo_rmw 
                    = (((0x0050U <= (IData)(__Vfunc_is_amo_rmw__37__m)) 
                        & (0x0058U >= (IData)(__Vfunc_is_amo_rmw__37__m))) 
                       | ((0x005bU <= (IData)(__Vfunc_is_amo_rmw__37__m)) 
                          & (0x0063U >= (IData)(__Vfunc_is_amo_rmw__37__m))));
                if (((((6U == (0x0000003fU & (vlSelfRef.__PVT__unnamedblk2__DOT__t[17U] 
                                              >> 0x0000000aU))) 
                       | (7U == (0x0000003fU & (vlSelfRef.__PVT__unnamedblk2__DOT__t[17U] 
                                                >> 0x0000000aU)))) 
                      | (0x0fU == (0x0000003fU & (vlSelfRef.__PVT__unnamedblk2__DOT__t[17U] 
                                                  >> 0x0000000aU)))) 
                     & (((IData)(vlSelfRef.__VlemCall_7__is_any_store) 
                         | (IData)(vlSelfRef.__VlemCall_8__is_sc)) 
                        | (IData)(vlSelfRef.__VlemCall_9__is_amo_rmw)))) {
                    vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk4__DOT__ci 
                        = ((6U == (0x0000003fU & (vlSelfRef.__PVT__unnamedblk2__DOT__t[17U] 
                                                  >> 0x0000000aU)))
                            ? 0U : ((7U == (0x0000003fU 
                                            & (vlSelfRef.__PVT__unnamedblk2__DOT__t[17U] 
                                               >> 0x0000000aU)))
                                     ? 1U : 2U));
                    __Vfunc_is_any_store__38__m = vlSelfRef.__PVT__unnamedblk2__DOT__m;
                    vlSelfRef.__VlemCall_10__is_any_store = 0U;
                    __Vfunc_is_store_mn__39__m = __Vfunc_is_any_store__38__m;
                    __Vfunc_is_store_mn__39__Vfuncout = 0U;
                    __Vfunc_is_store_mn__39__Vfuncout 
                        = ((((0x0012U == (IData)(__Vfunc_is_store_mn__39__m)) 
                             | (0x0013U == (IData)(__Vfunc_is_store_mn__39__m))) 
                            | (0x0014U == (IData)(__Vfunc_is_store_mn__39__m))) 
                           | (0x0015U == (IData)(__Vfunc_is_store_mn__39__m)));
                    __Vfunc_is_any_store__38____VlefCall_0__is_store_mn 
                        = __Vfunc_is_store_mn__39__Vfuncout;
                    __Vfunc_is_fp_store__40__m = __Vfunc_is_any_store__38__m;
                    __Vfunc_is_fp_store__40__Vfuncout = 0U;
                    __Vfunc_is_fp_store__40__Vfuncout 
                        = ((0x0065U == (IData)(__Vfunc_is_fp_store__40__m)) 
                           | (0x0083U == (IData)(__Vfunc_is_fp_store__40__m)));
                    __Vfunc_is_any_store__38____VlefCall_1__is_fp_store 
                        = __Vfunc_is_fp_store__40__Vfuncout;
                    vlSelfRef.__VlemCall_10__is_any_store 
                        = ((IData)(__Vfunc_is_any_store__38____VlefCall_0__is_store_mn) 
                           | (IData)(__Vfunc_is_any_store__38____VlefCall_1__is_fp_store));
                    if (vlSelfRef.__VlemCall_10__is_any_store) {
                        vlSelfRef.__VlemCond_12 = (0x0000000fU 
                                                   & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk4__DOT__ci);
                    } else {
                        __Vfunc_is_sc__41__m = vlSelfRef.__PVT__unnamedblk2__DOT__m;
                        vlSelfRef.__VlemCall_11__is_sc = 0U;
                        vlSelfRef.__VlemCall_11__is_sc 
                            = ((0x004fU == (IData)(__Vfunc_is_sc__41__m)) 
                               | (0x005aU == (IData)(__Vfunc_is_sc__41__m)));
                        vlSelfRef.__VlemCond_12 = (0x0000000fU 
                                                   & ((IData)(vlSelfRef.__VlemCall_11__is_sc)
                                                       ? 
                                                      ((IData)(3U) 
                                                       + vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk4__DOT__ci)
                                                       : 
                                                      ((IData)(6U) 
                                                       + vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk4__DOT__ci)));
                    }
                    vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk4__DOT__se 
                        = vlSelfRef.__VlemCond_12;
                    __Vtask_s__42__pr = 5U;
                    __Vtask_s__42__tc = 7U;
                    __Vtask_s__42__ec_v = 0U;
                    __Vtask_s__42__etgt = 3U;
                    __Vtask_s__42__ecause = 0U;
                    __Vtask_s__42__esrc = 3U;
                    __Vtask_s__42__sidefx = 0U;
                    __Vtask_s__42__se = vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk4__DOT__se;
                    __Vtask_s__42__le = 6U;
                    __Vtask_s__42__ie_v = 0U;
                    __Vtask_s__42__icause = 0U;
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_exception_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 103)->__VnoInFunc_sample(vlSymsp, __Vtask_s__42__icause, (IData)(__Vtask_s__42__ie_v), __Vtask_s__42__le, (IData)(__Vtask_s__42__se), __Vtask_s__42__sidefx, (IData)(__Vtask_s__42__esrc), __Vtask_s__42__ecause, (IData)(__Vtask_s__42__etgt), __Vtask_s__42__ec_v, (IData)(__Vtask_s__42__tc), __Vtask_s__42__pr);
                    if ((0x00020000U & vlSelfRef.__PVT__unnamedblk2__DOT__t[12U])) {
                        vlSelfRef.__PVT__sfx_v = 1U;
                        vlSelfRef.__PVT__sfx_cnt = 0U;
                        vlSelfRef.__PVT__sfx_hit = 0U;
                        __Vfunc_is_atomic__44__m = vlSelfRef.__PVT__unnamedblk2__DOT__m;
                        vlSelfRef.__VlemCall_13__is_atomic = 0U;
                        __Vfunc_is_lr__45__m = __Vfunc_is_atomic__44__m;
                        __Vfunc_is_lr__45__Vfuncout = 0U;
                        __Vfunc_is_lr__45__Vfuncout 
                            = ((0x004eU == (IData)(__Vfunc_is_lr__45__m)) 
                               | (0x0059U == (IData)(__Vfunc_is_lr__45__m)));
                        __Vfunc_is_atomic__44____VlefCall_0__is_lr 
                            = __Vfunc_is_lr__45__Vfuncout;
                        __Vfunc_is_sc__46__m = __Vfunc_is_atomic__44__m;
                        __Vfunc_is_sc__46__Vfuncout = 0U;
                        __Vfunc_is_sc__46__Vfuncout 
                            = ((0x004fU == (IData)(__Vfunc_is_sc__46__m)) 
                               | (0x005aU == (IData)(__Vfunc_is_sc__46__m)));
                        __Vfunc_is_atomic__44____VlefCall_1__is_sc 
                            = __Vfunc_is_sc__46__Vfuncout;
                        __Vfunc_is_amo_rmw__47__m = __Vfunc_is_atomic__44__m;
                        __Vfunc_is_amo_rmw__47__Vfuncout = 0U;
                        __Vfunc_is_amo_rmw__47__Vfuncout 
                            = (((0x0050U <= (IData)(__Vfunc_is_amo_rmw__47__m)) 
                                & (0x0058U >= (IData)(__Vfunc_is_amo_rmw__47__m))) 
                               | ((0x005bU <= (IData)(__Vfunc_is_amo_rmw__47__m)) 
                                  & (0x0063U >= (IData)(__Vfunc_is_amo_rmw__47__m))));
                        __Vfunc_is_atomic__44____VlefCall_2__is_amo_rmw 
                            = __Vfunc_is_amo_rmw__47__Vfuncout;
                        vlSelfRef.__VlemCall_13__is_atomic 
                            = (((IData)(__Vfunc_is_atomic__44____VlefCall_0__is_lr) 
                                | (IData)(__Vfunc_is_atomic__44____VlefCall_1__is_sc)) 
                               | (IData)(__Vfunc_is_atomic__44____VlefCall_2__is_amo_rmw));
                        vlSelfRef.__PVT__sfx_gran = 
                            (0x001fffffffffffffULL 
                             & ((IData)(vlSelfRef.__VlemCall_13__is_atomic)
                                 ? (((QData)((IData)(vlSelfRef.__PVT__unnamedblk2__DOT__t[12U])) 
                                     << 0x0000002cU) 
                                    | (((QData)((IData)(vlSelfRef.__PVT__unnamedblk2__DOT__t[11U])) 
                                        << 0x0000000cU) 
                                       | ((QData)((IData)(vlSelfRef.__PVT__unnamedblk2__DOT__t[10U])) 
                                          >> 0x00000014U)))
                                 : (((QData)((IData)(vlSelfRef.__PVT__unnamedblk2__DOT__t[6U])) 
                                     << 0x0000002cU) 
                                    | (((QData)((IData)(vlSelfRef.__PVT__unnamedblk2__DOT__t[5U])) 
                                        << 0x0000000cU) 
                                       | ((QData)((IData)(vlSelfRef.__PVT__unnamedblk2__DOT__t[4U])) 
                                          >> 0x00000014U)))));
                    }
                }
                __Vfunc_mem_size_log2__48__m = vlSelfRef.__PVT__unnamedblk2__DOT__m;
                vlSelfRef.__VlemCall_14__mem_size_log2 = 0U;
                vlSelfRef.__VlemCall_14__mem_size_log2 
                    = ((0x00000100U & (IData)(__Vfunc_mem_size_log2__48__m))
                        ? 3U : ((0x00000080U & (IData)(__Vfunc_mem_size_log2__48__m))
                                 ? 3U : ((0x00000040U 
                                          & (IData)(__Vfunc_mem_size_log2__48__m))
                                          ? ((0x00000020U 
                                              & (IData)(__Vfunc_mem_size_log2__48__m))
                                              ? ((0x00000010U 
                                                  & (IData)(__Vfunc_mem_size_log2__48__m))
                                                  ? 3U
                                                  : 
                                                 ((8U 
                                                   & (IData)(__Vfunc_mem_size_log2__48__m))
                                                   ? 3U
                                                   : 
                                                  ((4U 
                                                    & (IData)(__Vfunc_mem_size_log2__48__m))
                                                    ? 
                                                   ((2U 
                                                     & (IData)(__Vfunc_mem_size_log2__48__m))
                                                     ? 3U
                                                     : 2U)
                                                    : 3U)))
                                              : ((0x00000010U 
                                                  & (IData)(__Vfunc_mem_size_log2__48__m))
                                                  ? 
                                                 ((8U 
                                                   & (IData)(__Vfunc_mem_size_log2__48__m))
                                                   ? 
                                                  ((4U 
                                                    & (IData)(__Vfunc_mem_size_log2__48__m))
                                                    ? 3U
                                                    : 
                                                   ((2U 
                                                     & (IData)(__Vfunc_mem_size_log2__48__m))
                                                     ? 3U
                                                     : 
                                                    ((1U 
                                                      & (IData)(__Vfunc_mem_size_log2__48__m))
                                                      ? 3U
                                                      : 2U)))
                                                   : 2U)
                                                  : 
                                                 ((8U 
                                                   & (IData)(__Vfunc_mem_size_log2__48__m))
                                                   ? 
                                                  ((4U 
                                                    & (IData)(__Vfunc_mem_size_log2__48__m))
                                                    ? 
                                                   ((2U 
                                                     & (IData)(__Vfunc_mem_size_log2__48__m))
                                                     ? 2U
                                                     : 3U)
                                                    : 3U)
                                                   : 3U)))
                                          : ((0x00000020U 
                                              & (IData)(__Vfunc_mem_size_log2__48__m))
                                              ? 3U : 
                                             ((0x00000010U 
                                               & (IData)(__Vfunc_mem_size_log2__48__m))
                                               ? ((8U 
                                                   & (IData)(__Vfunc_mem_size_log2__48__m))
                                                   ? 3U
                                                   : 
                                                  ((4U 
                                                    & (IData)(__Vfunc_mem_size_log2__48__m))
                                                    ? 
                                                   ((2U 
                                                     & (IData)(__Vfunc_mem_size_log2__48__m))
                                                     ? 3U
                                                     : 
                                                    ((1U 
                                                      & (IData)(__Vfunc_mem_size_log2__48__m))
                                                      ? 3U
                                                      : 2U))
                                                    : 
                                                   ((2U 
                                                     & (IData)(__Vfunc_mem_size_log2__48__m))
                                                     ? 
                                                    ((1U 
                                                      & (IData)(__Vfunc_mem_size_log2__48__m))
                                                      ? 1U
                                                      : 0U)
                                                     : 
                                                    ((1U 
                                                      & (IData)(__Vfunc_mem_size_log2__48__m))
                                                      ? 2U
                                                      : 1U))))
                                               : ((8U 
                                                   & (IData)(__Vfunc_mem_size_log2__48__m))
                                                   ? 
                                                  ((4U 
                                                    & (IData)(__Vfunc_mem_size_log2__48__m))
                                                    ? 
                                                   ((2U 
                                                     & (IData)(__Vfunc_mem_size_log2__48__m))
                                                     ? 
                                                    ((1U 
                                                      & (IData)(__Vfunc_mem_size_log2__48__m))
                                                      ? 0U
                                                      : 3U)
                                                     : 
                                                    ((1U 
                                                      & (IData)(__Vfunc_mem_size_log2__48__m))
                                                      ? 2U
                                                      : 1U))
                                                    : 
                                                   ((2U 
                                                     & (IData)(__Vfunc_mem_size_log2__48__m))
                                                     ? 
                                                    ((1U 
                                                      & (IData)(__Vfunc_mem_size_log2__48__m))
                                                      ? 0U
                                                      : 3U)
                                                     : 3U))
                                                   : 3U))))));
                vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk5__DOT__sz 
                    = VL_SHIFTL_III(32,32,32, (IData)(1U), vlSelfRef.__VlemCall_14__mem_size_log2);
                __Vfunc_is_mem__49__m = vlSelfRef.__PVT__unnamedblk2__DOT__m;
                vlSelfRef.__VlemCall_15__is_mem = 0U;
                __Vfunc_is_any_load__50__m = __Vfunc_is_mem__49__m;
                __Vfunc_is_any_load__50__Vfuncout = 0U;
                __Vfunc_is_load_mn__51__m = __Vfunc_is_any_load__50__m;
                __Vfunc_is_load_mn__51__Vfuncout = 0U;
                __Vfunc_is_load_mn__51__Vfuncout = 
                    (((((((0x000bU == (IData)(__Vfunc_is_load_mn__51__m)) 
                          | (0x000cU == (IData)(__Vfunc_is_load_mn__51__m))) 
                         | (0x000dU == (IData)(__Vfunc_is_load_mn__51__m))) 
                        | (0x000eU == (IData)(__Vfunc_is_load_mn__51__m))) 
                       | (0x000fU == (IData)(__Vfunc_is_load_mn__51__m))) 
                      | (0x0010U == (IData)(__Vfunc_is_load_mn__51__m))) 
                     | (0x0011U == (IData)(__Vfunc_is_load_mn__51__m)));
                __Vfunc_is_any_load__50____VlefCall_0__is_load_mn 
                    = __Vfunc_is_load_mn__51__Vfuncout;
                __Vfunc_is_fp_load__52__m = __Vfunc_is_any_load__50__m;
                __Vfunc_is_fp_load__52__Vfuncout = 0U;
                __Vfunc_is_fp_load__52__Vfuncout = 
                    ((0x0064U == (IData)(__Vfunc_is_fp_load__52__m)) 
                     | (0x0082U == (IData)(__Vfunc_is_fp_load__52__m)));
                __Vfunc_is_any_load__50____VlefCall_1__is_fp_load 
                    = __Vfunc_is_fp_load__52__Vfuncout;
                __Vfunc_is_lr__53__m = __Vfunc_is_any_load__50__m;
                __Vfunc_is_lr__53__Vfuncout = 0U;
                __Vfunc_is_lr__53__Vfuncout = ((0x004eU 
                                                == (IData)(__Vfunc_is_lr__53__m)) 
                                               | (0x0059U 
                                                  == (IData)(__Vfunc_is_lr__53__m)));
                __Vfunc_is_any_load__50____VlefCall_2__is_lr 
                    = __Vfunc_is_lr__53__Vfuncout;
                __Vfunc_is_any_load__50__Vfuncout = 
                    (((IData)(__Vfunc_is_any_load__50____VlefCall_0__is_load_mn) 
                      | (IData)(__Vfunc_is_any_load__50____VlefCall_1__is_fp_load)) 
                     | (IData)(__Vfunc_is_any_load__50____VlefCall_2__is_lr));
                __Vfunc_is_mem__49____VlefCall_0__is_any_load 
                    = __Vfunc_is_any_load__50__Vfuncout;
                __Vfunc_is_any_store__54__m = __Vfunc_is_mem__49__m;
                __Vfunc_is_any_store__54__Vfuncout = 0U;
                __Vfunc_is_store_mn__55__m = __Vfunc_is_any_store__54__m;
                __Vfunc_is_store_mn__55__Vfuncout = 0U;
                __Vfunc_is_store_mn__55__Vfuncout = 
                    ((((0x0012U == (IData)(__Vfunc_is_store_mn__55__m)) 
                       | (0x0013U == (IData)(__Vfunc_is_store_mn__55__m))) 
                      | (0x0014U == (IData)(__Vfunc_is_store_mn__55__m))) 
                     | (0x0015U == (IData)(__Vfunc_is_store_mn__55__m)));
                __Vfunc_is_any_store__54____VlefCall_0__is_store_mn 
                    = __Vfunc_is_store_mn__55__Vfuncout;
                __Vfunc_is_fp_store__56__m = __Vfunc_is_any_store__54__m;
                __Vfunc_is_fp_store__56__Vfuncout = 0U;
                __Vfunc_is_fp_store__56__Vfuncout = 
                    ((0x0065U == (IData)(__Vfunc_is_fp_store__56__m)) 
                     | (0x0083U == (IData)(__Vfunc_is_fp_store__56__m)));
                __Vfunc_is_any_store__54____VlefCall_1__is_fp_store 
                    = __Vfunc_is_fp_store__56__Vfuncout;
                __Vfunc_is_any_store__54__Vfuncout 
                    = ((IData)(__Vfunc_is_any_store__54____VlefCall_0__is_store_mn) 
                       | (IData)(__Vfunc_is_any_store__54____VlefCall_1__is_fp_store));
                __Vfunc_is_mem__49____VlefCall_1__is_any_store 
                    = __Vfunc_is_any_store__54__Vfuncout;
                __Vfunc_is_sc__57__m = __Vfunc_is_mem__49__m;
                __Vfunc_is_sc__57__Vfuncout = 0U;
                __Vfunc_is_sc__57__Vfuncout = ((0x004fU 
                                                == (IData)(__Vfunc_is_sc__57__m)) 
                                               | (0x005aU 
                                                  == (IData)(__Vfunc_is_sc__57__m)));
                __Vfunc_is_mem__49____VlefCall_2__is_sc 
                    = __Vfunc_is_sc__57__Vfuncout;
                __Vfunc_is_amo_rmw__58__m = __Vfunc_is_mem__49__m;
                __Vfunc_is_amo_rmw__58__Vfuncout = 0U;
                __Vfunc_is_amo_rmw__58__Vfuncout = 
                    (((0x0050U <= (IData)(__Vfunc_is_amo_rmw__58__m)) 
                      & (0x0058U >= (IData)(__Vfunc_is_amo_rmw__58__m))) 
                     | ((0x005bU <= (IData)(__Vfunc_is_amo_rmw__58__m)) 
                        & (0x0063U >= (IData)(__Vfunc_is_amo_rmw__58__m))));
                __Vfunc_is_mem__49____VlefCall_3__is_amo_rmw 
                    = __Vfunc_is_amo_rmw__58__Vfuncout;
                vlSelfRef.__VlemCall_15__is_mem = (
                                                   (((IData)(__Vfunc_is_mem__49____VlefCall_0__is_any_load) 
                                                     | (IData)(__Vfunc_is_mem__49____VlefCall_1__is_any_store)) 
                                                    | (IData)(__Vfunc_is_mem__49____VlefCall_2__is_sc)) 
                                                   | (IData)(__Vfunc_is_mem__49____VlefCall_3__is_amo_rmw));
                vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk5__DOT__hook 
                    = ((0ULL == (((QData)((IData)(vlSelfRef.__PVT__unnamedblk2__DOT__t[16U])) 
                                  << 0x00000021U) | 
                                 (((QData)((IData)(vlSelfRef.__PVT__unnamedblk2__DOT__t[15U])) 
                                   << 1U) | ((QData)((IData)(vlSelfRef.__PVT__unnamedblk2__DOT__t[14U])) 
                                             >> 0x0000001fU))))
                        ? (IData)(vlSymsp->TOP__cva6_cov_pkg.__PVT__tb_fault_setup_mask)
                        : 0U);
                vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk5__DOT__mis 
                    = (1U & ((IData)(vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk5__DOT__hook) 
                             | (((vlSelfRef.__PVT__unnamedblk2__DOT__t[12U] 
                                  >> 0x00000011U) & (IData)(vlSelfRef.__VlemCall_15__is_mem)) 
                                & (0ULL != ((((QData)((IData)(vlSelfRef.__PVT__unnamedblk2__DOT__t[6U])) 
                                              << 0x0000002fU) 
                                             | (((QData)((IData)(vlSelfRef.__PVT__unnamedblk2__DOT__t[5U])) 
                                                 << 0x0000000fU) 
                                                | ((QData)((IData)(vlSelfRef.__PVT__unnamedblk2__DOT__t[4U])) 
                                                   >> 0x00000011U))) 
                                            & ((QData)((IData)(vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk5__DOT__sz)) 
                                               - 1ULL))))));
                vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk5__DOT__page 
                    = (1U & ((IData)(vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk5__DOT__hook) 
                             >> 1U));
                __Vfunc_is_mem__59__m = vlSelfRef.__PVT__unnamedblk2__DOT__m;
                vlSelfRef.__VlemCall_16__is_mem = 0U;
                __Vfunc_is_any_load__60__m = __Vfunc_is_mem__59__m;
                __Vfunc_is_any_load__60__Vfuncout = 0U;
                __Vfunc_is_load_mn__61__m = __Vfunc_is_any_load__60__m;
                __Vfunc_is_load_mn__61__Vfuncout = 0U;
                __Vfunc_is_load_mn__61__Vfuncout = 
                    (((((((0x000bU == (IData)(__Vfunc_is_load_mn__61__m)) 
                          | (0x000cU == (IData)(__Vfunc_is_load_mn__61__m))) 
                         | (0x000dU == (IData)(__Vfunc_is_load_mn__61__m))) 
                        | (0x000eU == (IData)(__Vfunc_is_load_mn__61__m))) 
                       | (0x000fU == (IData)(__Vfunc_is_load_mn__61__m))) 
                      | (0x0010U == (IData)(__Vfunc_is_load_mn__61__m))) 
                     | (0x0011U == (IData)(__Vfunc_is_load_mn__61__m)));
                __Vfunc_is_any_load__60____VlefCall_0__is_load_mn 
                    = __Vfunc_is_load_mn__61__Vfuncout;
                __Vfunc_is_fp_load__62__m = __Vfunc_is_any_load__60__m;
                __Vfunc_is_fp_load__62__Vfuncout = 0U;
                __Vfunc_is_fp_load__62__Vfuncout = 
                    ((0x0064U == (IData)(__Vfunc_is_fp_load__62__m)) 
                     | (0x0082U == (IData)(__Vfunc_is_fp_load__62__m)));
                __Vfunc_is_any_load__60____VlefCall_1__is_fp_load 
                    = __Vfunc_is_fp_load__62__Vfuncout;
                __Vfunc_is_lr__63__m = __Vfunc_is_any_load__60__m;
                __Vfunc_is_lr__63__Vfuncout = 0U;
                __Vfunc_is_lr__63__Vfuncout = ((0x004eU 
                                                == (IData)(__Vfunc_is_lr__63__m)) 
                                               | (0x0059U 
                                                  == (IData)(__Vfunc_is_lr__63__m)));
                __Vfunc_is_any_load__60____VlefCall_2__is_lr 
                    = __Vfunc_is_lr__63__Vfuncout;
                __Vfunc_is_any_load__60__Vfuncout = 
                    (((IData)(__Vfunc_is_any_load__60____VlefCall_0__is_load_mn) 
                      | (IData)(__Vfunc_is_any_load__60____VlefCall_1__is_fp_load)) 
                     | (IData)(__Vfunc_is_any_load__60____VlefCall_2__is_lr));
                __Vfunc_is_mem__59____VlefCall_0__is_any_load 
                    = __Vfunc_is_any_load__60__Vfuncout;
                __Vfunc_is_any_store__64__m = __Vfunc_is_mem__59__m;
                __Vfunc_is_any_store__64__Vfuncout = 0U;
                __Vfunc_is_store_mn__65__m = __Vfunc_is_any_store__64__m;
                __Vfunc_is_store_mn__65__Vfuncout = 0U;
                __Vfunc_is_store_mn__65__Vfuncout = 
                    ((((0x0012U == (IData)(__Vfunc_is_store_mn__65__m)) 
                       | (0x0013U == (IData)(__Vfunc_is_store_mn__65__m))) 
                      | (0x0014U == (IData)(__Vfunc_is_store_mn__65__m))) 
                     | (0x0015U == (IData)(__Vfunc_is_store_mn__65__m)));
                __Vfunc_is_any_store__64____VlefCall_0__is_store_mn 
                    = __Vfunc_is_store_mn__65__Vfuncout;
                __Vfunc_is_fp_store__66__m = __Vfunc_is_any_store__64__m;
                __Vfunc_is_fp_store__66__Vfuncout = 0U;
                __Vfunc_is_fp_store__66__Vfuncout = 
                    ((0x0065U == (IData)(__Vfunc_is_fp_store__66__m)) 
                     | (0x0083U == (IData)(__Vfunc_is_fp_store__66__m)));
                __Vfunc_is_any_store__64____VlefCall_1__is_fp_store 
                    = __Vfunc_is_fp_store__66__Vfuncout;
                __Vfunc_is_any_store__64__Vfuncout 
                    = ((IData)(__Vfunc_is_any_store__64____VlefCall_0__is_store_mn) 
                       | (IData)(__Vfunc_is_any_store__64____VlefCall_1__is_fp_store));
                __Vfunc_is_mem__59____VlefCall_1__is_any_store 
                    = __Vfunc_is_any_store__64__Vfuncout;
                __Vfunc_is_sc__67__m = __Vfunc_is_mem__59__m;
                __Vfunc_is_sc__67__Vfuncout = 0U;
                __Vfunc_is_sc__67__Vfuncout = ((0x004fU 
                                                == (IData)(__Vfunc_is_sc__67__m)) 
                                               | (0x005aU 
                                                  == (IData)(__Vfunc_is_sc__67__m)));
                __Vfunc_is_mem__59____VlefCall_2__is_sc 
                    = __Vfunc_is_sc__67__Vfuncout;
                __Vfunc_is_amo_rmw__68__m = __Vfunc_is_mem__59__m;
                __Vfunc_is_amo_rmw__68__Vfuncout = 0U;
                __Vfunc_is_amo_rmw__68__Vfuncout = 
                    (((0x0050U <= (IData)(__Vfunc_is_amo_rmw__68__m)) 
                      & (0x0058U >= (IData)(__Vfunc_is_amo_rmw__68__m))) 
                     | ((0x005bU <= (IData)(__Vfunc_is_amo_rmw__68__m)) 
                        & (0x0063U >= (IData)(__Vfunc_is_amo_rmw__68__m))));
                __Vfunc_is_mem__59____VlefCall_3__is_amo_rmw 
                    = __Vfunc_is_amo_rmw__68__Vfuncout;
                vlSelfRef.__VlemCall_16__is_mem = (
                                                   (((IData)(__Vfunc_is_mem__59____VlefCall_0__is_any_load) 
                                                     | (IData)(__Vfunc_is_mem__59____VlefCall_1__is_any_store)) 
                                                    | (IData)(__Vfunc_is_mem__59____VlefCall_2__is_sc)) 
                                                   | (IData)(__Vfunc_is_mem__59____VlefCall_3__is_amo_rmw));
                vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk5__DOT__acc 
                    = (1U & (((IData)(vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk5__DOT__hook) 
                              >> 2U) | ((((vlSelfRef.__PVT__unnamedblk2__DOT__t[12U] 
                                           >> 0x00000011U) 
                                          & (IData)(vlSelfRef.__VlemCall_16__is_mem)) 
                                         & (vlSelfRef.__PVT__unnamedblk2__DOT__t[4U] 
                                            >> 0x00000010U)) 
                                        & (~ ((0x03ffffffU 
                                               == (0x03ffffffU 
                                                   & ((vlSelfRef.__PVT__unnamedblk2__DOT__t[6U] 
                                                       << 9U) 
                                                      | (vlSelfRef.__PVT__unnamedblk2__DOT__t[5U] 
                                                         >> 0x00000017U)))) 
                                              | (~ 
                                                 (0U 
                                                  != 
                                                  (0x03ffffffU 
                                                   & ((vlSelfRef.__PVT__unnamedblk2__DOT__t[6U] 
                                                       << 9U) 
                                                      | (vlSelfRef.__PVT__unnamedblk2__DOT__t[5U] 
                                                         >> 0x00000017U))))))))));
                __Vfunc_is_mem__69__m = vlSelfRef.__PVT__unnamedblk2__DOT__m;
                vlSelfRef.__VlemCall_17__is_mem = 0U;
                __Vfunc_is_any_load__70__m = __Vfunc_is_mem__69__m;
                __Vfunc_is_any_load__70__Vfuncout = 0U;
                __Vfunc_is_load_mn__71__m = __Vfunc_is_any_load__70__m;
                __Vfunc_is_load_mn__71__Vfuncout = 0U;
                __Vfunc_is_load_mn__71__Vfuncout = 
                    (((((((0x000bU == (IData)(__Vfunc_is_load_mn__71__m)) 
                          | (0x000cU == (IData)(__Vfunc_is_load_mn__71__m))) 
                         | (0x000dU == (IData)(__Vfunc_is_load_mn__71__m))) 
                        | (0x000eU == (IData)(__Vfunc_is_load_mn__71__m))) 
                       | (0x000fU == (IData)(__Vfunc_is_load_mn__71__m))) 
                      | (0x0010U == (IData)(__Vfunc_is_load_mn__71__m))) 
                     | (0x0011U == (IData)(__Vfunc_is_load_mn__71__m)));
                __Vfunc_is_any_load__70____VlefCall_0__is_load_mn 
                    = __Vfunc_is_load_mn__71__Vfuncout;
                __Vfunc_is_fp_load__72__m = __Vfunc_is_any_load__70__m;
                __Vfunc_is_fp_load__72__Vfuncout = 0U;
                __Vfunc_is_fp_load__72__Vfuncout = 
                    ((0x0064U == (IData)(__Vfunc_is_fp_load__72__m)) 
                     | (0x0082U == (IData)(__Vfunc_is_fp_load__72__m)));
                __Vfunc_is_any_load__70____VlefCall_1__is_fp_load 
                    = __Vfunc_is_fp_load__72__Vfuncout;
                __Vfunc_is_lr__73__m = __Vfunc_is_any_load__70__m;
                __Vfunc_is_lr__73__Vfuncout = 0U;
                __Vfunc_is_lr__73__Vfuncout = ((0x004eU 
                                                == (IData)(__Vfunc_is_lr__73__m)) 
                                               | (0x0059U 
                                                  == (IData)(__Vfunc_is_lr__73__m)));
                __Vfunc_is_any_load__70____VlefCall_2__is_lr 
                    = __Vfunc_is_lr__73__Vfuncout;
                __Vfunc_is_any_load__70__Vfuncout = 
                    (((IData)(__Vfunc_is_any_load__70____VlefCall_0__is_load_mn) 
                      | (IData)(__Vfunc_is_any_load__70____VlefCall_1__is_fp_load)) 
                     | (IData)(__Vfunc_is_any_load__70____VlefCall_2__is_lr));
                __Vfunc_is_mem__69____VlefCall_0__is_any_load 
                    = __Vfunc_is_any_load__70__Vfuncout;
                __Vfunc_is_any_store__74__m = __Vfunc_is_mem__69__m;
                __Vfunc_is_any_store__74__Vfuncout = 0U;
                __Vfunc_is_store_mn__75__m = __Vfunc_is_any_store__74__m;
                __Vfunc_is_store_mn__75__Vfuncout = 0U;
                __Vfunc_is_store_mn__75__Vfuncout = 
                    ((((0x0012U == (IData)(__Vfunc_is_store_mn__75__m)) 
                       | (0x0013U == (IData)(__Vfunc_is_store_mn__75__m))) 
                      | (0x0014U == (IData)(__Vfunc_is_store_mn__75__m))) 
                     | (0x0015U == (IData)(__Vfunc_is_store_mn__75__m)));
                __Vfunc_is_any_store__74____VlefCall_0__is_store_mn 
                    = __Vfunc_is_store_mn__75__Vfuncout;
                __Vfunc_is_fp_store__76__m = __Vfunc_is_any_store__74__m;
                __Vfunc_is_fp_store__76__Vfuncout = 0U;
                __Vfunc_is_fp_store__76__Vfuncout = 
                    ((0x0065U == (IData)(__Vfunc_is_fp_store__76__m)) 
                     | (0x0083U == (IData)(__Vfunc_is_fp_store__76__m)));
                __Vfunc_is_any_store__74____VlefCall_1__is_fp_store 
                    = __Vfunc_is_fp_store__76__Vfuncout;
                __Vfunc_is_any_store__74__Vfuncout 
                    = ((IData)(__Vfunc_is_any_store__74____VlefCall_0__is_store_mn) 
                       | (IData)(__Vfunc_is_any_store__74____VlefCall_1__is_fp_store));
                __Vfunc_is_mem__69____VlefCall_1__is_any_store 
                    = __Vfunc_is_any_store__74__Vfuncout;
                __Vfunc_is_sc__77__m = __Vfunc_is_mem__69__m;
                __Vfunc_is_sc__77__Vfuncout = 0U;
                __Vfunc_is_sc__77__Vfuncout = ((0x004fU 
                                                == (IData)(__Vfunc_is_sc__77__m)) 
                                               | (0x005aU 
                                                  == (IData)(__Vfunc_is_sc__77__m)));
                __Vfunc_is_mem__69____VlefCall_2__is_sc 
                    = __Vfunc_is_sc__77__Vfuncout;
                __Vfunc_is_amo_rmw__78__m = __Vfunc_is_mem__69__m;
                __Vfunc_is_amo_rmw__78__Vfuncout = 0U;
                __Vfunc_is_amo_rmw__78__Vfuncout = 
                    (((0x0050U <= (IData)(__Vfunc_is_amo_rmw__78__m)) 
                      & (0x0058U >= (IData)(__Vfunc_is_amo_rmw__78__m))) 
                     | ((0x005bU <= (IData)(__Vfunc_is_amo_rmw__78__m)) 
                        & (0x0063U >= (IData)(__Vfunc_is_amo_rmw__78__m))));
                __Vfunc_is_mem__69____VlefCall_3__is_amo_rmw 
                    = __Vfunc_is_amo_rmw__78__Vfuncout;
                vlSelfRef.__VlemCall_17__is_mem = (
                                                   (((IData)(__Vfunc_is_mem__69____VlefCall_0__is_any_load) 
                                                     | (IData)(__Vfunc_is_mem__69____VlefCall_1__is_any_store)) 
                                                    | (IData)(__Vfunc_is_mem__69____VlefCall_2__is_sc)) 
                                                   | (IData)(__Vfunc_is_mem__69____VlefCall_3__is_amo_rmw));
                if (((((IData)(vlSelfRef.__VlemCall_17__is_mem) 
                       & (IData)(vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk5__DOT__mis)) 
                      & (IData)(vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk5__DOT__page)) 
                     & ((4U == (0x0000003fU & (vlSelfRef.__PVT__unnamedblk2__DOT__t[17U] 
                                               >> 0x0000000aU))) 
                        | (6U == (0x0000003fU & (vlSelfRef.__PVT__unnamedblk2__DOT__t[17U] 
                                                 >> 0x0000000aU)))))) {
                    __Vtask_s__79__pr = 0U;
                    __Vtask_s__79__tc = 7U;
                    __Vtask_s__79__ec_v = 0U;
                    __Vtask_s__79__etgt = 3U;
                    __Vtask_s__79__ecause = 0U;
                    __Vtask_s__79__esrc = 3U;
                    __Vtask_s__79__sidefx = 0U;
                    __Vtask_s__79__se = 9U;
                    __Vtask_s__79__le = 6U;
                    __Vtask_s__79__ie_v = 0U;
                    __Vtask_s__79__icause = 0U;
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_exception_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 103)->__VnoInFunc_sample(vlSymsp, __Vtask_s__79__icause, (IData)(__Vtask_s__79__ie_v), __Vtask_s__79__le, (IData)(__Vtask_s__79__se), __Vtask_s__79__sidefx, (IData)(__Vtask_s__79__esrc), __Vtask_s__79__ecause, (IData)(__Vtask_s__79__etgt), __Vtask_s__79__ec_v, (IData)(__Vtask_s__79__tc), __Vtask_s__79__pr);
                }
                __Vfunc_is_mem__81__m = vlSelfRef.__PVT__unnamedblk2__DOT__m;
                vlSelfRef.__VlemCall_18__is_mem = 0U;
                __Vfunc_is_any_load__82__m = __Vfunc_is_mem__81__m;
                __Vfunc_is_any_load__82__Vfuncout = 0U;
                __Vfunc_is_load_mn__83__m = __Vfunc_is_any_load__82__m;
                __Vfunc_is_load_mn__83__Vfuncout = 0U;
                __Vfunc_is_load_mn__83__Vfuncout = 
                    (((((((0x000bU == (IData)(__Vfunc_is_load_mn__83__m)) 
                          | (0x000cU == (IData)(__Vfunc_is_load_mn__83__m))) 
                         | (0x000dU == (IData)(__Vfunc_is_load_mn__83__m))) 
                        | (0x000eU == (IData)(__Vfunc_is_load_mn__83__m))) 
                       | (0x000fU == (IData)(__Vfunc_is_load_mn__83__m))) 
                      | (0x0010U == (IData)(__Vfunc_is_load_mn__83__m))) 
                     | (0x0011U == (IData)(__Vfunc_is_load_mn__83__m)));
                __Vfunc_is_any_load__82____VlefCall_0__is_load_mn 
                    = __Vfunc_is_load_mn__83__Vfuncout;
                __Vfunc_is_fp_load__84__m = __Vfunc_is_any_load__82__m;
                __Vfunc_is_fp_load__84__Vfuncout = 0U;
                __Vfunc_is_fp_load__84__Vfuncout = 
                    ((0x0064U == (IData)(__Vfunc_is_fp_load__84__m)) 
                     | (0x0082U == (IData)(__Vfunc_is_fp_load__84__m)));
                __Vfunc_is_any_load__82____VlefCall_1__is_fp_load 
                    = __Vfunc_is_fp_load__84__Vfuncout;
                __Vfunc_is_lr__85__m = __Vfunc_is_any_load__82__m;
                __Vfunc_is_lr__85__Vfuncout = 0U;
                __Vfunc_is_lr__85__Vfuncout = ((0x004eU 
                                                == (IData)(__Vfunc_is_lr__85__m)) 
                                               | (0x0059U 
                                                  == (IData)(__Vfunc_is_lr__85__m)));
                __Vfunc_is_any_load__82____VlefCall_2__is_lr 
                    = __Vfunc_is_lr__85__Vfuncout;
                __Vfunc_is_any_load__82__Vfuncout = 
                    (((IData)(__Vfunc_is_any_load__82____VlefCall_0__is_load_mn) 
                      | (IData)(__Vfunc_is_any_load__82____VlefCall_1__is_fp_load)) 
                     | (IData)(__Vfunc_is_any_load__82____VlefCall_2__is_lr));
                __Vfunc_is_mem__81____VlefCall_0__is_any_load 
                    = __Vfunc_is_any_load__82__Vfuncout;
                __Vfunc_is_any_store__86__m = __Vfunc_is_mem__81__m;
                __Vfunc_is_any_store__86__Vfuncout = 0U;
                __Vfunc_is_store_mn__87__m = __Vfunc_is_any_store__86__m;
                __Vfunc_is_store_mn__87__Vfuncout = 0U;
                __Vfunc_is_store_mn__87__Vfuncout = 
                    ((((0x0012U == (IData)(__Vfunc_is_store_mn__87__m)) 
                       | (0x0013U == (IData)(__Vfunc_is_store_mn__87__m))) 
                      | (0x0014U == (IData)(__Vfunc_is_store_mn__87__m))) 
                     | (0x0015U == (IData)(__Vfunc_is_store_mn__87__m)));
                __Vfunc_is_any_store__86____VlefCall_0__is_store_mn 
                    = __Vfunc_is_store_mn__87__Vfuncout;
                __Vfunc_is_fp_store__88__m = __Vfunc_is_any_store__86__m;
                __Vfunc_is_fp_store__88__Vfuncout = 0U;
                __Vfunc_is_fp_store__88__Vfuncout = 
                    ((0x0065U == (IData)(__Vfunc_is_fp_store__88__m)) 
                     | (0x0083U == (IData)(__Vfunc_is_fp_store__88__m)));
                __Vfunc_is_any_store__86____VlefCall_1__is_fp_store 
                    = __Vfunc_is_fp_store__88__Vfuncout;
                __Vfunc_is_any_store__86__Vfuncout 
                    = ((IData)(__Vfunc_is_any_store__86____VlefCall_0__is_store_mn) 
                       | (IData)(__Vfunc_is_any_store__86____VlefCall_1__is_fp_store));
                __Vfunc_is_mem__81____VlefCall_1__is_any_store 
                    = __Vfunc_is_any_store__86__Vfuncout;
                __Vfunc_is_sc__89__m = __Vfunc_is_mem__81__m;
                __Vfunc_is_sc__89__Vfuncout = 0U;
                __Vfunc_is_sc__89__Vfuncout = ((0x004fU 
                                                == (IData)(__Vfunc_is_sc__89__m)) 
                                               | (0x005aU 
                                                  == (IData)(__Vfunc_is_sc__89__m)));
                __Vfunc_is_mem__81____VlefCall_2__is_sc 
                    = __Vfunc_is_sc__89__Vfuncout;
                __Vfunc_is_amo_rmw__90__m = __Vfunc_is_mem__81__m;
                __Vfunc_is_amo_rmw__90__Vfuncout = 0U;
                __Vfunc_is_amo_rmw__90__Vfuncout = 
                    (((0x0050U <= (IData)(__Vfunc_is_amo_rmw__90__m)) 
                      & (0x0058U >= (IData)(__Vfunc_is_amo_rmw__90__m))) 
                     | ((0x005bU <= (IData)(__Vfunc_is_amo_rmw__90__m)) 
                        & (0x0063U >= (IData)(__Vfunc_is_amo_rmw__90__m))));
                __Vfunc_is_mem__81____VlefCall_3__is_amo_rmw 
                    = __Vfunc_is_amo_rmw__90__Vfuncout;
                vlSelfRef.__VlemCall_18__is_mem = (
                                                   (((IData)(__Vfunc_is_mem__81____VlefCall_0__is_any_load) 
                                                     | (IData)(__Vfunc_is_mem__81____VlefCall_1__is_any_store)) 
                                                    | (IData)(__Vfunc_is_mem__81____VlefCall_2__is_sc)) 
                                                   | (IData)(__Vfunc_is_mem__81____VlefCall_3__is_amo_rmw));
                if (((((IData)(vlSelfRef.__VlemCall_18__is_mem) 
                       & (IData)(vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk5__DOT__page)) 
                      & (IData)(vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk5__DOT__acc)) 
                     & ((0x0dU == (0x0000003fU & (vlSelfRef.__PVT__unnamedblk2__DOT__t[17U] 
                                                  >> 0x0000000aU))) 
                        | (0x0fU == (0x0000003fU & 
                                     (vlSelfRef.__PVT__unnamedblk2__DOT__t[17U] 
                                      >> 0x0000000aU)))))) {
                    __Vtask_s__91__pr = 1U;
                    __Vtask_s__91__tc = 7U;
                    __Vtask_s__91__ec_v = 0U;
                    __Vtask_s__91__etgt = 3U;
                    __Vtask_s__91__ecause = 0U;
                    __Vtask_s__91__esrc = 3U;
                    __Vtask_s__91__sidefx = 0U;
                    __Vtask_s__91__se = 9U;
                    __Vtask_s__91__le = 6U;
                    __Vtask_s__91__ie_v = 0U;
                    __Vtask_s__91__icause = 0U;
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_exception_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 103)->__VnoInFunc_sample(vlSymsp, __Vtask_s__91__icause, (IData)(__Vtask_s__91__ie_v), __Vtask_s__91__le, (IData)(__Vtask_s__91__se), __Vtask_s__91__sidefx, (IData)(__Vtask_s__91__esrc), __Vtask_s__91__ecause, (IData)(__Vtask_s__91__etgt), __Vtask_s__91__ec_v, (IData)(__Vtask_s__91__tc), __Vtask_s__91__pr);
                }
                __Vfunc_is_mem__93__m = vlSelfRef.__PVT__unnamedblk2__DOT__m;
                vlSelfRef.__VlemCall_19__is_mem = 0U;
                __Vfunc_is_any_load__94__m = __Vfunc_is_mem__93__m;
                __Vfunc_is_any_load__94__Vfuncout = 0U;
                __Vfunc_is_load_mn__95__m = __Vfunc_is_any_load__94__m;
                __Vfunc_is_load_mn__95__Vfuncout = 0U;
                __Vfunc_is_load_mn__95__Vfuncout = 
                    (((((((0x000bU == (IData)(__Vfunc_is_load_mn__95__m)) 
                          | (0x000cU == (IData)(__Vfunc_is_load_mn__95__m))) 
                         | (0x000dU == (IData)(__Vfunc_is_load_mn__95__m))) 
                        | (0x000eU == (IData)(__Vfunc_is_load_mn__95__m))) 
                       | (0x000fU == (IData)(__Vfunc_is_load_mn__95__m))) 
                      | (0x0010U == (IData)(__Vfunc_is_load_mn__95__m))) 
                     | (0x0011U == (IData)(__Vfunc_is_load_mn__95__m)));
                __Vfunc_is_any_load__94____VlefCall_0__is_load_mn 
                    = __Vfunc_is_load_mn__95__Vfuncout;
                __Vfunc_is_fp_load__96__m = __Vfunc_is_any_load__94__m;
                __Vfunc_is_fp_load__96__Vfuncout = 0U;
                __Vfunc_is_fp_load__96__Vfuncout = 
                    ((0x0064U == (IData)(__Vfunc_is_fp_load__96__m)) 
                     | (0x0082U == (IData)(__Vfunc_is_fp_load__96__m)));
                __Vfunc_is_any_load__94____VlefCall_1__is_fp_load 
                    = __Vfunc_is_fp_load__96__Vfuncout;
                __Vfunc_is_lr__97__m = __Vfunc_is_any_load__94__m;
                __Vfunc_is_lr__97__Vfuncout = 0U;
                __Vfunc_is_lr__97__Vfuncout = ((0x004eU 
                                                == (IData)(__Vfunc_is_lr__97__m)) 
                                               | (0x0059U 
                                                  == (IData)(__Vfunc_is_lr__97__m)));
                __Vfunc_is_any_load__94____VlefCall_2__is_lr 
                    = __Vfunc_is_lr__97__Vfuncout;
                __Vfunc_is_any_load__94__Vfuncout = 
                    (((IData)(__Vfunc_is_any_load__94____VlefCall_0__is_load_mn) 
                      | (IData)(__Vfunc_is_any_load__94____VlefCall_1__is_fp_load)) 
                     | (IData)(__Vfunc_is_any_load__94____VlefCall_2__is_lr));
                __Vfunc_is_mem__93____VlefCall_0__is_any_load 
                    = __Vfunc_is_any_load__94__Vfuncout;
                __Vfunc_is_any_store__98__m = __Vfunc_is_mem__93__m;
                __Vfunc_is_any_store__98__Vfuncout = 0U;
                __Vfunc_is_store_mn__99__m = __Vfunc_is_any_store__98__m;
                __Vfunc_is_store_mn__99__Vfuncout = 0U;
                __Vfunc_is_store_mn__99__Vfuncout = 
                    ((((0x0012U == (IData)(__Vfunc_is_store_mn__99__m)) 
                       | (0x0013U == (IData)(__Vfunc_is_store_mn__99__m))) 
                      | (0x0014U == (IData)(__Vfunc_is_store_mn__99__m))) 
                     | (0x0015U == (IData)(__Vfunc_is_store_mn__99__m)));
                __Vfunc_is_any_store__98____VlefCall_0__is_store_mn 
                    = __Vfunc_is_store_mn__99__Vfuncout;
                __Vfunc_is_fp_store__100__m = __Vfunc_is_any_store__98__m;
                __Vfunc_is_fp_store__100__Vfuncout = 0U;
                __Vfunc_is_fp_store__100__Vfuncout 
                    = ((0x0065U == (IData)(__Vfunc_is_fp_store__100__m)) 
                       | (0x0083U == (IData)(__Vfunc_is_fp_store__100__m)));
                __Vfunc_is_any_store__98____VlefCall_1__is_fp_store 
                    = __Vfunc_is_fp_store__100__Vfuncout;
                __Vfunc_is_any_store__98__Vfuncout 
                    = ((IData)(__Vfunc_is_any_store__98____VlefCall_0__is_store_mn) 
                       | (IData)(__Vfunc_is_any_store__98____VlefCall_1__is_fp_store));
                __Vfunc_is_mem__93____VlefCall_1__is_any_store 
                    = __Vfunc_is_any_store__98__Vfuncout;
                __Vfunc_is_sc__101__m = __Vfunc_is_mem__93__m;
                __Vfunc_is_sc__101__Vfuncout = 0U;
                __Vfunc_is_sc__101__Vfuncout = ((0x004fU 
                                                 == (IData)(__Vfunc_is_sc__101__m)) 
                                                | (0x005aU 
                                                   == (IData)(__Vfunc_is_sc__101__m)));
                __Vfunc_is_mem__93____VlefCall_2__is_sc 
                    = __Vfunc_is_sc__101__Vfuncout;
                __Vfunc_is_amo_rmw__102__m = __Vfunc_is_mem__93__m;
                __Vfunc_is_amo_rmw__102__Vfuncout = 0U;
                __Vfunc_is_amo_rmw__102__Vfuncout = 
                    (((0x0050U <= (IData)(__Vfunc_is_amo_rmw__102__m)) 
                      & (0x0058U >= (IData)(__Vfunc_is_amo_rmw__102__m))) 
                     | ((0x005bU <= (IData)(__Vfunc_is_amo_rmw__102__m)) 
                        & (0x0063U >= (IData)(__Vfunc_is_amo_rmw__102__m))));
                __Vfunc_is_mem__93____VlefCall_3__is_amo_rmw 
                    = __Vfunc_is_amo_rmw__102__Vfuncout;
                vlSelfRef.__VlemCall_19__is_mem = (
                                                   (((IData)(__Vfunc_is_mem__93____VlefCall_0__is_any_load) 
                                                     | (IData)(__Vfunc_is_mem__93____VlefCall_1__is_any_store)) 
                                                    | (IData)(__Vfunc_is_mem__93____VlefCall_2__is_sc)) 
                                                   | (IData)(__Vfunc_is_mem__93____VlefCall_3__is_amo_rmw));
                if (((((IData)(vlSelfRef.__VlemCall_19__is_mem) 
                       & (IData)(vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk5__DOT__mis)) 
                      & (IData)(vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk5__DOT__acc)) 
                     & ((4U == (0x0000003fU & (vlSelfRef.__PVT__unnamedblk2__DOT__t[17U] 
                                               >> 0x0000000aU))) 
                        | (6U == (0x0000003fU & (vlSelfRef.__PVT__unnamedblk2__DOT__t[17U] 
                                                 >> 0x0000000aU)))))) {
                    __Vtask_s__103__pr = 2U;
                    __Vtask_s__103__tc = 7U;
                    __Vtask_s__103__ec_v = 0U;
                    __Vtask_s__103__etgt = 3U;
                    __Vtask_s__103__ecause = 0U;
                    __Vtask_s__103__esrc = 3U;
                    __Vtask_s__103__sidefx = 0U;
                    __Vtask_s__103__se = 9U;
                    __Vtask_s__103__le = 6U;
                    __Vtask_s__103__ie_v = 0U;
                    __Vtask_s__103__icause = 0U;
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_exception_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 103)->__VnoInFunc_sample(vlSymsp, __Vtask_s__103__icause, (IData)(__Vtask_s__103__ie_v), __Vtask_s__103__le, (IData)(__Vtask_s__103__se), __Vtask_s__103__sidefx, (IData)(__Vtask_s__103__esrc), __Vtask_s__103__ecause, (IData)(__Vtask_s__103__etgt), __Vtask_s__103__ec_v, (IData)(__Vtask_s__103__tc), __Vtask_s__103__pr);
                }
                if ((((IData)(vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk5__DOT__hook) 
                      >> 6U) & VL_LTES_III(32, 2U, 
                                           VL_COUNTONES_I(
                                                          (7U 
                                                           & (IData)(vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk5__DOT__hook)))))) {
                    vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk5__DOT__unnamedblk6__DOT__exp 
                        = ((2U & (IData)(vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk5__DOT__hook))
                            ? 0x0cU : ((4U & (IData)(vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk5__DOT__hook))
                                        ? 1U : 0U));
                    if (((0x0000003fU & (vlSelfRef.__PVT__unnamedblk2__DOT__t[17U] 
                                         >> 0x0000000aU)) 
                         == (IData)(vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk5__DOT__unnamedblk6__DOT__exp))) {
                        __Vtask_s__105__pr = 3U;
                        __Vtask_s__105__tc = 7U;
                        __Vtask_s__105__ec_v = 0U;
                        __Vtask_s__105__etgt = 3U;
                        __Vtask_s__105__ecause = 0U;
                        __Vtask_s__105__esrc = 3U;
                        __Vtask_s__105__sidefx = 0U;
                        __Vtask_s__105__se = 9U;
                        __Vtask_s__105__le = 6U;
                        __Vtask_s__105__ie_v = 0U;
                        __Vtask_s__105__icause = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_exception_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 103)->__VnoInFunc_sample(vlSymsp, __Vtask_s__105__icause, (IData)(__Vtask_s__105__ie_v), __Vtask_s__105__le, (IData)(__Vtask_s__105__se), __Vtask_s__105__sidefx, (IData)(__Vtask_s__105__esrc), __Vtask_s__105__ecause, (IData)(__Vtask_s__105__etgt), __Vtask_s__105__ec_v, (IData)(__Vtask_s__105__tc), __Vtask_s__105__pr);
                    }
                }
                if ((IData)(((((IData)(vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk5__DOT__hook) 
                               >> 5U) & (0x00000800U 
                                         == (0x0000fc00U 
                                             & vlSelfRef.__PVT__unnamedblk2__DOT__t[17U]))) 
                             & (0U != (0x0000001fU 
                                       & (IData)(vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk5__DOT__hook)))))) {
                    __Vtask_s__107__pr = 4U;
                    __Vtask_s__107__tc = 7U;
                    __Vtask_s__107__ec_v = 0U;
                    __Vtask_s__107__etgt = 3U;
                    __Vtask_s__107__ecause = 0U;
                    __Vtask_s__107__esrc = 3U;
                    __Vtask_s__107__sidefx = 0U;
                    __Vtask_s__107__se = 9U;
                    __Vtask_s__107__le = 6U;
                    __Vtask_s__107__ie_v = 0U;
                    __Vtask_s__107__icause = 0U;
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_exception_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/exception_cov.sv", 103)->__VnoInFunc_sample(vlSymsp, __Vtask_s__107__icause, (IData)(__Vtask_s__107__ie_v), __Vtask_s__107__le, (IData)(__Vtask_s__107__se), __Vtask_s__107__sidefx, (IData)(__Vtask_s__107__esrc), __Vtask_s__107__ecause, (IData)(__Vtask_s__107__etgt), __Vtask_s__107__ec_v, (IData)(__Vtask_s__107__tc), __Vtask_s__107__pr);
                }
                if ((0ULL == (((QData)((IData)(vlSelfRef.__PVT__unnamedblk2__DOT__t[16U])) 
                               << 0x00000021U) | (((QData)((IData)(vlSelfRef.__PVT__unnamedblk2__DOT__t[15U])) 
                                                   << 1U) 
                                                  | ((QData)((IData)(vlSelfRef.__PVT__unnamedblk2__DOT__t[14U])) 
                                                     >> 0x0000001fU))))) {
                    vlSymsp->TOP__cva6_cov_pkg.__PVT__tb_fault_setup_mask = 0U;
                }
            }
        }
    } else {
        vlSelfRef.__PVT__post_v = 0U;
        vlSelfRef.__PVT__sfx_v = 0U;
    }
}
