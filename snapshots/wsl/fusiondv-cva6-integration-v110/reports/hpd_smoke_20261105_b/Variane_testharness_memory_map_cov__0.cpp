// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

extern const VlWide<18>/*575:0*/ Variane_testharness__ConstPool__CONST_h523eb417_0;

void Variane_testharness_memory_map_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_memory_map_cov__0(Variane_testharness_memory_map_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_memory_map_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_memory_map_cov__0\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    VlWide<18>/*547:0*/ __Vtask_do_rec__1__r;
    VL_ZERO_W(548, __Vtask_do_rec__1__r);
    CData/*0:0*/ __Vtask_do_rec__1__trapped;
    __Vtask_do_rec__1__trapped = 0;
    QData/*63:0*/ __Vtask_do_rec__1__cause;
    __Vtask_do_rec__1__cause = 0;
    IData/*31:0*/ __Vtask_do_rec__1____VlefCall_7__mem_size_log2;
    __Vtask_do_rec__1____VlefCall_7__mem_size_log2 = 0;
    CData/*0:0*/ __Vtask_do_rec__1____VlefCall_6__is_atomic;
    __Vtask_do_rec__1____VlefCall_6__is_atomic = 0;
    CData/*2:0*/ __Vtask_do_rec__1____VlefCond_5;
    __Vtask_do_rec__1____VlefCond_5 = 0;
    CData/*0:0*/ __Vtask_do_rec__1____VlefCall_4__is_any_store;
    __Vtask_do_rec__1____VlefCall_4__is_any_store = 0;
    CData/*0:0*/ __Vtask_do_rec__1____VlefCall_3__is_sc;
    __Vtask_do_rec__1____VlefCall_3__is_sc = 0;
    CData/*0:0*/ __Vtask_do_rec__1____VlefCall_2__is_lr;
    __Vtask_do_rec__1____VlefCall_2__is_lr = 0;
    CData/*0:0*/ __Vtask_do_rec__1____VlefCall_1__is_amo_rmw;
    __Vtask_do_rec__1____VlefCall_1__is_amo_rmw = 0;
    CData/*0:0*/ __Vtask_do_rec__1____VlefCall_0__is_mem;
    __Vtask_do_rec__1____VlefCall_0__is_mem = 0;
    CData/*0:0*/ __Vtask_do_rec__1__unnamedblk3__DOT__ffault;
    __Vtask_do_rec__1__unnamedblk3__DOT__ffault = 0;
    CData/*2:0*/ __Vtask_do_rec__1__unnamedblk4__DOT__acc;
    __Vtask_do_rec__1__unnamedblk4__DOT__acc = 0;
    CData/*0:0*/ __Vtask_do_rec__1__unnamedblk4__DOT__dfault;
    __Vtask_do_rec__1__unnamedblk4__DOT__dfault = 0;
    QData/*63:0*/ __Vtask_do_rec__1__unnamedblk4__DOT__a;
    __Vtask_do_rec__1__unnamedblk4__DOT__a = 0;
    QData/*63:0*/ __Vtask_access__2__a;
    __Vtask_access__2__a = 0;
    IData/*31:0*/ __Vtask_access__2__sz;
    __Vtask_access__2__sz = 0;
    CData/*2:0*/ __Vtask_access__2__acc;
    __Vtask_access__2__acc = 0;
    CData/*0:0*/ __Vtask_access__2__fault;
    __Vtask_access__2__fault = 0;
    CData/*0:0*/ __Vtask_access__2__dbg;
    __Vtask_access__2__dbg = 0;
    CData/*0:0*/ __Vtask_access__2__is_fetch;
    __Vtask_access__2__is_fetch = 0;
    CData/*0:0*/ __Vtask_access__2__trapped;
    __Vtask_access__2__trapped = 0;
    CData/*0:0*/ __Vtask_access__2____VlefCall_0__hits_boundary;
    __Vtask_access__2____VlefCall_0__hits_boundary = 0;
    IData/*31:0*/ __Vtask_access__2__unnamedblk1__DOT__r;
    __Vtask_access__2__unnamedblk1__DOT__r = 0;
    IData/*31:0*/ __Vtask_access__2__unnamedblk1__DOT__unnamedblk2__DOT__b;
    __Vtask_access__2__unnamedblk1__DOT__unnamedblk2__DOT__b = 0;
    CData/*3:0*/ __Vtask_access__2__rg;
    __Vtask_access__2__rg = 0;
    CData/*3:0*/ __Vfunc_region_of__3__Vfuncout;
    __Vfunc_region_of__3__Vfuncout = 0;
    QData/*63:0*/ __Vfunc_region_of__3__a;
    __Vfunc_region_of__3__a = 0;
    CData/*0:0*/ __Vfunc_hits_boundary__4__Vfuncout;
    __Vfunc_hits_boundary__4__Vfuncout = 0;
    QData/*63:0*/ __Vfunc_hits_boundary__4__a;
    __Vfunc_hits_boundary__4__a = 0;
    IData/*31:0*/ __Vfunc_hits_boundary__4__sz_bytes;
    __Vfunc_hits_boundary__4__sz_bytes = 0;
    IData/*31:0*/ __Vfunc_hits_boundary__4__r;
    __Vfunc_hits_boundary__4__r = 0;
    CData/*1:0*/ __Vfunc_hits_boundary__4__b;
    __Vfunc_hits_boundary__4__b = 0;
    QData/*63:0*/ __Vfunc_hits_boundary__4__t;
    __Vfunc_hits_boundary__4__t = 0;
    CData/*0:0*/ __Vfunc_is_mem__11__Vfuncout;
    __Vfunc_is_mem__11__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_mem__11__m;
    __Vfunc_is_mem__11__m = 0;
    CData/*0:0*/ __Vfunc_is_mem__11____VlefCall_3__is_amo_rmw;
    __Vfunc_is_mem__11____VlefCall_3__is_amo_rmw = 0;
    CData/*0:0*/ __Vfunc_is_mem__11____VlefCall_2__is_sc;
    __Vfunc_is_mem__11____VlefCall_2__is_sc = 0;
    CData/*0:0*/ __Vfunc_is_mem__11____VlefCall_1__is_any_store;
    __Vfunc_is_mem__11____VlefCall_1__is_any_store = 0;
    CData/*0:0*/ __Vfunc_is_mem__11____VlefCall_0__is_any_load;
    __Vfunc_is_mem__11____VlefCall_0__is_any_load = 0;
    CData/*0:0*/ __Vfunc_is_any_load__12__Vfuncout;
    __Vfunc_is_any_load__12__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_any_load__12__m;
    __Vfunc_is_any_load__12__m = 0;
    CData/*0:0*/ __Vfunc_is_any_load__12____VlefCall_2__is_lr;
    __Vfunc_is_any_load__12____VlefCall_2__is_lr = 0;
    CData/*0:0*/ __Vfunc_is_any_load__12____VlefCall_1__is_fp_load;
    __Vfunc_is_any_load__12____VlefCall_1__is_fp_load = 0;
    CData/*0:0*/ __Vfunc_is_any_load__12____VlefCall_0__is_load_mn;
    __Vfunc_is_any_load__12____VlefCall_0__is_load_mn = 0;
    CData/*0:0*/ __Vfunc_is_load_mn__13__Vfuncout;
    __Vfunc_is_load_mn__13__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_load_mn__13__m;
    __Vfunc_is_load_mn__13__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_load__14__Vfuncout;
    __Vfunc_is_fp_load__14__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_load__14__m;
    __Vfunc_is_fp_load__14__m = 0;
    CData/*0:0*/ __Vfunc_is_lr__15__Vfuncout;
    __Vfunc_is_lr__15__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_lr__15__m;
    __Vfunc_is_lr__15__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__16__Vfuncout;
    __Vfunc_is_any_store__16__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_any_store__16__m;
    __Vfunc_is_any_store__16__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__16____VlefCall_1__is_fp_store;
    __Vfunc_is_any_store__16____VlefCall_1__is_fp_store = 0;
    CData/*0:0*/ __Vfunc_is_any_store__16____VlefCall_0__is_store_mn;
    __Vfunc_is_any_store__16____VlefCall_0__is_store_mn = 0;
    CData/*0:0*/ __Vfunc_is_store_mn__17__Vfuncout;
    __Vfunc_is_store_mn__17__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_store_mn__17__m;
    __Vfunc_is_store_mn__17__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_store__18__Vfuncout;
    __Vfunc_is_fp_store__18__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_store__18__m;
    __Vfunc_is_fp_store__18__m = 0;
    CData/*0:0*/ __Vfunc_is_sc__19__Vfuncout;
    __Vfunc_is_sc__19__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_sc__19__m;
    __Vfunc_is_sc__19__m = 0;
    CData/*0:0*/ __Vfunc_is_amo_rmw__20__Vfuncout;
    __Vfunc_is_amo_rmw__20__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_amo_rmw__20__m;
    __Vfunc_is_amo_rmw__20__m = 0;
    CData/*0:0*/ __Vfunc_is_amo_rmw__21__Vfuncout;
    __Vfunc_is_amo_rmw__21__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_amo_rmw__21__m;
    __Vfunc_is_amo_rmw__21__m = 0;
    CData/*0:0*/ __Vfunc_is_lr__22__Vfuncout;
    __Vfunc_is_lr__22__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_lr__22__m;
    __Vfunc_is_lr__22__m = 0;
    CData/*0:0*/ __Vfunc_is_sc__23__Vfuncout;
    __Vfunc_is_sc__23__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_sc__23__m;
    __Vfunc_is_sc__23__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__24__Vfuncout;
    __Vfunc_is_any_store__24__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_any_store__24__m;
    __Vfunc_is_any_store__24__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__24____VlefCall_1__is_fp_store;
    __Vfunc_is_any_store__24____VlefCall_1__is_fp_store = 0;
    CData/*0:0*/ __Vfunc_is_any_store__24____VlefCall_0__is_store_mn;
    __Vfunc_is_any_store__24____VlefCall_0__is_store_mn = 0;
    CData/*0:0*/ __Vfunc_is_store_mn__25__Vfuncout;
    __Vfunc_is_store_mn__25__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_store_mn__25__m;
    __Vfunc_is_store_mn__25__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_store__26__Vfuncout;
    __Vfunc_is_fp_store__26__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_store__26__m;
    __Vfunc_is_fp_store__26__m = 0;
    CData/*0:0*/ __Vfunc_is_atomic__27__Vfuncout;
    __Vfunc_is_atomic__27__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_atomic__27__m;
    __Vfunc_is_atomic__27__m = 0;
    CData/*0:0*/ __Vfunc_is_atomic__27____VlefCall_2__is_amo_rmw;
    __Vfunc_is_atomic__27____VlefCall_2__is_amo_rmw = 0;
    CData/*0:0*/ __Vfunc_is_atomic__27____VlefCall_1__is_sc;
    __Vfunc_is_atomic__27____VlefCall_1__is_sc = 0;
    CData/*0:0*/ __Vfunc_is_atomic__27____VlefCall_0__is_lr;
    __Vfunc_is_atomic__27____VlefCall_0__is_lr = 0;
    CData/*0:0*/ __Vfunc_is_lr__28__Vfuncout;
    __Vfunc_is_lr__28__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_lr__28__m;
    __Vfunc_is_lr__28__m = 0;
    CData/*0:0*/ __Vfunc_is_sc__29__Vfuncout;
    __Vfunc_is_sc__29__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_sc__29__m;
    __Vfunc_is_sc__29__m = 0;
    CData/*0:0*/ __Vfunc_is_amo_rmw__30__Vfuncout;
    __Vfunc_is_amo_rmw__30__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_amo_rmw__30__m;
    __Vfunc_is_amo_rmw__30__m = 0;
    IData/*31:0*/ __Vfunc_mem_size_log2__31__Vfuncout;
    __Vfunc_mem_size_log2__31__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_mem_size_log2__31__m;
    __Vfunc_mem_size_log2__31__m = 0;
    QData/*63:0*/ __Vtask_access__32__a;
    __Vtask_access__32__a = 0;
    IData/*31:0*/ __Vtask_access__32__sz;
    __Vtask_access__32__sz = 0;
    CData/*2:0*/ __Vtask_access__32__acc;
    __Vtask_access__32__acc = 0;
    CData/*0:0*/ __Vtask_access__32__fault;
    __Vtask_access__32__fault = 0;
    CData/*0:0*/ __Vtask_access__32__dbg;
    __Vtask_access__32__dbg = 0;
    CData/*0:0*/ __Vtask_access__32__is_fetch;
    __Vtask_access__32__is_fetch = 0;
    CData/*0:0*/ __Vtask_access__32__trapped;
    __Vtask_access__32__trapped = 0;
    CData/*0:0*/ __Vtask_access__32____VlefCall_0__hits_boundary;
    __Vtask_access__32____VlefCall_0__hits_boundary = 0;
    IData/*31:0*/ __Vtask_access__32__unnamedblk1__DOT__r;
    __Vtask_access__32__unnamedblk1__DOT__r = 0;
    IData/*31:0*/ __Vtask_access__32__unnamedblk1__DOT__unnamedblk2__DOT__b;
    __Vtask_access__32__unnamedblk1__DOT__unnamedblk2__DOT__b = 0;
    CData/*3:0*/ __Vtask_access__32__rg;
    __Vtask_access__32__rg = 0;
    CData/*3:0*/ __Vfunc_region_of__33__Vfuncout;
    __Vfunc_region_of__33__Vfuncout = 0;
    QData/*63:0*/ __Vfunc_region_of__33__a;
    __Vfunc_region_of__33__a = 0;
    CData/*0:0*/ __Vfunc_hits_boundary__34__Vfuncout;
    __Vfunc_hits_boundary__34__Vfuncout = 0;
    QData/*63:0*/ __Vfunc_hits_boundary__34__a;
    __Vfunc_hits_boundary__34__a = 0;
    IData/*31:0*/ __Vfunc_hits_boundary__34__sz_bytes;
    __Vfunc_hits_boundary__34__sz_bytes = 0;
    IData/*31:0*/ __Vfunc_hits_boundary__34__r;
    __Vfunc_hits_boundary__34__r = 0;
    CData/*1:0*/ __Vfunc_hits_boundary__34__b;
    __Vfunc_hits_boundary__34__b = 0;
    QData/*63:0*/ __Vfunc_hits_boundary__34__t;
    __Vfunc_hits_boundary__34__t = 0;
    VlWide<18>/*547:0*/ __Vtask_do_rec__41__r;
    VL_ZERO_W(548, __Vtask_do_rec__41__r);
    CData/*0:0*/ __Vtask_do_rec__41__trapped;
    __Vtask_do_rec__41__trapped = 0;
    QData/*63:0*/ __Vtask_do_rec__41__cause;
    __Vtask_do_rec__41__cause = 0;
    IData/*31:0*/ __Vtask_do_rec__41____VlefCall_7__mem_size_log2;
    __Vtask_do_rec__41____VlefCall_7__mem_size_log2 = 0;
    CData/*0:0*/ __Vtask_do_rec__41____VlefCall_6__is_atomic;
    __Vtask_do_rec__41____VlefCall_6__is_atomic = 0;
    CData/*2:0*/ __Vtask_do_rec__41____VlefCond_5;
    __Vtask_do_rec__41____VlefCond_5 = 0;
    CData/*0:0*/ __Vtask_do_rec__41____VlefCall_4__is_any_store;
    __Vtask_do_rec__41____VlefCall_4__is_any_store = 0;
    CData/*0:0*/ __Vtask_do_rec__41____VlefCall_3__is_sc;
    __Vtask_do_rec__41____VlefCall_3__is_sc = 0;
    CData/*0:0*/ __Vtask_do_rec__41____VlefCall_2__is_lr;
    __Vtask_do_rec__41____VlefCall_2__is_lr = 0;
    CData/*0:0*/ __Vtask_do_rec__41____VlefCall_1__is_amo_rmw;
    __Vtask_do_rec__41____VlefCall_1__is_amo_rmw = 0;
    CData/*0:0*/ __Vtask_do_rec__41____VlefCall_0__is_mem;
    __Vtask_do_rec__41____VlefCall_0__is_mem = 0;
    CData/*0:0*/ __Vtask_do_rec__41__unnamedblk3__DOT__ffault;
    __Vtask_do_rec__41__unnamedblk3__DOT__ffault = 0;
    CData/*2:0*/ __Vtask_do_rec__41__unnamedblk4__DOT__acc;
    __Vtask_do_rec__41__unnamedblk4__DOT__acc = 0;
    CData/*0:0*/ __Vtask_do_rec__41__unnamedblk4__DOT__dfault;
    __Vtask_do_rec__41__unnamedblk4__DOT__dfault = 0;
    QData/*63:0*/ __Vtask_do_rec__41__unnamedblk4__DOT__a;
    __Vtask_do_rec__41__unnamedblk4__DOT__a = 0;
    QData/*63:0*/ __Vtask_access__42__a;
    __Vtask_access__42__a = 0;
    IData/*31:0*/ __Vtask_access__42__sz;
    __Vtask_access__42__sz = 0;
    CData/*2:0*/ __Vtask_access__42__acc;
    __Vtask_access__42__acc = 0;
    CData/*0:0*/ __Vtask_access__42__fault;
    __Vtask_access__42__fault = 0;
    CData/*0:0*/ __Vtask_access__42__dbg;
    __Vtask_access__42__dbg = 0;
    CData/*0:0*/ __Vtask_access__42__is_fetch;
    __Vtask_access__42__is_fetch = 0;
    CData/*0:0*/ __Vtask_access__42__trapped;
    __Vtask_access__42__trapped = 0;
    CData/*0:0*/ __Vtask_access__42____VlefCall_0__hits_boundary;
    __Vtask_access__42____VlefCall_0__hits_boundary = 0;
    IData/*31:0*/ __Vtask_access__42__unnamedblk1__DOT__r;
    __Vtask_access__42__unnamedblk1__DOT__r = 0;
    IData/*31:0*/ __Vtask_access__42__unnamedblk1__DOT__unnamedblk2__DOT__b;
    __Vtask_access__42__unnamedblk1__DOT__unnamedblk2__DOT__b = 0;
    CData/*3:0*/ __Vtask_access__42__rg;
    __Vtask_access__42__rg = 0;
    CData/*3:0*/ __Vfunc_region_of__43__Vfuncout;
    __Vfunc_region_of__43__Vfuncout = 0;
    QData/*63:0*/ __Vfunc_region_of__43__a;
    __Vfunc_region_of__43__a = 0;
    CData/*0:0*/ __Vfunc_hits_boundary__44__Vfuncout;
    __Vfunc_hits_boundary__44__Vfuncout = 0;
    QData/*63:0*/ __Vfunc_hits_boundary__44__a;
    __Vfunc_hits_boundary__44__a = 0;
    IData/*31:0*/ __Vfunc_hits_boundary__44__sz_bytes;
    __Vfunc_hits_boundary__44__sz_bytes = 0;
    IData/*31:0*/ __Vfunc_hits_boundary__44__r;
    __Vfunc_hits_boundary__44__r = 0;
    CData/*1:0*/ __Vfunc_hits_boundary__44__b;
    __Vfunc_hits_boundary__44__b = 0;
    QData/*63:0*/ __Vfunc_hits_boundary__44__t;
    __Vfunc_hits_boundary__44__t = 0;
    CData/*0:0*/ __Vfunc_is_mem__51__Vfuncout;
    __Vfunc_is_mem__51__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_mem__51__m;
    __Vfunc_is_mem__51__m = 0;
    CData/*0:0*/ __Vfunc_is_mem__51____VlefCall_3__is_amo_rmw;
    __Vfunc_is_mem__51____VlefCall_3__is_amo_rmw = 0;
    CData/*0:0*/ __Vfunc_is_mem__51____VlefCall_2__is_sc;
    __Vfunc_is_mem__51____VlefCall_2__is_sc = 0;
    CData/*0:0*/ __Vfunc_is_mem__51____VlefCall_1__is_any_store;
    __Vfunc_is_mem__51____VlefCall_1__is_any_store = 0;
    CData/*0:0*/ __Vfunc_is_mem__51____VlefCall_0__is_any_load;
    __Vfunc_is_mem__51____VlefCall_0__is_any_load = 0;
    CData/*0:0*/ __Vfunc_is_any_load__52__Vfuncout;
    __Vfunc_is_any_load__52__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_any_load__52__m;
    __Vfunc_is_any_load__52__m = 0;
    CData/*0:0*/ __Vfunc_is_any_load__52____VlefCall_2__is_lr;
    __Vfunc_is_any_load__52____VlefCall_2__is_lr = 0;
    CData/*0:0*/ __Vfunc_is_any_load__52____VlefCall_1__is_fp_load;
    __Vfunc_is_any_load__52____VlefCall_1__is_fp_load = 0;
    CData/*0:0*/ __Vfunc_is_any_load__52____VlefCall_0__is_load_mn;
    __Vfunc_is_any_load__52____VlefCall_0__is_load_mn = 0;
    CData/*0:0*/ __Vfunc_is_load_mn__53__Vfuncout;
    __Vfunc_is_load_mn__53__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_load_mn__53__m;
    __Vfunc_is_load_mn__53__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_load__54__Vfuncout;
    __Vfunc_is_fp_load__54__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_load__54__m;
    __Vfunc_is_fp_load__54__m = 0;
    CData/*0:0*/ __Vfunc_is_lr__55__Vfuncout;
    __Vfunc_is_lr__55__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_lr__55__m;
    __Vfunc_is_lr__55__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__56__Vfuncout;
    __Vfunc_is_any_store__56__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_any_store__56__m;
    __Vfunc_is_any_store__56__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__56____VlefCall_1__is_fp_store;
    __Vfunc_is_any_store__56____VlefCall_1__is_fp_store = 0;
    CData/*0:0*/ __Vfunc_is_any_store__56____VlefCall_0__is_store_mn;
    __Vfunc_is_any_store__56____VlefCall_0__is_store_mn = 0;
    CData/*0:0*/ __Vfunc_is_store_mn__57__Vfuncout;
    __Vfunc_is_store_mn__57__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_store_mn__57__m;
    __Vfunc_is_store_mn__57__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_store__58__Vfuncout;
    __Vfunc_is_fp_store__58__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_store__58__m;
    __Vfunc_is_fp_store__58__m = 0;
    CData/*0:0*/ __Vfunc_is_sc__59__Vfuncout;
    __Vfunc_is_sc__59__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_sc__59__m;
    __Vfunc_is_sc__59__m = 0;
    CData/*0:0*/ __Vfunc_is_amo_rmw__60__Vfuncout;
    __Vfunc_is_amo_rmw__60__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_amo_rmw__60__m;
    __Vfunc_is_amo_rmw__60__m = 0;
    CData/*0:0*/ __Vfunc_is_amo_rmw__61__Vfuncout;
    __Vfunc_is_amo_rmw__61__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_amo_rmw__61__m;
    __Vfunc_is_amo_rmw__61__m = 0;
    CData/*0:0*/ __Vfunc_is_lr__62__Vfuncout;
    __Vfunc_is_lr__62__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_lr__62__m;
    __Vfunc_is_lr__62__m = 0;
    CData/*0:0*/ __Vfunc_is_sc__63__Vfuncout;
    __Vfunc_is_sc__63__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_sc__63__m;
    __Vfunc_is_sc__63__m = 0;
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
    CData/*0:0*/ __Vfunc_is_atomic__67__Vfuncout;
    __Vfunc_is_atomic__67__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_atomic__67__m;
    __Vfunc_is_atomic__67__m = 0;
    CData/*0:0*/ __Vfunc_is_atomic__67____VlefCall_2__is_amo_rmw;
    __Vfunc_is_atomic__67____VlefCall_2__is_amo_rmw = 0;
    CData/*0:0*/ __Vfunc_is_atomic__67____VlefCall_1__is_sc;
    __Vfunc_is_atomic__67____VlefCall_1__is_sc = 0;
    CData/*0:0*/ __Vfunc_is_atomic__67____VlefCall_0__is_lr;
    __Vfunc_is_atomic__67____VlefCall_0__is_lr = 0;
    CData/*0:0*/ __Vfunc_is_lr__68__Vfuncout;
    __Vfunc_is_lr__68__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_lr__68__m;
    __Vfunc_is_lr__68__m = 0;
    CData/*0:0*/ __Vfunc_is_sc__69__Vfuncout;
    __Vfunc_is_sc__69__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_sc__69__m;
    __Vfunc_is_sc__69__m = 0;
    CData/*0:0*/ __Vfunc_is_amo_rmw__70__Vfuncout;
    __Vfunc_is_amo_rmw__70__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_amo_rmw__70__m;
    __Vfunc_is_amo_rmw__70__m = 0;
    IData/*31:0*/ __Vfunc_mem_size_log2__71__Vfuncout;
    __Vfunc_mem_size_log2__71__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_mem_size_log2__71__m;
    __Vfunc_mem_size_log2__71__m = 0;
    QData/*63:0*/ __Vtask_access__72__a;
    __Vtask_access__72__a = 0;
    IData/*31:0*/ __Vtask_access__72__sz;
    __Vtask_access__72__sz = 0;
    CData/*2:0*/ __Vtask_access__72__acc;
    __Vtask_access__72__acc = 0;
    CData/*0:0*/ __Vtask_access__72__fault;
    __Vtask_access__72__fault = 0;
    CData/*0:0*/ __Vtask_access__72__dbg;
    __Vtask_access__72__dbg = 0;
    CData/*0:0*/ __Vtask_access__72__is_fetch;
    __Vtask_access__72__is_fetch = 0;
    CData/*0:0*/ __Vtask_access__72__trapped;
    __Vtask_access__72__trapped = 0;
    CData/*0:0*/ __Vtask_access__72____VlefCall_0__hits_boundary;
    __Vtask_access__72____VlefCall_0__hits_boundary = 0;
    IData/*31:0*/ __Vtask_access__72__unnamedblk1__DOT__r;
    __Vtask_access__72__unnamedblk1__DOT__r = 0;
    IData/*31:0*/ __Vtask_access__72__unnamedblk1__DOT__unnamedblk2__DOT__b;
    __Vtask_access__72__unnamedblk1__DOT__unnamedblk2__DOT__b = 0;
    CData/*3:0*/ __Vtask_access__72__rg;
    __Vtask_access__72__rg = 0;
    CData/*3:0*/ __Vfunc_region_of__73__Vfuncout;
    __Vfunc_region_of__73__Vfuncout = 0;
    QData/*63:0*/ __Vfunc_region_of__73__a;
    __Vfunc_region_of__73__a = 0;
    CData/*0:0*/ __Vfunc_hits_boundary__74__Vfuncout;
    __Vfunc_hits_boundary__74__Vfuncout = 0;
    QData/*63:0*/ __Vfunc_hits_boundary__74__a;
    __Vfunc_hits_boundary__74__a = 0;
    IData/*31:0*/ __Vfunc_hits_boundary__74__sz_bytes;
    __Vfunc_hits_boundary__74__sz_bytes = 0;
    IData/*31:0*/ __Vfunc_hits_boundary__74__r;
    __Vfunc_hits_boundary__74__r = 0;
    CData/*1:0*/ __Vfunc_hits_boundary__74__b;
    __Vfunc_hits_boundary__74__b = 0;
    QData/*63:0*/ __Vfunc_hits_boundary__74__t;
    __Vfunc_hits_boundary__74__t = 0;
    VlWide<18>/*575:0*/ __Vtemp_1;
    IData/*31:0*/ __VExpandSel_WordIdx_1;
    IData/*31:0*/ __VExpandSel_LoShift_1;
    CData/*0:0*/ __VExpandSel_Aligned_1;
    IData/*31:0*/ __VExpandSel_HiShift_1;
    IData/*31:0*/ __VExpandSel_HiMask_1;
    // Body
    if ((8U & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_rstgen_main__DOT__i_rstgen_bypass__DOT__synch_regs_q))) {
        if ((((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__req_nodes__BRA__0__KET__) 
              & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__data_nodes__BRA__69__03a0__KET__[2U] 
                 >> 1U)) | ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__req_nodes__BRA__0__KET__) 
                            & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__data_nodes__BRA__134__03a0__KET__[2U] 
                               >> 2U)))) {
            vlSelfRef.__PVT__since_bus_err = 0U;
        } else if ((0x00000020U > vlSelfRef.__PVT__since_bus_err)) {
            vlSelfRef.__PVT__since_bus_err = ((IData)(1U) 
                                              + vlSelfRef.__PVT__since_bus_err);
        }
        vlSelfRef.__PVT__unnamedblk5__DOT__i = 0U;
        while ((2U > vlSelfRef.__PVT__unnamedblk5__DOT__i)) {
            if ((1U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                       [(((IData)(0x00000223U) + (0x000007ffU 
                                                  & ((IData)(0x00000224U) 
                                                     * vlSelfRef.__PVT__unnamedblk5__DOT__i))) 
                         >> 5U)] >> (0x0000001fU & 
                                     ((IData)(0x00000223U) 
                                      + (0x000007ffU 
                                         & ((IData)(0x00000224U) 
                                            * vlSelfRef.__PVT__unnamedblk5__DOT__i))))))) {
                __Vtask_do_rec__1__cause = 0ULL;
                __Vtask_do_rec__1__trapped = 0U;
                if ((0x0447U >= (0x000007ffU & ((IData)(0x00000224U) 
                                                * vlSelfRef.__PVT__unnamedblk5__DOT__i)))) {
                    __VExpandSel_WordIdx_1 = (0x0000003fU 
                                              & (((IData)(0x00000224U) 
                                                  * vlSelfRef.__PVT__unnamedblk5__DOT__i) 
                                                 >> 5U));
                    __VExpandSel_LoShift_1 = (0x0000001fU 
                                              & ((IData)(0x00000224U) 
                                                 * vlSelfRef.__PVT__unnamedblk5__DOT__i));
                    __VExpandSel_Aligned_1 = (0U == __VExpandSel_LoShift_1);
                    if (__VExpandSel_Aligned_1) {
                        __VExpandSel_HiShift_1 = 0U;
                        __VExpandSel_HiMask_1 = 0U;
                    } else {
                        __VExpandSel_HiShift_1 = ((IData)(0x00000020U) 
                                                  - __VExpandSel_LoShift_1);
                        __VExpandSel_HiMask_1 = 0xffffffffU;
                    }
                    __Vtemp_1[0U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                       [((IData)(1U) 
                                         + __VExpandSel_WordIdx_1)] 
                                       << __VExpandSel_HiShift_1) 
                                      & __VExpandSel_HiMask_1) 
                                     | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [__VExpandSel_WordIdx_1] 
                                        >> __VExpandSel_LoShift_1));
                    __Vtemp_1[1U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                       [((IData)(2U) 
                                         + __VExpandSel_WordIdx_1)] 
                                       << __VExpandSel_HiShift_1) 
                                      & __VExpandSel_HiMask_1) 
                                     | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(1U) 
                                          + __VExpandSel_WordIdx_1)] 
                                        >> __VExpandSel_LoShift_1));
                    __Vtemp_1[2U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                       [((IData)(3U) 
                                         + __VExpandSel_WordIdx_1)] 
                                       << __VExpandSel_HiShift_1) 
                                      & __VExpandSel_HiMask_1) 
                                     | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(2U) 
                                          + __VExpandSel_WordIdx_1)] 
                                        >> __VExpandSel_LoShift_1));
                    __Vtemp_1[3U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                       [((IData)(4U) 
                                         + __VExpandSel_WordIdx_1)] 
                                       << __VExpandSel_HiShift_1) 
                                      & __VExpandSel_HiMask_1) 
                                     | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(3U) 
                                          + __VExpandSel_WordIdx_1)] 
                                        >> __VExpandSel_LoShift_1));
                    __Vtemp_1[4U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                       [((IData)(5U) 
                                         + __VExpandSel_WordIdx_1)] 
                                       << __VExpandSel_HiShift_1) 
                                      & __VExpandSel_HiMask_1) 
                                     | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(4U) 
                                          + __VExpandSel_WordIdx_1)] 
                                        >> __VExpandSel_LoShift_1));
                    __Vtemp_1[5U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                       [((IData)(6U) 
                                         + __VExpandSel_WordIdx_1)] 
                                       << __VExpandSel_HiShift_1) 
                                      & __VExpandSel_HiMask_1) 
                                     | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(5U) 
                                          + __VExpandSel_WordIdx_1)] 
                                        >> __VExpandSel_LoShift_1));
                    __Vtemp_1[6U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                       [((IData)(7U) 
                                         + __VExpandSel_WordIdx_1)] 
                                       << __VExpandSel_HiShift_1) 
                                      & __VExpandSel_HiMask_1) 
                                     | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(6U) 
                                          + __VExpandSel_WordIdx_1)] 
                                        >> __VExpandSel_LoShift_1));
                    __Vtemp_1[7U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                       [((IData)(8U) 
                                         + __VExpandSel_WordIdx_1)] 
                                       << __VExpandSel_HiShift_1) 
                                      & __VExpandSel_HiMask_1) 
                                     | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(7U) 
                                          + __VExpandSel_WordIdx_1)] 
                                        >> __VExpandSel_LoShift_1));
                    __Vtemp_1[8U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                       [((IData)(9U) 
                                         + __VExpandSel_WordIdx_1)] 
                                       << __VExpandSel_HiShift_1) 
                                      & __VExpandSel_HiMask_1) 
                                     | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(8U) 
                                          + __VExpandSel_WordIdx_1)] 
                                        >> __VExpandSel_LoShift_1));
                    __Vtemp_1[9U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                       [((IData)(0x0000000aU) 
                                         + __VExpandSel_WordIdx_1)] 
                                       << __VExpandSel_HiShift_1) 
                                      & __VExpandSel_HiMask_1) 
                                     | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(9U) 
                                          + __VExpandSel_WordIdx_1)] 
                                        >> __VExpandSel_LoShift_1));
                    __Vtemp_1[10U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(0x0000000bU) 
                                          + __VExpandSel_WordIdx_1)] 
                                        << __VExpandSel_HiShift_1) 
                                       & __VExpandSel_HiMask_1) 
                                      | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                         [((IData)(0x0000000aU) 
                                           + __VExpandSel_WordIdx_1)] 
                                         >> __VExpandSel_LoShift_1));
                    __Vtemp_1[11U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(0x0000000cU) 
                                          + __VExpandSel_WordIdx_1)] 
                                        << __VExpandSel_HiShift_1) 
                                       & __VExpandSel_HiMask_1) 
                                      | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                         [((IData)(0x0000000bU) 
                                           + __VExpandSel_WordIdx_1)] 
                                         >> __VExpandSel_LoShift_1));
                    __Vtemp_1[12U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(0x0000000dU) 
                                          + __VExpandSel_WordIdx_1)] 
                                        << __VExpandSel_HiShift_1) 
                                       & __VExpandSel_HiMask_1) 
                                      | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                         [((IData)(0x0000000cU) 
                                           + __VExpandSel_WordIdx_1)] 
                                         >> __VExpandSel_LoShift_1));
                    __Vtemp_1[13U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(0x0000000eU) 
                                          + __VExpandSel_WordIdx_1)] 
                                        << __VExpandSel_HiShift_1) 
                                       & __VExpandSel_HiMask_1) 
                                      | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                         [((IData)(0x0000000dU) 
                                           + __VExpandSel_WordIdx_1)] 
                                         >> __VExpandSel_LoShift_1));
                    __Vtemp_1[14U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(0x0000000fU) 
                                          + __VExpandSel_WordIdx_1)] 
                                        << __VExpandSel_HiShift_1) 
                                       & __VExpandSel_HiMask_1) 
                                      | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                         [((IData)(0x0000000eU) 
                                           + __VExpandSel_WordIdx_1)] 
                                         >> __VExpandSel_LoShift_1));
                    __Vtemp_1[15U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(0x00000010U) 
                                          + __VExpandSel_WordIdx_1)] 
                                        << __VExpandSel_HiShift_1) 
                                       & __VExpandSel_HiMask_1) 
                                      | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                         [((IData)(0x0000000fU) 
                                           + __VExpandSel_WordIdx_1)] 
                                         >> __VExpandSel_LoShift_1));
                    __Vtemp_1[16U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(0x00000011U) 
                                          + __VExpandSel_WordIdx_1)] 
                                        << __VExpandSel_HiShift_1) 
                                       & __VExpandSel_HiMask_1) 
                                      | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                         [((IData)(0x00000010U) 
                                           + __VExpandSel_WordIdx_1)] 
                                         >> __VExpandSel_LoShift_1));
                    __Vtemp_1[17U] = (((((0x00000011U 
                                          <= __VExpandSel_WordIdx_1)
                                          ? 0U : vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                         [((IData)(0x00000012U) 
                                           + __VExpandSel_WordIdx_1)]) 
                                        << __VExpandSel_HiShift_1) 
                                       & __VExpandSel_HiMask_1) 
                                      | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                         [((IData)(0x00000011U) 
                                           + __VExpandSel_WordIdx_1)] 
                                         >> __VExpandSel_LoShift_1));
                } else {
                    VL_ASSIGN_W(548, __Vtemp_1, Variane_testharness__ConstPool__CONST_h523eb417_0);
                }
                __Vtask_do_rec__1__r[0U] = __Vtemp_1[0U];
                __Vtask_do_rec__1__r[1U] = __Vtemp_1[1U];
                __Vtask_do_rec__1__r[2U] = __Vtemp_1[2U];
                __Vtask_do_rec__1__r[3U] = __Vtemp_1[3U];
                __Vtask_do_rec__1__r[4U] = __Vtemp_1[4U];
                __Vtask_do_rec__1__r[5U] = __Vtemp_1[5U];
                __Vtask_do_rec__1__r[6U] = __Vtemp_1[6U];
                __Vtask_do_rec__1__r[7U] = __Vtemp_1[7U];
                __Vtask_do_rec__1__r[8U] = __Vtemp_1[8U];
                __Vtask_do_rec__1__r[9U] = __Vtemp_1[9U];
                __Vtask_do_rec__1__r[10U] = __Vtemp_1[10U];
                __Vtask_do_rec__1__r[11U] = __Vtemp_1[11U];
                __Vtask_do_rec__1__r[12U] = __Vtemp_1[12U];
                __Vtask_do_rec__1__r[13U] = __Vtemp_1[13U];
                __Vtask_do_rec__1__r[14U] = __Vtemp_1[14U];
                __Vtask_do_rec__1__r[15U] = __Vtemp_1[15U];
                __Vtask_do_rec__1__r[16U] = __Vtemp_1[16U];
                __Vtask_do_rec__1__r[17U] = (0x0000000fU 
                                             & __Vtemp_1[17U]);
                if ((1U & (~ (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[0U] 
                              >> 1U)))) {
                    __Vtask_do_rec__1__unnamedblk3__DOT__ffault = 0U;
                    __Vtask_do_rec__1__unnamedblk3__DOT__ffault 
                        = ((IData)(__Vtask_do_rec__1__trapped) 
                           & (1ULL == __Vtask_do_rec__1__cause));
                    if ((1U & ((~ (IData)(__Vtask_do_rec__1__trapped)) 
                               | ((1ULL == __Vtask_do_rec__1__cause) 
                                  | (0x000000000000000cULL 
                                     == __Vtask_do_rec__1__cause))))) {
                        __Vtask_access__2__trapped 
                            = __Vtask_do_rec__1__trapped;
                        __Vtask_access__2__is_fetch = 1U;
                        __Vtask_access__2__dbg = (1U 
                                                  & __Vtask_do_rec__1__r[0U]);
                        __Vtask_access__2__fault = __Vtask_do_rec__1__unnamedblk3__DOT__ffault;
                        __Vtask_access__2__acc = 2U;
                        __Vtask_access__2__sz = ((IData)(
                                                         (0x40000000U 
                                                          == 
                                                          (0x60000000U 
                                                           & __Vtask_do_rec__1__r[13U])))
                                                  ? 4U
                                                  : 2U);
                        __Vtask_access__2__a = (((QData)((IData)(__Vtask_do_rec__1__r[16U])) 
                                                 << 0x00000021U) 
                                                | (((QData)((IData)(__Vtask_do_rec__1__r[15U])) 
                                                    << 1U) 
                                                   | ((QData)((IData)(__Vtask_do_rec__1__r[14U])) 
                                                      >> 0x0000001fU)));
                        __Vtask_access__2__rg = 0;
                        __Vfunc_region_of__3__a = __Vtask_access__2__a;
                        {
                            __Vfunc_region_of__3__Vfuncout = 0;
                            if (((0x0000000080000000ULL 
                                  <= __Vfunc_region_of__3__a) 
                                 & (0x0000000090000000ULL 
                                    > __Vfunc_region_of__3__a))) {
                                __Vfunc_region_of__3__Vfuncout = 0U;
                                goto __Vlabel0;
                            }
                            if (((0x0000000008000000ULL 
                                  <= __Vfunc_region_of__3__a) 
                                 & (0x0000000008010000ULL 
                                    > __Vfunc_region_of__3__a))) {
                                __Vfunc_region_of__3__Vfuncout = 1U;
                                goto __Vlabel0;
                            }
                            if (((0x0000000010020000ULL 
                                  <= __Vfunc_region_of__3__a) 
                                 & (0x0000000010021000ULL 
                                    > __Vfunc_region_of__3__a))) {
                                __Vfunc_region_of__3__Vfuncout = 2U;
                                goto __Vlabel0;
                            }
                            if (((0x000000000c000000ULL 
                                  <= __Vfunc_region_of__3__a) 
                                 & (0x0000000010000000ULL 
                                    > __Vfunc_region_of__3__a))) {
                                __Vfunc_region_of__3__Vfuncout = 3U;
                                goto __Vlabel0;
                            }
                            if (((0x0000000002000000ULL 
                                  <= __Vfunc_region_of__3__a) 
                                 & (0x0000000002010000ULL 
                                    > __Vfunc_region_of__3__a))) {
                                __Vfunc_region_of__3__Vfuncout = 4U;
                                goto __Vlabel0;
                            }
                            if (((0x0000000002010000ULL 
                                  <= __Vfunc_region_of__3__a) 
                                 & (0x0000000002011000ULL 
                                    > __Vfunc_region_of__3__a))) {
                                __Vfunc_region_of__3__Vfuncout = 5U;
                                goto __Vlabel0;
                            }
                            if (((0x0000000000110000ULL 
                                  <= __Vfunc_region_of__3__a) 
                                 & (0x0000000000111000ULL 
                                    > __Vfunc_region_of__3__a))) {
                                __Vfunc_region_of__3__Vfuncout = 6U;
                                goto __Vlabel0;
                            }
                            if (((0x0000000000100000ULL 
                                  <= __Vfunc_region_of__3__a) 
                                 & (0x0000000000101000ULL 
                                    > __Vfunc_region_of__3__a))) {
                                __Vfunc_region_of__3__Vfuncout = 7U;
                                goto __Vlabel0;
                            }
                            if (((0x0000000000001000ULL 
                                  <= __Vfunc_region_of__3__a) 
                                 & (0x0000000000002000ULL 
                                    > __Vfunc_region_of__3__a))) {
                                __Vfunc_region_of__3__Vfuncout = 8U;
                                goto __Vlabel0;
                            }
                            if (((0x0000000000010000ULL 
                                  <= __Vfunc_region_of__3__a) 
                                 & (0x0000000000020000ULL 
                                    > __Vfunc_region_of__3__a))) {
                                __Vfunc_region_of__3__Vfuncout = 9U;
                                goto __Vlabel0;
                            }
                            if ((0x0000000000001000ULL 
                                 > __Vfunc_region_of__3__a)) {
                                __Vfunc_region_of__3__Vfuncout = 0x0aU;
                                goto __Vlabel0;
                            }
                            __Vfunc_region_of__3__Vfuncout = 0x0bU;
                            __Vlabel0: ;
                        }
                        __Vtask_access__2__rg = __Vfunc_region_of__3__Vfuncout;
                        __Vtask_access__2__unnamedblk1__DOT__r = 0U;
                        __Vtask_access__2__unnamedblk1__DOT__r = 0U;
                        while ((0x0000000bU > __Vtask_access__2__unnamedblk1__DOT__r)) {
                            __Vtask_access__2__unnamedblk1__DOT__unnamedblk2__DOT__b = 0U;
                            __Vtask_access__2__unnamedblk1__DOT__unnamedblk2__DOT__b = 0U;
                            while (VL_GTS_III(32, 3U, __Vtask_access__2__unnamedblk1__DOT__unnamedblk2__DOT__b)) {
                                __Vfunc_hits_boundary__4__b 
                                    = (3U & __Vtask_access__2__unnamedblk1__DOT__unnamedblk2__DOT__b);
                                __Vfunc_hits_boundary__4__r 
                                    = __Vtask_access__2__unnamedblk1__DOT__r;
                                __Vfunc_hits_boundary__4__sz_bytes 
                                    = __Vtask_access__2__sz;
                                __Vfunc_hits_boundary__4__a 
                                    = __Vtask_access__2__a;
                                {
                                    __Vfunc_hits_boundary__4__Vfuncout = 0U;
                                    __Vfunc_hits_boundary__4__t = 0;
                                    if ((0U == (IData)(__Vfunc_hits_boundary__4__b))) {
                                        __Vfunc_hits_boundary__4__t 
                                            = ((0x0aU 
                                                >= 
                                                (0x0000000fU 
                                                 & __Vfunc_hits_boundary__4__r))
                                                ? vlSymsp->TOP__cva6_cov_pkg.__PVT__REG_BASE
                                               [(0x0000000fU 
                                                 & __Vfunc_hits_boundary__4__r)]
                                                : 0ULL);
                                    } else if ((1U 
                                                == (IData)(__Vfunc_hits_boundary__4__b))) {
                                        __Vfunc_hits_boundary__4__t 
                                            = (((0x0aU 
                                                 >= 
                                                 (0x0000000fU 
                                                  & __Vfunc_hits_boundary__4__r))
                                                 ? vlSymsp->TOP__cva6_cov_pkg.__PVT__REG_BASE
                                                [(0x0000000fU 
                                                  & __Vfunc_hits_boundary__4__r)]
                                                 : 0ULL) 
                                               + ((0x0aU 
                                                   >= 
                                                   (0x0000000fU 
                                                    & __Vfunc_hits_boundary__4__r))
                                                   ? vlSymsp->TOP__cva6_cov_pkg.__PVT__REG_MID
                                                  [
                                                  (0x0000000fU 
                                                   & __Vfunc_hits_boundary__4__r)]
                                                   : 0ULL));
                                    } else if ((2U 
                                                == (IData)(__Vfunc_hits_boundary__4__b))) {
                                        __Vfunc_hits_boundary__4__t 
                                            = ((((0x0aU 
                                                  >= 
                                                  (0x0000000fU 
                                                   & __Vfunc_hits_boundary__4__r))
                                                  ? vlSymsp->TOP__cva6_cov_pkg.__PVT__REG_BASE
                                                 [(0x0000000fU 
                                                   & __Vfunc_hits_boundary__4__r)]
                                                  : 0ULL) 
                                                + (
                                                   (0x0aU 
                                                    >= 
                                                    (0x0000000fU 
                                                     & __Vfunc_hits_boundary__4__r))
                                                    ? vlSymsp->TOP__cva6_cov_pkg.__PVT__REG_SIZE
                                                   [
                                                   (0x0000000fU 
                                                    & __Vfunc_hits_boundary__4__r)]
                                                    : 0ULL)) 
                                               - 1ULL);
                                    } else {
                                        __Vfunc_hits_boundary__4__Vfuncout = 0U;
                                        goto __Vlabel1;
                                    }
                                    __Vfunc_hits_boundary__4__Vfuncout 
                                        = ((__Vfunc_hits_boundary__4__t 
                                            >= __Vfunc_hits_boundary__4__a) 
                                           & (__Vfunc_hits_boundary__4__t 
                                              < (__Vfunc_hits_boundary__4__a 
                                                 + (QData)((IData)(__Vfunc_hits_boundary__4__sz_bytes)))));
                                    __Vlabel1: ;
                                }
                                __Vtask_access__2____VlefCall_0__hits_boundary 
                                    = __Vfunc_hits_boundary__4__Vfuncout;
                                if (__Vtask_access__2____VlefCall_0__hits_boundary) {
                                    if (((((((0U == 
                                              (0x0000000fU 
                                               & __Vtask_access__2__unnamedblk1__DOT__r)) 
                                             | (1U 
                                                == 
                                                (0x0000000fU 
                                                 & __Vtask_access__2__unnamedblk1__DOT__r))) 
                                            | (2U == 
                                               (0x0000000fU 
                                                & __Vtask_access__2__unnamedblk1__DOT__r))) 
                                           | (3U == 
                                              (0x0000000fU 
                                               & __Vtask_access__2__unnamedblk1__DOT__r))) 
                                          | (4U == 
                                             (0x0000000fU 
                                              & __Vtask_access__2__unnamedblk1__DOT__r))) 
                                         | (9U == (0x0000000fU 
                                                   & __Vtask_access__2__unnamedblk1__DOT__r)))) {
                                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_memory_map_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 100)->__VnoInFunc_sample(vlSymsp, 
                                                                                (VL_MULS_III(32, (IData)(4U), __Vtask_access__2__unnamedblk1__DOT__r) 
                                                                                + __Vtask_access__2__unnamedblk1__DOT__unnamedblk2__DOT__b), 1U, (IData)(__Vtask_access__2__acc), __Vtask_access__2__fault, 
                                                                                (0x0000000fU 
                                                                                & __Vtask_access__2__unnamedblk1__DOT__r), 
                                                                                (3U 
                                                                                & __Vtask_access__2__unnamedblk1__DOT__unnamedblk2__DOT__b), 0U, 4U, 0U, 0U);
                                    } else if (((((5U 
                                                   == 
                                                   (0x0000000fU 
                                                    & __Vtask_access__2__unnamedblk1__DOT__r)) 
                                                  | (6U 
                                                     == 
                                                     (0x0000000fU 
                                                      & __Vtask_access__2__unnamedblk1__DOT__r))) 
                                                 | (7U 
                                                    == 
                                                    (0x0000000fU 
                                                     & __Vtask_access__2__unnamedblk1__DOT__r))) 
                                                | (8U 
                                                   == 
                                                   (0x0000000fU 
                                                    & __Vtask_access__2__unnamedblk1__DOT__r)))) {
                                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_memory_map_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 102)->__VnoInFunc_sample(vlSymsp, 0U, 0U, (IData)(__Vtask_access__2__acc), __Vtask_access__2__fault, 
                                                                                (0x0000000fU 
                                                                                & __Vtask_access__2__unnamedblk1__DOT__r), 
                                                                                (3U 
                                                                                & __Vtask_access__2__unnamedblk1__DOT__unnamedblk2__DOT__b), 1U, 4U, 0U, 0U);
                                    }
                                }
                                __Vtask_access__2__unnamedblk1__DOT__unnamedblk2__DOT__b 
                                    = ((IData)(1U) 
                                       + __Vtask_access__2__unnamedblk1__DOT__unnamedblk2__DOT__b);
                            }
                            __Vtask_access__2__unnamedblk1__DOT__r 
                                = ((IData)(1U) + __Vtask_access__2__unnamedblk1__DOT__r);
                        }
                        if ((((0x0aU == (IData)(__Vtask_access__2__rg)) 
                              & (~ (IData)(__Vtask_access__2__dbg))) 
                             & (IData)(__Vtask_access__2__fault))) {
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_memory_map_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 108)->__VnoInFunc_sample(vlSymsp, 0U, 0U, (IData)(__Vtask_access__2__acc), __Vtask_access__2__fault, (IData)(__Vtask_access__2__rg), 3U, 0U, 0U, 0U, 0U);
                        }
                        if ((((0x0aU == (IData)(__Vtask_access__2__rg)) 
                              & (IData)(__Vtask_access__2__dbg)) 
                             & (~ (IData)(__Vtask_access__2__trapped)))) {
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_memory_map_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 110)->__VnoInFunc_sample(vlSymsp, 0U, 0U, (IData)(__Vtask_access__2__acc), __Vtask_access__2__fault, (IData)(__Vtask_access__2__rg), 3U, 0U, 1U, 0U, 0U);
                        }
                        if ((((~ (IData)(__Vtask_access__2__is_fetch)) 
                              & (0x0bU == (IData)(__Vtask_access__2__rg))) 
                             & (IData)(__Vtask_access__2__fault))) {
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_memory_map_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 112)->__VnoInFunc_sample(vlSymsp, 0U, 0U, (IData)(__Vtask_access__2__acc), __Vtask_access__2__fault, (IData)(__Vtask_access__2__rg), 3U, 0U, 2U, 0U, 0U);
                        }
                        if ((((IData)(__Vtask_access__2__is_fetch) 
                              & (IData)(__Vtask_access__2__trapped)) 
                             & (0x0000000090000000ULL 
                                <= __Vtask_access__2__a))) {
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_memory_map_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 114)->__VnoInFunc_sample(vlSymsp, 0U, 0U, (IData)(__Vtask_access__2__acc), __Vtask_access__2__fault, (IData)(__Vtask_access__2__rg), 3U, 0U, 3U, 
                                                                                (0x00000020U 
                                                                                > vlSelfRef.__PVT__since_bus_err), 1U);
                        }
                    }
                }
                __Vfunc_is_mem__11__m = (0x000001ffU 
                                         & (__Vtask_do_rec__1__r[13U] 
                                            >> 0x00000014U));
                __Vfunc_is_mem__11__Vfuncout = 0U;
                __Vfunc_is_any_load__12__m = __Vfunc_is_mem__11__m;
                __Vfunc_is_any_load__12__Vfuncout = 0U;
                __Vfunc_is_load_mn__13__m = __Vfunc_is_any_load__12__m;
                __Vfunc_is_load_mn__13__Vfuncout = 0U;
                __Vfunc_is_load_mn__13__Vfuncout = 
                    (((((((0x000bU == (IData)(__Vfunc_is_load_mn__13__m)) 
                          | (0x000cU == (IData)(__Vfunc_is_load_mn__13__m))) 
                         | (0x000dU == (IData)(__Vfunc_is_load_mn__13__m))) 
                        | (0x000eU == (IData)(__Vfunc_is_load_mn__13__m))) 
                       | (0x000fU == (IData)(__Vfunc_is_load_mn__13__m))) 
                      | (0x0010U == (IData)(__Vfunc_is_load_mn__13__m))) 
                     | (0x0011U == (IData)(__Vfunc_is_load_mn__13__m)));
                __Vfunc_is_any_load__12____VlefCall_0__is_load_mn 
                    = __Vfunc_is_load_mn__13__Vfuncout;
                __Vfunc_is_fp_load__14__m = __Vfunc_is_any_load__12__m;
                __Vfunc_is_fp_load__14__Vfuncout = 0U;
                __Vfunc_is_fp_load__14__Vfuncout = 
                    ((0x0064U == (IData)(__Vfunc_is_fp_load__14__m)) 
                     | (0x0082U == (IData)(__Vfunc_is_fp_load__14__m)));
                __Vfunc_is_any_load__12____VlefCall_1__is_fp_load 
                    = __Vfunc_is_fp_load__14__Vfuncout;
                __Vfunc_is_lr__15__m = __Vfunc_is_any_load__12__m;
                __Vfunc_is_lr__15__Vfuncout = 0U;
                __Vfunc_is_lr__15__Vfuncout = ((0x004eU 
                                                == (IData)(__Vfunc_is_lr__15__m)) 
                                               | (0x0059U 
                                                  == (IData)(__Vfunc_is_lr__15__m)));
                __Vfunc_is_any_load__12____VlefCall_2__is_lr 
                    = __Vfunc_is_lr__15__Vfuncout;
                __Vfunc_is_any_load__12__Vfuncout = 
                    (((IData)(__Vfunc_is_any_load__12____VlefCall_0__is_load_mn) 
                      | (IData)(__Vfunc_is_any_load__12____VlefCall_1__is_fp_load)) 
                     | (IData)(__Vfunc_is_any_load__12____VlefCall_2__is_lr));
                __Vfunc_is_mem__11____VlefCall_0__is_any_load 
                    = __Vfunc_is_any_load__12__Vfuncout;
                __Vfunc_is_any_store__16__m = __Vfunc_is_mem__11__m;
                __Vfunc_is_any_store__16__Vfuncout = 0U;
                __Vfunc_is_store_mn__17__m = __Vfunc_is_any_store__16__m;
                __Vfunc_is_store_mn__17__Vfuncout = 0U;
                __Vfunc_is_store_mn__17__Vfuncout = 
                    ((((0x0012U == (IData)(__Vfunc_is_store_mn__17__m)) 
                       | (0x0013U == (IData)(__Vfunc_is_store_mn__17__m))) 
                      | (0x0014U == (IData)(__Vfunc_is_store_mn__17__m))) 
                     | (0x0015U == (IData)(__Vfunc_is_store_mn__17__m)));
                __Vfunc_is_any_store__16____VlefCall_0__is_store_mn 
                    = __Vfunc_is_store_mn__17__Vfuncout;
                __Vfunc_is_fp_store__18__m = __Vfunc_is_any_store__16__m;
                __Vfunc_is_fp_store__18__Vfuncout = 0U;
                __Vfunc_is_fp_store__18__Vfuncout = 
                    ((0x0065U == (IData)(__Vfunc_is_fp_store__18__m)) 
                     | (0x0083U == (IData)(__Vfunc_is_fp_store__18__m)));
                __Vfunc_is_any_store__16____VlefCall_1__is_fp_store 
                    = __Vfunc_is_fp_store__18__Vfuncout;
                __Vfunc_is_any_store__16__Vfuncout 
                    = ((IData)(__Vfunc_is_any_store__16____VlefCall_0__is_store_mn) 
                       | (IData)(__Vfunc_is_any_store__16____VlefCall_1__is_fp_store));
                __Vfunc_is_mem__11____VlefCall_1__is_any_store 
                    = __Vfunc_is_any_store__16__Vfuncout;
                __Vfunc_is_sc__19__m = __Vfunc_is_mem__11__m;
                __Vfunc_is_sc__19__Vfuncout = 0U;
                __Vfunc_is_sc__19__Vfuncout = ((0x004fU 
                                                == (IData)(__Vfunc_is_sc__19__m)) 
                                               | (0x005aU 
                                                  == (IData)(__Vfunc_is_sc__19__m)));
                __Vfunc_is_mem__11____VlefCall_2__is_sc 
                    = __Vfunc_is_sc__19__Vfuncout;
                __Vfunc_is_amo_rmw__20__m = __Vfunc_is_mem__11__m;
                __Vfunc_is_amo_rmw__20__Vfuncout = 0U;
                __Vfunc_is_amo_rmw__20__Vfuncout = 
                    (((0x0050U <= (IData)(__Vfunc_is_amo_rmw__20__m)) 
                      & (0x0058U >= (IData)(__Vfunc_is_amo_rmw__20__m))) 
                     | ((0x005bU <= (IData)(__Vfunc_is_amo_rmw__20__m)) 
                        & (0x0063U >= (IData)(__Vfunc_is_amo_rmw__20__m))));
                __Vfunc_is_mem__11____VlefCall_3__is_amo_rmw 
                    = __Vfunc_is_amo_rmw__20__Vfuncout;
                __Vfunc_is_mem__11__Vfuncout = ((((IData)(__Vfunc_is_mem__11____VlefCall_0__is_any_load) 
                                                  | (IData)(__Vfunc_is_mem__11____VlefCall_1__is_any_store)) 
                                                 | (IData)(__Vfunc_is_mem__11____VlefCall_2__is_sc)) 
                                                | (IData)(__Vfunc_is_mem__11____VlefCall_3__is_amo_rmw));
                __Vtask_do_rec__1____VlefCall_0__is_mem 
                    = __Vfunc_is_mem__11__Vfuncout;
                if (((((__Vtask_do_rec__1__r[13U] >> 0x0000001eU) 
                       & (__Vtask_do_rec__1__r[12U] 
                          >> 0x00000011U)) & (IData)(__Vtask_do_rec__1____VlefCall_0__is_mem)) 
                     & (~ (__Vtask_do_rec__1__r[4U] 
                           >> 0x00000010U)))) {
                    __Vtask_do_rec__1__unnamedblk4__DOT__acc = 0;
                    __Vtask_do_rec__1__unnamedblk4__DOT__dfault = 0U;
                    __Vtask_do_rec__1__unnamedblk4__DOT__a = 0;
                    __Vfunc_is_amo_rmw__21__m = (0x000001ffU 
                                                 & (__Vtask_do_rec__1__r[13U] 
                                                    >> 0x00000014U));
                    __Vfunc_is_amo_rmw__21__Vfuncout = 0U;
                    __Vfunc_is_amo_rmw__21__Vfuncout 
                        = (((0x0050U <= (IData)(__Vfunc_is_amo_rmw__21__m)) 
                            & (0x0058U >= (IData)(__Vfunc_is_amo_rmw__21__m))) 
                           | ((0x005bU <= (IData)(__Vfunc_is_amo_rmw__21__m)) 
                              & (0x0063U >= (IData)(__Vfunc_is_amo_rmw__21__m))));
                    __Vtask_do_rec__1____VlefCall_1__is_amo_rmw 
                        = __Vfunc_is_amo_rmw__21__Vfuncout;
                    if (__Vtask_do_rec__1____VlefCall_1__is_amo_rmw) {
                        __Vtask_do_rec__1____VlefCond_5 = 3U;
                    } else {
                        __Vfunc_is_lr__22__m = (0x000001ffU 
                                                & (__Vtask_do_rec__1__r[13U] 
                                                   >> 0x00000014U));
                        __Vfunc_is_lr__22__Vfuncout = 0U;
                        __Vfunc_is_lr__22__Vfuncout 
                            = ((0x004eU == (IData)(__Vfunc_is_lr__22__m)) 
                               | (0x0059U == (IData)(__Vfunc_is_lr__22__m)));
                        __Vtask_do_rec__1____VlefCall_2__is_lr 
                            = __Vfunc_is_lr__22__Vfuncout;
                        __Vfunc_is_sc__23__m = (0x000001ffU 
                                                & (__Vtask_do_rec__1__r[13U] 
                                                   >> 0x00000014U));
                        __Vfunc_is_sc__23__Vfuncout = 0U;
                        __Vfunc_is_sc__23__Vfuncout 
                            = ((0x004fU == (IData)(__Vfunc_is_sc__23__m)) 
                               | (0x005aU == (IData)(__Vfunc_is_sc__23__m)));
                        __Vtask_do_rec__1____VlefCall_3__is_sc 
                            = __Vfunc_is_sc__23__Vfuncout;
                        if (((IData)(__Vtask_do_rec__1____VlefCall_2__is_lr) 
                             | (IData)(__Vtask_do_rec__1____VlefCall_3__is_sc))) {
                            __Vtask_do_rec__1____VlefCond_5 = 4U;
                        } else {
                            __Vfunc_is_any_store__24__m 
                                = (0x000001ffU & (__Vtask_do_rec__1__r[13U] 
                                                  >> 0x00000014U));
                            __Vfunc_is_any_store__24__Vfuncout = 0U;
                            __Vfunc_is_store_mn__25__m 
                                = __Vfunc_is_any_store__24__m;
                            __Vfunc_is_store_mn__25__Vfuncout = 0U;
                            __Vfunc_is_store_mn__25__Vfuncout 
                                = ((((0x0012U == (IData)(__Vfunc_is_store_mn__25__m)) 
                                     | (0x0013U == (IData)(__Vfunc_is_store_mn__25__m))) 
                                    | (0x0014U == (IData)(__Vfunc_is_store_mn__25__m))) 
                                   | (0x0015U == (IData)(__Vfunc_is_store_mn__25__m)));
                            __Vfunc_is_any_store__24____VlefCall_0__is_store_mn 
                                = __Vfunc_is_store_mn__25__Vfuncout;
                            __Vfunc_is_fp_store__26__m 
                                = __Vfunc_is_any_store__24__m;
                            __Vfunc_is_fp_store__26__Vfuncout = 0U;
                            __Vfunc_is_fp_store__26__Vfuncout 
                                = ((0x0065U == (IData)(__Vfunc_is_fp_store__26__m)) 
                                   | (0x0083U == (IData)(__Vfunc_is_fp_store__26__m)));
                            __Vfunc_is_any_store__24____VlefCall_1__is_fp_store 
                                = __Vfunc_is_fp_store__26__Vfuncout;
                            __Vfunc_is_any_store__24__Vfuncout 
                                = ((IData)(__Vfunc_is_any_store__24____VlefCall_0__is_store_mn) 
                                   | (IData)(__Vfunc_is_any_store__24____VlefCall_1__is_fp_store));
                            __Vtask_do_rec__1____VlefCall_4__is_any_store 
                                = __Vfunc_is_any_store__24__Vfuncout;
                            __Vtask_do_rec__1____VlefCond_5 
                                = ((IData)(__Vtask_do_rec__1____VlefCall_4__is_any_store)
                                    ? 1U : 0U);
                        }
                    }
                    __Vtask_do_rec__1__unnamedblk4__DOT__acc 
                        = __Vtask_do_rec__1____VlefCond_5;
                    __Vfunc_is_atomic__27__m = (0x000001ffU 
                                                & (__Vtask_do_rec__1__r[13U] 
                                                   >> 0x00000014U));
                    __Vfunc_is_atomic__27__Vfuncout = 0U;
                    __Vfunc_is_lr__28__m = __Vfunc_is_atomic__27__m;
                    __Vfunc_is_lr__28__Vfuncout = 0U;
                    __Vfunc_is_lr__28__Vfuncout = (
                                                   (0x004eU 
                                                    == (IData)(__Vfunc_is_lr__28__m)) 
                                                   | (0x0059U 
                                                      == (IData)(__Vfunc_is_lr__28__m)));
                    __Vfunc_is_atomic__27____VlefCall_0__is_lr 
                        = __Vfunc_is_lr__28__Vfuncout;
                    __Vfunc_is_sc__29__m = __Vfunc_is_atomic__27__m;
                    __Vfunc_is_sc__29__Vfuncout = 0U;
                    __Vfunc_is_sc__29__Vfuncout = (
                                                   (0x004fU 
                                                    == (IData)(__Vfunc_is_sc__29__m)) 
                                                   | (0x005aU 
                                                      == (IData)(__Vfunc_is_sc__29__m)));
                    __Vfunc_is_atomic__27____VlefCall_1__is_sc 
                        = __Vfunc_is_sc__29__Vfuncout;
                    __Vfunc_is_amo_rmw__30__m = __Vfunc_is_atomic__27__m;
                    __Vfunc_is_amo_rmw__30__Vfuncout = 0U;
                    __Vfunc_is_amo_rmw__30__Vfuncout 
                        = (((0x0050U <= (IData)(__Vfunc_is_amo_rmw__30__m)) 
                            & (0x0058U >= (IData)(__Vfunc_is_amo_rmw__30__m))) 
                           | ((0x005bU <= (IData)(__Vfunc_is_amo_rmw__30__m)) 
                              & (0x0063U >= (IData)(__Vfunc_is_amo_rmw__30__m))));
                    __Vfunc_is_atomic__27____VlefCall_2__is_amo_rmw 
                        = __Vfunc_is_amo_rmw__30__Vfuncout;
                    __Vfunc_is_atomic__27__Vfuncout 
                        = (((IData)(__Vfunc_is_atomic__27____VlefCall_0__is_lr) 
                            | (IData)(__Vfunc_is_atomic__27____VlefCall_1__is_sc)) 
                           | (IData)(__Vfunc_is_atomic__27____VlefCall_2__is_amo_rmw));
                    __Vtask_do_rec__1____VlefCall_6__is_atomic 
                        = __Vfunc_is_atomic__27__Vfuncout;
                    __Vtask_do_rec__1__unnamedblk4__DOT__a 
                        = ((IData)(__Vtask_do_rec__1____VlefCall_6__is_atomic)
                            ? (((QData)((IData)(__Vtask_do_rec__1__r[12U])) 
                                << 0x0000002fU) | (
                                                   ((QData)((IData)(__Vtask_do_rec__1__r[11U])) 
                                                    << 0x0000000fU) 
                                                   | ((QData)((IData)(__Vtask_do_rec__1__r[10U])) 
                                                      >> 0x00000011U)))
                            : (((QData)((IData)(__Vtask_do_rec__1__r[6U])) 
                                << 0x0000002fU) | (
                                                   ((QData)((IData)(__Vtask_do_rec__1__r[5U])) 
                                                    << 0x0000000fU) 
                                                   | ((QData)((IData)(__Vtask_do_rec__1__r[4U])) 
                                                      >> 0x00000011U))));
                    __Vtask_do_rec__1__unnamedblk4__DOT__dfault 
                        = ((IData)(__Vtask_do_rec__1__trapped) 
                           & ((5ULL == __Vtask_do_rec__1__cause) 
                              | (7ULL == __Vtask_do_rec__1__cause)));
                    if ((1U & ((~ (IData)(__Vtask_do_rec__1__trapped)) 
                               | (IData)(__Vtask_do_rec__1__unnamedblk4__DOT__dfault)))) {
                        __Vfunc_mem_size_log2__31__m 
                            = (0x000001ffU & (__Vtask_do_rec__1__r[13U] 
                                              >> 0x00000014U));
                        __Vfunc_mem_size_log2__31__Vfuncout = 0U;
                        __Vfunc_mem_size_log2__31__Vfuncout 
                            = ((0x00000100U & (IData)(__Vfunc_mem_size_log2__31__m))
                                ? 3U : ((0x00000080U 
                                         & (IData)(__Vfunc_mem_size_log2__31__m))
                                         ? 3U : ((0x00000040U 
                                                  & (IData)(__Vfunc_mem_size_log2__31__m))
                                                  ? 
                                                 ((0x00000020U 
                                                   & (IData)(__Vfunc_mem_size_log2__31__m))
                                                   ? 
                                                  ((0x00000010U 
                                                    & (IData)(__Vfunc_mem_size_log2__31__m))
                                                    ? 3U
                                                    : 
                                                   ((8U 
                                                     & (IData)(__Vfunc_mem_size_log2__31__m))
                                                     ? 3U
                                                     : 
                                                    ((4U 
                                                      & (IData)(__Vfunc_mem_size_log2__31__m))
                                                      ? 
                                                     ((2U 
                                                       & (IData)(__Vfunc_mem_size_log2__31__m))
                                                       ? 3U
                                                       : 2U)
                                                      : 3U)))
                                                   : 
                                                  ((0x00000010U 
                                                    & (IData)(__Vfunc_mem_size_log2__31__m))
                                                    ? 
                                                   ((8U 
                                                     & (IData)(__Vfunc_mem_size_log2__31__m))
                                                     ? 
                                                    ((4U 
                                                      & (IData)(__Vfunc_mem_size_log2__31__m))
                                                      ? 3U
                                                      : 
                                                     ((2U 
                                                       & (IData)(__Vfunc_mem_size_log2__31__m))
                                                       ? 3U
                                                       : 
                                                      ((1U 
                                                        & (IData)(__Vfunc_mem_size_log2__31__m))
                                                        ? 3U
                                                        : 2U)))
                                                     : 2U)
                                                    : 
                                                   ((8U 
                                                     & (IData)(__Vfunc_mem_size_log2__31__m))
                                                     ? 
                                                    ((4U 
                                                      & (IData)(__Vfunc_mem_size_log2__31__m))
                                                      ? 
                                                     ((2U 
                                                       & (IData)(__Vfunc_mem_size_log2__31__m))
                                                       ? 2U
                                                       : 3U)
                                                      : 3U)
                                                     : 3U)))
                                                  : 
                                                 ((0x00000020U 
                                                   & (IData)(__Vfunc_mem_size_log2__31__m))
                                                   ? 3U
                                                   : 
                                                  ((0x00000010U 
                                                    & (IData)(__Vfunc_mem_size_log2__31__m))
                                                    ? 
                                                   ((8U 
                                                     & (IData)(__Vfunc_mem_size_log2__31__m))
                                                     ? 3U
                                                     : 
                                                    ((4U 
                                                      & (IData)(__Vfunc_mem_size_log2__31__m))
                                                      ? 
                                                     ((2U 
                                                       & (IData)(__Vfunc_mem_size_log2__31__m))
                                                       ? 3U
                                                       : 
                                                      ((1U 
                                                        & (IData)(__Vfunc_mem_size_log2__31__m))
                                                        ? 3U
                                                        : 2U))
                                                      : 
                                                     ((2U 
                                                       & (IData)(__Vfunc_mem_size_log2__31__m))
                                                       ? 
                                                      ((1U 
                                                        & (IData)(__Vfunc_mem_size_log2__31__m))
                                                        ? 1U
                                                        : 0U)
                                                       : 
                                                      ((1U 
                                                        & (IData)(__Vfunc_mem_size_log2__31__m))
                                                        ? 2U
                                                        : 1U))))
                                                    : 
                                                   ((8U 
                                                     & (IData)(__Vfunc_mem_size_log2__31__m))
                                                     ? 
                                                    ((4U 
                                                      & (IData)(__Vfunc_mem_size_log2__31__m))
                                                      ? 
                                                     ((2U 
                                                       & (IData)(__Vfunc_mem_size_log2__31__m))
                                                       ? 
                                                      ((1U 
                                                        & (IData)(__Vfunc_mem_size_log2__31__m))
                                                        ? 0U
                                                        : 3U)
                                                       : 
                                                      ((1U 
                                                        & (IData)(__Vfunc_mem_size_log2__31__m))
                                                        ? 2U
                                                        : 1U))
                                                      : 
                                                     ((2U 
                                                       & (IData)(__Vfunc_mem_size_log2__31__m))
                                                       ? 
                                                      ((1U 
                                                        & (IData)(__Vfunc_mem_size_log2__31__m))
                                                        ? 0U
                                                        : 3U)
                                                       : 3U))
                                                     : 3U))))));
                        __Vtask_do_rec__1____VlefCall_7__mem_size_log2 
                            = __Vfunc_mem_size_log2__31__Vfuncout;
                        __Vtask_access__32__trapped 
                            = __Vtask_do_rec__1__trapped;
                        __Vtask_access__32__is_fetch = 0U;
                        __Vtask_access__32__dbg = (1U 
                                                   & __Vtask_do_rec__1__r[0U]);
                        __Vtask_access__32__fault = __Vtask_do_rec__1__unnamedblk4__DOT__dfault;
                        __Vtask_access__32__acc = __Vtask_do_rec__1__unnamedblk4__DOT__acc;
                        __Vtask_access__32__sz = VL_SHIFTL_III(32,32,32, (IData)(1U), __Vtask_do_rec__1____VlefCall_7__mem_size_log2);
                        __Vtask_access__32__a = __Vtask_do_rec__1__unnamedblk4__DOT__a;
                        __Vtask_access__32__rg = 0;
                        __Vfunc_region_of__33__a = __Vtask_access__32__a;
                        {
                            __Vfunc_region_of__33__Vfuncout = 0;
                            if (((0x0000000080000000ULL 
                                  <= __Vfunc_region_of__33__a) 
                                 & (0x0000000090000000ULL 
                                    > __Vfunc_region_of__33__a))) {
                                __Vfunc_region_of__33__Vfuncout = 0U;
                                goto __Vlabel2;
                            }
                            if (((0x0000000008000000ULL 
                                  <= __Vfunc_region_of__33__a) 
                                 & (0x0000000008010000ULL 
                                    > __Vfunc_region_of__33__a))) {
                                __Vfunc_region_of__33__Vfuncout = 1U;
                                goto __Vlabel2;
                            }
                            if (((0x0000000010020000ULL 
                                  <= __Vfunc_region_of__33__a) 
                                 & (0x0000000010021000ULL 
                                    > __Vfunc_region_of__33__a))) {
                                __Vfunc_region_of__33__Vfuncout = 2U;
                                goto __Vlabel2;
                            }
                            if (((0x000000000c000000ULL 
                                  <= __Vfunc_region_of__33__a) 
                                 & (0x0000000010000000ULL 
                                    > __Vfunc_region_of__33__a))) {
                                __Vfunc_region_of__33__Vfuncout = 3U;
                                goto __Vlabel2;
                            }
                            if (((0x0000000002000000ULL 
                                  <= __Vfunc_region_of__33__a) 
                                 & (0x0000000002010000ULL 
                                    > __Vfunc_region_of__33__a))) {
                                __Vfunc_region_of__33__Vfuncout = 4U;
                                goto __Vlabel2;
                            }
                            if (((0x0000000002010000ULL 
                                  <= __Vfunc_region_of__33__a) 
                                 & (0x0000000002011000ULL 
                                    > __Vfunc_region_of__33__a))) {
                                __Vfunc_region_of__33__Vfuncout = 5U;
                                goto __Vlabel2;
                            }
                            if (((0x0000000000110000ULL 
                                  <= __Vfunc_region_of__33__a) 
                                 & (0x0000000000111000ULL 
                                    > __Vfunc_region_of__33__a))) {
                                __Vfunc_region_of__33__Vfuncout = 6U;
                                goto __Vlabel2;
                            }
                            if (((0x0000000000100000ULL 
                                  <= __Vfunc_region_of__33__a) 
                                 & (0x0000000000101000ULL 
                                    > __Vfunc_region_of__33__a))) {
                                __Vfunc_region_of__33__Vfuncout = 7U;
                                goto __Vlabel2;
                            }
                            if (((0x0000000000001000ULL 
                                  <= __Vfunc_region_of__33__a) 
                                 & (0x0000000000002000ULL 
                                    > __Vfunc_region_of__33__a))) {
                                __Vfunc_region_of__33__Vfuncout = 8U;
                                goto __Vlabel2;
                            }
                            if (((0x0000000000010000ULL 
                                  <= __Vfunc_region_of__33__a) 
                                 & (0x0000000000020000ULL 
                                    > __Vfunc_region_of__33__a))) {
                                __Vfunc_region_of__33__Vfuncout = 9U;
                                goto __Vlabel2;
                            }
                            if ((0x0000000000001000ULL 
                                 > __Vfunc_region_of__33__a)) {
                                __Vfunc_region_of__33__Vfuncout = 0x0aU;
                                goto __Vlabel2;
                            }
                            __Vfunc_region_of__33__Vfuncout = 0x0bU;
                            __Vlabel2: ;
                        }
                        __Vtask_access__32__rg = __Vfunc_region_of__33__Vfuncout;
                        __Vtask_access__32__unnamedblk1__DOT__r = 0U;
                        __Vtask_access__32__unnamedblk1__DOT__r = 0U;
                        while ((0x0000000bU > __Vtask_access__32__unnamedblk1__DOT__r)) {
                            __Vtask_access__32__unnamedblk1__DOT__unnamedblk2__DOT__b = 0U;
                            __Vtask_access__32__unnamedblk1__DOT__unnamedblk2__DOT__b = 0U;
                            while (VL_GTS_III(32, 3U, __Vtask_access__32__unnamedblk1__DOT__unnamedblk2__DOT__b)) {
                                __Vfunc_hits_boundary__34__b 
                                    = (3U & __Vtask_access__32__unnamedblk1__DOT__unnamedblk2__DOT__b);
                                __Vfunc_hits_boundary__34__r 
                                    = __Vtask_access__32__unnamedblk1__DOT__r;
                                __Vfunc_hits_boundary__34__sz_bytes 
                                    = __Vtask_access__32__sz;
                                __Vfunc_hits_boundary__34__a 
                                    = __Vtask_access__32__a;
                                {
                                    __Vfunc_hits_boundary__34__Vfuncout = 0U;
                                    __Vfunc_hits_boundary__34__t = 0;
                                    if ((0U == (IData)(__Vfunc_hits_boundary__34__b))) {
                                        __Vfunc_hits_boundary__34__t 
                                            = ((0x0aU 
                                                >= 
                                                (0x0000000fU 
                                                 & __Vfunc_hits_boundary__34__r))
                                                ? vlSymsp->TOP__cva6_cov_pkg.__PVT__REG_BASE
                                               [(0x0000000fU 
                                                 & __Vfunc_hits_boundary__34__r)]
                                                : 0ULL);
                                    } else if ((1U 
                                                == (IData)(__Vfunc_hits_boundary__34__b))) {
                                        __Vfunc_hits_boundary__34__t 
                                            = (((0x0aU 
                                                 >= 
                                                 (0x0000000fU 
                                                  & __Vfunc_hits_boundary__34__r))
                                                 ? vlSymsp->TOP__cva6_cov_pkg.__PVT__REG_BASE
                                                [(0x0000000fU 
                                                  & __Vfunc_hits_boundary__34__r)]
                                                 : 0ULL) 
                                               + ((0x0aU 
                                                   >= 
                                                   (0x0000000fU 
                                                    & __Vfunc_hits_boundary__34__r))
                                                   ? vlSymsp->TOP__cva6_cov_pkg.__PVT__REG_MID
                                                  [
                                                  (0x0000000fU 
                                                   & __Vfunc_hits_boundary__34__r)]
                                                   : 0ULL));
                                    } else if ((2U 
                                                == (IData)(__Vfunc_hits_boundary__34__b))) {
                                        __Vfunc_hits_boundary__34__t 
                                            = ((((0x0aU 
                                                  >= 
                                                  (0x0000000fU 
                                                   & __Vfunc_hits_boundary__34__r))
                                                  ? vlSymsp->TOP__cva6_cov_pkg.__PVT__REG_BASE
                                                 [(0x0000000fU 
                                                   & __Vfunc_hits_boundary__34__r)]
                                                  : 0ULL) 
                                                + (
                                                   (0x0aU 
                                                    >= 
                                                    (0x0000000fU 
                                                     & __Vfunc_hits_boundary__34__r))
                                                    ? vlSymsp->TOP__cva6_cov_pkg.__PVT__REG_SIZE
                                                   [
                                                   (0x0000000fU 
                                                    & __Vfunc_hits_boundary__34__r)]
                                                    : 0ULL)) 
                                               - 1ULL);
                                    } else {
                                        __Vfunc_hits_boundary__34__Vfuncout = 0U;
                                        goto __Vlabel3;
                                    }
                                    __Vfunc_hits_boundary__34__Vfuncout 
                                        = ((__Vfunc_hits_boundary__34__t 
                                            >= __Vfunc_hits_boundary__34__a) 
                                           & (__Vfunc_hits_boundary__34__t 
                                              < (__Vfunc_hits_boundary__34__a 
                                                 + (QData)((IData)(__Vfunc_hits_boundary__34__sz_bytes)))));
                                    __Vlabel3: ;
                                }
                                __Vtask_access__32____VlefCall_0__hits_boundary 
                                    = __Vfunc_hits_boundary__34__Vfuncout;
                                if (__Vtask_access__32____VlefCall_0__hits_boundary) {
                                    if (((((((0U == 
                                              (0x0000000fU 
                                               & __Vtask_access__32__unnamedblk1__DOT__r)) 
                                             | (1U 
                                                == 
                                                (0x0000000fU 
                                                 & __Vtask_access__32__unnamedblk1__DOT__r))) 
                                            | (2U == 
                                               (0x0000000fU 
                                                & __Vtask_access__32__unnamedblk1__DOT__r))) 
                                           | (3U == 
                                              (0x0000000fU 
                                               & __Vtask_access__32__unnamedblk1__DOT__r))) 
                                          | (4U == 
                                             (0x0000000fU 
                                              & __Vtask_access__32__unnamedblk1__DOT__r))) 
                                         | (9U == (0x0000000fU 
                                                   & __Vtask_access__32__unnamedblk1__DOT__r)))) {
                                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_memory_map_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 100)->__VnoInFunc_sample(vlSymsp, 
                                                                                (VL_MULS_III(32, (IData)(4U), __Vtask_access__32__unnamedblk1__DOT__r) 
                                                                                + __Vtask_access__32__unnamedblk1__DOT__unnamedblk2__DOT__b), 1U, (IData)(__Vtask_access__32__acc), __Vtask_access__32__fault, 
                                                                                (0x0000000fU 
                                                                                & __Vtask_access__32__unnamedblk1__DOT__r), 
                                                                                (3U 
                                                                                & __Vtask_access__32__unnamedblk1__DOT__unnamedblk2__DOT__b), 0U, 4U, 0U, 0U);
                                    } else if (((((5U 
                                                   == 
                                                   (0x0000000fU 
                                                    & __Vtask_access__32__unnamedblk1__DOT__r)) 
                                                  | (6U 
                                                     == 
                                                     (0x0000000fU 
                                                      & __Vtask_access__32__unnamedblk1__DOT__r))) 
                                                 | (7U 
                                                    == 
                                                    (0x0000000fU 
                                                     & __Vtask_access__32__unnamedblk1__DOT__r))) 
                                                | (8U 
                                                   == 
                                                   (0x0000000fU 
                                                    & __Vtask_access__32__unnamedblk1__DOT__r)))) {
                                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_memory_map_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 102)->__VnoInFunc_sample(vlSymsp, 0U, 0U, (IData)(__Vtask_access__32__acc), __Vtask_access__32__fault, 
                                                                                (0x0000000fU 
                                                                                & __Vtask_access__32__unnamedblk1__DOT__r), 
                                                                                (3U 
                                                                                & __Vtask_access__32__unnamedblk1__DOT__unnamedblk2__DOT__b), 1U, 4U, 0U, 0U);
                                    }
                                }
                                __Vtask_access__32__unnamedblk1__DOT__unnamedblk2__DOT__b 
                                    = ((IData)(1U) 
                                       + __Vtask_access__32__unnamedblk1__DOT__unnamedblk2__DOT__b);
                            }
                            __Vtask_access__32__unnamedblk1__DOT__r 
                                = ((IData)(1U) + __Vtask_access__32__unnamedblk1__DOT__r);
                        }
                        if ((((0x0aU == (IData)(__Vtask_access__32__rg)) 
                              & (~ (IData)(__Vtask_access__32__dbg))) 
                             & (IData)(__Vtask_access__32__fault))) {
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_memory_map_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 108)->__VnoInFunc_sample(vlSymsp, 0U, 0U, (IData)(__Vtask_access__32__acc), __Vtask_access__32__fault, (IData)(__Vtask_access__32__rg), 3U, 0U, 0U, 0U, 0U);
                        }
                        if ((((0x0aU == (IData)(__Vtask_access__32__rg)) 
                              & (IData)(__Vtask_access__32__dbg)) 
                             & (~ (IData)(__Vtask_access__32__trapped)))) {
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_memory_map_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 110)->__VnoInFunc_sample(vlSymsp, 0U, 0U, (IData)(__Vtask_access__32__acc), __Vtask_access__32__fault, (IData)(__Vtask_access__32__rg), 3U, 0U, 1U, 0U, 0U);
                        }
                        if ((((~ (IData)(__Vtask_access__32__is_fetch)) 
                              & (0x0bU == (IData)(__Vtask_access__32__rg))) 
                             & (IData)(__Vtask_access__32__fault))) {
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_memory_map_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 112)->__VnoInFunc_sample(vlSymsp, 0U, 0U, (IData)(__Vtask_access__32__acc), __Vtask_access__32__fault, (IData)(__Vtask_access__32__rg), 3U, 0U, 2U, 0U, 0U);
                        }
                        if ((((IData)(__Vtask_access__32__is_fetch) 
                              & (IData)(__Vtask_access__32__trapped)) 
                             & (0x0000000090000000ULL 
                                <= __Vtask_access__32__a))) {
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_memory_map_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 114)->__VnoInFunc_sample(vlSymsp, 0U, 0U, (IData)(__Vtask_access__32__acc), __Vtask_access__32__fault, (IData)(__Vtask_access__32__rg), 3U, 0U, 3U, 
                                                                                (0x00000020U 
                                                                                > vlSelfRef.__PVT__since_bus_err), 1U);
                        }
                    }
                }
            }
            vlSelfRef.__PVT__unnamedblk5__DOT__i = 
                ((IData)(1U) + vlSelfRef.__PVT__unnamedblk5__DOT__i);
        }
        if (((~ (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U] 
                 >> 0x00000010U)) & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U] 
                                     >> 0x00000012U))) {
            __Vtask_do_rec__41__cause = (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U])) 
                                          << 0x0000002fU) 
                                         | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[20U])) 
                                             << 0x0000000fU) 
                                            | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[19U])) 
                                               >> 0x00000011U)));
            __Vtask_do_rec__41__trapped = 1U;
            __Vtask_do_rec__41__r[0U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[0U];
            __Vtask_do_rec__41__r[1U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[1U];
            __Vtask_do_rec__41__r[2U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[2U];
            __Vtask_do_rec__41__r[3U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[3U];
            __Vtask_do_rec__41__r[4U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[4U];
            __Vtask_do_rec__41__r[5U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[5U];
            __Vtask_do_rec__41__r[6U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[6U];
            __Vtask_do_rec__41__r[7U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[7U];
            __Vtask_do_rec__41__r[8U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[8U];
            __Vtask_do_rec__41__r[9U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[9U];
            __Vtask_do_rec__41__r[10U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[10U];
            __Vtask_do_rec__41__r[11U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[11U];
            __Vtask_do_rec__41__r[12U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[12U];
            __Vtask_do_rec__41__r[13U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[13U];
            __Vtask_do_rec__41__r[14U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[14U];
            __Vtask_do_rec__41__r[15U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[15U];
            __Vtask_do_rec__41__r[16U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[16U];
            __Vtask_do_rec__41__r[17U] = (0x0000000fU 
                                          & vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U]);
            if ((1U & (~ (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[0U] 
                          >> 1U)))) {
                __Vtask_do_rec__41__unnamedblk3__DOT__ffault 
                    = ((IData)(__Vtask_do_rec__41__trapped) 
                       & (1ULL == __Vtask_do_rec__41__cause));
                if ((1U & ((~ (IData)(__Vtask_do_rec__41__trapped)) 
                           | ((1ULL == __Vtask_do_rec__41__cause) 
                              | (0x000000000000000cULL 
                                 == __Vtask_do_rec__41__cause))))) {
                    __Vtask_access__42__trapped = __Vtask_do_rec__41__trapped;
                    __Vtask_access__42__is_fetch = 1U;
                    __Vtask_access__42__dbg = (1U & __Vtask_do_rec__41__r[0U]);
                    __Vtask_access__42__fault = __Vtask_do_rec__41__unnamedblk3__DOT__ffault;
                    __Vtask_access__42__acc = 2U;
                    __Vtask_access__42__sz = ((IData)(
                                                      (0x40000000U 
                                                       == 
                                                       (0x60000000U 
                                                        & __Vtask_do_rec__41__r[13U])))
                                               ? 4U
                                               : 2U);
                    __Vtask_access__42__a = (((QData)((IData)(__Vtask_do_rec__41__r[16U])) 
                                              << 0x00000021U) 
                                             | (((QData)((IData)(__Vtask_do_rec__41__r[15U])) 
                                                 << 1U) 
                                                | ((QData)((IData)(__Vtask_do_rec__41__r[14U])) 
                                                   >> 0x0000001fU)));
                    __Vfunc_region_of__43__a = __Vtask_access__42__a;
                    {
                        __Vfunc_region_of__43__Vfuncout = 0;
                        if (((0x0000000080000000ULL 
                              <= __Vfunc_region_of__43__a) 
                             & (0x0000000090000000ULL 
                                > __Vfunc_region_of__43__a))) {
                            __Vfunc_region_of__43__Vfuncout = 0U;
                            goto __Vlabel4;
                        }
                        if (((0x0000000008000000ULL 
                              <= __Vfunc_region_of__43__a) 
                             & (0x0000000008010000ULL 
                                > __Vfunc_region_of__43__a))) {
                            __Vfunc_region_of__43__Vfuncout = 1U;
                            goto __Vlabel4;
                        }
                        if (((0x0000000010020000ULL 
                              <= __Vfunc_region_of__43__a) 
                             & (0x0000000010021000ULL 
                                > __Vfunc_region_of__43__a))) {
                            __Vfunc_region_of__43__Vfuncout = 2U;
                            goto __Vlabel4;
                        }
                        if (((0x000000000c000000ULL 
                              <= __Vfunc_region_of__43__a) 
                             & (0x0000000010000000ULL 
                                > __Vfunc_region_of__43__a))) {
                            __Vfunc_region_of__43__Vfuncout = 3U;
                            goto __Vlabel4;
                        }
                        if (((0x0000000002000000ULL 
                              <= __Vfunc_region_of__43__a) 
                             & (0x0000000002010000ULL 
                                > __Vfunc_region_of__43__a))) {
                            __Vfunc_region_of__43__Vfuncout = 4U;
                            goto __Vlabel4;
                        }
                        if (((0x0000000002010000ULL 
                              <= __Vfunc_region_of__43__a) 
                             & (0x0000000002011000ULL 
                                > __Vfunc_region_of__43__a))) {
                            __Vfunc_region_of__43__Vfuncout = 5U;
                            goto __Vlabel4;
                        }
                        if (((0x0000000000110000ULL 
                              <= __Vfunc_region_of__43__a) 
                             & (0x0000000000111000ULL 
                                > __Vfunc_region_of__43__a))) {
                            __Vfunc_region_of__43__Vfuncout = 6U;
                            goto __Vlabel4;
                        }
                        if (((0x0000000000100000ULL 
                              <= __Vfunc_region_of__43__a) 
                             & (0x0000000000101000ULL 
                                > __Vfunc_region_of__43__a))) {
                            __Vfunc_region_of__43__Vfuncout = 7U;
                            goto __Vlabel4;
                        }
                        if (((0x0000000000001000ULL 
                              <= __Vfunc_region_of__43__a) 
                             & (0x0000000000002000ULL 
                                > __Vfunc_region_of__43__a))) {
                            __Vfunc_region_of__43__Vfuncout = 8U;
                            goto __Vlabel4;
                        }
                        if (((0x0000000000010000ULL 
                              <= __Vfunc_region_of__43__a) 
                             & (0x0000000000020000ULL 
                                > __Vfunc_region_of__43__a))) {
                            __Vfunc_region_of__43__Vfuncout = 9U;
                            goto __Vlabel4;
                        }
                        if ((0x0000000000001000ULL 
                             > __Vfunc_region_of__43__a)) {
                            __Vfunc_region_of__43__Vfuncout = 0x0aU;
                            goto __Vlabel4;
                        }
                        __Vfunc_region_of__43__Vfuncout = 0x0bU;
                        __Vlabel4: ;
                    }
                    __Vtask_access__42__rg = __Vfunc_region_of__43__Vfuncout;
                    __Vtask_access__42__unnamedblk1__DOT__r = 0U;
                    while ((0x0000000bU > __Vtask_access__42__unnamedblk1__DOT__r)) {
                        __Vtask_access__42__unnamedblk1__DOT__unnamedblk2__DOT__b = 0U;
                        __Vtask_access__42__unnamedblk1__DOT__unnamedblk2__DOT__b = 0U;
                        while (VL_GTS_III(32, 3U, __Vtask_access__42__unnamedblk1__DOT__unnamedblk2__DOT__b)) {
                            __Vfunc_hits_boundary__44__b 
                                = (3U & __Vtask_access__42__unnamedblk1__DOT__unnamedblk2__DOT__b);
                            __Vfunc_hits_boundary__44__r 
                                = __Vtask_access__42__unnamedblk1__DOT__r;
                            __Vfunc_hits_boundary__44__sz_bytes 
                                = __Vtask_access__42__sz;
                            __Vfunc_hits_boundary__44__a 
                                = __Vtask_access__42__a;
                            {
                                __Vfunc_hits_boundary__44__Vfuncout = 0U;
                                __Vfunc_hits_boundary__44__t = 0;
                                if ((0U == (IData)(__Vfunc_hits_boundary__44__b))) {
                                    __Vfunc_hits_boundary__44__t 
                                        = ((0x0aU >= 
                                            (0x0000000fU 
                                             & __Vfunc_hits_boundary__44__r))
                                            ? vlSymsp->TOP__cva6_cov_pkg.__PVT__REG_BASE
                                           [(0x0000000fU 
                                             & __Vfunc_hits_boundary__44__r)]
                                            : 0ULL);
                                } else if ((1U == (IData)(__Vfunc_hits_boundary__44__b))) {
                                    __Vfunc_hits_boundary__44__t 
                                        = (((0x0aU 
                                             >= (0x0000000fU 
                                                 & __Vfunc_hits_boundary__44__r))
                                             ? vlSymsp->TOP__cva6_cov_pkg.__PVT__REG_BASE
                                            [(0x0000000fU 
                                              & __Vfunc_hits_boundary__44__r)]
                                             : 0ULL) 
                                           + ((0x0aU 
                                               >= (0x0000000fU 
                                                   & __Vfunc_hits_boundary__44__r))
                                               ? vlSymsp->TOP__cva6_cov_pkg.__PVT__REG_MID
                                              [(0x0000000fU 
                                                & __Vfunc_hits_boundary__44__r)]
                                               : 0ULL));
                                } else if ((2U == (IData)(__Vfunc_hits_boundary__44__b))) {
                                    __Vfunc_hits_boundary__44__t 
                                        = ((((0x0aU 
                                              >= (0x0000000fU 
                                                  & __Vfunc_hits_boundary__44__r))
                                              ? vlSymsp->TOP__cva6_cov_pkg.__PVT__REG_BASE
                                             [(0x0000000fU 
                                               & __Vfunc_hits_boundary__44__r)]
                                              : 0ULL) 
                                            + ((0x0aU 
                                                >= 
                                                (0x0000000fU 
                                                 & __Vfunc_hits_boundary__44__r))
                                                ? vlSymsp->TOP__cva6_cov_pkg.__PVT__REG_SIZE
                                               [(0x0000000fU 
                                                 & __Vfunc_hits_boundary__44__r)]
                                                : 0ULL)) 
                                           - 1ULL);
                                } else {
                                    __Vfunc_hits_boundary__44__Vfuncout = 0U;
                                    goto __Vlabel5;
                                }
                                __Vfunc_hits_boundary__44__Vfuncout 
                                    = ((__Vfunc_hits_boundary__44__t 
                                        >= __Vfunc_hits_boundary__44__a) 
                                       & (__Vfunc_hits_boundary__44__t 
                                          < (__Vfunc_hits_boundary__44__a 
                                             + (QData)((IData)(__Vfunc_hits_boundary__44__sz_bytes)))));
                                __Vlabel5: ;
                            }
                            __Vtask_access__42____VlefCall_0__hits_boundary 
                                = __Vfunc_hits_boundary__44__Vfuncout;
                            if (__Vtask_access__42____VlefCall_0__hits_boundary) {
                                if (((((((0U == (0x0000000fU 
                                                 & __Vtask_access__42__unnamedblk1__DOT__r)) 
                                         | (1U == (0x0000000fU 
                                                   & __Vtask_access__42__unnamedblk1__DOT__r))) 
                                        | (2U == (0x0000000fU 
                                                  & __Vtask_access__42__unnamedblk1__DOT__r))) 
                                       | (3U == (0x0000000fU 
                                                 & __Vtask_access__42__unnamedblk1__DOT__r))) 
                                      | (4U == (0x0000000fU 
                                                & __Vtask_access__42__unnamedblk1__DOT__r))) 
                                     | (9U == (0x0000000fU 
                                               & __Vtask_access__42__unnamedblk1__DOT__r)))) {
                                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_memory_map_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 100)->__VnoInFunc_sample(vlSymsp, 
                                                                                (VL_MULS_III(32, (IData)(4U), __Vtask_access__42__unnamedblk1__DOT__r) 
                                                                                + __Vtask_access__42__unnamedblk1__DOT__unnamedblk2__DOT__b), 1U, (IData)(__Vtask_access__42__acc), __Vtask_access__42__fault, 
                                                                                (0x0000000fU 
                                                                                & __Vtask_access__42__unnamedblk1__DOT__r), 
                                                                                (3U 
                                                                                & __Vtask_access__42__unnamedblk1__DOT__unnamedblk2__DOT__b), 0U, 4U, 0U, 0U);
                                } else if (((((5U == 
                                               (0x0000000fU 
                                                & __Vtask_access__42__unnamedblk1__DOT__r)) 
                                              | (6U 
                                                 == 
                                                 (0x0000000fU 
                                                  & __Vtask_access__42__unnamedblk1__DOT__r))) 
                                             | (7U 
                                                == 
                                                (0x0000000fU 
                                                 & __Vtask_access__42__unnamedblk1__DOT__r))) 
                                            | (8U == 
                                               (0x0000000fU 
                                                & __Vtask_access__42__unnamedblk1__DOT__r)))) {
                                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_memory_map_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 102)->__VnoInFunc_sample(vlSymsp, 0U, 0U, (IData)(__Vtask_access__42__acc), __Vtask_access__42__fault, 
                                                                                (0x0000000fU 
                                                                                & __Vtask_access__42__unnamedblk1__DOT__r), 
                                                                                (3U 
                                                                                & __Vtask_access__42__unnamedblk1__DOT__unnamedblk2__DOT__b), 1U, 4U, 0U, 0U);
                                }
                            }
                            __Vtask_access__42__unnamedblk1__DOT__unnamedblk2__DOT__b 
                                = ((IData)(1U) + __Vtask_access__42__unnamedblk1__DOT__unnamedblk2__DOT__b);
                        }
                        __Vtask_access__42__unnamedblk1__DOT__r 
                            = ((IData)(1U) + __Vtask_access__42__unnamedblk1__DOT__r);
                    }
                    if ((((0x0aU == (IData)(__Vtask_access__42__rg)) 
                          & (~ (IData)(__Vtask_access__42__dbg))) 
                         & (IData)(__Vtask_access__42__fault))) {
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_memory_map_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 108)->__VnoInFunc_sample(vlSymsp, 0U, 0U, (IData)(__Vtask_access__42__acc), __Vtask_access__42__fault, (IData)(__Vtask_access__42__rg), 3U, 0U, 0U, 0U, 0U);
                    }
                    if ((((0x0aU == (IData)(__Vtask_access__42__rg)) 
                          & (IData)(__Vtask_access__42__dbg)) 
                         & (~ (IData)(__Vtask_access__42__trapped)))) {
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_memory_map_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 110)->__VnoInFunc_sample(vlSymsp, 0U, 0U, (IData)(__Vtask_access__42__acc), __Vtask_access__42__fault, (IData)(__Vtask_access__42__rg), 3U, 0U, 1U, 0U, 0U);
                    }
                    if ((((~ (IData)(__Vtask_access__42__is_fetch)) 
                          & (0x0bU == (IData)(__Vtask_access__42__rg))) 
                         & (IData)(__Vtask_access__42__fault))) {
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_memory_map_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 112)->__VnoInFunc_sample(vlSymsp, 0U, 0U, (IData)(__Vtask_access__42__acc), __Vtask_access__42__fault, (IData)(__Vtask_access__42__rg), 3U, 0U, 2U, 0U, 0U);
                    }
                    if ((((IData)(__Vtask_access__42__is_fetch) 
                          & (IData)(__Vtask_access__42__trapped)) 
                         & (0x0000000090000000ULL <= __Vtask_access__42__a))) {
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_memory_map_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 114)->__VnoInFunc_sample(vlSymsp, 0U, 0U, (IData)(__Vtask_access__42__acc), __Vtask_access__42__fault, (IData)(__Vtask_access__42__rg), 3U, 0U, 3U, 
                                                                                (0x00000020U 
                                                                                > vlSelfRef.__PVT__since_bus_err), 1U);
                    }
                }
            }
            __Vfunc_is_mem__51__m = (0x000001ffU & 
                                     (__Vtask_do_rec__41__r[13U] 
                                      >> 0x00000014U));
            __Vfunc_is_mem__51__Vfuncout = 0U;
            __Vfunc_is_any_load__52__m = __Vfunc_is_mem__51__m;
            __Vfunc_is_any_load__52__Vfuncout = 0U;
            __Vfunc_is_load_mn__53__m = __Vfunc_is_any_load__52__m;
            __Vfunc_is_load_mn__53__Vfuncout = 0U;
            __Vfunc_is_load_mn__53__Vfuncout = ((((
                                                   (((0x000bU 
                                                      == (IData)(__Vfunc_is_load_mn__53__m)) 
                                                     | (0x000cU 
                                                        == (IData)(__Vfunc_is_load_mn__53__m))) 
                                                    | (0x000dU 
                                                       == (IData)(__Vfunc_is_load_mn__53__m))) 
                                                   | (0x000eU 
                                                      == (IData)(__Vfunc_is_load_mn__53__m))) 
                                                  | (0x000fU 
                                                     == (IData)(__Vfunc_is_load_mn__53__m))) 
                                                 | (0x0010U 
                                                    == (IData)(__Vfunc_is_load_mn__53__m))) 
                                                | (0x0011U 
                                                   == (IData)(__Vfunc_is_load_mn__53__m)));
            __Vfunc_is_any_load__52____VlefCall_0__is_load_mn 
                = __Vfunc_is_load_mn__53__Vfuncout;
            __Vfunc_is_fp_load__54__m = __Vfunc_is_any_load__52__m;
            __Vfunc_is_fp_load__54__Vfuncout = 0U;
            __Vfunc_is_fp_load__54__Vfuncout = ((0x0064U 
                                                 == (IData)(__Vfunc_is_fp_load__54__m)) 
                                                | (0x0082U 
                                                   == (IData)(__Vfunc_is_fp_load__54__m)));
            __Vfunc_is_any_load__52____VlefCall_1__is_fp_load 
                = __Vfunc_is_fp_load__54__Vfuncout;
            __Vfunc_is_lr__55__m = __Vfunc_is_any_load__52__m;
            __Vfunc_is_lr__55__Vfuncout = 0U;
            __Vfunc_is_lr__55__Vfuncout = ((0x004eU 
                                            == (IData)(__Vfunc_is_lr__55__m)) 
                                           | (0x0059U 
                                              == (IData)(__Vfunc_is_lr__55__m)));
            __Vfunc_is_any_load__52____VlefCall_2__is_lr 
                = __Vfunc_is_lr__55__Vfuncout;
            __Vfunc_is_any_load__52__Vfuncout = (((IData)(__Vfunc_is_any_load__52____VlefCall_0__is_load_mn) 
                                                  | (IData)(__Vfunc_is_any_load__52____VlefCall_1__is_fp_load)) 
                                                 | (IData)(__Vfunc_is_any_load__52____VlefCall_2__is_lr));
            __Vfunc_is_mem__51____VlefCall_0__is_any_load 
                = __Vfunc_is_any_load__52__Vfuncout;
            __Vfunc_is_any_store__56__m = __Vfunc_is_mem__51__m;
            __Vfunc_is_any_store__56__Vfuncout = 0U;
            __Vfunc_is_store_mn__57__m = __Vfunc_is_any_store__56__m;
            __Vfunc_is_store_mn__57__Vfuncout = 0U;
            __Vfunc_is_store_mn__57__Vfuncout = (((
                                                   (0x0012U 
                                                    == (IData)(__Vfunc_is_store_mn__57__m)) 
                                                   | (0x0013U 
                                                      == (IData)(__Vfunc_is_store_mn__57__m))) 
                                                  | (0x0014U 
                                                     == (IData)(__Vfunc_is_store_mn__57__m))) 
                                                 | (0x0015U 
                                                    == (IData)(__Vfunc_is_store_mn__57__m)));
            __Vfunc_is_any_store__56____VlefCall_0__is_store_mn 
                = __Vfunc_is_store_mn__57__Vfuncout;
            __Vfunc_is_fp_store__58__m = __Vfunc_is_any_store__56__m;
            __Vfunc_is_fp_store__58__Vfuncout = 0U;
            __Vfunc_is_fp_store__58__Vfuncout = ((0x0065U 
                                                  == (IData)(__Vfunc_is_fp_store__58__m)) 
                                                 | (0x0083U 
                                                    == (IData)(__Vfunc_is_fp_store__58__m)));
            __Vfunc_is_any_store__56____VlefCall_1__is_fp_store 
                = __Vfunc_is_fp_store__58__Vfuncout;
            __Vfunc_is_any_store__56__Vfuncout = ((IData)(__Vfunc_is_any_store__56____VlefCall_0__is_store_mn) 
                                                  | (IData)(__Vfunc_is_any_store__56____VlefCall_1__is_fp_store));
            __Vfunc_is_mem__51____VlefCall_1__is_any_store 
                = __Vfunc_is_any_store__56__Vfuncout;
            __Vfunc_is_sc__59__m = __Vfunc_is_mem__51__m;
            __Vfunc_is_sc__59__Vfuncout = 0U;
            __Vfunc_is_sc__59__Vfuncout = ((0x004fU 
                                            == (IData)(__Vfunc_is_sc__59__m)) 
                                           | (0x005aU 
                                              == (IData)(__Vfunc_is_sc__59__m)));
            __Vfunc_is_mem__51____VlefCall_2__is_sc 
                = __Vfunc_is_sc__59__Vfuncout;
            __Vfunc_is_amo_rmw__60__m = __Vfunc_is_mem__51__m;
            __Vfunc_is_amo_rmw__60__Vfuncout = 0U;
            __Vfunc_is_amo_rmw__60__Vfuncout = (((0x0050U 
                                                  <= (IData)(__Vfunc_is_amo_rmw__60__m)) 
                                                 & (0x0058U 
                                                    >= (IData)(__Vfunc_is_amo_rmw__60__m))) 
                                                | ((0x005bU 
                                                    <= (IData)(__Vfunc_is_amo_rmw__60__m)) 
                                                   & (0x0063U 
                                                      >= (IData)(__Vfunc_is_amo_rmw__60__m))));
            __Vfunc_is_mem__51____VlefCall_3__is_amo_rmw 
                = __Vfunc_is_amo_rmw__60__Vfuncout;
            __Vfunc_is_mem__51__Vfuncout = ((((IData)(__Vfunc_is_mem__51____VlefCall_0__is_any_load) 
                                              | (IData)(__Vfunc_is_mem__51____VlefCall_1__is_any_store)) 
                                             | (IData)(__Vfunc_is_mem__51____VlefCall_2__is_sc)) 
                                            | (IData)(__Vfunc_is_mem__51____VlefCall_3__is_amo_rmw));
            __Vtask_do_rec__41____VlefCall_0__is_mem 
                = __Vfunc_is_mem__51__Vfuncout;
            if (((((__Vtask_do_rec__41__r[13U] >> 0x0000001eU) 
                   & (__Vtask_do_rec__41__r[12U] >> 0x00000011U)) 
                  & (IData)(__Vtask_do_rec__41____VlefCall_0__is_mem)) 
                 & (~ (__Vtask_do_rec__41__r[4U] >> 0x00000010U)))) {
                __Vtask_do_rec__41__unnamedblk4__DOT__acc = 0;
                __Vtask_do_rec__41__unnamedblk4__DOT__dfault = 0U;
                __Vtask_do_rec__41__unnamedblk4__DOT__a = 0;
                __Vfunc_is_amo_rmw__61__m = (0x000001ffU 
                                             & (__Vtask_do_rec__41__r[13U] 
                                                >> 0x00000014U));
                __Vfunc_is_amo_rmw__61__Vfuncout = 0U;
                __Vfunc_is_amo_rmw__61__Vfuncout = 
                    (((0x0050U <= (IData)(__Vfunc_is_amo_rmw__61__m)) 
                      & (0x0058U >= (IData)(__Vfunc_is_amo_rmw__61__m))) 
                     | ((0x005bU <= (IData)(__Vfunc_is_amo_rmw__61__m)) 
                        & (0x0063U >= (IData)(__Vfunc_is_amo_rmw__61__m))));
                __Vtask_do_rec__41____VlefCall_1__is_amo_rmw 
                    = __Vfunc_is_amo_rmw__61__Vfuncout;
                if (__Vtask_do_rec__41____VlefCall_1__is_amo_rmw) {
                    __Vtask_do_rec__41____VlefCond_5 = 3U;
                } else {
                    __Vfunc_is_lr__62__m = (0x000001ffU 
                                            & (__Vtask_do_rec__41__r[13U] 
                                               >> 0x00000014U));
                    __Vfunc_is_lr__62__Vfuncout = 0U;
                    __Vfunc_is_lr__62__Vfuncout = (
                                                   (0x004eU 
                                                    == (IData)(__Vfunc_is_lr__62__m)) 
                                                   | (0x0059U 
                                                      == (IData)(__Vfunc_is_lr__62__m)));
                    __Vtask_do_rec__41____VlefCall_2__is_lr 
                        = __Vfunc_is_lr__62__Vfuncout;
                    __Vfunc_is_sc__63__m = (0x000001ffU 
                                            & (__Vtask_do_rec__41__r[13U] 
                                               >> 0x00000014U));
                    __Vfunc_is_sc__63__Vfuncout = 0U;
                    __Vfunc_is_sc__63__Vfuncout = (
                                                   (0x004fU 
                                                    == (IData)(__Vfunc_is_sc__63__m)) 
                                                   | (0x005aU 
                                                      == (IData)(__Vfunc_is_sc__63__m)));
                    __Vtask_do_rec__41____VlefCall_3__is_sc 
                        = __Vfunc_is_sc__63__Vfuncout;
                    if (((IData)(__Vtask_do_rec__41____VlefCall_2__is_lr) 
                         | (IData)(__Vtask_do_rec__41____VlefCall_3__is_sc))) {
                        __Vtask_do_rec__41____VlefCond_5 = 4U;
                    } else {
                        __Vfunc_is_any_store__64__m 
                            = (0x000001ffU & (__Vtask_do_rec__41__r[13U] 
                                              >> 0x00000014U));
                        __Vfunc_is_any_store__64__Vfuncout = 0U;
                        __Vfunc_is_store_mn__65__m 
                            = __Vfunc_is_any_store__64__m;
                        __Vfunc_is_store_mn__65__Vfuncout = 0U;
                        __Vfunc_is_store_mn__65__Vfuncout 
                            = ((((0x0012U == (IData)(__Vfunc_is_store_mn__65__m)) 
                                 | (0x0013U == (IData)(__Vfunc_is_store_mn__65__m))) 
                                | (0x0014U == (IData)(__Vfunc_is_store_mn__65__m))) 
                               | (0x0015U == (IData)(__Vfunc_is_store_mn__65__m)));
                        __Vfunc_is_any_store__64____VlefCall_0__is_store_mn 
                            = __Vfunc_is_store_mn__65__Vfuncout;
                        __Vfunc_is_fp_store__66__m 
                            = __Vfunc_is_any_store__64__m;
                        __Vfunc_is_fp_store__66__Vfuncout = 0U;
                        __Vfunc_is_fp_store__66__Vfuncout 
                            = ((0x0065U == (IData)(__Vfunc_is_fp_store__66__m)) 
                               | (0x0083U == (IData)(__Vfunc_is_fp_store__66__m)));
                        __Vfunc_is_any_store__64____VlefCall_1__is_fp_store 
                            = __Vfunc_is_fp_store__66__Vfuncout;
                        __Vfunc_is_any_store__64__Vfuncout 
                            = ((IData)(__Vfunc_is_any_store__64____VlefCall_0__is_store_mn) 
                               | (IData)(__Vfunc_is_any_store__64____VlefCall_1__is_fp_store));
                        __Vtask_do_rec__41____VlefCall_4__is_any_store 
                            = __Vfunc_is_any_store__64__Vfuncout;
                        __Vtask_do_rec__41____VlefCond_5 
                            = ((IData)(__Vtask_do_rec__41____VlefCall_4__is_any_store)
                                ? 1U : 0U);
                    }
                }
                __Vtask_do_rec__41__unnamedblk4__DOT__acc 
                    = __Vtask_do_rec__41____VlefCond_5;
                __Vfunc_is_atomic__67__m = (0x000001ffU 
                                            & (__Vtask_do_rec__41__r[13U] 
                                               >> 0x00000014U));
                __Vfunc_is_atomic__67__Vfuncout = 0U;
                __Vfunc_is_lr__68__m = __Vfunc_is_atomic__67__m;
                __Vfunc_is_lr__68__Vfuncout = 0U;
                __Vfunc_is_lr__68__Vfuncout = ((0x004eU 
                                                == (IData)(__Vfunc_is_lr__68__m)) 
                                               | (0x0059U 
                                                  == (IData)(__Vfunc_is_lr__68__m)));
                __Vfunc_is_atomic__67____VlefCall_0__is_lr 
                    = __Vfunc_is_lr__68__Vfuncout;
                __Vfunc_is_sc__69__m = __Vfunc_is_atomic__67__m;
                __Vfunc_is_sc__69__Vfuncout = 0U;
                __Vfunc_is_sc__69__Vfuncout = ((0x004fU 
                                                == (IData)(__Vfunc_is_sc__69__m)) 
                                               | (0x005aU 
                                                  == (IData)(__Vfunc_is_sc__69__m)));
                __Vfunc_is_atomic__67____VlefCall_1__is_sc 
                    = __Vfunc_is_sc__69__Vfuncout;
                __Vfunc_is_amo_rmw__70__m = __Vfunc_is_atomic__67__m;
                __Vfunc_is_amo_rmw__70__Vfuncout = 0U;
                __Vfunc_is_amo_rmw__70__Vfuncout = 
                    (((0x0050U <= (IData)(__Vfunc_is_amo_rmw__70__m)) 
                      & (0x0058U >= (IData)(__Vfunc_is_amo_rmw__70__m))) 
                     | ((0x005bU <= (IData)(__Vfunc_is_amo_rmw__70__m)) 
                        & (0x0063U >= (IData)(__Vfunc_is_amo_rmw__70__m))));
                __Vfunc_is_atomic__67____VlefCall_2__is_amo_rmw 
                    = __Vfunc_is_amo_rmw__70__Vfuncout;
                __Vfunc_is_atomic__67__Vfuncout = (
                                                   ((IData)(__Vfunc_is_atomic__67____VlefCall_0__is_lr) 
                                                    | (IData)(__Vfunc_is_atomic__67____VlefCall_1__is_sc)) 
                                                   | (IData)(__Vfunc_is_atomic__67____VlefCall_2__is_amo_rmw));
                __Vtask_do_rec__41____VlefCall_6__is_atomic 
                    = __Vfunc_is_atomic__67__Vfuncout;
                __Vtask_do_rec__41__unnamedblk4__DOT__a 
                    = ((IData)(__Vtask_do_rec__41____VlefCall_6__is_atomic)
                        ? (((QData)((IData)(__Vtask_do_rec__41__r[12U])) 
                            << 0x0000002fU) | (((QData)((IData)(__Vtask_do_rec__41__r[11U])) 
                                                << 0x0000000fU) 
                                               | ((QData)((IData)(__Vtask_do_rec__41__r[10U])) 
                                                  >> 0x00000011U)))
                        : (((QData)((IData)(__Vtask_do_rec__41__r[6U])) 
                            << 0x0000002fU) | (((QData)((IData)(__Vtask_do_rec__41__r[5U])) 
                                                << 0x0000000fU) 
                                               | ((QData)((IData)(__Vtask_do_rec__41__r[4U])) 
                                                  >> 0x00000011U))));
                __Vtask_do_rec__41__unnamedblk4__DOT__dfault 
                    = ((IData)(__Vtask_do_rec__41__trapped) 
                       & ((5ULL == __Vtask_do_rec__41__cause) 
                          | (7ULL == __Vtask_do_rec__41__cause)));
                if ((1U & ((~ (IData)(__Vtask_do_rec__41__trapped)) 
                           | (IData)(__Vtask_do_rec__41__unnamedblk4__DOT__dfault)))) {
                    __Vfunc_mem_size_log2__71__m = 
                        (0x000001ffU & (__Vtask_do_rec__41__r[13U] 
                                        >> 0x00000014U));
                    __Vfunc_mem_size_log2__71__Vfuncout = 0U;
                    __Vfunc_mem_size_log2__71__Vfuncout 
                        = ((0x00000100U & (IData)(__Vfunc_mem_size_log2__71__m))
                            ? 3U : ((0x00000080U & (IData)(__Vfunc_mem_size_log2__71__m))
                                     ? 3U : ((0x00000040U 
                                              & (IData)(__Vfunc_mem_size_log2__71__m))
                                              ? ((0x00000020U 
                                                  & (IData)(__Vfunc_mem_size_log2__71__m))
                                                  ? 
                                                 ((0x00000010U 
                                                   & (IData)(__Vfunc_mem_size_log2__71__m))
                                                   ? 3U
                                                   : 
                                                  ((8U 
                                                    & (IData)(__Vfunc_mem_size_log2__71__m))
                                                    ? 3U
                                                    : 
                                                   ((4U 
                                                     & (IData)(__Vfunc_mem_size_log2__71__m))
                                                     ? 
                                                    ((2U 
                                                      & (IData)(__Vfunc_mem_size_log2__71__m))
                                                      ? 3U
                                                      : 2U)
                                                     : 3U)))
                                                  : 
                                                 ((0x00000010U 
                                                   & (IData)(__Vfunc_mem_size_log2__71__m))
                                                   ? 
                                                  ((8U 
                                                    & (IData)(__Vfunc_mem_size_log2__71__m))
                                                    ? 
                                                   ((4U 
                                                     & (IData)(__Vfunc_mem_size_log2__71__m))
                                                     ? 3U
                                                     : 
                                                    ((2U 
                                                      & (IData)(__Vfunc_mem_size_log2__71__m))
                                                      ? 3U
                                                      : 
                                                     ((1U 
                                                       & (IData)(__Vfunc_mem_size_log2__71__m))
                                                       ? 3U
                                                       : 2U)))
                                                    : 2U)
                                                   : 
                                                  ((8U 
                                                    & (IData)(__Vfunc_mem_size_log2__71__m))
                                                    ? 
                                                   ((4U 
                                                     & (IData)(__Vfunc_mem_size_log2__71__m))
                                                     ? 
                                                    ((2U 
                                                      & (IData)(__Vfunc_mem_size_log2__71__m))
                                                      ? 2U
                                                      : 3U)
                                                     : 3U)
                                                    : 3U)))
                                              : ((0x00000020U 
                                                  & (IData)(__Vfunc_mem_size_log2__71__m))
                                                  ? 3U
                                                  : 
                                                 ((0x00000010U 
                                                   & (IData)(__Vfunc_mem_size_log2__71__m))
                                                   ? 
                                                  ((8U 
                                                    & (IData)(__Vfunc_mem_size_log2__71__m))
                                                    ? 3U
                                                    : 
                                                   ((4U 
                                                     & (IData)(__Vfunc_mem_size_log2__71__m))
                                                     ? 
                                                    ((2U 
                                                      & (IData)(__Vfunc_mem_size_log2__71__m))
                                                      ? 3U
                                                      : 
                                                     ((1U 
                                                       & (IData)(__Vfunc_mem_size_log2__71__m))
                                                       ? 3U
                                                       : 2U))
                                                     : 
                                                    ((2U 
                                                      & (IData)(__Vfunc_mem_size_log2__71__m))
                                                      ? 
                                                     ((1U 
                                                       & (IData)(__Vfunc_mem_size_log2__71__m))
                                                       ? 1U
                                                       : 0U)
                                                      : 
                                                     ((1U 
                                                       & (IData)(__Vfunc_mem_size_log2__71__m))
                                                       ? 2U
                                                       : 1U))))
                                                   : 
                                                  ((8U 
                                                    & (IData)(__Vfunc_mem_size_log2__71__m))
                                                    ? 
                                                   ((4U 
                                                     & (IData)(__Vfunc_mem_size_log2__71__m))
                                                     ? 
                                                    ((2U 
                                                      & (IData)(__Vfunc_mem_size_log2__71__m))
                                                      ? 
                                                     ((1U 
                                                       & (IData)(__Vfunc_mem_size_log2__71__m))
                                                       ? 0U
                                                       : 3U)
                                                      : 
                                                     ((1U 
                                                       & (IData)(__Vfunc_mem_size_log2__71__m))
                                                       ? 2U
                                                       : 1U))
                                                     : 
                                                    ((2U 
                                                      & (IData)(__Vfunc_mem_size_log2__71__m))
                                                      ? 
                                                     ((1U 
                                                       & (IData)(__Vfunc_mem_size_log2__71__m))
                                                       ? 0U
                                                       : 3U)
                                                      : 3U))
                                                    : 3U))))));
                    __Vtask_do_rec__41____VlefCall_7__mem_size_log2 
                        = __Vfunc_mem_size_log2__71__Vfuncout;
                    __Vtask_access__72__trapped = __Vtask_do_rec__41__trapped;
                    __Vtask_access__72__is_fetch = 0U;
                    __Vtask_access__72__dbg = (1U & __Vtask_do_rec__41__r[0U]);
                    __Vtask_access__72__fault = __Vtask_do_rec__41__unnamedblk4__DOT__dfault;
                    __Vtask_access__72__acc = __Vtask_do_rec__41__unnamedblk4__DOT__acc;
                    __Vtask_access__72__sz = VL_SHIFTL_III(32,32,32, (IData)(1U), __Vtask_do_rec__41____VlefCall_7__mem_size_log2);
                    __Vtask_access__72__a = __Vtask_do_rec__41__unnamedblk4__DOT__a;
                    __Vtask_access__72__rg = 0;
                    __Vfunc_region_of__73__a = __Vtask_access__72__a;
                    {
                        __Vfunc_region_of__73__Vfuncout = 0;
                        if (((0x0000000080000000ULL 
                              <= __Vfunc_region_of__73__a) 
                             & (0x0000000090000000ULL 
                                > __Vfunc_region_of__73__a))) {
                            __Vfunc_region_of__73__Vfuncout = 0U;
                            goto __Vlabel6;
                        }
                        if (((0x0000000008000000ULL 
                              <= __Vfunc_region_of__73__a) 
                             & (0x0000000008010000ULL 
                                > __Vfunc_region_of__73__a))) {
                            __Vfunc_region_of__73__Vfuncout = 1U;
                            goto __Vlabel6;
                        }
                        if (((0x0000000010020000ULL 
                              <= __Vfunc_region_of__73__a) 
                             & (0x0000000010021000ULL 
                                > __Vfunc_region_of__73__a))) {
                            __Vfunc_region_of__73__Vfuncout = 2U;
                            goto __Vlabel6;
                        }
                        if (((0x000000000c000000ULL 
                              <= __Vfunc_region_of__73__a) 
                             & (0x0000000010000000ULL 
                                > __Vfunc_region_of__73__a))) {
                            __Vfunc_region_of__73__Vfuncout = 3U;
                            goto __Vlabel6;
                        }
                        if (((0x0000000002000000ULL 
                              <= __Vfunc_region_of__73__a) 
                             & (0x0000000002010000ULL 
                                > __Vfunc_region_of__73__a))) {
                            __Vfunc_region_of__73__Vfuncout = 4U;
                            goto __Vlabel6;
                        }
                        if (((0x0000000002010000ULL 
                              <= __Vfunc_region_of__73__a) 
                             & (0x0000000002011000ULL 
                                > __Vfunc_region_of__73__a))) {
                            __Vfunc_region_of__73__Vfuncout = 5U;
                            goto __Vlabel6;
                        }
                        if (((0x0000000000110000ULL 
                              <= __Vfunc_region_of__73__a) 
                             & (0x0000000000111000ULL 
                                > __Vfunc_region_of__73__a))) {
                            __Vfunc_region_of__73__Vfuncout = 6U;
                            goto __Vlabel6;
                        }
                        if (((0x0000000000100000ULL 
                              <= __Vfunc_region_of__73__a) 
                             & (0x0000000000101000ULL 
                                > __Vfunc_region_of__73__a))) {
                            __Vfunc_region_of__73__Vfuncout = 7U;
                            goto __Vlabel6;
                        }
                        if (((0x0000000000001000ULL 
                              <= __Vfunc_region_of__73__a) 
                             & (0x0000000000002000ULL 
                                > __Vfunc_region_of__73__a))) {
                            __Vfunc_region_of__73__Vfuncout = 8U;
                            goto __Vlabel6;
                        }
                        if (((0x0000000000010000ULL 
                              <= __Vfunc_region_of__73__a) 
                             & (0x0000000000020000ULL 
                                > __Vfunc_region_of__73__a))) {
                            __Vfunc_region_of__73__Vfuncout = 9U;
                            goto __Vlabel6;
                        }
                        if ((0x0000000000001000ULL 
                             > __Vfunc_region_of__73__a)) {
                            __Vfunc_region_of__73__Vfuncout = 0x0aU;
                            goto __Vlabel6;
                        }
                        __Vfunc_region_of__73__Vfuncout = 0x0bU;
                        __Vlabel6: ;
                    }
                    __Vtask_access__72__rg = __Vfunc_region_of__73__Vfuncout;
                    __Vtask_access__72__unnamedblk1__DOT__r = 0U;
                    __Vtask_access__72__unnamedblk1__DOT__r = 0U;
                    while ((0x0000000bU > __Vtask_access__72__unnamedblk1__DOT__r)) {
                        __Vtask_access__72__unnamedblk1__DOT__unnamedblk2__DOT__b = 0U;
                        __Vtask_access__72__unnamedblk1__DOT__unnamedblk2__DOT__b = 0U;
                        while (VL_GTS_III(32, 3U, __Vtask_access__72__unnamedblk1__DOT__unnamedblk2__DOT__b)) {
                            __Vfunc_hits_boundary__74__b 
                                = (3U & __Vtask_access__72__unnamedblk1__DOT__unnamedblk2__DOT__b);
                            __Vfunc_hits_boundary__74__r 
                                = __Vtask_access__72__unnamedblk1__DOT__r;
                            __Vfunc_hits_boundary__74__sz_bytes 
                                = __Vtask_access__72__sz;
                            __Vfunc_hits_boundary__74__a 
                                = __Vtask_access__72__a;
                            {
                                __Vfunc_hits_boundary__74__Vfuncout = 0U;
                                __Vfunc_hits_boundary__74__t = 0;
                                if ((0U == (IData)(__Vfunc_hits_boundary__74__b))) {
                                    __Vfunc_hits_boundary__74__t 
                                        = ((0x0aU >= 
                                            (0x0000000fU 
                                             & __Vfunc_hits_boundary__74__r))
                                            ? vlSymsp->TOP__cva6_cov_pkg.__PVT__REG_BASE
                                           [(0x0000000fU 
                                             & __Vfunc_hits_boundary__74__r)]
                                            : 0ULL);
                                } else if ((1U == (IData)(__Vfunc_hits_boundary__74__b))) {
                                    __Vfunc_hits_boundary__74__t 
                                        = (((0x0aU 
                                             >= (0x0000000fU 
                                                 & __Vfunc_hits_boundary__74__r))
                                             ? vlSymsp->TOP__cva6_cov_pkg.__PVT__REG_BASE
                                            [(0x0000000fU 
                                              & __Vfunc_hits_boundary__74__r)]
                                             : 0ULL) 
                                           + ((0x0aU 
                                               >= (0x0000000fU 
                                                   & __Vfunc_hits_boundary__74__r))
                                               ? vlSymsp->TOP__cva6_cov_pkg.__PVT__REG_MID
                                              [(0x0000000fU 
                                                & __Vfunc_hits_boundary__74__r)]
                                               : 0ULL));
                                } else if ((2U == (IData)(__Vfunc_hits_boundary__74__b))) {
                                    __Vfunc_hits_boundary__74__t 
                                        = ((((0x0aU 
                                              >= (0x0000000fU 
                                                  & __Vfunc_hits_boundary__74__r))
                                              ? vlSymsp->TOP__cva6_cov_pkg.__PVT__REG_BASE
                                             [(0x0000000fU 
                                               & __Vfunc_hits_boundary__74__r)]
                                              : 0ULL) 
                                            + ((0x0aU 
                                                >= 
                                                (0x0000000fU 
                                                 & __Vfunc_hits_boundary__74__r))
                                                ? vlSymsp->TOP__cva6_cov_pkg.__PVT__REG_SIZE
                                               [(0x0000000fU 
                                                 & __Vfunc_hits_boundary__74__r)]
                                                : 0ULL)) 
                                           - 1ULL);
                                } else {
                                    __Vfunc_hits_boundary__74__Vfuncout = 0U;
                                    goto __Vlabel7;
                                }
                                __Vfunc_hits_boundary__74__Vfuncout 
                                    = ((__Vfunc_hits_boundary__74__t 
                                        >= __Vfunc_hits_boundary__74__a) 
                                       & (__Vfunc_hits_boundary__74__t 
                                          < (__Vfunc_hits_boundary__74__a 
                                             + (QData)((IData)(__Vfunc_hits_boundary__74__sz_bytes)))));
                                __Vlabel7: ;
                            }
                            __Vtask_access__72____VlefCall_0__hits_boundary 
                                = __Vfunc_hits_boundary__74__Vfuncout;
                            if (__Vtask_access__72____VlefCall_0__hits_boundary) {
                                if (((((((0U == (0x0000000fU 
                                                 & __Vtask_access__72__unnamedblk1__DOT__r)) 
                                         | (1U == (0x0000000fU 
                                                   & __Vtask_access__72__unnamedblk1__DOT__r))) 
                                        | (2U == (0x0000000fU 
                                                  & __Vtask_access__72__unnamedblk1__DOT__r))) 
                                       | (3U == (0x0000000fU 
                                                 & __Vtask_access__72__unnamedblk1__DOT__r))) 
                                      | (4U == (0x0000000fU 
                                                & __Vtask_access__72__unnamedblk1__DOT__r))) 
                                     | (9U == (0x0000000fU 
                                               & __Vtask_access__72__unnamedblk1__DOT__r)))) {
                                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_memory_map_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 100)->__VnoInFunc_sample(vlSymsp, 
                                                                                (VL_MULS_III(32, (IData)(4U), __Vtask_access__72__unnamedblk1__DOT__r) 
                                                                                + __Vtask_access__72__unnamedblk1__DOT__unnamedblk2__DOT__b), 1U, (IData)(__Vtask_access__72__acc), __Vtask_access__72__fault, 
                                                                                (0x0000000fU 
                                                                                & __Vtask_access__72__unnamedblk1__DOT__r), 
                                                                                (3U 
                                                                                & __Vtask_access__72__unnamedblk1__DOT__unnamedblk2__DOT__b), 0U, 4U, 0U, 0U);
                                } else if (((((5U == 
                                               (0x0000000fU 
                                                & __Vtask_access__72__unnamedblk1__DOT__r)) 
                                              | (6U 
                                                 == 
                                                 (0x0000000fU 
                                                  & __Vtask_access__72__unnamedblk1__DOT__r))) 
                                             | (7U 
                                                == 
                                                (0x0000000fU 
                                                 & __Vtask_access__72__unnamedblk1__DOT__r))) 
                                            | (8U == 
                                               (0x0000000fU 
                                                & __Vtask_access__72__unnamedblk1__DOT__r)))) {
                                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_memory_map_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 102)->__VnoInFunc_sample(vlSymsp, 0U, 0U, (IData)(__Vtask_access__72__acc), __Vtask_access__72__fault, 
                                                                                (0x0000000fU 
                                                                                & __Vtask_access__72__unnamedblk1__DOT__r), 
                                                                                (3U 
                                                                                & __Vtask_access__72__unnamedblk1__DOT__unnamedblk2__DOT__b), 1U, 4U, 0U, 0U);
                                }
                            }
                            __Vtask_access__72__unnamedblk1__DOT__unnamedblk2__DOT__b 
                                = ((IData)(1U) + __Vtask_access__72__unnamedblk1__DOT__unnamedblk2__DOT__b);
                        }
                        __Vtask_access__72__unnamedblk1__DOT__r 
                            = ((IData)(1U) + __Vtask_access__72__unnamedblk1__DOT__r);
                    }
                    if ((((0x0aU == (IData)(__Vtask_access__72__rg)) 
                          & (~ (IData)(__Vtask_access__72__dbg))) 
                         & (IData)(__Vtask_access__72__fault))) {
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_memory_map_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 108)->__VnoInFunc_sample(vlSymsp, 0U, 0U, (IData)(__Vtask_access__72__acc), __Vtask_access__72__fault, (IData)(__Vtask_access__72__rg), 3U, 0U, 0U, 0U, 0U);
                    }
                    if ((((0x0aU == (IData)(__Vtask_access__72__rg)) 
                          & (IData)(__Vtask_access__72__dbg)) 
                         & (~ (IData)(__Vtask_access__72__trapped)))) {
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_memory_map_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 110)->__VnoInFunc_sample(vlSymsp, 0U, 0U, (IData)(__Vtask_access__72__acc), __Vtask_access__72__fault, (IData)(__Vtask_access__72__rg), 3U, 0U, 1U, 0U, 0U);
                    }
                    if ((((~ (IData)(__Vtask_access__72__is_fetch)) 
                          & (0x0bU == (IData)(__Vtask_access__72__rg))) 
                         & (IData)(__Vtask_access__72__fault))) {
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_memory_map_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 112)->__VnoInFunc_sample(vlSymsp, 0U, 0U, (IData)(__Vtask_access__72__acc), __Vtask_access__72__fault, (IData)(__Vtask_access__72__rg), 3U, 0U, 2U, 0U, 0U);
                    }
                    if ((((IData)(__Vtask_access__72__is_fetch) 
                          & (IData)(__Vtask_access__72__trapped)) 
                         & (0x0000000090000000ULL <= __Vtask_access__72__a))) {
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_memory_map_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/memory_map_cov.sv", 114)->__VnoInFunc_sample(vlSymsp, 0U, 0U, (IData)(__Vtask_access__72__acc), __Vtask_access__72__fault, (IData)(__Vtask_access__72__rg), 3U, 0U, 3U, 
                                                                                (0x00000020U 
                                                                                > vlSelfRef.__PVT__since_bus_err), 1U);
                    }
                }
            }
        }
    } else {
        vlSelfRef.__PVT__since_bus_err = 0x00000020U;
    }
}
