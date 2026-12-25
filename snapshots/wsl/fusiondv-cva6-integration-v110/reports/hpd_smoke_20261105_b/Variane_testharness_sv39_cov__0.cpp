// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

extern const VlWide<18>/*575:0*/ Variane_testharness__ConstPool__CONST_h523eb417_0;

void Variane_testharness_sv39_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_sv39_cov__0(Variane_testharness_sv39_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_sv39_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_sv39_cov__0\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*3:0*/ __Vtask_s__1__mode;
    __Vtask_s__1__mode = 0;
    CData/*3:0*/ __Vtask_s__3__mode;
    __Vtask_s__3__mode = 0;
    IData/*31:0*/ __Vtask_s__3__ppnc;
    __Vtask_s__3__ppnc = 0;
    IData/*31:0*/ __Vtask_s__3__asidc;
    __Vtask_s__3__asidc = 0;
    CData/*0:0*/ __Vtask_s__3__satp_v;
    __Vtask_s__3__satp_v = 0;
    CData/*2:0*/ __Vtask_s__3__sw;
    __Vtask_s__3__sw = 0;
    CData/*2:0*/ __Vtask_s__3__ts;
    __Vtask_s__3__ts = 0;
    CData/*1:0*/ __Vtask_s__3__xa;
    __Vtask_s__3__xa = 0;
    CData/*2:0*/ __Vtask_s__3__ad;
    __Vtask_s__3__ad = 0;
    CData/*1:0*/ __Vtask_s__3__wu;
    __Vtask_s__3__wu = 0;
    CData/*3:0*/ __Vtask_s__3__pp;
    __Vtask_s__3__pp = 0;
    CData/*2:0*/ __Vtask_s__3__sf;
    __Vtask_s__3__sf = 0;
    CData/*1:0*/ __Vtask_s__3__mv;
    __Vtask_s__3__mv = 0;
    CData/*2:0*/ __Vtask_s__3__tv;
    __Vtask_s__3__tv = 0;
    CData/*3:0*/ __Vtask_s__5__mode;
    __Vtask_s__5__mode = 0;
    IData/*31:0*/ __Vtask_s__5__ppnc;
    __Vtask_s__5__ppnc = 0;
    IData/*31:0*/ __Vtask_s__5__asidc;
    __Vtask_s__5__asidc = 0;
    CData/*0:0*/ __Vtask_s__5__satp_v;
    __Vtask_s__5__satp_v = 0;
    CData/*2:0*/ __Vtask_s__5__sw;
    __Vtask_s__5__sw = 0;
    CData/*2:0*/ __Vtask_s__5__ts;
    __Vtask_s__5__ts = 0;
    CData/*1:0*/ __Vtask_s__5__xa;
    __Vtask_s__5__xa = 0;
    CData/*2:0*/ __Vtask_s__5__ad;
    __Vtask_s__5__ad = 0;
    CData/*1:0*/ __Vtask_s__5__wu;
    __Vtask_s__5__wu = 0;
    CData/*3:0*/ __Vtask_s__5__pp;
    __Vtask_s__5__pp = 0;
    CData/*2:0*/ __Vtask_s__5__sf;
    __Vtask_s__5__sf = 0;
    CData/*1:0*/ __Vtask_s__5__mv;
    __Vtask_s__5__mv = 0;
    CData/*2:0*/ __Vtask_s__5__tv;
    __Vtask_s__5__tv = 0;
    CData/*3:0*/ __Vtask_s__7__mode;
    __Vtask_s__7__mode = 0;
    IData/*31:0*/ __Vtask_s__7__ppnc;
    __Vtask_s__7__ppnc = 0;
    IData/*31:0*/ __Vtask_s__7__asidc;
    __Vtask_s__7__asidc = 0;
    CData/*0:0*/ __Vtask_s__7__satp_v;
    __Vtask_s__7__satp_v = 0;
    CData/*2:0*/ __Vtask_s__7__sw;
    __Vtask_s__7__sw = 0;
    CData/*2:0*/ __Vtask_s__7__ts;
    __Vtask_s__7__ts = 0;
    CData/*1:0*/ __Vtask_s__7__xa;
    __Vtask_s__7__xa = 0;
    CData/*2:0*/ __Vtask_s__7__ad;
    __Vtask_s__7__ad = 0;
    CData/*1:0*/ __Vtask_s__7__wu;
    __Vtask_s__7__wu = 0;
    CData/*3:0*/ __Vtask_s__7__pp;
    __Vtask_s__7__pp = 0;
    CData/*2:0*/ __Vtask_s__7__sf;
    __Vtask_s__7__sf = 0;
    CData/*1:0*/ __Vtask_s__7__mv;
    __Vtask_s__7__mv = 0;
    CData/*2:0*/ __Vtask_s__7__tv;
    __Vtask_s__7__tv = 0;
    CData/*3:0*/ __Vtask_s__9__mode;
    __Vtask_s__9__mode = 0;
    IData/*31:0*/ __Vtask_s__9__ppnc;
    __Vtask_s__9__ppnc = 0;
    IData/*31:0*/ __Vtask_s__9__asidc;
    __Vtask_s__9__asidc = 0;
    CData/*0:0*/ __Vtask_s__9__satp_v;
    __Vtask_s__9__satp_v = 0;
    CData/*2:0*/ __Vtask_s__9__sw;
    __Vtask_s__9__sw = 0;
    CData/*2:0*/ __Vtask_s__9__ts;
    __Vtask_s__9__ts = 0;
    CData/*1:0*/ __Vtask_s__9__xa;
    __Vtask_s__9__xa = 0;
    CData/*2:0*/ __Vtask_s__9__ad;
    __Vtask_s__9__ad = 0;
    CData/*1:0*/ __Vtask_s__9__wu;
    __Vtask_s__9__wu = 0;
    CData/*3:0*/ __Vtask_s__9__pp;
    __Vtask_s__9__pp = 0;
    CData/*2:0*/ __Vtask_s__9__sf;
    __Vtask_s__9__sf = 0;
    CData/*1:0*/ __Vtask_s__9__mv;
    __Vtask_s__9__mv = 0;
    CData/*2:0*/ __Vtask_s__9__tv;
    __Vtask_s__9__tv = 0;
    CData/*3:0*/ __Vtask_s__11__mode;
    __Vtask_s__11__mode = 0;
    IData/*31:0*/ __Vtask_s__11__ppnc;
    __Vtask_s__11__ppnc = 0;
    IData/*31:0*/ __Vtask_s__11__asidc;
    __Vtask_s__11__asidc = 0;
    CData/*0:0*/ __Vtask_s__11__satp_v;
    __Vtask_s__11__satp_v = 0;
    CData/*2:0*/ __Vtask_s__11__sw;
    __Vtask_s__11__sw = 0;
    CData/*2:0*/ __Vtask_s__11__ts;
    __Vtask_s__11__ts = 0;
    CData/*1:0*/ __Vtask_s__11__xa;
    __Vtask_s__11__xa = 0;
    CData/*2:0*/ __Vtask_s__11__ad;
    __Vtask_s__11__ad = 0;
    CData/*1:0*/ __Vtask_s__11__wu;
    __Vtask_s__11__wu = 0;
    CData/*3:0*/ __Vtask_s__11__pp;
    __Vtask_s__11__pp = 0;
    CData/*2:0*/ __Vtask_s__11__sf;
    __Vtask_s__11__sf = 0;
    CData/*1:0*/ __Vtask_s__11__mv;
    __Vtask_s__11__mv = 0;
    CData/*2:0*/ __Vtask_s__11__tv;
    __Vtask_s__11__tv = 0;
    CData/*3:0*/ __Vtask_s__13__mode;
    __Vtask_s__13__mode = 0;
    IData/*31:0*/ __Vtask_s__13__ppnc;
    __Vtask_s__13__ppnc = 0;
    IData/*31:0*/ __Vtask_s__13__asidc;
    __Vtask_s__13__asidc = 0;
    CData/*0:0*/ __Vtask_s__13__satp_v;
    __Vtask_s__13__satp_v = 0;
    CData/*2:0*/ __Vtask_s__13__sw;
    __Vtask_s__13__sw = 0;
    CData/*2:0*/ __Vtask_s__13__ts;
    __Vtask_s__13__ts = 0;
    CData/*1:0*/ __Vtask_s__13__xa;
    __Vtask_s__13__xa = 0;
    CData/*2:0*/ __Vtask_s__13__ad;
    __Vtask_s__13__ad = 0;
    CData/*1:0*/ __Vtask_s__13__wu;
    __Vtask_s__13__wu = 0;
    CData/*3:0*/ __Vtask_s__13__pp;
    __Vtask_s__13__pp = 0;
    CData/*2:0*/ __Vtask_s__13__sf;
    __Vtask_s__13__sf = 0;
    CData/*1:0*/ __Vtask_s__13__mv;
    __Vtask_s__13__mv = 0;
    CData/*2:0*/ __Vtask_s__13__tv;
    __Vtask_s__13__tv = 0;
    CData/*3:0*/ __Vtask_s__15__mode;
    __Vtask_s__15__mode = 0;
    IData/*31:0*/ __Vtask_s__15__ppnc;
    __Vtask_s__15__ppnc = 0;
    IData/*31:0*/ __Vtask_s__15__asidc;
    __Vtask_s__15__asidc = 0;
    CData/*0:0*/ __Vtask_s__15__satp_v;
    __Vtask_s__15__satp_v = 0;
    CData/*2:0*/ __Vtask_s__15__sw;
    __Vtask_s__15__sw = 0;
    CData/*2:0*/ __Vtask_s__15__ts;
    __Vtask_s__15__ts = 0;
    CData/*1:0*/ __Vtask_s__15__xa;
    __Vtask_s__15__xa = 0;
    CData/*2:0*/ __Vtask_s__15__ad;
    __Vtask_s__15__ad = 0;
    CData/*1:0*/ __Vtask_s__15__wu;
    __Vtask_s__15__wu = 0;
    CData/*3:0*/ __Vtask_s__15__pp;
    __Vtask_s__15__pp = 0;
    CData/*2:0*/ __Vtask_s__15__sf;
    __Vtask_s__15__sf = 0;
    CData/*1:0*/ __Vtask_s__15__mv;
    __Vtask_s__15__mv = 0;
    CData/*2:0*/ __Vtask_s__15__tv;
    __Vtask_s__15__tv = 0;
    CData/*3:0*/ __Vtask_s__17__mode;
    __Vtask_s__17__mode = 0;
    IData/*31:0*/ __Vtask_s__17__ppnc;
    __Vtask_s__17__ppnc = 0;
    IData/*31:0*/ __Vtask_s__17__asidc;
    __Vtask_s__17__asidc = 0;
    CData/*0:0*/ __Vtask_s__17__satp_v;
    __Vtask_s__17__satp_v = 0;
    CData/*2:0*/ __Vtask_s__17__sw;
    __Vtask_s__17__sw = 0;
    CData/*2:0*/ __Vtask_s__17__ts;
    __Vtask_s__17__ts = 0;
    CData/*1:0*/ __Vtask_s__17__xa;
    __Vtask_s__17__xa = 0;
    CData/*2:0*/ __Vtask_s__17__ad;
    __Vtask_s__17__ad = 0;
    CData/*1:0*/ __Vtask_s__17__wu;
    __Vtask_s__17__wu = 0;
    CData/*3:0*/ __Vtask_s__17__pp;
    __Vtask_s__17__pp = 0;
    CData/*2:0*/ __Vtask_s__17__sf;
    __Vtask_s__17__sf = 0;
    CData/*1:0*/ __Vtask_s__17__mv;
    __Vtask_s__17__mv = 0;
    CData/*2:0*/ __Vtask_s__17__tv;
    __Vtask_s__17__tv = 0;
    QData/*63:0*/ __Vfunc_walk_code__19__v;
    __Vfunc_walk_code__19__v = 0;
    IData/*31:0*/ __Vfunc_walk_code__19__width;
    __Vfunc_walk_code__19__width = 0;
    IData/*31:0*/ __Vfunc_walk_code__19__unnamedblk5__DOT__k;
    __Vfunc_walk_code__19__unnamedblk5__DOT__k = 0;
    QData/*63:0*/ __Vfunc_walk_code__19__m;
    __Vfunc_walk_code__19__m = 0;
    QData/*63:0*/ __Vfunc_walk_code__20__v;
    __Vfunc_walk_code__20__v = 0;
    IData/*31:0*/ __Vfunc_walk_code__20__width;
    __Vfunc_walk_code__20__width = 0;
    IData/*31:0*/ __Vfunc_walk_code__20__unnamedblk5__DOT__k;
    __Vfunc_walk_code__20__unnamedblk5__DOT__k = 0;
    QData/*63:0*/ __Vfunc_walk_code__20__m;
    __Vfunc_walk_code__20__m = 0;
    CData/*3:0*/ __Vtask_s__21__mode;
    __Vtask_s__21__mode = 0;
    IData/*31:0*/ __Vtask_s__21__ppnc;
    __Vtask_s__21__ppnc = 0;
    IData/*31:0*/ __Vtask_s__21__asidc;
    __Vtask_s__21__asidc = 0;
    CData/*0:0*/ __Vtask_s__21__satp_v;
    __Vtask_s__21__satp_v = 0;
    CData/*2:0*/ __Vtask_s__21__sw;
    __Vtask_s__21__sw = 0;
    CData/*2:0*/ __Vtask_s__21__ts;
    __Vtask_s__21__ts = 0;
    CData/*1:0*/ __Vtask_s__21__xa;
    __Vtask_s__21__xa = 0;
    CData/*2:0*/ __Vtask_s__21__ad;
    __Vtask_s__21__ad = 0;
    CData/*1:0*/ __Vtask_s__21__wu;
    __Vtask_s__21__wu = 0;
    CData/*3:0*/ __Vtask_s__21__pp;
    __Vtask_s__21__pp = 0;
    CData/*2:0*/ __Vtask_s__21__sf;
    __Vtask_s__21__sf = 0;
    CData/*1:0*/ __Vtask_s__21__mv;
    __Vtask_s__21__mv = 0;
    CData/*2:0*/ __Vtask_s__21__tv;
    __Vtask_s__21__tv = 0;
    CData/*3:0*/ __Vtask_s__23__mode;
    __Vtask_s__23__mode = 0;
    IData/*31:0*/ __Vtask_s__23__ppnc;
    __Vtask_s__23__ppnc = 0;
    IData/*31:0*/ __Vtask_s__23__asidc;
    __Vtask_s__23__asidc = 0;
    CData/*0:0*/ __Vtask_s__23__satp_v;
    __Vtask_s__23__satp_v = 0;
    CData/*2:0*/ __Vtask_s__23__sw;
    __Vtask_s__23__sw = 0;
    CData/*2:0*/ __Vtask_s__23__ts;
    __Vtask_s__23__ts = 0;
    CData/*1:0*/ __Vtask_s__23__xa;
    __Vtask_s__23__xa = 0;
    CData/*2:0*/ __Vtask_s__23__ad;
    __Vtask_s__23__ad = 0;
    CData/*1:0*/ __Vtask_s__23__wu;
    __Vtask_s__23__wu = 0;
    CData/*3:0*/ __Vtask_s__23__pp;
    __Vtask_s__23__pp = 0;
    CData/*2:0*/ __Vtask_s__23__sf;
    __Vtask_s__23__sf = 0;
    CData/*1:0*/ __Vtask_s__23__mv;
    __Vtask_s__23__mv = 0;
    CData/*2:0*/ __Vtask_s__23__tv;
    __Vtask_s__23__tv = 0;
    CData/*3:0*/ __Vtask_s__25__mode;
    __Vtask_s__25__mode = 0;
    IData/*31:0*/ __Vtask_s__25__ppnc;
    __Vtask_s__25__ppnc = 0;
    IData/*31:0*/ __Vtask_s__25__asidc;
    __Vtask_s__25__asidc = 0;
    CData/*0:0*/ __Vtask_s__25__satp_v;
    __Vtask_s__25__satp_v = 0;
    CData/*2:0*/ __Vtask_s__25__sw;
    __Vtask_s__25__sw = 0;
    CData/*2:0*/ __Vtask_s__25__ts;
    __Vtask_s__25__ts = 0;
    CData/*1:0*/ __Vtask_s__25__xa;
    __Vtask_s__25__xa = 0;
    CData/*2:0*/ __Vtask_s__25__ad;
    __Vtask_s__25__ad = 0;
    CData/*1:0*/ __Vtask_s__25__wu;
    __Vtask_s__25__wu = 0;
    CData/*3:0*/ __Vtask_s__25__pp;
    __Vtask_s__25__pp = 0;
    CData/*2:0*/ __Vtask_s__25__sf;
    __Vtask_s__25__sf = 0;
    CData/*1:0*/ __Vtask_s__25__mv;
    __Vtask_s__25__mv = 0;
    CData/*2:0*/ __Vtask_s__25__tv;
    __Vtask_s__25__tv = 0;
    CData/*3:0*/ __Vtask_s__27__mode;
    __Vtask_s__27__mode = 0;
    IData/*31:0*/ __Vtask_s__27__ppnc;
    __Vtask_s__27__ppnc = 0;
    IData/*31:0*/ __Vtask_s__27__asidc;
    __Vtask_s__27__asidc = 0;
    CData/*0:0*/ __Vtask_s__27__satp_v;
    __Vtask_s__27__satp_v = 0;
    CData/*2:0*/ __Vtask_s__27__sw;
    __Vtask_s__27__sw = 0;
    CData/*2:0*/ __Vtask_s__27__ts;
    __Vtask_s__27__ts = 0;
    CData/*1:0*/ __Vtask_s__27__xa;
    __Vtask_s__27__xa = 0;
    CData/*2:0*/ __Vtask_s__27__ad;
    __Vtask_s__27__ad = 0;
    CData/*1:0*/ __Vtask_s__27__wu;
    __Vtask_s__27__wu = 0;
    CData/*3:0*/ __Vtask_s__27__pp;
    __Vtask_s__27__pp = 0;
    CData/*2:0*/ __Vtask_s__27__sf;
    __Vtask_s__27__sf = 0;
    CData/*1:0*/ __Vtask_s__27__mv;
    __Vtask_s__27__mv = 0;
    CData/*2:0*/ __Vtask_s__27__tv;
    __Vtask_s__27__tv = 0;
    CData/*3:0*/ __Vtask_s__29__mode;
    __Vtask_s__29__mode = 0;
    IData/*31:0*/ __Vtask_s__29__ppnc;
    __Vtask_s__29__ppnc = 0;
    IData/*31:0*/ __Vtask_s__29__asidc;
    __Vtask_s__29__asidc = 0;
    CData/*0:0*/ __Vtask_s__29__satp_v;
    __Vtask_s__29__satp_v = 0;
    CData/*2:0*/ __Vtask_s__29__sw;
    __Vtask_s__29__sw = 0;
    CData/*2:0*/ __Vtask_s__29__ts;
    __Vtask_s__29__ts = 0;
    CData/*1:0*/ __Vtask_s__29__xa;
    __Vtask_s__29__xa = 0;
    CData/*2:0*/ __Vtask_s__29__ad;
    __Vtask_s__29__ad = 0;
    CData/*1:0*/ __Vtask_s__29__wu;
    __Vtask_s__29__wu = 0;
    CData/*3:0*/ __Vtask_s__29__pp;
    __Vtask_s__29__pp = 0;
    CData/*2:0*/ __Vtask_s__29__sf;
    __Vtask_s__29__sf = 0;
    CData/*1:0*/ __Vtask_s__29__mv;
    __Vtask_s__29__mv = 0;
    CData/*2:0*/ __Vtask_s__29__tv;
    __Vtask_s__29__tv = 0;
    CData/*3:0*/ __Vtask_s__31__mode;
    __Vtask_s__31__mode = 0;
    IData/*31:0*/ __Vtask_s__31__ppnc;
    __Vtask_s__31__ppnc = 0;
    IData/*31:0*/ __Vtask_s__31__asidc;
    __Vtask_s__31__asidc = 0;
    CData/*0:0*/ __Vtask_s__31__satp_v;
    __Vtask_s__31__satp_v = 0;
    CData/*2:0*/ __Vtask_s__31__sw;
    __Vtask_s__31__sw = 0;
    CData/*2:0*/ __Vtask_s__31__ts;
    __Vtask_s__31__ts = 0;
    CData/*1:0*/ __Vtask_s__31__xa;
    __Vtask_s__31__xa = 0;
    CData/*2:0*/ __Vtask_s__31__ad;
    __Vtask_s__31__ad = 0;
    CData/*1:0*/ __Vtask_s__31__wu;
    __Vtask_s__31__wu = 0;
    CData/*3:0*/ __Vtask_s__31__pp;
    __Vtask_s__31__pp = 0;
    CData/*2:0*/ __Vtask_s__31__sf;
    __Vtask_s__31__sf = 0;
    CData/*1:0*/ __Vtask_s__31__mv;
    __Vtask_s__31__mv = 0;
    CData/*2:0*/ __Vtask_s__31__tv;
    __Vtask_s__31__tv = 0;
    CData/*3:0*/ __Vtask_s__33__mode;
    __Vtask_s__33__mode = 0;
    IData/*31:0*/ __Vtask_s__33__ppnc;
    __Vtask_s__33__ppnc = 0;
    IData/*31:0*/ __Vtask_s__33__asidc;
    __Vtask_s__33__asidc = 0;
    CData/*0:0*/ __Vtask_s__33__satp_v;
    __Vtask_s__33__satp_v = 0;
    CData/*2:0*/ __Vtask_s__33__sw;
    __Vtask_s__33__sw = 0;
    CData/*2:0*/ __Vtask_s__33__ts;
    __Vtask_s__33__ts = 0;
    CData/*1:0*/ __Vtask_s__33__xa;
    __Vtask_s__33__xa = 0;
    CData/*2:0*/ __Vtask_s__33__ad;
    __Vtask_s__33__ad = 0;
    CData/*1:0*/ __Vtask_s__33__wu;
    __Vtask_s__33__wu = 0;
    CData/*3:0*/ __Vtask_s__33__pp;
    __Vtask_s__33__pp = 0;
    CData/*2:0*/ __Vtask_s__33__sf;
    __Vtask_s__33__sf = 0;
    CData/*1:0*/ __Vtask_s__33__mv;
    __Vtask_s__33__mv = 0;
    CData/*2:0*/ __Vtask_s__33__tv;
    __Vtask_s__33__tv = 0;
    CData/*3:0*/ __Vtask_s__35__mode;
    __Vtask_s__35__mode = 0;
    IData/*31:0*/ __Vtask_s__35__ppnc;
    __Vtask_s__35__ppnc = 0;
    IData/*31:0*/ __Vtask_s__35__asidc;
    __Vtask_s__35__asidc = 0;
    CData/*0:0*/ __Vtask_s__35__satp_v;
    __Vtask_s__35__satp_v = 0;
    CData/*2:0*/ __Vtask_s__35__sw;
    __Vtask_s__35__sw = 0;
    CData/*2:0*/ __Vtask_s__35__ts;
    __Vtask_s__35__ts = 0;
    CData/*1:0*/ __Vtask_s__35__xa;
    __Vtask_s__35__xa = 0;
    CData/*2:0*/ __Vtask_s__35__ad;
    __Vtask_s__35__ad = 0;
    CData/*1:0*/ __Vtask_s__35__wu;
    __Vtask_s__35__wu = 0;
    CData/*3:0*/ __Vtask_s__35__pp;
    __Vtask_s__35__pp = 0;
    CData/*2:0*/ __Vtask_s__35__sf;
    __Vtask_s__35__sf = 0;
    CData/*1:0*/ __Vtask_s__35__mv;
    __Vtask_s__35__mv = 0;
    CData/*2:0*/ __Vtask_s__35__tv;
    __Vtask_s__35__tv = 0;
    CData/*3:0*/ __Vtask_s__37__mode;
    __Vtask_s__37__mode = 0;
    IData/*31:0*/ __Vtask_s__37__ppnc;
    __Vtask_s__37__ppnc = 0;
    IData/*31:0*/ __Vtask_s__37__asidc;
    __Vtask_s__37__asidc = 0;
    CData/*0:0*/ __Vtask_s__37__satp_v;
    __Vtask_s__37__satp_v = 0;
    CData/*2:0*/ __Vtask_s__37__sw;
    __Vtask_s__37__sw = 0;
    CData/*2:0*/ __Vtask_s__37__ts;
    __Vtask_s__37__ts = 0;
    CData/*1:0*/ __Vtask_s__37__xa;
    __Vtask_s__37__xa = 0;
    CData/*2:0*/ __Vtask_s__37__ad;
    __Vtask_s__37__ad = 0;
    CData/*1:0*/ __Vtask_s__37__wu;
    __Vtask_s__37__wu = 0;
    CData/*3:0*/ __Vtask_s__37__pp;
    __Vtask_s__37__pp = 0;
    CData/*2:0*/ __Vtask_s__37__sf;
    __Vtask_s__37__sf = 0;
    CData/*1:0*/ __Vtask_s__37__mv;
    __Vtask_s__37__mv = 0;
    CData/*2:0*/ __Vtask_s__37__tv;
    __Vtask_s__37__tv = 0;
    CData/*3:0*/ __Vtask_s__39__mode;
    __Vtask_s__39__mode = 0;
    IData/*31:0*/ __Vtask_s__39__ppnc;
    __Vtask_s__39__ppnc = 0;
    IData/*31:0*/ __Vtask_s__39__asidc;
    __Vtask_s__39__asidc = 0;
    CData/*0:0*/ __Vtask_s__39__satp_v;
    __Vtask_s__39__satp_v = 0;
    CData/*2:0*/ __Vtask_s__39__sw;
    __Vtask_s__39__sw = 0;
    CData/*2:0*/ __Vtask_s__39__ts;
    __Vtask_s__39__ts = 0;
    CData/*1:0*/ __Vtask_s__39__xa;
    __Vtask_s__39__xa = 0;
    CData/*2:0*/ __Vtask_s__39__ad;
    __Vtask_s__39__ad = 0;
    CData/*1:0*/ __Vtask_s__39__wu;
    __Vtask_s__39__wu = 0;
    CData/*3:0*/ __Vtask_s__39__pp;
    __Vtask_s__39__pp = 0;
    CData/*2:0*/ __Vtask_s__39__sf;
    __Vtask_s__39__sf = 0;
    CData/*1:0*/ __Vtask_s__39__mv;
    __Vtask_s__39__mv = 0;
    CData/*2:0*/ __Vtask_s__39__tv;
    __Vtask_s__39__tv = 0;
    CData/*3:0*/ __Vtask_s__41__mode;
    __Vtask_s__41__mode = 0;
    IData/*31:0*/ __Vtask_s__41__ppnc;
    __Vtask_s__41__ppnc = 0;
    IData/*31:0*/ __Vtask_s__41__asidc;
    __Vtask_s__41__asidc = 0;
    CData/*0:0*/ __Vtask_s__41__satp_v;
    __Vtask_s__41__satp_v = 0;
    CData/*2:0*/ __Vtask_s__41__sw;
    __Vtask_s__41__sw = 0;
    CData/*2:0*/ __Vtask_s__41__ts;
    __Vtask_s__41__ts = 0;
    CData/*1:0*/ __Vtask_s__41__xa;
    __Vtask_s__41__xa = 0;
    CData/*2:0*/ __Vtask_s__41__ad;
    __Vtask_s__41__ad = 0;
    CData/*1:0*/ __Vtask_s__41__wu;
    __Vtask_s__41__wu = 0;
    CData/*3:0*/ __Vtask_s__41__pp;
    __Vtask_s__41__pp = 0;
    CData/*2:0*/ __Vtask_s__41__sf;
    __Vtask_s__41__sf = 0;
    CData/*1:0*/ __Vtask_s__41__mv;
    __Vtask_s__41__mv = 0;
    CData/*2:0*/ __Vtask_s__41__tv;
    __Vtask_s__41__tv = 0;
    VlWide<18>/*547:0*/ __Vtask_pte_perm__43__r;
    VL_ZERO_W(548, __Vtask_pte_perm__43__r);
    CData/*0:0*/ __Vtask_pte_perm__43__trapped;
    __Vtask_pte_perm__43__trapped = 0;
    QData/*63:0*/ __Vtask_pte_perm__43__cause;
    __Vtask_pte_perm__43__cause = 0;
    CData/*0:0*/ __Vtask_pte_perm__43__is_fetch;
    __Vtask_pte_perm__43__is_fetch = 0;
    CData/*0:0*/ __Vtask_pte_perm__43____VlefCall_4__is_any_store;
    __Vtask_pte_perm__43____VlefCall_4__is_any_store = 0;
    CData/*0:0*/ __Vtask_pte_perm__43____VlefCall_3__is_fp_load;
    __Vtask_pte_perm__43____VlefCall_3__is_fp_load = 0;
    CData/*0:0*/ __Vtask_pte_perm__43____VlefCall_2__is_load_mn;
    __Vtask_pte_perm__43____VlefCall_2__is_load_mn = 0;
    QData/*63:0*/ __Vtask_pte_perm__43____VlefCond_1;
    __Vtask_pte_perm__43____VlefCond_1 = 0;
    CData/*0:0*/ __Vtask_pte_perm__43____VlefCall_0__is_atomic;
    __Vtask_pte_perm__43____VlefCall_0__is_atomic = 0;
    QData/*63:0*/ __Vtask_pte_perm__43__va;
    __Vtask_pte_perm__43__va = 0;
    IData/*26:0*/ __Vtask_pte_perm__43__vpn;
    __Vtask_pte_perm__43__vpn = 0;
    QData/*63:0*/ __Vtask_pte_perm__43__p;
    __Vtask_pte_perm__43__p = 0;
    CData/*1:0*/ __Vtask_pte_perm__43__pr;
    __Vtask_pte_perm__43__pr = 0;
    CData/*0:0*/ __Vtask_pte_perm__43__ld;
    __Vtask_pte_perm__43__ld = 0;
    CData/*0:0*/ __Vtask_pte_perm__43__st;
    __Vtask_pte_perm__43__st = 0;
    CData/*0:0*/ __Vtask_pte_perm__43__pf;
    __Vtask_pte_perm__43__pf = 0;
    CData/*0:0*/ __Vfunc_is_atomic__44__Vfuncout;
    __Vfunc_is_atomic__44__Vfuncout = 0;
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
    CData/*3:0*/ __Vtask_s__48__mode;
    __Vtask_s__48__mode = 0;
    IData/*31:0*/ __Vtask_s__48__ppnc;
    __Vtask_s__48__ppnc = 0;
    IData/*31:0*/ __Vtask_s__48__asidc;
    __Vtask_s__48__asidc = 0;
    CData/*0:0*/ __Vtask_s__48__satp_v;
    __Vtask_s__48__satp_v = 0;
    CData/*2:0*/ __Vtask_s__48__sw;
    __Vtask_s__48__sw = 0;
    CData/*2:0*/ __Vtask_s__48__ts;
    __Vtask_s__48__ts = 0;
    CData/*1:0*/ __Vtask_s__48__xa;
    __Vtask_s__48__xa = 0;
    CData/*2:0*/ __Vtask_s__48__ad;
    __Vtask_s__48__ad = 0;
    CData/*1:0*/ __Vtask_s__48__wu;
    __Vtask_s__48__wu = 0;
    CData/*3:0*/ __Vtask_s__48__pp;
    __Vtask_s__48__pp = 0;
    CData/*2:0*/ __Vtask_s__48__sf;
    __Vtask_s__48__sf = 0;
    CData/*1:0*/ __Vtask_s__48__mv;
    __Vtask_s__48__mv = 0;
    CData/*2:0*/ __Vtask_s__48__tv;
    __Vtask_s__48__tv = 0;
    CData/*0:0*/ __Vfunc_is_load_mn__50__Vfuncout;
    __Vfunc_is_load_mn__50__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_load_mn__50__m;
    __Vfunc_is_load_mn__50__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_load__51__Vfuncout;
    __Vfunc_is_fp_load__51__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_load__51__m;
    __Vfunc_is_fp_load__51__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__52__Vfuncout;
    __Vfunc_is_any_store__52__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_any_store__52__m;
    __Vfunc_is_any_store__52__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__52____VlefCall_1__is_fp_store;
    __Vfunc_is_any_store__52____VlefCall_1__is_fp_store = 0;
    CData/*0:0*/ __Vfunc_is_any_store__52____VlefCall_0__is_store_mn;
    __Vfunc_is_any_store__52____VlefCall_0__is_store_mn = 0;
    CData/*0:0*/ __Vfunc_is_store_mn__53__Vfuncout;
    __Vfunc_is_store_mn__53__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_store_mn__53__m;
    __Vfunc_is_store_mn__53__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_store__54__Vfuncout;
    __Vfunc_is_fp_store__54__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_store__54__m;
    __Vfunc_is_fp_store__54__m = 0;
    CData/*3:0*/ __Vtask_s__55__mode;
    __Vtask_s__55__mode = 0;
    IData/*31:0*/ __Vtask_s__55__ppnc;
    __Vtask_s__55__ppnc = 0;
    IData/*31:0*/ __Vtask_s__55__asidc;
    __Vtask_s__55__asidc = 0;
    CData/*0:0*/ __Vtask_s__55__satp_v;
    __Vtask_s__55__satp_v = 0;
    CData/*2:0*/ __Vtask_s__55__sw;
    __Vtask_s__55__sw = 0;
    CData/*2:0*/ __Vtask_s__55__ts;
    __Vtask_s__55__ts = 0;
    CData/*1:0*/ __Vtask_s__55__xa;
    __Vtask_s__55__xa = 0;
    CData/*2:0*/ __Vtask_s__55__ad;
    __Vtask_s__55__ad = 0;
    CData/*1:0*/ __Vtask_s__55__wu;
    __Vtask_s__55__wu = 0;
    CData/*3:0*/ __Vtask_s__55__pp;
    __Vtask_s__55__pp = 0;
    CData/*2:0*/ __Vtask_s__55__sf;
    __Vtask_s__55__sf = 0;
    CData/*1:0*/ __Vtask_s__55__mv;
    __Vtask_s__55__mv = 0;
    CData/*2:0*/ __Vtask_s__55__tv;
    __Vtask_s__55__tv = 0;
    CData/*3:0*/ __Vtask_s__57__mode;
    __Vtask_s__57__mode = 0;
    IData/*31:0*/ __Vtask_s__57__ppnc;
    __Vtask_s__57__ppnc = 0;
    IData/*31:0*/ __Vtask_s__57__asidc;
    __Vtask_s__57__asidc = 0;
    CData/*0:0*/ __Vtask_s__57__satp_v;
    __Vtask_s__57__satp_v = 0;
    CData/*2:0*/ __Vtask_s__57__sw;
    __Vtask_s__57__sw = 0;
    CData/*2:0*/ __Vtask_s__57__ts;
    __Vtask_s__57__ts = 0;
    CData/*1:0*/ __Vtask_s__57__xa;
    __Vtask_s__57__xa = 0;
    CData/*2:0*/ __Vtask_s__57__ad;
    __Vtask_s__57__ad = 0;
    CData/*1:0*/ __Vtask_s__57__wu;
    __Vtask_s__57__wu = 0;
    CData/*3:0*/ __Vtask_s__57__pp;
    __Vtask_s__57__pp = 0;
    CData/*2:0*/ __Vtask_s__57__sf;
    __Vtask_s__57__sf = 0;
    CData/*1:0*/ __Vtask_s__57__mv;
    __Vtask_s__57__mv = 0;
    CData/*2:0*/ __Vtask_s__57__tv;
    __Vtask_s__57__tv = 0;
    CData/*3:0*/ __Vtask_s__59__mode;
    __Vtask_s__59__mode = 0;
    IData/*31:0*/ __Vtask_s__59__ppnc;
    __Vtask_s__59__ppnc = 0;
    IData/*31:0*/ __Vtask_s__59__asidc;
    __Vtask_s__59__asidc = 0;
    CData/*0:0*/ __Vtask_s__59__satp_v;
    __Vtask_s__59__satp_v = 0;
    CData/*2:0*/ __Vtask_s__59__sw;
    __Vtask_s__59__sw = 0;
    CData/*2:0*/ __Vtask_s__59__ts;
    __Vtask_s__59__ts = 0;
    CData/*1:0*/ __Vtask_s__59__xa;
    __Vtask_s__59__xa = 0;
    CData/*2:0*/ __Vtask_s__59__ad;
    __Vtask_s__59__ad = 0;
    CData/*1:0*/ __Vtask_s__59__wu;
    __Vtask_s__59__wu = 0;
    CData/*3:0*/ __Vtask_s__59__pp;
    __Vtask_s__59__pp = 0;
    CData/*2:0*/ __Vtask_s__59__sf;
    __Vtask_s__59__sf = 0;
    CData/*1:0*/ __Vtask_s__59__mv;
    __Vtask_s__59__mv = 0;
    CData/*2:0*/ __Vtask_s__59__tv;
    __Vtask_s__59__tv = 0;
    CData/*3:0*/ __Vtask_s__61__mode;
    __Vtask_s__61__mode = 0;
    IData/*31:0*/ __Vtask_s__61__ppnc;
    __Vtask_s__61__ppnc = 0;
    IData/*31:0*/ __Vtask_s__61__asidc;
    __Vtask_s__61__asidc = 0;
    CData/*0:0*/ __Vtask_s__61__satp_v;
    __Vtask_s__61__satp_v = 0;
    CData/*2:0*/ __Vtask_s__61__sw;
    __Vtask_s__61__sw = 0;
    CData/*2:0*/ __Vtask_s__61__ts;
    __Vtask_s__61__ts = 0;
    CData/*1:0*/ __Vtask_s__61__xa;
    __Vtask_s__61__xa = 0;
    CData/*2:0*/ __Vtask_s__61__ad;
    __Vtask_s__61__ad = 0;
    CData/*1:0*/ __Vtask_s__61__wu;
    __Vtask_s__61__wu = 0;
    CData/*3:0*/ __Vtask_s__61__pp;
    __Vtask_s__61__pp = 0;
    CData/*2:0*/ __Vtask_s__61__sf;
    __Vtask_s__61__sf = 0;
    CData/*1:0*/ __Vtask_s__61__mv;
    __Vtask_s__61__mv = 0;
    CData/*2:0*/ __Vtask_s__61__tv;
    __Vtask_s__61__tv = 0;
    CData/*3:0*/ __Vtask_s__63__mode;
    __Vtask_s__63__mode = 0;
    IData/*31:0*/ __Vtask_s__63__ppnc;
    __Vtask_s__63__ppnc = 0;
    IData/*31:0*/ __Vtask_s__63__asidc;
    __Vtask_s__63__asidc = 0;
    CData/*0:0*/ __Vtask_s__63__satp_v;
    __Vtask_s__63__satp_v = 0;
    CData/*2:0*/ __Vtask_s__63__sw;
    __Vtask_s__63__sw = 0;
    CData/*2:0*/ __Vtask_s__63__ts;
    __Vtask_s__63__ts = 0;
    CData/*1:0*/ __Vtask_s__63__xa;
    __Vtask_s__63__xa = 0;
    CData/*2:0*/ __Vtask_s__63__ad;
    __Vtask_s__63__ad = 0;
    CData/*1:0*/ __Vtask_s__63__wu;
    __Vtask_s__63__wu = 0;
    CData/*3:0*/ __Vtask_s__63__pp;
    __Vtask_s__63__pp = 0;
    CData/*2:0*/ __Vtask_s__63__sf;
    __Vtask_s__63__sf = 0;
    CData/*1:0*/ __Vtask_s__63__mv;
    __Vtask_s__63__mv = 0;
    CData/*2:0*/ __Vtask_s__63__tv;
    __Vtask_s__63__tv = 0;
    CData/*3:0*/ __Vtask_s__65__mode;
    __Vtask_s__65__mode = 0;
    IData/*31:0*/ __Vtask_s__65__ppnc;
    __Vtask_s__65__ppnc = 0;
    IData/*31:0*/ __Vtask_s__65__asidc;
    __Vtask_s__65__asidc = 0;
    CData/*0:0*/ __Vtask_s__65__satp_v;
    __Vtask_s__65__satp_v = 0;
    CData/*2:0*/ __Vtask_s__65__sw;
    __Vtask_s__65__sw = 0;
    CData/*2:0*/ __Vtask_s__65__ts;
    __Vtask_s__65__ts = 0;
    CData/*1:0*/ __Vtask_s__65__xa;
    __Vtask_s__65__xa = 0;
    CData/*2:0*/ __Vtask_s__65__ad;
    __Vtask_s__65__ad = 0;
    CData/*1:0*/ __Vtask_s__65__wu;
    __Vtask_s__65__wu = 0;
    CData/*3:0*/ __Vtask_s__65__pp;
    __Vtask_s__65__pp = 0;
    CData/*2:0*/ __Vtask_s__65__sf;
    __Vtask_s__65__sf = 0;
    CData/*1:0*/ __Vtask_s__65__mv;
    __Vtask_s__65__mv = 0;
    CData/*2:0*/ __Vtask_s__65__tv;
    __Vtask_s__65__tv = 0;
    CData/*3:0*/ __Vtask_s__67__mode;
    __Vtask_s__67__mode = 0;
    IData/*31:0*/ __Vtask_s__67__ppnc;
    __Vtask_s__67__ppnc = 0;
    IData/*31:0*/ __Vtask_s__67__asidc;
    __Vtask_s__67__asidc = 0;
    CData/*0:0*/ __Vtask_s__67__satp_v;
    __Vtask_s__67__satp_v = 0;
    CData/*2:0*/ __Vtask_s__67__sw;
    __Vtask_s__67__sw = 0;
    CData/*2:0*/ __Vtask_s__67__ts;
    __Vtask_s__67__ts = 0;
    CData/*1:0*/ __Vtask_s__67__xa;
    __Vtask_s__67__xa = 0;
    CData/*2:0*/ __Vtask_s__67__ad;
    __Vtask_s__67__ad = 0;
    CData/*1:0*/ __Vtask_s__67__wu;
    __Vtask_s__67__wu = 0;
    CData/*3:0*/ __Vtask_s__67__pp;
    __Vtask_s__67__pp = 0;
    CData/*2:0*/ __Vtask_s__67__sf;
    __Vtask_s__67__sf = 0;
    CData/*1:0*/ __Vtask_s__67__mv;
    __Vtask_s__67__mv = 0;
    CData/*2:0*/ __Vtask_s__67__tv;
    __Vtask_s__67__tv = 0;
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
    VlWide<18>/*547:0*/ __Vtask_pte_perm__79__r;
    VL_ZERO_W(548, __Vtask_pte_perm__79__r);
    CData/*0:0*/ __Vtask_pte_perm__79__trapped;
    __Vtask_pte_perm__79__trapped = 0;
    QData/*63:0*/ __Vtask_pte_perm__79__cause;
    __Vtask_pte_perm__79__cause = 0;
    CData/*0:0*/ __Vtask_pte_perm__79__is_fetch;
    __Vtask_pte_perm__79__is_fetch = 0;
    CData/*0:0*/ __Vtask_pte_perm__79____VlefCall_4__is_any_store;
    __Vtask_pte_perm__79____VlefCall_4__is_any_store = 0;
    CData/*0:0*/ __Vtask_pte_perm__79____VlefCall_3__is_fp_load;
    __Vtask_pte_perm__79____VlefCall_3__is_fp_load = 0;
    CData/*0:0*/ __Vtask_pte_perm__79____VlefCall_2__is_load_mn;
    __Vtask_pte_perm__79____VlefCall_2__is_load_mn = 0;
    QData/*63:0*/ __Vtask_pte_perm__79____VlefCond_1;
    __Vtask_pte_perm__79____VlefCond_1 = 0;
    CData/*0:0*/ __Vtask_pte_perm__79____VlefCall_0__is_atomic;
    __Vtask_pte_perm__79____VlefCall_0__is_atomic = 0;
    QData/*63:0*/ __Vtask_pte_perm__79__va;
    __Vtask_pte_perm__79__va = 0;
    IData/*26:0*/ __Vtask_pte_perm__79__vpn;
    __Vtask_pte_perm__79__vpn = 0;
    QData/*63:0*/ __Vtask_pte_perm__79__p;
    __Vtask_pte_perm__79__p = 0;
    CData/*1:0*/ __Vtask_pte_perm__79__pr;
    __Vtask_pte_perm__79__pr = 0;
    CData/*0:0*/ __Vtask_pte_perm__79__ld;
    __Vtask_pte_perm__79__ld = 0;
    CData/*0:0*/ __Vtask_pte_perm__79__st;
    __Vtask_pte_perm__79__st = 0;
    CData/*0:0*/ __Vtask_pte_perm__79__pf;
    __Vtask_pte_perm__79__pf = 0;
    CData/*0:0*/ __Vfunc_is_atomic__80__Vfuncout;
    __Vfunc_is_atomic__80__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_atomic__80__m;
    __Vfunc_is_atomic__80__m = 0;
    CData/*0:0*/ __Vfunc_is_atomic__80____VlefCall_2__is_amo_rmw;
    __Vfunc_is_atomic__80____VlefCall_2__is_amo_rmw = 0;
    CData/*0:0*/ __Vfunc_is_atomic__80____VlefCall_1__is_sc;
    __Vfunc_is_atomic__80____VlefCall_1__is_sc = 0;
    CData/*0:0*/ __Vfunc_is_atomic__80____VlefCall_0__is_lr;
    __Vfunc_is_atomic__80____VlefCall_0__is_lr = 0;
    CData/*0:0*/ __Vfunc_is_lr__81__Vfuncout;
    __Vfunc_is_lr__81__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_lr__81__m;
    __Vfunc_is_lr__81__m = 0;
    CData/*0:0*/ __Vfunc_is_sc__82__Vfuncout;
    __Vfunc_is_sc__82__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_sc__82__m;
    __Vfunc_is_sc__82__m = 0;
    CData/*0:0*/ __Vfunc_is_amo_rmw__83__Vfuncout;
    __Vfunc_is_amo_rmw__83__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_amo_rmw__83__m;
    __Vfunc_is_amo_rmw__83__m = 0;
    CData/*3:0*/ __Vtask_s__84__mode;
    __Vtask_s__84__mode = 0;
    IData/*31:0*/ __Vtask_s__84__ppnc;
    __Vtask_s__84__ppnc = 0;
    IData/*31:0*/ __Vtask_s__84__asidc;
    __Vtask_s__84__asidc = 0;
    CData/*0:0*/ __Vtask_s__84__satp_v;
    __Vtask_s__84__satp_v = 0;
    CData/*2:0*/ __Vtask_s__84__sw;
    __Vtask_s__84__sw = 0;
    CData/*2:0*/ __Vtask_s__84__ts;
    __Vtask_s__84__ts = 0;
    CData/*1:0*/ __Vtask_s__84__xa;
    __Vtask_s__84__xa = 0;
    CData/*2:0*/ __Vtask_s__84__ad;
    __Vtask_s__84__ad = 0;
    CData/*1:0*/ __Vtask_s__84__wu;
    __Vtask_s__84__wu = 0;
    CData/*3:0*/ __Vtask_s__84__pp;
    __Vtask_s__84__pp = 0;
    CData/*2:0*/ __Vtask_s__84__sf;
    __Vtask_s__84__sf = 0;
    CData/*1:0*/ __Vtask_s__84__mv;
    __Vtask_s__84__mv = 0;
    CData/*2:0*/ __Vtask_s__84__tv;
    __Vtask_s__84__tv = 0;
    CData/*0:0*/ __Vfunc_is_load_mn__86__Vfuncout;
    __Vfunc_is_load_mn__86__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_load_mn__86__m;
    __Vfunc_is_load_mn__86__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_load__87__Vfuncout;
    __Vfunc_is_fp_load__87__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_load__87__m;
    __Vfunc_is_fp_load__87__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__88__Vfuncout;
    __Vfunc_is_any_store__88__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_any_store__88__m;
    __Vfunc_is_any_store__88__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__88____VlefCall_1__is_fp_store;
    __Vfunc_is_any_store__88____VlefCall_1__is_fp_store = 0;
    CData/*0:0*/ __Vfunc_is_any_store__88____VlefCall_0__is_store_mn;
    __Vfunc_is_any_store__88____VlefCall_0__is_store_mn = 0;
    CData/*0:0*/ __Vfunc_is_store_mn__89__Vfuncout;
    __Vfunc_is_store_mn__89__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_store_mn__89__m;
    __Vfunc_is_store_mn__89__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_store__90__Vfuncout;
    __Vfunc_is_fp_store__90__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_store__90__m;
    __Vfunc_is_fp_store__90__m = 0;
    CData/*3:0*/ __Vtask_s__91__mode;
    __Vtask_s__91__mode = 0;
    IData/*31:0*/ __Vtask_s__91__ppnc;
    __Vtask_s__91__ppnc = 0;
    IData/*31:0*/ __Vtask_s__91__asidc;
    __Vtask_s__91__asidc = 0;
    CData/*0:0*/ __Vtask_s__91__satp_v;
    __Vtask_s__91__satp_v = 0;
    CData/*2:0*/ __Vtask_s__91__sw;
    __Vtask_s__91__sw = 0;
    CData/*2:0*/ __Vtask_s__91__ts;
    __Vtask_s__91__ts = 0;
    CData/*1:0*/ __Vtask_s__91__xa;
    __Vtask_s__91__xa = 0;
    CData/*2:0*/ __Vtask_s__91__ad;
    __Vtask_s__91__ad = 0;
    CData/*1:0*/ __Vtask_s__91__wu;
    __Vtask_s__91__wu = 0;
    CData/*3:0*/ __Vtask_s__91__pp;
    __Vtask_s__91__pp = 0;
    CData/*2:0*/ __Vtask_s__91__sf;
    __Vtask_s__91__sf = 0;
    CData/*1:0*/ __Vtask_s__91__mv;
    __Vtask_s__91__mv = 0;
    CData/*2:0*/ __Vtask_s__91__tv;
    __Vtask_s__91__tv = 0;
    CData/*3:0*/ __Vtask_s__93__mode;
    __Vtask_s__93__mode = 0;
    IData/*31:0*/ __Vtask_s__93__ppnc;
    __Vtask_s__93__ppnc = 0;
    IData/*31:0*/ __Vtask_s__93__asidc;
    __Vtask_s__93__asidc = 0;
    CData/*0:0*/ __Vtask_s__93__satp_v;
    __Vtask_s__93__satp_v = 0;
    CData/*2:0*/ __Vtask_s__93__sw;
    __Vtask_s__93__sw = 0;
    CData/*2:0*/ __Vtask_s__93__ts;
    __Vtask_s__93__ts = 0;
    CData/*1:0*/ __Vtask_s__93__xa;
    __Vtask_s__93__xa = 0;
    CData/*2:0*/ __Vtask_s__93__ad;
    __Vtask_s__93__ad = 0;
    CData/*1:0*/ __Vtask_s__93__wu;
    __Vtask_s__93__wu = 0;
    CData/*3:0*/ __Vtask_s__93__pp;
    __Vtask_s__93__pp = 0;
    CData/*2:0*/ __Vtask_s__93__sf;
    __Vtask_s__93__sf = 0;
    CData/*1:0*/ __Vtask_s__93__mv;
    __Vtask_s__93__mv = 0;
    CData/*2:0*/ __Vtask_s__93__tv;
    __Vtask_s__93__tv = 0;
    CData/*3:0*/ __Vtask_s__95__mode;
    __Vtask_s__95__mode = 0;
    IData/*31:0*/ __Vtask_s__95__ppnc;
    __Vtask_s__95__ppnc = 0;
    IData/*31:0*/ __Vtask_s__95__asidc;
    __Vtask_s__95__asidc = 0;
    CData/*0:0*/ __Vtask_s__95__satp_v;
    __Vtask_s__95__satp_v = 0;
    CData/*2:0*/ __Vtask_s__95__sw;
    __Vtask_s__95__sw = 0;
    CData/*2:0*/ __Vtask_s__95__ts;
    __Vtask_s__95__ts = 0;
    CData/*1:0*/ __Vtask_s__95__xa;
    __Vtask_s__95__xa = 0;
    CData/*2:0*/ __Vtask_s__95__ad;
    __Vtask_s__95__ad = 0;
    CData/*1:0*/ __Vtask_s__95__wu;
    __Vtask_s__95__wu = 0;
    CData/*3:0*/ __Vtask_s__95__pp;
    __Vtask_s__95__pp = 0;
    CData/*2:0*/ __Vtask_s__95__sf;
    __Vtask_s__95__sf = 0;
    CData/*1:0*/ __Vtask_s__95__mv;
    __Vtask_s__95__mv = 0;
    CData/*2:0*/ __Vtask_s__95__tv;
    __Vtask_s__95__tv = 0;
    CData/*3:0*/ __Vtask_s__97__mode;
    __Vtask_s__97__mode = 0;
    IData/*31:0*/ __Vtask_s__97__ppnc;
    __Vtask_s__97__ppnc = 0;
    IData/*31:0*/ __Vtask_s__97__asidc;
    __Vtask_s__97__asidc = 0;
    CData/*0:0*/ __Vtask_s__97__satp_v;
    __Vtask_s__97__satp_v = 0;
    CData/*2:0*/ __Vtask_s__97__sw;
    __Vtask_s__97__sw = 0;
    CData/*2:0*/ __Vtask_s__97__ts;
    __Vtask_s__97__ts = 0;
    CData/*1:0*/ __Vtask_s__97__xa;
    __Vtask_s__97__xa = 0;
    CData/*2:0*/ __Vtask_s__97__ad;
    __Vtask_s__97__ad = 0;
    CData/*1:0*/ __Vtask_s__97__wu;
    __Vtask_s__97__wu = 0;
    CData/*3:0*/ __Vtask_s__97__pp;
    __Vtask_s__97__pp = 0;
    CData/*2:0*/ __Vtask_s__97__sf;
    __Vtask_s__97__sf = 0;
    CData/*1:0*/ __Vtask_s__97__mv;
    __Vtask_s__97__mv = 0;
    CData/*2:0*/ __Vtask_s__97__tv;
    __Vtask_s__97__tv = 0;
    CData/*3:0*/ __Vtask_s__99__mode;
    __Vtask_s__99__mode = 0;
    IData/*31:0*/ __Vtask_s__99__ppnc;
    __Vtask_s__99__ppnc = 0;
    IData/*31:0*/ __Vtask_s__99__asidc;
    __Vtask_s__99__asidc = 0;
    CData/*0:0*/ __Vtask_s__99__satp_v;
    __Vtask_s__99__satp_v = 0;
    CData/*2:0*/ __Vtask_s__99__sw;
    __Vtask_s__99__sw = 0;
    CData/*2:0*/ __Vtask_s__99__ts;
    __Vtask_s__99__ts = 0;
    CData/*1:0*/ __Vtask_s__99__xa;
    __Vtask_s__99__xa = 0;
    CData/*2:0*/ __Vtask_s__99__ad;
    __Vtask_s__99__ad = 0;
    CData/*1:0*/ __Vtask_s__99__wu;
    __Vtask_s__99__wu = 0;
    CData/*3:0*/ __Vtask_s__99__pp;
    __Vtask_s__99__pp = 0;
    CData/*2:0*/ __Vtask_s__99__sf;
    __Vtask_s__99__sf = 0;
    CData/*1:0*/ __Vtask_s__99__mv;
    __Vtask_s__99__mv = 0;
    CData/*2:0*/ __Vtask_s__99__tv;
    __Vtask_s__99__tv = 0;
    CData/*3:0*/ __Vtask_s__101__mode;
    __Vtask_s__101__mode = 0;
    IData/*31:0*/ __Vtask_s__101__ppnc;
    __Vtask_s__101__ppnc = 0;
    IData/*31:0*/ __Vtask_s__101__asidc;
    __Vtask_s__101__asidc = 0;
    CData/*0:0*/ __Vtask_s__101__satp_v;
    __Vtask_s__101__satp_v = 0;
    CData/*2:0*/ __Vtask_s__101__sw;
    __Vtask_s__101__sw = 0;
    CData/*2:0*/ __Vtask_s__101__ts;
    __Vtask_s__101__ts = 0;
    CData/*1:0*/ __Vtask_s__101__xa;
    __Vtask_s__101__xa = 0;
    CData/*2:0*/ __Vtask_s__101__ad;
    __Vtask_s__101__ad = 0;
    CData/*1:0*/ __Vtask_s__101__wu;
    __Vtask_s__101__wu = 0;
    CData/*3:0*/ __Vtask_s__101__pp;
    __Vtask_s__101__pp = 0;
    CData/*2:0*/ __Vtask_s__101__sf;
    __Vtask_s__101__sf = 0;
    CData/*1:0*/ __Vtask_s__101__mv;
    __Vtask_s__101__mv = 0;
    CData/*2:0*/ __Vtask_s__101__tv;
    __Vtask_s__101__tv = 0;
    CData/*3:0*/ __Vtask_s__103__mode;
    __Vtask_s__103__mode = 0;
    IData/*31:0*/ __Vtask_s__103__ppnc;
    __Vtask_s__103__ppnc = 0;
    IData/*31:0*/ __Vtask_s__103__asidc;
    __Vtask_s__103__asidc = 0;
    CData/*0:0*/ __Vtask_s__103__satp_v;
    __Vtask_s__103__satp_v = 0;
    CData/*2:0*/ __Vtask_s__103__sw;
    __Vtask_s__103__sw = 0;
    CData/*2:0*/ __Vtask_s__103__ts;
    __Vtask_s__103__ts = 0;
    CData/*1:0*/ __Vtask_s__103__xa;
    __Vtask_s__103__xa = 0;
    CData/*2:0*/ __Vtask_s__103__ad;
    __Vtask_s__103__ad = 0;
    CData/*1:0*/ __Vtask_s__103__wu;
    __Vtask_s__103__wu = 0;
    CData/*3:0*/ __Vtask_s__103__pp;
    __Vtask_s__103__pp = 0;
    CData/*2:0*/ __Vtask_s__103__sf;
    __Vtask_s__103__sf = 0;
    CData/*1:0*/ __Vtask_s__103__mv;
    __Vtask_s__103__mv = 0;
    CData/*2:0*/ __Vtask_s__103__tv;
    __Vtask_s__103__tv = 0;
    CData/*3:0*/ __Vtask_s__105__mode;
    __Vtask_s__105__mode = 0;
    IData/*31:0*/ __Vtask_s__105__ppnc;
    __Vtask_s__105__ppnc = 0;
    IData/*31:0*/ __Vtask_s__105__asidc;
    __Vtask_s__105__asidc = 0;
    CData/*0:0*/ __Vtask_s__105__satp_v;
    __Vtask_s__105__satp_v = 0;
    CData/*2:0*/ __Vtask_s__105__sw;
    __Vtask_s__105__sw = 0;
    CData/*2:0*/ __Vtask_s__105__ts;
    __Vtask_s__105__ts = 0;
    CData/*1:0*/ __Vtask_s__105__xa;
    __Vtask_s__105__xa = 0;
    CData/*2:0*/ __Vtask_s__105__ad;
    __Vtask_s__105__ad = 0;
    CData/*1:0*/ __Vtask_s__105__wu;
    __Vtask_s__105__wu = 0;
    CData/*3:0*/ __Vtask_s__105__pp;
    __Vtask_s__105__pp = 0;
    CData/*2:0*/ __Vtask_s__105__sf;
    __Vtask_s__105__sf = 0;
    CData/*1:0*/ __Vtask_s__105__mv;
    __Vtask_s__105__mv = 0;
    CData/*2:0*/ __Vtask_s__105__tv;
    __Vtask_s__105__tv = 0;
    QData/*63:0*/ __Vfunc_noncanon__107__va;
    __Vfunc_noncanon__107__va = 0;
    CData/*3:0*/ __Vtask_s__108__mode;
    __Vtask_s__108__mode = 0;
    IData/*31:0*/ __Vtask_s__108__ppnc;
    __Vtask_s__108__ppnc = 0;
    IData/*31:0*/ __Vtask_s__108__asidc;
    __Vtask_s__108__asidc = 0;
    CData/*0:0*/ __Vtask_s__108__satp_v;
    __Vtask_s__108__satp_v = 0;
    CData/*2:0*/ __Vtask_s__108__sw;
    __Vtask_s__108__sw = 0;
    CData/*2:0*/ __Vtask_s__108__ts;
    __Vtask_s__108__ts = 0;
    CData/*1:0*/ __Vtask_s__108__xa;
    __Vtask_s__108__xa = 0;
    CData/*2:0*/ __Vtask_s__108__ad;
    __Vtask_s__108__ad = 0;
    CData/*1:0*/ __Vtask_s__108__wu;
    __Vtask_s__108__wu = 0;
    CData/*3:0*/ __Vtask_s__108__pp;
    __Vtask_s__108__pp = 0;
    CData/*2:0*/ __Vtask_s__108__sf;
    __Vtask_s__108__sf = 0;
    CData/*1:0*/ __Vtask_s__108__mv;
    __Vtask_s__108__mv = 0;
    CData/*2:0*/ __Vtask_s__108__tv;
    __Vtask_s__108__tv = 0;
    IData/*31:0*/ __Vtask_dev_note__110__d;
    __Vtask_dev_note__110__d = 0;
    VlWide<18>/*547:0*/ __Vtask_pte_perm__111__r;
    VL_ZERO_W(548, __Vtask_pte_perm__111__r);
    CData/*0:0*/ __Vtask_pte_perm__111__trapped;
    __Vtask_pte_perm__111__trapped = 0;
    QData/*63:0*/ __Vtask_pte_perm__111__cause;
    __Vtask_pte_perm__111__cause = 0;
    CData/*0:0*/ __Vtask_pte_perm__111__is_fetch;
    __Vtask_pte_perm__111__is_fetch = 0;
    CData/*0:0*/ __Vtask_pte_perm__111____VlefCall_4__is_any_store;
    __Vtask_pte_perm__111____VlefCall_4__is_any_store = 0;
    CData/*0:0*/ __Vtask_pte_perm__111____VlefCall_3__is_fp_load;
    __Vtask_pte_perm__111____VlefCall_3__is_fp_load = 0;
    CData/*0:0*/ __Vtask_pte_perm__111____VlefCall_2__is_load_mn;
    __Vtask_pte_perm__111____VlefCall_2__is_load_mn = 0;
    QData/*63:0*/ __Vtask_pte_perm__111____VlefCond_1;
    __Vtask_pte_perm__111____VlefCond_1 = 0;
    CData/*0:0*/ __Vtask_pte_perm__111____VlefCall_0__is_atomic;
    __Vtask_pte_perm__111____VlefCall_0__is_atomic = 0;
    QData/*63:0*/ __Vtask_pte_perm__111__va;
    __Vtask_pte_perm__111__va = 0;
    IData/*26:0*/ __Vtask_pte_perm__111__vpn;
    __Vtask_pte_perm__111__vpn = 0;
    QData/*63:0*/ __Vtask_pte_perm__111__p;
    __Vtask_pte_perm__111__p = 0;
    CData/*1:0*/ __Vtask_pte_perm__111__pr;
    __Vtask_pte_perm__111__pr = 0;
    CData/*0:0*/ __Vtask_pte_perm__111__ld;
    __Vtask_pte_perm__111__ld = 0;
    CData/*0:0*/ __Vtask_pte_perm__111__st;
    __Vtask_pte_perm__111__st = 0;
    CData/*0:0*/ __Vtask_pte_perm__111__pf;
    __Vtask_pte_perm__111__pf = 0;
    CData/*0:0*/ __Vfunc_is_atomic__112__Vfuncout;
    __Vfunc_is_atomic__112__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_atomic__112__m;
    __Vfunc_is_atomic__112__m = 0;
    CData/*0:0*/ __Vfunc_is_atomic__112____VlefCall_2__is_amo_rmw;
    __Vfunc_is_atomic__112____VlefCall_2__is_amo_rmw = 0;
    CData/*0:0*/ __Vfunc_is_atomic__112____VlefCall_1__is_sc;
    __Vfunc_is_atomic__112____VlefCall_1__is_sc = 0;
    CData/*0:0*/ __Vfunc_is_atomic__112____VlefCall_0__is_lr;
    __Vfunc_is_atomic__112____VlefCall_0__is_lr = 0;
    CData/*0:0*/ __Vfunc_is_lr__113__Vfuncout;
    __Vfunc_is_lr__113__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_lr__113__m;
    __Vfunc_is_lr__113__m = 0;
    CData/*0:0*/ __Vfunc_is_sc__114__Vfuncout;
    __Vfunc_is_sc__114__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_sc__114__m;
    __Vfunc_is_sc__114__m = 0;
    CData/*0:0*/ __Vfunc_is_amo_rmw__115__Vfuncout;
    __Vfunc_is_amo_rmw__115__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_amo_rmw__115__m;
    __Vfunc_is_amo_rmw__115__m = 0;
    CData/*3:0*/ __Vtask_s__116__mode;
    __Vtask_s__116__mode = 0;
    IData/*31:0*/ __Vtask_s__116__ppnc;
    __Vtask_s__116__ppnc = 0;
    IData/*31:0*/ __Vtask_s__116__asidc;
    __Vtask_s__116__asidc = 0;
    CData/*0:0*/ __Vtask_s__116__satp_v;
    __Vtask_s__116__satp_v = 0;
    CData/*2:0*/ __Vtask_s__116__sw;
    __Vtask_s__116__sw = 0;
    CData/*2:0*/ __Vtask_s__116__ts;
    __Vtask_s__116__ts = 0;
    CData/*1:0*/ __Vtask_s__116__xa;
    __Vtask_s__116__xa = 0;
    CData/*2:0*/ __Vtask_s__116__ad;
    __Vtask_s__116__ad = 0;
    CData/*1:0*/ __Vtask_s__116__wu;
    __Vtask_s__116__wu = 0;
    CData/*3:0*/ __Vtask_s__116__pp;
    __Vtask_s__116__pp = 0;
    CData/*2:0*/ __Vtask_s__116__sf;
    __Vtask_s__116__sf = 0;
    CData/*1:0*/ __Vtask_s__116__mv;
    __Vtask_s__116__mv = 0;
    CData/*2:0*/ __Vtask_s__116__tv;
    __Vtask_s__116__tv = 0;
    CData/*0:0*/ __Vfunc_is_load_mn__118__Vfuncout;
    __Vfunc_is_load_mn__118__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_load_mn__118__m;
    __Vfunc_is_load_mn__118__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_load__119__Vfuncout;
    __Vfunc_is_fp_load__119__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_load__119__m;
    __Vfunc_is_fp_load__119__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__120__Vfuncout;
    __Vfunc_is_any_store__120__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_any_store__120__m;
    __Vfunc_is_any_store__120__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__120____VlefCall_1__is_fp_store;
    __Vfunc_is_any_store__120____VlefCall_1__is_fp_store = 0;
    CData/*0:0*/ __Vfunc_is_any_store__120____VlefCall_0__is_store_mn;
    __Vfunc_is_any_store__120____VlefCall_0__is_store_mn = 0;
    CData/*0:0*/ __Vfunc_is_store_mn__121__Vfuncout;
    __Vfunc_is_store_mn__121__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_store_mn__121__m;
    __Vfunc_is_store_mn__121__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_store__122__Vfuncout;
    __Vfunc_is_fp_store__122__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_store__122__m;
    __Vfunc_is_fp_store__122__m = 0;
    CData/*3:0*/ __Vtask_s__123__mode;
    __Vtask_s__123__mode = 0;
    IData/*31:0*/ __Vtask_s__123__ppnc;
    __Vtask_s__123__ppnc = 0;
    IData/*31:0*/ __Vtask_s__123__asidc;
    __Vtask_s__123__asidc = 0;
    CData/*0:0*/ __Vtask_s__123__satp_v;
    __Vtask_s__123__satp_v = 0;
    CData/*2:0*/ __Vtask_s__123__sw;
    __Vtask_s__123__sw = 0;
    CData/*2:0*/ __Vtask_s__123__ts;
    __Vtask_s__123__ts = 0;
    CData/*1:0*/ __Vtask_s__123__xa;
    __Vtask_s__123__xa = 0;
    CData/*2:0*/ __Vtask_s__123__ad;
    __Vtask_s__123__ad = 0;
    CData/*1:0*/ __Vtask_s__123__wu;
    __Vtask_s__123__wu = 0;
    CData/*3:0*/ __Vtask_s__123__pp;
    __Vtask_s__123__pp = 0;
    CData/*2:0*/ __Vtask_s__123__sf;
    __Vtask_s__123__sf = 0;
    CData/*1:0*/ __Vtask_s__123__mv;
    __Vtask_s__123__mv = 0;
    CData/*2:0*/ __Vtask_s__123__tv;
    __Vtask_s__123__tv = 0;
    CData/*3:0*/ __Vtask_s__125__mode;
    __Vtask_s__125__mode = 0;
    IData/*31:0*/ __Vtask_s__125__ppnc;
    __Vtask_s__125__ppnc = 0;
    IData/*31:0*/ __Vtask_s__125__asidc;
    __Vtask_s__125__asidc = 0;
    CData/*0:0*/ __Vtask_s__125__satp_v;
    __Vtask_s__125__satp_v = 0;
    CData/*2:0*/ __Vtask_s__125__sw;
    __Vtask_s__125__sw = 0;
    CData/*2:0*/ __Vtask_s__125__ts;
    __Vtask_s__125__ts = 0;
    CData/*1:0*/ __Vtask_s__125__xa;
    __Vtask_s__125__xa = 0;
    CData/*2:0*/ __Vtask_s__125__ad;
    __Vtask_s__125__ad = 0;
    CData/*1:0*/ __Vtask_s__125__wu;
    __Vtask_s__125__wu = 0;
    CData/*3:0*/ __Vtask_s__125__pp;
    __Vtask_s__125__pp = 0;
    CData/*2:0*/ __Vtask_s__125__sf;
    __Vtask_s__125__sf = 0;
    CData/*1:0*/ __Vtask_s__125__mv;
    __Vtask_s__125__mv = 0;
    CData/*2:0*/ __Vtask_s__125__tv;
    __Vtask_s__125__tv = 0;
    CData/*3:0*/ __Vtask_s__127__mode;
    __Vtask_s__127__mode = 0;
    IData/*31:0*/ __Vtask_s__127__ppnc;
    __Vtask_s__127__ppnc = 0;
    IData/*31:0*/ __Vtask_s__127__asidc;
    __Vtask_s__127__asidc = 0;
    CData/*0:0*/ __Vtask_s__127__satp_v;
    __Vtask_s__127__satp_v = 0;
    CData/*2:0*/ __Vtask_s__127__sw;
    __Vtask_s__127__sw = 0;
    CData/*2:0*/ __Vtask_s__127__ts;
    __Vtask_s__127__ts = 0;
    CData/*1:0*/ __Vtask_s__127__xa;
    __Vtask_s__127__xa = 0;
    CData/*2:0*/ __Vtask_s__127__ad;
    __Vtask_s__127__ad = 0;
    CData/*1:0*/ __Vtask_s__127__wu;
    __Vtask_s__127__wu = 0;
    CData/*3:0*/ __Vtask_s__127__pp;
    __Vtask_s__127__pp = 0;
    CData/*2:0*/ __Vtask_s__127__sf;
    __Vtask_s__127__sf = 0;
    CData/*1:0*/ __Vtask_s__127__mv;
    __Vtask_s__127__mv = 0;
    CData/*2:0*/ __Vtask_s__127__tv;
    __Vtask_s__127__tv = 0;
    CData/*3:0*/ __Vtask_s__129__mode;
    __Vtask_s__129__mode = 0;
    IData/*31:0*/ __Vtask_s__129__ppnc;
    __Vtask_s__129__ppnc = 0;
    IData/*31:0*/ __Vtask_s__129__asidc;
    __Vtask_s__129__asidc = 0;
    CData/*0:0*/ __Vtask_s__129__satp_v;
    __Vtask_s__129__satp_v = 0;
    CData/*2:0*/ __Vtask_s__129__sw;
    __Vtask_s__129__sw = 0;
    CData/*2:0*/ __Vtask_s__129__ts;
    __Vtask_s__129__ts = 0;
    CData/*1:0*/ __Vtask_s__129__xa;
    __Vtask_s__129__xa = 0;
    CData/*2:0*/ __Vtask_s__129__ad;
    __Vtask_s__129__ad = 0;
    CData/*1:0*/ __Vtask_s__129__wu;
    __Vtask_s__129__wu = 0;
    CData/*3:0*/ __Vtask_s__129__pp;
    __Vtask_s__129__pp = 0;
    CData/*2:0*/ __Vtask_s__129__sf;
    __Vtask_s__129__sf = 0;
    CData/*1:0*/ __Vtask_s__129__mv;
    __Vtask_s__129__mv = 0;
    CData/*2:0*/ __Vtask_s__129__tv;
    __Vtask_s__129__tv = 0;
    CData/*3:0*/ __Vtask_s__131__mode;
    __Vtask_s__131__mode = 0;
    IData/*31:0*/ __Vtask_s__131__ppnc;
    __Vtask_s__131__ppnc = 0;
    IData/*31:0*/ __Vtask_s__131__asidc;
    __Vtask_s__131__asidc = 0;
    CData/*0:0*/ __Vtask_s__131__satp_v;
    __Vtask_s__131__satp_v = 0;
    CData/*2:0*/ __Vtask_s__131__sw;
    __Vtask_s__131__sw = 0;
    CData/*2:0*/ __Vtask_s__131__ts;
    __Vtask_s__131__ts = 0;
    CData/*1:0*/ __Vtask_s__131__xa;
    __Vtask_s__131__xa = 0;
    CData/*2:0*/ __Vtask_s__131__ad;
    __Vtask_s__131__ad = 0;
    CData/*1:0*/ __Vtask_s__131__wu;
    __Vtask_s__131__wu = 0;
    CData/*3:0*/ __Vtask_s__131__pp;
    __Vtask_s__131__pp = 0;
    CData/*2:0*/ __Vtask_s__131__sf;
    __Vtask_s__131__sf = 0;
    CData/*1:0*/ __Vtask_s__131__mv;
    __Vtask_s__131__mv = 0;
    CData/*2:0*/ __Vtask_s__131__tv;
    __Vtask_s__131__tv = 0;
    CData/*3:0*/ __Vtask_s__133__mode;
    __Vtask_s__133__mode = 0;
    IData/*31:0*/ __Vtask_s__133__ppnc;
    __Vtask_s__133__ppnc = 0;
    IData/*31:0*/ __Vtask_s__133__asidc;
    __Vtask_s__133__asidc = 0;
    CData/*0:0*/ __Vtask_s__133__satp_v;
    __Vtask_s__133__satp_v = 0;
    CData/*2:0*/ __Vtask_s__133__sw;
    __Vtask_s__133__sw = 0;
    CData/*2:0*/ __Vtask_s__133__ts;
    __Vtask_s__133__ts = 0;
    CData/*1:0*/ __Vtask_s__133__xa;
    __Vtask_s__133__xa = 0;
    CData/*2:0*/ __Vtask_s__133__ad;
    __Vtask_s__133__ad = 0;
    CData/*1:0*/ __Vtask_s__133__wu;
    __Vtask_s__133__wu = 0;
    CData/*3:0*/ __Vtask_s__133__pp;
    __Vtask_s__133__pp = 0;
    CData/*2:0*/ __Vtask_s__133__sf;
    __Vtask_s__133__sf = 0;
    CData/*1:0*/ __Vtask_s__133__mv;
    __Vtask_s__133__mv = 0;
    CData/*2:0*/ __Vtask_s__133__tv;
    __Vtask_s__133__tv = 0;
    CData/*3:0*/ __Vtask_s__135__mode;
    __Vtask_s__135__mode = 0;
    IData/*31:0*/ __Vtask_s__135__ppnc;
    __Vtask_s__135__ppnc = 0;
    IData/*31:0*/ __Vtask_s__135__asidc;
    __Vtask_s__135__asidc = 0;
    CData/*0:0*/ __Vtask_s__135__satp_v;
    __Vtask_s__135__satp_v = 0;
    CData/*2:0*/ __Vtask_s__135__sw;
    __Vtask_s__135__sw = 0;
    CData/*2:0*/ __Vtask_s__135__ts;
    __Vtask_s__135__ts = 0;
    CData/*1:0*/ __Vtask_s__135__xa;
    __Vtask_s__135__xa = 0;
    CData/*2:0*/ __Vtask_s__135__ad;
    __Vtask_s__135__ad = 0;
    CData/*1:0*/ __Vtask_s__135__wu;
    __Vtask_s__135__wu = 0;
    CData/*3:0*/ __Vtask_s__135__pp;
    __Vtask_s__135__pp = 0;
    CData/*2:0*/ __Vtask_s__135__sf;
    __Vtask_s__135__sf = 0;
    CData/*1:0*/ __Vtask_s__135__mv;
    __Vtask_s__135__mv = 0;
    CData/*2:0*/ __Vtask_s__135__tv;
    __Vtask_s__135__tv = 0;
    SData/*8:0*/ __Vfunc_is_mem__137__m;
    __Vfunc_is_mem__137__m = 0;
    CData/*0:0*/ __Vfunc_is_mem__137____VlefCall_3__is_amo_rmw;
    __Vfunc_is_mem__137____VlefCall_3__is_amo_rmw = 0;
    CData/*0:0*/ __Vfunc_is_mem__137____VlefCall_2__is_sc;
    __Vfunc_is_mem__137____VlefCall_2__is_sc = 0;
    CData/*0:0*/ __Vfunc_is_mem__137____VlefCall_1__is_any_store;
    __Vfunc_is_mem__137____VlefCall_1__is_any_store = 0;
    CData/*0:0*/ __Vfunc_is_mem__137____VlefCall_0__is_any_load;
    __Vfunc_is_mem__137____VlefCall_0__is_any_load = 0;
    CData/*0:0*/ __Vfunc_is_any_load__138__Vfuncout;
    __Vfunc_is_any_load__138__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_any_load__138__m;
    __Vfunc_is_any_load__138__m = 0;
    CData/*0:0*/ __Vfunc_is_any_load__138____VlefCall_2__is_lr;
    __Vfunc_is_any_load__138____VlefCall_2__is_lr = 0;
    CData/*0:0*/ __Vfunc_is_any_load__138____VlefCall_1__is_fp_load;
    __Vfunc_is_any_load__138____VlefCall_1__is_fp_load = 0;
    CData/*0:0*/ __Vfunc_is_any_load__138____VlefCall_0__is_load_mn;
    __Vfunc_is_any_load__138____VlefCall_0__is_load_mn = 0;
    CData/*0:0*/ __Vfunc_is_load_mn__139__Vfuncout;
    __Vfunc_is_load_mn__139__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_load_mn__139__m;
    __Vfunc_is_load_mn__139__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_load__140__Vfuncout;
    __Vfunc_is_fp_load__140__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_load__140__m;
    __Vfunc_is_fp_load__140__m = 0;
    CData/*0:0*/ __Vfunc_is_lr__141__Vfuncout;
    __Vfunc_is_lr__141__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_lr__141__m;
    __Vfunc_is_lr__141__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__142__Vfuncout;
    __Vfunc_is_any_store__142__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_any_store__142__m;
    __Vfunc_is_any_store__142__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__142____VlefCall_1__is_fp_store;
    __Vfunc_is_any_store__142____VlefCall_1__is_fp_store = 0;
    CData/*0:0*/ __Vfunc_is_any_store__142____VlefCall_0__is_store_mn;
    __Vfunc_is_any_store__142____VlefCall_0__is_store_mn = 0;
    CData/*0:0*/ __Vfunc_is_store_mn__143__Vfuncout;
    __Vfunc_is_store_mn__143__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_store_mn__143__m;
    __Vfunc_is_store_mn__143__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_store__144__Vfuncout;
    __Vfunc_is_fp_store__144__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_store__144__m;
    __Vfunc_is_fp_store__144__m = 0;
    CData/*0:0*/ __Vfunc_is_sc__145__Vfuncout;
    __Vfunc_is_sc__145__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_sc__145__m;
    __Vfunc_is_sc__145__m = 0;
    CData/*0:0*/ __Vfunc_is_amo_rmw__146__Vfuncout;
    __Vfunc_is_amo_rmw__146__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_amo_rmw__146__m;
    __Vfunc_is_amo_rmw__146__m = 0;
    VlWide<18>/*547:0*/ __Vtask_pte_perm__147__r;
    VL_ZERO_W(548, __Vtask_pte_perm__147__r);
    CData/*0:0*/ __Vtask_pte_perm__147__trapped;
    __Vtask_pte_perm__147__trapped = 0;
    QData/*63:0*/ __Vtask_pte_perm__147__cause;
    __Vtask_pte_perm__147__cause = 0;
    CData/*0:0*/ __Vtask_pte_perm__147__is_fetch;
    __Vtask_pte_perm__147__is_fetch = 0;
    CData/*0:0*/ __Vtask_pte_perm__147____VlefCall_4__is_any_store;
    __Vtask_pte_perm__147____VlefCall_4__is_any_store = 0;
    CData/*0:0*/ __Vtask_pte_perm__147____VlefCall_3__is_fp_load;
    __Vtask_pte_perm__147____VlefCall_3__is_fp_load = 0;
    CData/*0:0*/ __Vtask_pte_perm__147____VlefCall_2__is_load_mn;
    __Vtask_pte_perm__147____VlefCall_2__is_load_mn = 0;
    QData/*63:0*/ __Vtask_pte_perm__147____VlefCond_1;
    __Vtask_pte_perm__147____VlefCond_1 = 0;
    CData/*0:0*/ __Vtask_pte_perm__147____VlefCall_0__is_atomic;
    __Vtask_pte_perm__147____VlefCall_0__is_atomic = 0;
    QData/*63:0*/ __Vtask_pte_perm__147__va;
    __Vtask_pte_perm__147__va = 0;
    IData/*26:0*/ __Vtask_pte_perm__147__vpn;
    __Vtask_pte_perm__147__vpn = 0;
    QData/*63:0*/ __Vtask_pte_perm__147__p;
    __Vtask_pte_perm__147__p = 0;
    CData/*1:0*/ __Vtask_pte_perm__147__pr;
    __Vtask_pte_perm__147__pr = 0;
    CData/*0:0*/ __Vtask_pte_perm__147__ld;
    __Vtask_pte_perm__147__ld = 0;
    CData/*0:0*/ __Vtask_pte_perm__147__st;
    __Vtask_pte_perm__147__st = 0;
    CData/*0:0*/ __Vtask_pte_perm__147__pf;
    __Vtask_pte_perm__147__pf = 0;
    CData/*0:0*/ __Vfunc_is_atomic__148__Vfuncout;
    __Vfunc_is_atomic__148__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_atomic__148__m;
    __Vfunc_is_atomic__148__m = 0;
    CData/*0:0*/ __Vfunc_is_atomic__148____VlefCall_2__is_amo_rmw;
    __Vfunc_is_atomic__148____VlefCall_2__is_amo_rmw = 0;
    CData/*0:0*/ __Vfunc_is_atomic__148____VlefCall_1__is_sc;
    __Vfunc_is_atomic__148____VlefCall_1__is_sc = 0;
    CData/*0:0*/ __Vfunc_is_atomic__148____VlefCall_0__is_lr;
    __Vfunc_is_atomic__148____VlefCall_0__is_lr = 0;
    CData/*0:0*/ __Vfunc_is_lr__149__Vfuncout;
    __Vfunc_is_lr__149__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_lr__149__m;
    __Vfunc_is_lr__149__m = 0;
    CData/*0:0*/ __Vfunc_is_sc__150__Vfuncout;
    __Vfunc_is_sc__150__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_sc__150__m;
    __Vfunc_is_sc__150__m = 0;
    CData/*0:0*/ __Vfunc_is_amo_rmw__151__Vfuncout;
    __Vfunc_is_amo_rmw__151__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_amo_rmw__151__m;
    __Vfunc_is_amo_rmw__151__m = 0;
    CData/*3:0*/ __Vtask_s__152__mode;
    __Vtask_s__152__mode = 0;
    IData/*31:0*/ __Vtask_s__152__ppnc;
    __Vtask_s__152__ppnc = 0;
    IData/*31:0*/ __Vtask_s__152__asidc;
    __Vtask_s__152__asidc = 0;
    CData/*0:0*/ __Vtask_s__152__satp_v;
    __Vtask_s__152__satp_v = 0;
    CData/*2:0*/ __Vtask_s__152__sw;
    __Vtask_s__152__sw = 0;
    CData/*2:0*/ __Vtask_s__152__ts;
    __Vtask_s__152__ts = 0;
    CData/*1:0*/ __Vtask_s__152__xa;
    __Vtask_s__152__xa = 0;
    CData/*2:0*/ __Vtask_s__152__ad;
    __Vtask_s__152__ad = 0;
    CData/*1:0*/ __Vtask_s__152__wu;
    __Vtask_s__152__wu = 0;
    CData/*3:0*/ __Vtask_s__152__pp;
    __Vtask_s__152__pp = 0;
    CData/*2:0*/ __Vtask_s__152__sf;
    __Vtask_s__152__sf = 0;
    CData/*1:0*/ __Vtask_s__152__mv;
    __Vtask_s__152__mv = 0;
    CData/*2:0*/ __Vtask_s__152__tv;
    __Vtask_s__152__tv = 0;
    CData/*0:0*/ __Vfunc_is_load_mn__154__Vfuncout;
    __Vfunc_is_load_mn__154__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_load_mn__154__m;
    __Vfunc_is_load_mn__154__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_load__155__Vfuncout;
    __Vfunc_is_fp_load__155__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_load__155__m;
    __Vfunc_is_fp_load__155__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__156__Vfuncout;
    __Vfunc_is_any_store__156__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_any_store__156__m;
    __Vfunc_is_any_store__156__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__156____VlefCall_1__is_fp_store;
    __Vfunc_is_any_store__156____VlefCall_1__is_fp_store = 0;
    CData/*0:0*/ __Vfunc_is_any_store__156____VlefCall_0__is_store_mn;
    __Vfunc_is_any_store__156____VlefCall_0__is_store_mn = 0;
    CData/*0:0*/ __Vfunc_is_store_mn__157__Vfuncout;
    __Vfunc_is_store_mn__157__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_store_mn__157__m;
    __Vfunc_is_store_mn__157__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_store__158__Vfuncout;
    __Vfunc_is_fp_store__158__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_store__158__m;
    __Vfunc_is_fp_store__158__m = 0;
    CData/*3:0*/ __Vtask_s__159__mode;
    __Vtask_s__159__mode = 0;
    IData/*31:0*/ __Vtask_s__159__ppnc;
    __Vtask_s__159__ppnc = 0;
    IData/*31:0*/ __Vtask_s__159__asidc;
    __Vtask_s__159__asidc = 0;
    CData/*0:0*/ __Vtask_s__159__satp_v;
    __Vtask_s__159__satp_v = 0;
    CData/*2:0*/ __Vtask_s__159__sw;
    __Vtask_s__159__sw = 0;
    CData/*2:0*/ __Vtask_s__159__ts;
    __Vtask_s__159__ts = 0;
    CData/*1:0*/ __Vtask_s__159__xa;
    __Vtask_s__159__xa = 0;
    CData/*2:0*/ __Vtask_s__159__ad;
    __Vtask_s__159__ad = 0;
    CData/*1:0*/ __Vtask_s__159__wu;
    __Vtask_s__159__wu = 0;
    CData/*3:0*/ __Vtask_s__159__pp;
    __Vtask_s__159__pp = 0;
    CData/*2:0*/ __Vtask_s__159__sf;
    __Vtask_s__159__sf = 0;
    CData/*1:0*/ __Vtask_s__159__mv;
    __Vtask_s__159__mv = 0;
    CData/*2:0*/ __Vtask_s__159__tv;
    __Vtask_s__159__tv = 0;
    CData/*3:0*/ __Vtask_s__161__mode;
    __Vtask_s__161__mode = 0;
    IData/*31:0*/ __Vtask_s__161__ppnc;
    __Vtask_s__161__ppnc = 0;
    IData/*31:0*/ __Vtask_s__161__asidc;
    __Vtask_s__161__asidc = 0;
    CData/*0:0*/ __Vtask_s__161__satp_v;
    __Vtask_s__161__satp_v = 0;
    CData/*2:0*/ __Vtask_s__161__sw;
    __Vtask_s__161__sw = 0;
    CData/*2:0*/ __Vtask_s__161__ts;
    __Vtask_s__161__ts = 0;
    CData/*1:0*/ __Vtask_s__161__xa;
    __Vtask_s__161__xa = 0;
    CData/*2:0*/ __Vtask_s__161__ad;
    __Vtask_s__161__ad = 0;
    CData/*1:0*/ __Vtask_s__161__wu;
    __Vtask_s__161__wu = 0;
    CData/*3:0*/ __Vtask_s__161__pp;
    __Vtask_s__161__pp = 0;
    CData/*2:0*/ __Vtask_s__161__sf;
    __Vtask_s__161__sf = 0;
    CData/*1:0*/ __Vtask_s__161__mv;
    __Vtask_s__161__mv = 0;
    CData/*2:0*/ __Vtask_s__161__tv;
    __Vtask_s__161__tv = 0;
    CData/*3:0*/ __Vtask_s__163__mode;
    __Vtask_s__163__mode = 0;
    IData/*31:0*/ __Vtask_s__163__ppnc;
    __Vtask_s__163__ppnc = 0;
    IData/*31:0*/ __Vtask_s__163__asidc;
    __Vtask_s__163__asidc = 0;
    CData/*0:0*/ __Vtask_s__163__satp_v;
    __Vtask_s__163__satp_v = 0;
    CData/*2:0*/ __Vtask_s__163__sw;
    __Vtask_s__163__sw = 0;
    CData/*2:0*/ __Vtask_s__163__ts;
    __Vtask_s__163__ts = 0;
    CData/*1:0*/ __Vtask_s__163__xa;
    __Vtask_s__163__xa = 0;
    CData/*2:0*/ __Vtask_s__163__ad;
    __Vtask_s__163__ad = 0;
    CData/*1:0*/ __Vtask_s__163__wu;
    __Vtask_s__163__wu = 0;
    CData/*3:0*/ __Vtask_s__163__pp;
    __Vtask_s__163__pp = 0;
    CData/*2:0*/ __Vtask_s__163__sf;
    __Vtask_s__163__sf = 0;
    CData/*1:0*/ __Vtask_s__163__mv;
    __Vtask_s__163__mv = 0;
    CData/*2:0*/ __Vtask_s__163__tv;
    __Vtask_s__163__tv = 0;
    CData/*3:0*/ __Vtask_s__165__mode;
    __Vtask_s__165__mode = 0;
    IData/*31:0*/ __Vtask_s__165__ppnc;
    __Vtask_s__165__ppnc = 0;
    IData/*31:0*/ __Vtask_s__165__asidc;
    __Vtask_s__165__asidc = 0;
    CData/*0:0*/ __Vtask_s__165__satp_v;
    __Vtask_s__165__satp_v = 0;
    CData/*2:0*/ __Vtask_s__165__sw;
    __Vtask_s__165__sw = 0;
    CData/*2:0*/ __Vtask_s__165__ts;
    __Vtask_s__165__ts = 0;
    CData/*1:0*/ __Vtask_s__165__xa;
    __Vtask_s__165__xa = 0;
    CData/*2:0*/ __Vtask_s__165__ad;
    __Vtask_s__165__ad = 0;
    CData/*1:0*/ __Vtask_s__165__wu;
    __Vtask_s__165__wu = 0;
    CData/*3:0*/ __Vtask_s__165__pp;
    __Vtask_s__165__pp = 0;
    CData/*2:0*/ __Vtask_s__165__sf;
    __Vtask_s__165__sf = 0;
    CData/*1:0*/ __Vtask_s__165__mv;
    __Vtask_s__165__mv = 0;
    CData/*2:0*/ __Vtask_s__165__tv;
    __Vtask_s__165__tv = 0;
    CData/*3:0*/ __Vtask_s__167__mode;
    __Vtask_s__167__mode = 0;
    IData/*31:0*/ __Vtask_s__167__ppnc;
    __Vtask_s__167__ppnc = 0;
    IData/*31:0*/ __Vtask_s__167__asidc;
    __Vtask_s__167__asidc = 0;
    CData/*0:0*/ __Vtask_s__167__satp_v;
    __Vtask_s__167__satp_v = 0;
    CData/*2:0*/ __Vtask_s__167__sw;
    __Vtask_s__167__sw = 0;
    CData/*2:0*/ __Vtask_s__167__ts;
    __Vtask_s__167__ts = 0;
    CData/*1:0*/ __Vtask_s__167__xa;
    __Vtask_s__167__xa = 0;
    CData/*2:0*/ __Vtask_s__167__ad;
    __Vtask_s__167__ad = 0;
    CData/*1:0*/ __Vtask_s__167__wu;
    __Vtask_s__167__wu = 0;
    CData/*3:0*/ __Vtask_s__167__pp;
    __Vtask_s__167__pp = 0;
    CData/*2:0*/ __Vtask_s__167__sf;
    __Vtask_s__167__sf = 0;
    CData/*1:0*/ __Vtask_s__167__mv;
    __Vtask_s__167__mv = 0;
    CData/*2:0*/ __Vtask_s__167__tv;
    __Vtask_s__167__tv = 0;
    CData/*3:0*/ __Vtask_s__169__mode;
    __Vtask_s__169__mode = 0;
    IData/*31:0*/ __Vtask_s__169__ppnc;
    __Vtask_s__169__ppnc = 0;
    IData/*31:0*/ __Vtask_s__169__asidc;
    __Vtask_s__169__asidc = 0;
    CData/*0:0*/ __Vtask_s__169__satp_v;
    __Vtask_s__169__satp_v = 0;
    CData/*2:0*/ __Vtask_s__169__sw;
    __Vtask_s__169__sw = 0;
    CData/*2:0*/ __Vtask_s__169__ts;
    __Vtask_s__169__ts = 0;
    CData/*1:0*/ __Vtask_s__169__xa;
    __Vtask_s__169__xa = 0;
    CData/*2:0*/ __Vtask_s__169__ad;
    __Vtask_s__169__ad = 0;
    CData/*1:0*/ __Vtask_s__169__wu;
    __Vtask_s__169__wu = 0;
    CData/*3:0*/ __Vtask_s__169__pp;
    __Vtask_s__169__pp = 0;
    CData/*2:0*/ __Vtask_s__169__sf;
    __Vtask_s__169__sf = 0;
    CData/*1:0*/ __Vtask_s__169__mv;
    __Vtask_s__169__mv = 0;
    CData/*2:0*/ __Vtask_s__169__tv;
    __Vtask_s__169__tv = 0;
    CData/*3:0*/ __Vtask_s__171__mode;
    __Vtask_s__171__mode = 0;
    IData/*31:0*/ __Vtask_s__171__ppnc;
    __Vtask_s__171__ppnc = 0;
    IData/*31:0*/ __Vtask_s__171__asidc;
    __Vtask_s__171__asidc = 0;
    CData/*0:0*/ __Vtask_s__171__satp_v;
    __Vtask_s__171__satp_v = 0;
    CData/*2:0*/ __Vtask_s__171__sw;
    __Vtask_s__171__sw = 0;
    CData/*2:0*/ __Vtask_s__171__ts;
    __Vtask_s__171__ts = 0;
    CData/*1:0*/ __Vtask_s__171__xa;
    __Vtask_s__171__xa = 0;
    CData/*2:0*/ __Vtask_s__171__ad;
    __Vtask_s__171__ad = 0;
    CData/*1:0*/ __Vtask_s__171__wu;
    __Vtask_s__171__wu = 0;
    CData/*3:0*/ __Vtask_s__171__pp;
    __Vtask_s__171__pp = 0;
    CData/*2:0*/ __Vtask_s__171__sf;
    __Vtask_s__171__sf = 0;
    CData/*1:0*/ __Vtask_s__171__mv;
    __Vtask_s__171__mv = 0;
    CData/*2:0*/ __Vtask_s__171__tv;
    __Vtask_s__171__tv = 0;
    VlWide<4>/*119:0*/ __Vtemp_1;
    VlWide<18>/*575:0*/ __Vtemp_2;
    VlWide<4>/*119:0*/ __Vtemp_3;
    VlWide<4>/*119:0*/ __Vtemp_4;
    VlWide<4>/*119:0*/ __Vtemp_5;
    std::string __Vtemp_8;
    VlWide<4>/*119:0*/ __Vtemp_9;
    VlWide<4>/*119:0*/ __Vtemp_10;
    IData/*31:0*/ __VExpandSel_WordIdx_1;
    IData/*31:0*/ __VExpandSel_LoShift_1;
    CData/*0:0*/ __VExpandSel_Aligned_1;
    IData/*31:0*/ __VExpandSel_HiShift_1;
    IData/*31:0*/ __VExpandSel_HiMask_1;
    // Body
    if ((8U & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_rstgen_main__DOT__i_rstgen_bypass__DOT__synch_regs_q))) {
        vlSelfRef.__PVT__unnamedblk1__DOT__c[0U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[0U];
        vlSelfRef.__PVT__unnamedblk1__DOT__c[1U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[1U];
        vlSelfRef.__PVT__unnamedblk1__DOT__c[2U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[2U];
        vlSelfRef.__PVT__unnamedblk1__DOT__c[3U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[3U];
        vlSelfRef.__PVT__unnamedblk1__DOT__c[4U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[4U];
        vlSelfRef.__PVT__unnamedblk1__DOT__c[5U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[5U];
        vlSelfRef.__PVT__unnamedblk1__DOT__c[6U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[6U];
        vlSelfRef.__PVT__unnamedblk1__DOT__c[7U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[7U];
        vlSelfRef.__PVT__unnamedblk1__DOT__c[8U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[8U];
        vlSelfRef.__PVT__unnamedblk1__DOT__c[9U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[9U];
        if (vlSelfRef.__PVT__first_cycle) {
            __Vtask_s__1__mode = (0x0000000fU & ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                                  << 1U) 
                                                 | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[85U] 
                                                    >> 0x0000001fU)));
            VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__1__mode, 0xffffffffU, 0xffffffffU, 1U, 5U, 6U, 3U, 6U, 2U, 9U, 4U, 2U, 6U);
            vlSelfRef.__PVT__first_cycle = 0U;
        }
        if (vlSelfRef.__PVT__sw_pend) {
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__post 
                = (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U])) 
                    << 0x0000003dU) | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[85U])) 
                                        << 0x0000001dU) 
                                       | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[84U])) 
                                          >> 3U)));
            if ((IData)((((0ULL == (0xf000000000000000ULL 
                                    & vlSelfRef.__PVT__sw_wv)) 
                          & (0ULL == (0xf000000000000000ULL 
                                      & vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__post))) 
                         & ((0x00000fffffffffffULL 
                             & vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__post) 
                            == (0x00000fffffffffffULL 
                                & vlSelfRef.__PVT__sw_wv))))) {
                __Vtask_s__3__tv = 6U;
                __Vtask_s__3__mv = 2U;
                __Vtask_s__3__sf = 4U;
                __Vtask_s__3__pp = 9U;
                __Vtask_s__3__wu = 2U;
                __Vtask_s__3__ad = 6U;
                __Vtask_s__3__xa = 3U;
                __Vtask_s__3__ts = 6U;
                __Vtask_s__3__sw = 0U;
                __Vtask_s__3__satp_v = 0U;
                __Vtask_s__3__asidc = 0xffffffffU;
                __Vtask_s__3__ppnc = 0xffffffffU;
                __Vtask_s__3__mode = 0U;
                VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__3__mode, __Vtask_s__3__ppnc, __Vtask_s__3__asidc, (IData)(__Vtask_s__3__satp_v), __Vtask_s__3__sw, (IData)(__Vtask_s__3__ts), __Vtask_s__3__xa, (IData)(__Vtask_s__3__ad), __Vtask_s__3__wu, (IData)(__Vtask_s__3__pp), __Vtask_s__3__sf, (IData)(__Vtask_s__3__mv), __Vtask_s__3__tv);
            }
            if ((IData)((((0x8000000000000000ULL == 
                           (0xf000000000000000ULL & vlSelfRef.__PVT__sw_wv)) 
                          & (0x8000000000000000ULL 
                             == (0xf000000000000000ULL 
                                 & vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__post))) 
                         & ((0x00000fffffffffffULL 
                             & vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__post) 
                            == (0x00000fffffffffffULL 
                                & vlSelfRef.__PVT__sw_wv))))) {
                __Vtask_s__5__tv = 6U;
                __Vtask_s__5__mv = 2U;
                __Vtask_s__5__sf = 4U;
                __Vtask_s__5__pp = 9U;
                __Vtask_s__5__wu = 2U;
                __Vtask_s__5__ad = 6U;
                __Vtask_s__5__xa = 3U;
                __Vtask_s__5__ts = 6U;
                __Vtask_s__5__sw = 1U;
                __Vtask_s__5__satp_v = 0U;
                __Vtask_s__5__asidc = 0xffffffffU;
                __Vtask_s__5__ppnc = 0xffffffffU;
                __Vtask_s__5__mode = 0U;
                VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__5__mode, __Vtask_s__5__ppnc, __Vtask_s__5__asidc, (IData)(__Vtask_s__5__satp_v), __Vtask_s__5__sw, (IData)(__Vtask_s__5__ts), __Vtask_s__5__xa, (IData)(__Vtask_s__5__ad), __Vtask_s__5__wu, (IData)(__Vtask_s__5__pp), __Vtask_s__5__sf, (IData)(__Vtask_s__5__mv), __Vtask_s__5__tv);
            }
            if (((~ ((0U == (0x0000000fU & (IData)(
                                                   (vlSelfRef.__PVT__sw_wv 
                                                    >> 0x0000003cU)))) 
                     | (8U == (0x0000000fU & (IData)(
                                                     (vlSelfRef.__PVT__sw_wv 
                                                      >> 0x0000003cU)))))) 
                 & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__post 
                    == vlSelfRef.__PVT__sw_pre))) {
                vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__da 
                    = ((0x0000ffffU & (IData)((vlSelfRef.__PVT__sw_wv 
                                               >> 0x0000002cU))) 
                       != (0x0000ffffU & (IData)((vlSelfRef.__PVT__sw_pre 
                                                  >> 0x0000002cU))));
                vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__dp 
                    = ((0x00000fffffffffffULL & vlSelfRef.__PVT__sw_wv) 
                       != (0x00000fffffffffffULL & vlSelfRef.__PVT__sw_pre));
                if (((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__da) 
                     & (~ (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__dp)))) {
                    __Vtask_s__7__tv = 6U;
                    __Vtask_s__7__mv = 2U;
                    __Vtask_s__7__sf = 4U;
                    __Vtask_s__7__pp = 9U;
                    __Vtask_s__7__wu = 2U;
                    __Vtask_s__7__ad = 6U;
                    __Vtask_s__7__xa = 3U;
                    __Vtask_s__7__ts = 6U;
                    __Vtask_s__7__sw = 2U;
                    __Vtask_s__7__satp_v = 0U;
                    __Vtask_s__7__asidc = 0xffffffffU;
                    __Vtask_s__7__ppnc = 0xffffffffU;
                    __Vtask_s__7__mode = 0U;
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__7__mode, __Vtask_s__7__ppnc, __Vtask_s__7__asidc, (IData)(__Vtask_s__7__satp_v), __Vtask_s__7__sw, (IData)(__Vtask_s__7__ts), __Vtask_s__7__xa, (IData)(__Vtask_s__7__ad), __Vtask_s__7__wu, (IData)(__Vtask_s__7__pp), __Vtask_s__7__sf, (IData)(__Vtask_s__7__mv), __Vtask_s__7__tv);
                }
                if (((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__dp) 
                     & (~ (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__da)))) {
                    __Vtask_s__9__tv = 6U;
                    __Vtask_s__9__mv = 2U;
                    __Vtask_s__9__sf = 4U;
                    __Vtask_s__9__pp = 9U;
                    __Vtask_s__9__wu = 2U;
                    __Vtask_s__9__ad = 6U;
                    __Vtask_s__9__xa = 3U;
                    __Vtask_s__9__ts = 6U;
                    __Vtask_s__9__sw = 3U;
                    __Vtask_s__9__satp_v = 0U;
                    __Vtask_s__9__asidc = 0xffffffffU;
                    __Vtask_s__9__ppnc = 0xffffffffU;
                    __Vtask_s__9__mode = 0U;
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__9__mode, __Vtask_s__9__ppnc, __Vtask_s__9__asidc, (IData)(__Vtask_s__9__satp_v), __Vtask_s__9__sw, (IData)(__Vtask_s__9__ts), __Vtask_s__9__xa, (IData)(__Vtask_s__9__ad), __Vtask_s__9__wu, (IData)(__Vtask_s__9__pp), __Vtask_s__9__sf, (IData)(__Vtask_s__9__mv), __Vtask_s__9__tv);
                }
                if (((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__da) 
                     & (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__dp))) {
                    __Vtask_s__11__tv = 6U;
                    __Vtask_s__11__mv = 2U;
                    __Vtask_s__11__sf = 4U;
                    __Vtask_s__11__pp = 9U;
                    __Vtask_s__11__wu = 2U;
                    __Vtask_s__11__ad = 6U;
                    __Vtask_s__11__xa = 3U;
                    __Vtask_s__11__ts = 6U;
                    __Vtask_s__11__sw = 4U;
                    __Vtask_s__11__satp_v = 0U;
                    __Vtask_s__11__asidc = 0xffffffffU;
                    __Vtask_s__11__ppnc = 0xffffffffU;
                    __Vtask_s__11__mode = 0U;
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__11__mode, __Vtask_s__11__ppnc, __Vtask_s__11__asidc, (IData)(__Vtask_s__11__satp_v), __Vtask_s__11__sw, (IData)(__Vtask_s__11__ts), __Vtask_s__11__xa, (IData)(__Vtask_s__11__ad), __Vtask_s__11__wu, (IData)(__Vtask_s__11__pp), __Vtask_s__11__sf, (IData)(__Vtask_s__11__mv), __Vtask_s__11__tv);
                }
            }
            if ((((0U == (0x0000000fU & (IData)((vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__post 
                                                 >> 0x0000003cU)))) 
                  | (8U == (0x0000000fU & (IData)((vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__post 
                                                   >> 0x0000003cU))))) 
                 & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__post 
                    != vlSelfRef.__PVT__sw_pre))) {
                __Vtask_s__13__tv = 6U;
                __Vtask_s__13__mv = 2U;
                __Vtask_s__13__sf = 4U;
                __Vtask_s__13__pp = 9U;
                __Vtask_s__13__wu = 2U;
                __Vtask_s__13__ad = 6U;
                __Vtask_s__13__xa = 3U;
                __Vtask_s__13__ts = 6U;
                __Vtask_s__13__sw = 5U;
                __Vtask_s__13__satp_v = 1U;
                __Vtask_s__13__asidc = 0xffffffffU;
                __Vtask_s__13__ppnc = 0xffffffffU;
                __Vtask_s__13__mode = (0x0000000fU 
                                       & (IData)((vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__post 
                                                  >> 0x0000003cU)));
                VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__13__mode, __Vtask_s__13__ppnc, __Vtask_s__13__asidc, (IData)(__Vtask_s__13__satp_v), __Vtask_s__13__sw, (IData)(__Vtask_s__13__ts), __Vtask_s__13__xa, (IData)(__Vtask_s__13__ad), __Vtask_s__13__wu, (IData)(__Vtask_s__13__pp), __Vtask_s__13__sf, (IData)(__Vtask_s__13__mv), __Vtask_s__13__tv);
            }
            vlSelfRef.__PVT__sw_pend = 0U;
        }
        if ((IData)(((0x01800000U == (0x0fff0000U & vlSelfRef.__PVT__unnamedblk1__DOT__c[8U])) 
                     & (vlSelfRef.__PVT__unnamedblk1__DOT__c[9U] 
                        >> 5U)))) {
            if ((1U == (3U & (vlSelfRef.__PVT__unnamedblk1__DOT__c[2U] 
                              >> 1U)))) {
                vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk4__DOT__wr 
                    = (0U != (3U & (vlSelfRef.__PVT__unnamedblk1__DOT__c[8U] 
                                    >> 4U)));
                if ((1U & ((~ (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                               >> 0x00000017U)) & (~ 
                                                   (vlSelfRef.__PVT__unnamedblk1__DOT__c[8U] 
                                                    >> 3U))))) {
                    __Vtask_s__15__tv = ((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk4__DOT__wr)
                                          ? 1U : 0U);
                    __Vtask_s__15__mv = 2U;
                    __Vtask_s__15__sf = 4U;
                    __Vtask_s__15__pp = 9U;
                    __Vtask_s__15__wu = 2U;
                    __Vtask_s__15__ad = 6U;
                    __Vtask_s__15__xa = 3U;
                    __Vtask_s__15__ts = 6U;
                    __Vtask_s__15__sw = 5U;
                    __Vtask_s__15__satp_v = 0U;
                    __Vtask_s__15__asidc = 0xffffffffU;
                    __Vtask_s__15__ppnc = 0xffffffffU;
                    __Vtask_s__15__mode = 0U;
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__15__mode, __Vtask_s__15__ppnc, __Vtask_s__15__asidc, (IData)(__Vtask_s__15__satp_v), __Vtask_s__15__sw, (IData)(__Vtask_s__15__ts), __Vtask_s__15__xa, (IData)(__Vtask_s__15__ad), __Vtask_s__15__wu, (IData)(__Vtask_s__15__pp), __Vtask_s__15__sf, (IData)(__Vtask_s__15__mv), __Vtask_s__15__tv);
                }
                if ((1U & ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                            >> 0x00000017U) & (vlSelfRef.__PVT__unnamedblk1__DOT__c[8U] 
                                               >> 3U)))) {
                    __Vtask_s__17__tv = ((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk4__DOT__wr)
                                          ? 4U : 3U);
                    __Vtask_s__17__mv = 2U;
                    __Vtask_s__17__sf = 4U;
                    __Vtask_s__17__pp = 9U;
                    __Vtask_s__17__wu = 2U;
                    __Vtask_s__17__ad = 6U;
                    __Vtask_s__17__xa = 3U;
                    __Vtask_s__17__ts = 6U;
                    __Vtask_s__17__sw = 5U;
                    __Vtask_s__17__satp_v = 0U;
                    __Vtask_s__17__asidc = 0xffffffffU;
                    __Vtask_s__17__ppnc = 0xffffffffU;
                    __Vtask_s__17__mode = 0U;
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__17__mode, __Vtask_s__17__ppnc, __Vtask_s__17__asidc, (IData)(__Vtask_s__17__satp_v), __Vtask_s__17__sw, (IData)(__Vtask_s__17__ts), __Vtask_s__17__xa, (IData)(__Vtask_s__17__ad), __Vtask_s__17__wu, (IData)(__Vtask_s__17__pp), __Vtask_s__17__sf, (IData)(__Vtask_s__17__mv), __Vtask_s__17__tv);
                }
            }
            if (((~ (vlSelfRef.__PVT__unnamedblk1__DOT__c[8U] 
                     >> 3U)) & (0U != (3U & (vlSelfRef.__PVT__unnamedblk1__DOT__c[8U] 
                                             >> 4U))))) {
                vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk5__DOT__wv 
                    = (((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__c[4U])) 
                        << 0x0000003dU) | (((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__c[3U])) 
                                            << 0x0000001dU) 
                                           | ((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__c[2U])) 
                                              >> 3U)));
                __Vfunc_walk_code__19__width = 0x0000002cU;
                __Vfunc_walk_code__19__v = (0x00000fffffffffffULL 
                                            & vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk5__DOT__wv);
                {
                    vlSelfRef.__VlemCall_0__walk_code = 0U;
                    __Vfunc_walk_code__19__m = 0;
                    __Vfunc_walk_code__19__m = ((0x00000040U 
                                                 <= __Vfunc_walk_code__19__width)
                                                 ? 0xffffffffffffffffULL
                                                 : 
                                                (VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_walk_code__19__width) 
                                                 - 1ULL));
                    __Vfunc_walk_code__19__v = (__Vfunc_walk_code__19__v 
                                                & __Vfunc_walk_code__19__m);
                    if ((0ULL == __Vfunc_walk_code__19__v)) {
                        vlSelfRef.__VlemCall_0__walk_code = 0U;
                        goto __Vlabel0;
                    }
                    if ((__Vfunc_walk_code__19__v == __Vfunc_walk_code__19__m)) {
                        vlSelfRef.__VlemCall_0__walk_code = 1U;
                        goto __Vlabel0;
                    }
                    if (VL_ONEHOT_Q(__Vfunc_walk_code__19__v)) {
                        __Vfunc_walk_code__19__unnamedblk5__DOT__k = 0U;
                        __Vfunc_walk_code__19__unnamedblk5__DOT__k = 0U;
                        while ((__Vfunc_walk_code__19__unnamedblk5__DOT__k 
                                < __Vfunc_walk_code__19__width)) {
                            if ((1U & (IData)((__Vfunc_walk_code__19__v 
                                               >> (0x0000003fU 
                                                   & __Vfunc_walk_code__19__unnamedblk5__DOT__k))))) {
                                vlSelfRef.__VlemCall_0__walk_code 
                                    = ((IData)(2U) 
                                       + __Vfunc_walk_code__19__unnamedblk5__DOT__k);
                                goto __Vlabel0;
                            }
                            __Vfunc_walk_code__19__unnamedblk5__DOT__k 
                                = ((IData)(1U) + __Vfunc_walk_code__19__unnamedblk5__DOT__k);
                        }
                    }
                    vlSelfRef.__VlemCall_0__walk_code = 0xffffffffU;
                    __Vlabel0: ;
                }
                __Vfunc_walk_code__20__width = 0x00000010U;
                __Vfunc_walk_code__20__v = (QData)((IData)(
                                                           (0x0000ffffU 
                                                            & (IData)(
                                                                      (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk5__DOT__wv 
                                                                       >> 0x0000002cU)))));
                {
                    vlSelfRef.__VlemCall_1__walk_code = 0U;
                    __Vfunc_walk_code__20__m = 0;
                    __Vfunc_walk_code__20__m = ((0x00000040U 
                                                 <= __Vfunc_walk_code__20__width)
                                                 ? 0xffffffffffffffffULL
                                                 : 
                                                (VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_walk_code__20__width) 
                                                 - 1ULL));
                    __Vfunc_walk_code__20__v = (__Vfunc_walk_code__20__v 
                                                & __Vfunc_walk_code__20__m);
                    if ((0ULL == __Vfunc_walk_code__20__v)) {
                        vlSelfRef.__VlemCall_1__walk_code = 0U;
                        goto __Vlabel1;
                    }
                    if ((__Vfunc_walk_code__20__v == __Vfunc_walk_code__20__m)) {
                        vlSelfRef.__VlemCall_1__walk_code = 1U;
                        goto __Vlabel1;
                    }
                    if (VL_ONEHOT_Q(__Vfunc_walk_code__20__v)) {
                        __Vfunc_walk_code__20__unnamedblk5__DOT__k = 0U;
                        __Vfunc_walk_code__20__unnamedblk5__DOT__k = 0U;
                        while ((__Vfunc_walk_code__20__unnamedblk5__DOT__k 
                                < __Vfunc_walk_code__20__width)) {
                            if ((1U & (IData)((__Vfunc_walk_code__20__v 
                                               >> (0x0000003fU 
                                                   & __Vfunc_walk_code__20__unnamedblk5__DOT__k))))) {
                                vlSelfRef.__VlemCall_1__walk_code 
                                    = ((IData)(2U) 
                                       + __Vfunc_walk_code__20__unnamedblk5__DOT__k);
                                goto __Vlabel1;
                            }
                            __Vfunc_walk_code__20__unnamedblk5__DOT__k 
                                = ((IData)(1U) + __Vfunc_walk_code__20__unnamedblk5__DOT__k);
                        }
                    }
                    vlSelfRef.__VlemCall_1__walk_code = 0xffffffffU;
                    __Vlabel1: ;
                }
                __Vtask_s__21__tv = 6U;
                __Vtask_s__21__mv = 2U;
                __Vtask_s__21__sf = 4U;
                __Vtask_s__21__pp = 9U;
                __Vtask_s__21__wu = 2U;
                __Vtask_s__21__ad = 6U;
                __Vtask_s__21__xa = 3U;
                __Vtask_s__21__ts = 6U;
                __Vtask_s__21__sw = 5U;
                __Vtask_s__21__satp_v = 1U;
                __Vtask_s__21__asidc = vlSelfRef.__VlemCall_1__walk_code;
                __Vtask_s__21__ppnc = vlSelfRef.__VlemCall_0__walk_code;
                __Vtask_s__21__mode = (0x0000000fU 
                                       & ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                           << 1U) | 
                                          (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[85U] 
                                           >> 0x0000001fU)));
                VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__21__mode, __Vtask_s__21__ppnc, __Vtask_s__21__asidc, (IData)(__Vtask_s__21__satp_v), __Vtask_s__21__sw, (IData)(__Vtask_s__21__ts), __Vtask_s__21__xa, (IData)(__Vtask_s__21__ad), __Vtask_s__21__wu, (IData)(__Vtask_s__21__pp), __Vtask_s__21__sf, (IData)(__Vtask_s__21__mv), __Vtask_s__21__tv);
                vlSelfRef.__PVT__sw_pend = 1U;
                vlSelfRef.__PVT__sw_pre = (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U])) 
                                            << 0x0000003dU) 
                                           | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[85U])) 
                                               << 0x0000001dU) 
                                              | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[84U])) 
                                                 >> 3U)));
                vlSelfRef.__PVT__sw_wv = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk5__DOT__wv;
            }
        }
        if (((IData)(vlSelfRef.__PVT__pend_mis_v) & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__gen_mmu_sv39__DOT__i_cva6_mmu__DOT__ptw_error))) {
            __Vtask_s__23__tv = 6U;
            __Vtask_s__23__mv = 2U;
            __Vtask_s__23__sf = 4U;
            __Vtask_s__23__pp = 9U;
            __Vtask_s__23__wu = 2U;
            __Vtask_s__23__ad = 6U;
            __Vtask_s__23__xa = 3U;
            __Vtask_s__23__ts = vlSelfRef.__PVT__pend_mis;
            __Vtask_s__23__sw = 5U;
            __Vtask_s__23__satp_v = 0U;
            __Vtask_s__23__asidc = 0xffffffffU;
            __Vtask_s__23__ppnc = 0xffffffffU;
            __Vtask_s__23__mode = 0U;
            VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__23__mode, __Vtask_s__23__ppnc, __Vtask_s__23__asidc, (IData)(__Vtask_s__23__satp_v), __Vtask_s__23__sw, (IData)(__Vtask_s__23__ts), __Vtask_s__23__xa, (IData)(__Vtask_s__23__ad), __Vtask_s__23__wu, (IData)(__Vtask_s__23__pp), __Vtask_s__23__sf, (IData)(__Vtask_s__23__mv), __Vtask_s__23__tv);
        }
        if (((IData)(vlSelfRef.__PVT__pend_ad_v) & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__gen_mmu_sv39__DOT__i_cva6_mmu__DOT__ptw_error))) {
            __Vtask_s__25__tv = 6U;
            __Vtask_s__25__mv = 2U;
            __Vtask_s__25__sf = 4U;
            __Vtask_s__25__pp = 9U;
            __Vtask_s__25__wu = 2U;
            __Vtask_s__25__ad = vlSelfRef.__PVT__pend_ad;
            __Vtask_s__25__xa = 3U;
            __Vtask_s__25__ts = 6U;
            __Vtask_s__25__sw = 5U;
            __Vtask_s__25__satp_v = 0U;
            __Vtask_s__25__asidc = 0xffffffffU;
            __Vtask_s__25__ppnc = 0xffffffffU;
            __Vtask_s__25__mode = 0U;
            VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__25__mode, __Vtask_s__25__ppnc, __Vtask_s__25__asidc, (IData)(__Vtask_s__25__satp_v), __Vtask_s__25__sw, (IData)(__Vtask_s__25__ts), __Vtask_s__25__xa, (IData)(__Vtask_s__25__ad), __Vtask_s__25__wu, (IData)(__Vtask_s__25__pp), __Vtask_s__25__sf, (IData)(__Vtask_s__25__mv), __Vtask_s__25__tv);
            vlSelfRef.__PVT__ad_fault.atWrite(vlSelfRef.__PVT__pend_vpn) 
                = vlSelfRef.__PVT__pend_ad;
            if ((1U & (~ (IData)(vlSelfRef.__PVT__ptw_wrote)))) {
                __Vtask_s__27__tv = 6U;
                __Vtask_s__27__mv = 2U;
                __Vtask_s__27__sf = 4U;
                __Vtask_s__27__pp = 9U;
                __Vtask_s__27__wu = ((3U == (IData)(vlSelfRef.__PVT__pend_ad))
                                      ? 1U : 0U);
                __Vtask_s__27__ad = 6U;
                __Vtask_s__27__xa = 3U;
                __Vtask_s__27__ts = 6U;
                __Vtask_s__27__sw = 5U;
                __Vtask_s__27__satp_v = 0U;
                __Vtask_s__27__asidc = 0xffffffffU;
                __Vtask_s__27__ppnc = 0xffffffffU;
                __Vtask_s__27__mode = 0U;
                VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__27__mode, __Vtask_s__27__ppnc, __Vtask_s__27__asidc, (IData)(__Vtask_s__27__satp_v), __Vtask_s__27__sw, (IData)(__Vtask_s__27__ts), __Vtask_s__27__xa, (IData)(__Vtask_s__27__ad), __Vtask_s__27__wu, (IData)(__Vtask_s__27__pp), __Vtask_s__27__sf, (IData)(__Vtask_s__27__mv), __Vtask_s__27__tv);
            }
        }
        if (((IData)(vlSelfRef.__PVT__pend_bad_v) & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__gen_mmu_sv39__DOT__i_cva6_mmu__DOT__ptw_error))) {
            vlSelfRef.__PVT__vpn_bad.atWrite(vlSelfRef.__PVT__pend_vpn) = 1U;
            vlSelfRef.__PVT__vpn_w1r0.atWrite(vlSelfRef.__PVT__pend_vpn) 
                = vlSelfRef.__PVT__pend_bad_w1r0;
        }
        vlSelfRef.__PVT__pend_mis_v = 0U;
        vlSelfRef.__PVT__pend_ad_v = 0U;
        vlSelfRef.__PVT__pend_bad_v = 0U;
        if ((0U == (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__gen_mmu_sv39__DOT__i_cva6_mmu__DOT__i_ptw__DOT__state_q))) {
            vlSelfRef.__PVT__ptw_wrote = 0U;
        }
        if ((3U == (3U & ((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_313) 
                          >> 0x0000000aU)))) {
            vlSelfRef.__PVT__ptw_wrote = 1U;
        }
        if (((0U != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__gen_mmu_sv39__DOT__i_cva6_mmu__DOT__i_ptw__DOT__state_q)) 
             & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__gen_mmu_sv39__DOT__i_cva6_mmu__DOT__i_ptw__DOT__data_rvalid_q))) {
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk6__DOT__p 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__gen_mmu_sv39__DOT__i_cva6_mmu__DOT__i_ptw__DOT__data_rdata_q;
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk6__DOT__vpn 
                = (0x07ffffffU & (IData)((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__gen_mmu_sv39__DOT__i_cva6_mmu__DOT__i_ptw__DOT__vaddr_q 
                                          >> 0x0cU)));
            if ((1U & ((~ (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk6__DOT__p)) 
                       | (IData)((4ULL == (6ULL & vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk6__DOT__p)))))) {
                vlSelfRef.__PVT__pend_bad_v = 1U;
                vlSelfRef.__PVT__pend_bad_w1r0 = (IData)(
                                                         (5ULL 
                                                          == 
                                                          (7ULL 
                                                           & vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk6__DOT__p)));
                vlSelfRef.__PVT__pend_vpn = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk6__DOT__vpn;
            } else if ((IData)((0ULL != (0x000000000000000aULL 
                                         & vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk6__DOT__p)))) {
                vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk6__DOT__unnamedblk7__DOT__e[0U] 
                    = (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk6__DOT__p);
                vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk6__DOT__unnamedblk7__DOT__e[1U] 
                    = (IData)((vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk6__DOT__p 
                               >> 0x00000020U));
                vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk6__DOT__unnamedblk7__DOT__e[2U] 
                    = (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__gen_mmu_sv39__DOT__i_cva6_mmu__DOT__i_ptw__DOT__ptw_pptr_q);
                vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk6__DOT__unnamedblk7__DOT__e[3U] 
                    = (IData)((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__gen_mmu_sv39__DOT__i_cva6_mmu__DOT__i_ptw__DOT__ptw_pptr_q 
                               >> 0x00000020U));
                VL_ASSIGN_W(120, vlSelfRef.__PVT__vpn_map
                            .atWrite(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk6__DOT__vpn), vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk6__DOT__unnamedblk7__DOT__e);
                vlSelfRef.__PVT__pa2vpn.atWrite(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__gen_mmu_sv39__DOT__i_cva6_mmu__DOT__i_ptw__DOT__ptw_pptr_q) 
                    = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk6__DOT__vpn;
                vlSelfRef.__PVT__vpn_bad.atWrite(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk6__DOT__vpn) = 0U;
                if (((0U == (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__gen_mmu_sv39__DOT__i_cva6_mmu__DOT__i_ptw__DOT__ptw_lvl_q)) 
                     & (0U != (0x0003ffffU & (IData)(
                                                     (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk6__DOT__p 
                                                      >> 0x0000000aU)))))) {
                    vlSelfRef.__PVT__pend_mis_v = 1U;
                    vlSelfRef.__PVT__pend_mis = 4U;
                }
                if (((1U == (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__gen_mmu_sv39__DOT__i_cva6_mmu__DOT__i_ptw__DOT__ptw_lvl_q)) 
                     & (0U != (0x000001ffU & (IData)(
                                                     (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk6__DOT__p 
                                                      >> 0x0000000aU)))))) {
                    vlSelfRef.__PVT__pend_mis_v = 1U;
                    vlSelfRef.__PVT__pend_mis = 3U;
                }
                if ((1U & (IData)((vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk6__DOT__p 
                                   >> 6U)))) {
                    if ((((~ (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__gen_mmu_sv39__DOT__i_cva6_mmu__DOT__i_ptw__DOT__is_instr_ptw_q)) 
                          & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__st_translation_req)) 
                         & (~ (IData)((vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk6__DOT__p 
                                       >> 7U))))) {
                        vlSelfRef.__PVT__pend_ad_v = 1U;
                        vlSelfRef.__PVT__pend_vpn = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk6__DOT__vpn;
                        vlSelfRef.__PVT__pend_ad = 3U;
                    }
                } else {
                    vlSelfRef.__PVT__pend_ad_v = 1U;
                    vlSelfRef.__PVT__pend_vpn = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk6__DOT__vpn;
                    vlSelfRef.__PVT__pend_ad = ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__gen_mmu_sv39__DOT__i_cva6_mmu__DOT__i_ptw__DOT__is_instr_ptw_q)
                                                 ? 0U
                                                 : 
                                                ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__st_translation_req)
                                                  ? 2U
                                                  : 1U));
                }
                if (((vlSelfRef.__PVT__mod_pte.exists(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk6__DOT__vpn) 
                      && (vlSelfRef.__PVT__mod_pte.at(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk6__DOT__vpn) 
                          == vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk6__DOT__p)) 
                     & (vlSelfRef.__PVT__sfence_epoch 
                        > vlSelfRef.__PVT__mod_epoch
                        .at(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk6__DOT__vpn)))) {
                    __Vtask_s__29__tv = 6U;
                    __Vtask_s__29__mv = 1U;
                    __Vtask_s__29__sf = 4U;
                    __Vtask_s__29__pp = 9U;
                    __Vtask_s__29__wu = 2U;
                    __Vtask_s__29__ad = 6U;
                    __Vtask_s__29__xa = 3U;
                    __Vtask_s__29__ts = 6U;
                    __Vtask_s__29__sw = 5U;
                    __Vtask_s__29__satp_v = 0U;
                    __Vtask_s__29__asidc = 0xffffffffU;
                    __Vtask_s__29__ppnc = 0xffffffffU;
                    __Vtask_s__29__mode = 0U;
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__29__mode, __Vtask_s__29__ppnc, __Vtask_s__29__asidc, (IData)(__Vtask_s__29__satp_v), __Vtask_s__29__sw, (IData)(__Vtask_s__29__ts), __Vtask_s__29__xa, (IData)(__Vtask_s__29__ad), __Vtask_s__29__wu, (IData)(__Vtask_s__29__pp), __Vtask_s__29__sf, (IData)(__Vtask_s__29__mv), __Vtask_s__29__tv);
                    vlSelfRef.__PVT__mod_pte.erase(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk6__DOT__vpn);
                }
            }
        }
        if ((0x00002000U & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__gen_mmu_sv39__DOT__i_cva6_mmu__DOT__update_ptw_itlb[3U] 
                            | vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__gen_mmu_sv39__DOT__i_cva6_mmu__DOT__update_ptw_dtlb[3U]))) {
            if ((0x00002000U & vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__gen_mmu_sv39__DOT__i_cva6_mmu__DOT__update_ptw_itlb[3U])) {
                vlSelfRef.__PVT__unnamedblk1__DOT__tlb_update_t_wrap__DOT__u[0U] 
                    = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__gen_mmu_sv39__DOT__i_cva6_mmu__DOT__update_ptw_itlb[0U];
                vlSelfRef.__PVT__unnamedblk1__DOT__tlb_update_t_wrap__DOT__u[1U] 
                    = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__gen_mmu_sv39__DOT__i_cva6_mmu__DOT__update_ptw_itlb[1U];
                vlSelfRef.__PVT__unnamedblk1__DOT__tlb_update_t_wrap__DOT__u[2U] 
                    = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__gen_mmu_sv39__DOT__i_cva6_mmu__DOT__update_ptw_itlb[2U];
                vlSelfRef.__PVT__unnamedblk1__DOT__tlb_update_t_wrap__DOT__u[3U] 
                    = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__gen_mmu_sv39__DOT__i_cva6_mmu__DOT__update_ptw_itlb[3U];
                __Vtask_s__31__xa = 0U;
            } else {
                vlSelfRef.__PVT__unnamedblk1__DOT__tlb_update_t_wrap__DOT__u[0U] 
                    = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__gen_mmu_sv39__DOT__i_cva6_mmu__DOT__update_ptw_dtlb[0U];
                vlSelfRef.__PVT__unnamedblk1__DOT__tlb_update_t_wrap__DOT__u[1U] 
                    = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__gen_mmu_sv39__DOT__i_cva6_mmu__DOT__update_ptw_dtlb[1U];
                vlSelfRef.__PVT__unnamedblk1__DOT__tlb_update_t_wrap__DOT__u[2U] 
                    = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__gen_mmu_sv39__DOT__i_cva6_mmu__DOT__update_ptw_dtlb[2U];
                vlSelfRef.__PVT__unnamedblk1__DOT__tlb_update_t_wrap__DOT__u[3U] 
                    = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__gen_mmu_sv39__DOT__i_cva6_mmu__DOT__update_ptw_dtlb[3U];
                __Vtask_s__31__xa = ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__st_translation_req)
                                      ? 2U : 1U);
            }
            vlSelfRef.__PVT__unnamedblk1__DOT__tlb_update_t_wrap__DOT__vpn 
                = (0x07ffffffU & (IData)((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__gen_mmu_sv39__DOT__i_cva6_mmu__DOT__i_ptw__DOT__vaddr_q 
                                          >> 0x0cU)));
            __Vtask_s__31__tv = 6U;
            __Vtask_s__31__mv = 2U;
            __Vtask_s__31__sf = 4U;
            __Vtask_s__31__pp = 9U;
            __Vtask_s__31__wu = 2U;
            __Vtask_s__31__ad = 6U;
            __Vtask_s__31__ts = ((0x00000800U & vlSelfRef.__PVT__unnamedblk1__DOT__tlb_update_t_wrap__DOT__u[3U])
                                  ? 2U : ((0x00001000U 
                                           & vlSelfRef.__PVT__unnamedblk1__DOT__tlb_update_t_wrap__DOT__u[3U])
                                           ? 1U : 0U));
            __Vtask_s__31__sw = 5U;
            __Vtask_s__31__satp_v = 0U;
            __Vtask_s__31__asidc = 0xffffffffU;
            __Vtask_s__31__ppnc = 0xffffffffU;
            __Vtask_s__31__mode = 0U;
            VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__31__mode, __Vtask_s__31__ppnc, __Vtask_s__31__asidc, (IData)(__Vtask_s__31__satp_v), __Vtask_s__31__sw, (IData)(__Vtask_s__31__ts), __Vtask_s__31__xa, (IData)(__Vtask_s__31__ad), __Vtask_s__31__wu, (IData)(__Vtask_s__31__pp), __Vtask_s__31__sf, (IData)(__Vtask_s__31__mv), __Vtask_s__31__tv);
            if (vlSelfRef.__PVT__ad_fault.exists(vlSelfRef.__PVT__unnamedblk1__DOT__tlb_update_t_wrap__DOT__vpn)) {
                if (((((0U == vlSelfRef.__PVT__ad_fault
                        .at(vlSelfRef.__PVT__unnamedblk1__DOT__tlb_update_t_wrap__DOT__vpn)) 
                       | (1U == vlSelfRef.__PVT__ad_fault
                          .at(vlSelfRef.__PVT__unnamedblk1__DOT__tlb_update_t_wrap__DOT__vpn))) 
                      | (2U == vlSelfRef.__PVT__ad_fault
                         .at(vlSelfRef.__PVT__unnamedblk1__DOT__tlb_update_t_wrap__DOT__vpn))) 
                     & (vlSelfRef.__PVT__unnamedblk1__DOT__tlb_update_t_wrap__DOT__u[0U] 
                        >> 6U))) {
                    __Vtask_s__33__tv = 6U;
                    __Vtask_s__33__mv = 2U;
                    __Vtask_s__33__sf = 4U;
                    __Vtask_s__33__pp = 9U;
                    __Vtask_s__33__wu = 2U;
                    __Vtask_s__33__ad = 4U;
                    __Vtask_s__33__xa = 3U;
                    __Vtask_s__33__ts = 6U;
                    __Vtask_s__33__sw = 5U;
                    __Vtask_s__33__satp_v = 0U;
                    __Vtask_s__33__asidc = 0xffffffffU;
                    __Vtask_s__33__ppnc = 0xffffffffU;
                    __Vtask_s__33__mode = 0U;
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__33__mode, __Vtask_s__33__ppnc, __Vtask_s__33__asidc, (IData)(__Vtask_s__33__satp_v), __Vtask_s__33__sw, (IData)(__Vtask_s__33__ts), __Vtask_s__33__xa, (IData)(__Vtask_s__33__ad), __Vtask_s__33__wu, (IData)(__Vtask_s__33__pp), __Vtask_s__33__sf, (IData)(__Vtask_s__33__mv), __Vtask_s__33__tv);
                }
                if (((3U == vlSelfRef.__PVT__ad_fault
                      .at(vlSelfRef.__PVT__unnamedblk1__DOT__tlb_update_t_wrap__DOT__vpn)) 
                     & (vlSelfRef.__PVT__unnamedblk1__DOT__tlb_update_t_wrap__DOT__u[0U] 
                        >> 7U))) {
                    __Vtask_s__35__tv = 6U;
                    __Vtask_s__35__mv = 2U;
                    __Vtask_s__35__sf = 4U;
                    __Vtask_s__35__pp = 9U;
                    __Vtask_s__35__wu = 2U;
                    __Vtask_s__35__ad = 5U;
                    __Vtask_s__35__xa = 3U;
                    __Vtask_s__35__ts = 6U;
                    __Vtask_s__35__sw = 5U;
                    __Vtask_s__35__satp_v = 0U;
                    __Vtask_s__35__asidc = 0xffffffffU;
                    __Vtask_s__35__ppnc = 0xffffffffU;
                    __Vtask_s__35__mode = 0U;
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__35__mode, __Vtask_s__35__ppnc, __Vtask_s__35__asidc, (IData)(__Vtask_s__35__satp_v), __Vtask_s__35__sw, (IData)(__Vtask_s__35__ts), __Vtask_s__35__xa, (IData)(__Vtask_s__35__ad), __Vtask_s__35__wu, (IData)(__Vtask_s__35__pp), __Vtask_s__35__sf, (IData)(__Vtask_s__35__mv), __Vtask_s__35__tv);
                }
                vlSelfRef.__PVT__ad_fault.erase(vlSelfRef.__PVT__unnamedblk1__DOT__tlb_update_t_wrap__DOT__vpn);
            }
        }
        if (((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__en_ld_st_translation_q) 
             & (IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1434))) {
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk8__DOT__vpn 
                = (0x07ffffffU & (IData)((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__gen_mmu_sv39__DOT__i_cva6_mmu__DOT__lsu_vaddr_q 
                                          >> 0x0cU)));
            VL_ASSIGN_W(120, __Vtemp_1, vlSelfRef.__PVT__vpn_map
                        .at(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk8__DOT__vpn));
            if (((((vlSelfRef.__PVT__mod_pte.exists(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk8__DOT__vpn) 
                    && vlSelfRef.__PVT__vpn_map.exists(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk8__DOT__vpn)) 
                   & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__gen_mmu_sv39__DOT__i_cva6_mmu__DOT__dtlb_pte_q 
                      == (((QData)((IData)(__Vtemp_1[1U])) 
                           << 0x00000020U) | (QData)((IData)(__Vtemp_1[0U]))))) 
                  & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__gen_mmu_sv39__DOT__i_cva6_mmu__DOT__dtlb_pte_q 
                     != vlSelfRef.__PVT__mod_pte.at(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk8__DOT__vpn))) 
                 & (vlSelfRef.__PVT__sfence_epoch == vlSelfRef.__PVT__mod_epoch
                    .at(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk8__DOT__vpn)))) {
                __Vtask_s__37__tv = 6U;
                __Vtask_s__37__mv = 0U;
                __Vtask_s__37__sf = 4U;
                __Vtask_s__37__pp = 9U;
                __Vtask_s__37__wu = 2U;
                __Vtask_s__37__ad = 6U;
                __Vtask_s__37__xa = 3U;
                __Vtask_s__37__ts = 6U;
                __Vtask_s__37__sw = 5U;
                __Vtask_s__37__satp_v = 0U;
                __Vtask_s__37__asidc = 0xffffffffU;
                __Vtask_s__37__ppnc = 0xffffffffU;
                __Vtask_s__37__mode = 0U;
                VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__37__mode, __Vtask_s__37__ppnc, __Vtask_s__37__asidc, (IData)(__Vtask_s__37__satp_v), __Vtask_s__37__sw, (IData)(__Vtask_s__37__ts), __Vtask_s__37__xa, (IData)(__Vtask_s__37__ad), __Vtask_s__37__wu, (IData)(__Vtask_s__37__pp), __Vtask_s__37__sf, (IData)(__Vtask_s__37__mv), __Vtask_s__37__tv);
            }
            if (vlSelfRef.__PVT__vpn_map.exists(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk8__DOT__vpn)) {
                VL_ASSIGNSEL_WQ(120, 64, 0U, vlSelfRef.__PVT__vpn_map
                                .atWrite(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk8__DOT__vpn), vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__gen_mmu_sv39__DOT__i_cva6_mmu__DOT__dtlb_pte_q);
            }
        }
        vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__i = 0U;
        while ((2U > vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__i)) {
            if ((0x0447U >= (0x000007ffU & ((IData)(0x00000224U) 
                                            * vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__i)))) {
                __VExpandSel_WordIdx_1 = (0x0000003fU 
                                          & (((IData)(0x00000224U) 
                                              * vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__i) 
                                             >> 5U));
                __VExpandSel_LoShift_1 = (0x0000001fU 
                                          & ((IData)(0x00000224U) 
                                             * vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__i));
                __VExpandSel_Aligned_1 = (0U == __VExpandSel_LoShift_1);
                if (__VExpandSel_Aligned_1) {
                    __VExpandSel_HiShift_1 = 0U;
                    __VExpandSel_HiMask_1 = 0U;
                } else {
                    __VExpandSel_HiShift_1 = ((IData)(0x00000020U) 
                                              - __VExpandSel_LoShift_1);
                    __VExpandSel_HiMask_1 = 0xffffffffU;
                }
                __Vtemp_2[0U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                   [((IData)(1U) + __VExpandSel_WordIdx_1)] 
                                   << __VExpandSel_HiShift_1) 
                                  & __VExpandSel_HiMask_1) 
                                 | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [__VExpandSel_WordIdx_1] 
                                    >> __VExpandSel_LoShift_1));
                __Vtemp_2[1U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                   [((IData)(2U) + __VExpandSel_WordIdx_1)] 
                                   << __VExpandSel_HiShift_1) 
                                  & __VExpandSel_HiMask_1) 
                                 | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(1U) + __VExpandSel_WordIdx_1)] 
                                    >> __VExpandSel_LoShift_1));
                __Vtemp_2[2U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                   [((IData)(3U) + __VExpandSel_WordIdx_1)] 
                                   << __VExpandSel_HiShift_1) 
                                  & __VExpandSel_HiMask_1) 
                                 | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(2U) + __VExpandSel_WordIdx_1)] 
                                    >> __VExpandSel_LoShift_1));
                __Vtemp_2[3U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                   [((IData)(4U) + __VExpandSel_WordIdx_1)] 
                                   << __VExpandSel_HiShift_1) 
                                  & __VExpandSel_HiMask_1) 
                                 | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(3U) + __VExpandSel_WordIdx_1)] 
                                    >> __VExpandSel_LoShift_1));
                __Vtemp_2[4U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                   [((IData)(5U) + __VExpandSel_WordIdx_1)] 
                                   << __VExpandSel_HiShift_1) 
                                  & __VExpandSel_HiMask_1) 
                                 | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(4U) + __VExpandSel_WordIdx_1)] 
                                    >> __VExpandSel_LoShift_1));
                __Vtemp_2[5U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                   [((IData)(6U) + __VExpandSel_WordIdx_1)] 
                                   << __VExpandSel_HiShift_1) 
                                  & __VExpandSel_HiMask_1) 
                                 | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(5U) + __VExpandSel_WordIdx_1)] 
                                    >> __VExpandSel_LoShift_1));
                __Vtemp_2[6U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                   [((IData)(7U) + __VExpandSel_WordIdx_1)] 
                                   << __VExpandSel_HiShift_1) 
                                  & __VExpandSel_HiMask_1) 
                                 | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(6U) + __VExpandSel_WordIdx_1)] 
                                    >> __VExpandSel_LoShift_1));
                __Vtemp_2[7U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                   [((IData)(8U) + __VExpandSel_WordIdx_1)] 
                                   << __VExpandSel_HiShift_1) 
                                  & __VExpandSel_HiMask_1) 
                                 | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(7U) + __VExpandSel_WordIdx_1)] 
                                    >> __VExpandSel_LoShift_1));
                __Vtemp_2[8U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                   [((IData)(9U) + __VExpandSel_WordIdx_1)] 
                                   << __VExpandSel_HiShift_1) 
                                  & __VExpandSel_HiMask_1) 
                                 | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(8U) + __VExpandSel_WordIdx_1)] 
                                    >> __VExpandSel_LoShift_1));
                __Vtemp_2[9U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                   [((IData)(0x0000000aU) 
                                     + __VExpandSel_WordIdx_1)] 
                                   << __VExpandSel_HiShift_1) 
                                  & __VExpandSel_HiMask_1) 
                                 | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(9U) + __VExpandSel_WordIdx_1)] 
                                    >> __VExpandSel_LoShift_1));
                __Vtemp_2[10U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(0x0000000bU) 
                                      + __VExpandSel_WordIdx_1)] 
                                    << __VExpandSel_HiShift_1) 
                                   & __VExpandSel_HiMask_1) 
                                  | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                     [((IData)(0x0000000aU) 
                                       + __VExpandSel_WordIdx_1)] 
                                     >> __VExpandSel_LoShift_1));
                __Vtemp_2[11U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(0x0000000cU) 
                                      + __VExpandSel_WordIdx_1)] 
                                    << __VExpandSel_HiShift_1) 
                                   & __VExpandSel_HiMask_1) 
                                  | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                     [((IData)(0x0000000bU) 
                                       + __VExpandSel_WordIdx_1)] 
                                     >> __VExpandSel_LoShift_1));
                __Vtemp_2[12U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(0x0000000dU) 
                                      + __VExpandSel_WordIdx_1)] 
                                    << __VExpandSel_HiShift_1) 
                                   & __VExpandSel_HiMask_1) 
                                  | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                     [((IData)(0x0000000cU) 
                                       + __VExpandSel_WordIdx_1)] 
                                     >> __VExpandSel_LoShift_1));
                __Vtemp_2[13U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(0x0000000eU) 
                                      + __VExpandSel_WordIdx_1)] 
                                    << __VExpandSel_HiShift_1) 
                                   & __VExpandSel_HiMask_1) 
                                  | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                     [((IData)(0x0000000dU) 
                                       + __VExpandSel_WordIdx_1)] 
                                     >> __VExpandSel_LoShift_1));
                __Vtemp_2[14U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(0x0000000fU) 
                                      + __VExpandSel_WordIdx_1)] 
                                    << __VExpandSel_HiShift_1) 
                                   & __VExpandSel_HiMask_1) 
                                  | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                     [((IData)(0x0000000eU) 
                                       + __VExpandSel_WordIdx_1)] 
                                     >> __VExpandSel_LoShift_1));
                __Vtemp_2[15U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(0x00000010U) 
                                      + __VExpandSel_WordIdx_1)] 
                                    << __VExpandSel_HiShift_1) 
                                   & __VExpandSel_HiMask_1) 
                                  | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                     [((IData)(0x0000000fU) 
                                       + __VExpandSel_WordIdx_1)] 
                                     >> __VExpandSel_LoShift_1));
                __Vtemp_2[16U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(0x00000011U) 
                                      + __VExpandSel_WordIdx_1)] 
                                    << __VExpandSel_HiShift_1) 
                                   & __VExpandSel_HiMask_1) 
                                  | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                     [((IData)(0x00000010U) 
                                       + __VExpandSel_WordIdx_1)] 
                                     >> __VExpandSel_LoShift_1));
                __Vtemp_2[17U] = (((((0x00000011U <= __VExpandSel_WordIdx_1)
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
                VL_ASSIGN_W(548, __Vtemp_2, Variane_testharness__ConstPool__CONST_h523eb417_0);
            }
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[0U] 
                = __Vtemp_2[0U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[1U] 
                = __Vtemp_2[1U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[2U] 
                = __Vtemp_2[2U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[3U] 
                = __Vtemp_2[3U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[4U] 
                = __Vtemp_2[4U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[5U] 
                = __Vtemp_2[5U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[6U] 
                = __Vtemp_2[6U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[7U] 
                = __Vtemp_2[7U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[8U] 
                = __Vtemp_2[8U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[9U] 
                = __Vtemp_2[9U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[10U] 
                = __Vtemp_2[10U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[11U] 
                = __Vtemp_2[11U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[12U] 
                = __Vtemp_2[12U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[13U] 
                = __Vtemp_2[13U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[14U] 
                = __Vtemp_2[14U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[15U] 
                = __Vtemp_2[15U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[16U] 
                = __Vtemp_2[16U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[17U] 
                = (0x0000000fU & __Vtemp_2[17U]);
            if ((8U & vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[17U])) {
                if ((0x003aU == (0x000001ffU & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[13U] 
                                                >> 0x00000014U)))) {
                    vlSelfRef.__PVT__sfence_epoch = 
                        ((IData)(1U) + vlSelfRef.__PVT__sfence_epoch);
                    __Vtask_s__39__tv = 6U;
                    __Vtask_s__39__mv = 2U;
                    __Vtask_s__39__sf = ((0U == (0x0000001fU 
                                                 & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[12U] 
                                                    >> 0x00000017U)))
                                          ? ((0U == 
                                              (0x0000001fU 
                                               & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[12U] 
                                                  >> 0x00000012U)))
                                              ? 0U : 2U)
                                          : ((0U == 
                                              (0x0000001fU 
                                               & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[12U] 
                                                  >> 0x00000012U)))
                                              ? 1U : 3U));
                    __Vtask_s__39__pp = 9U;
                    __Vtask_s__39__wu = 2U;
                    __Vtask_s__39__ad = 6U;
                    __Vtask_s__39__xa = 3U;
                    __Vtask_s__39__ts = 6U;
                    __Vtask_s__39__sw = 5U;
                    __Vtask_s__39__satp_v = 0U;
                    __Vtask_s__39__asidc = 0xffffffffU;
                    __Vtask_s__39__ppnc = 0xffffffffU;
                    __Vtask_s__39__mode = 0U;
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__39__mode, __Vtask_s__39__ppnc, __Vtask_s__39__asidc, (IData)(__Vtask_s__39__satp_v), __Vtask_s__39__sw, (IData)(__Vtask_s__39__ts), __Vtask_s__39__xa, (IData)(__Vtask_s__39__ad), __Vtask_s__39__wu, (IData)(__Vtask_s__39__pp), __Vtask_s__39__sf, (IData)(__Vtask_s__39__mv), __Vtask_s__39__tv);
                    if ((IData)(((2U == (6U & vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[0U])) 
                                 & (~ (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                       >> 0x00000017U))))) {
                        __Vtask_s__41__tv = 2U;
                        __Vtask_s__41__mv = 2U;
                        __Vtask_s__41__sf = 4U;
                        __Vtask_s__41__pp = 9U;
                        __Vtask_s__41__wu = 2U;
                        __Vtask_s__41__ad = 6U;
                        __Vtask_s__41__xa = 3U;
                        __Vtask_s__41__ts = 6U;
                        __Vtask_s__41__sw = 5U;
                        __Vtask_s__41__satp_v = 0U;
                        __Vtask_s__41__asidc = 0xffffffffU;
                        __Vtask_s__41__ppnc = 0xffffffffU;
                        __Vtask_s__41__mode = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__41__mode, __Vtask_s__41__ppnc, __Vtask_s__41__asidc, (IData)(__Vtask_s__41__satp_v), __Vtask_s__41__sw, (IData)(__Vtask_s__41__ts), __Vtask_s__41__xa, (IData)(__Vtask_s__41__ad), __Vtask_s__41__wu, (IData)(__Vtask_s__41__pp), __Vtask_s__41__sf, (IData)(__Vtask_s__41__mv), __Vtask_s__41__tv);
                    }
                }
                if ((2U & vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[0U])) {
                    __Vtask_pte_perm__43__is_fetch = 1U;
                    __Vtask_pte_perm__43__cause = 0ULL;
                    __Vtask_pte_perm__43__trapped = 0U;
                    __Vtask_pte_perm__43__r[0U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[0U];
                    __Vtask_pte_perm__43__r[1U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[1U];
                    __Vtask_pte_perm__43__r[2U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[2U];
                    __Vtask_pte_perm__43__r[3U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[3U];
                    __Vtask_pte_perm__43__r[4U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[4U];
                    __Vtask_pte_perm__43__r[5U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[5U];
                    __Vtask_pte_perm__43__r[6U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[6U];
                    __Vtask_pte_perm__43__r[7U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[7U];
                    __Vtask_pte_perm__43__r[8U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[8U];
                    __Vtask_pte_perm__43__r[9U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[9U];
                    __Vtask_pte_perm__43__r[10U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[10U];
                    __Vtask_pte_perm__43__r[11U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[11U];
                    __Vtask_pte_perm__43__r[12U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[12U];
                    __Vtask_pte_perm__43__r[13U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[13U];
                    __Vtask_pte_perm__43__r[14U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[14U];
                    __Vtask_pte_perm__43__r[15U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[15U];
                    __Vtask_pte_perm__43__r[16U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[16U];
                    __Vtask_pte_perm__43__r[17U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[17U];
                    {
                        __Vtask_pte_perm__43__va = 0;
                        __Vtask_pte_perm__43__vpn = 0;
                        __Vtask_pte_perm__43__p = 0;
                        __Vtask_pte_perm__43__pr = 0;
                        __Vtask_pte_perm__43__ld = 0U;
                        __Vtask_pte_perm__43__st = 0U;
                        __Vtask_pte_perm__43__pf = 0U;
                        if (__Vtask_pte_perm__43__is_fetch) {
                            __Vtask_pte_perm__43____VlefCond_1 
                                = (((QData)((IData)(__Vtask_pte_perm__43__r[16U])) 
                                    << 0x00000021U) 
                                   | (((QData)((IData)(__Vtask_pte_perm__43__r[15U])) 
                                       << 1U) | ((QData)((IData)(__Vtask_pte_perm__43__r[14U])) 
                                                 >> 0x0000001fU)));
                        } else {
                            __Vfunc_is_atomic__44__m 
                                = (0x000001ffU & (__Vtask_pte_perm__43__r[13U] 
                                                  >> 0x00000014U));
                            __Vfunc_is_atomic__44__Vfuncout = 0U;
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
                            __Vfunc_is_amo_rmw__47__m 
                                = __Vfunc_is_atomic__44__m;
                            __Vfunc_is_amo_rmw__47__Vfuncout = 0U;
                            __Vfunc_is_amo_rmw__47__Vfuncout 
                                = (((0x0050U <= (IData)(__Vfunc_is_amo_rmw__47__m)) 
                                    & (0x0058U >= (IData)(__Vfunc_is_amo_rmw__47__m))) 
                                   | ((0x005bU <= (IData)(__Vfunc_is_amo_rmw__47__m)) 
                                      & (0x0063U >= (IData)(__Vfunc_is_amo_rmw__47__m))));
                            __Vfunc_is_atomic__44____VlefCall_2__is_amo_rmw 
                                = __Vfunc_is_amo_rmw__47__Vfuncout;
                            __Vfunc_is_atomic__44__Vfuncout 
                                = (((IData)(__Vfunc_is_atomic__44____VlefCall_0__is_lr) 
                                    | (IData)(__Vfunc_is_atomic__44____VlefCall_1__is_sc)) 
                                   | (IData)(__Vfunc_is_atomic__44____VlefCall_2__is_amo_rmw));
                            __Vtask_pte_perm__43____VlefCall_0__is_atomic 
                                = __Vfunc_is_atomic__44__Vfuncout;
                            __Vtask_pte_perm__43____VlefCond_1 
                                = ((IData)(__Vtask_pte_perm__43____VlefCall_0__is_atomic)
                                    ? (((QData)((IData)(__Vtask_pte_perm__43__r[12U])) 
                                        << 0x0000002fU) 
                                       | (((QData)((IData)(__Vtask_pte_perm__43__r[11U])) 
                                           << 0x0000000fU) 
                                          | ((QData)((IData)(__Vtask_pte_perm__43__r[10U])) 
                                             >> 0x00000011U)))
                                    : (((QData)((IData)(__Vtask_pte_perm__43__r[6U])) 
                                        << 0x0000002fU) 
                                       | (((QData)((IData)(__Vtask_pte_perm__43__r[5U])) 
                                           << 0x0000000fU) 
                                          | ((QData)((IData)(__Vtask_pte_perm__43__r[4U])) 
                                             >> 0x00000011U))));
                        }
                        __Vtask_pte_perm__43__va = __Vtask_pte_perm__43____VlefCond_1;
                        __Vtask_pte_perm__43__vpn = 
                            (0x07ffffffU & (IData)(
                                                   (__Vtask_pte_perm__43__va 
                                                    >> 0x0cU)));
                        __Vtask_pte_perm__43__pf = 
                            ((IData)(__Vtask_pte_perm__43__trapped) 
                             & (((0x000000000000000cULL 
                                  == __Vtask_pte_perm__43__cause) 
                                 | (0x000000000000000dULL 
                                    == __Vtask_pte_perm__43__cause)) 
                                | (0x000000000000000fULL 
                                   == __Vtask_pte_perm__43__cause)));
                        if ((((IData)(__Vtask_pte_perm__43__pf) 
                              && vlSelfRef.__PVT__vpn_bad.exists(__Vtask_pte_perm__43__vpn)) 
                             & vlSelfRef.__PVT__vpn_bad
                             .at(__Vtask_pte_perm__43__vpn))) {
                            __Vtask_s__48__tv = 6U;
                            __Vtask_s__48__mv = 2U;
                            __Vtask_s__48__sf = 4U;
                            __Vtask_s__48__pp = (vlSelfRef.__PVT__vpn_w1r0
                                                 .at(__Vtask_pte_perm__43__vpn)
                                                  ? 8U
                                                  : 7U);
                            __Vtask_s__48__wu = 2U;
                            __Vtask_s__48__ad = 6U;
                            __Vtask_s__48__xa = 3U;
                            __Vtask_s__48__ts = 6U;
                            __Vtask_s__48__sw = 5U;
                            __Vtask_s__48__satp_v = 0U;
                            __Vtask_s__48__asidc = 0xffffffffU;
                            __Vtask_s__48__ppnc = 0xffffffffU;
                            __Vtask_s__48__mode = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__48__mode, __Vtask_s__48__ppnc, __Vtask_s__48__asidc, (IData)(__Vtask_s__48__satp_v), __Vtask_s__48__sw, (IData)(__Vtask_s__48__ts), __Vtask_s__48__xa, (IData)(__Vtask_s__48__ad), __Vtask_s__48__wu, (IData)(__Vtask_s__48__pp), __Vtask_s__48__sf, (IData)(__Vtask_s__48__mv), __Vtask_s__48__tv);
                            goto __Vlabel2;
                        }
                        if ((! vlSelfRef.__PVT__vpn_map.exists(__Vtask_pte_perm__43__vpn))) {
                            goto __Vlabel2;
                        }
                        VL_ASSIGN_W(120, __Vtemp_3, vlSelfRef.__PVT__vpn_map
                                    .at(__Vtask_pte_perm__43__vpn));
                        __Vtask_pte_perm__43__p = (
                                                   ((QData)((IData)(__Vtemp_3[1U])) 
                                                    << 0x00000020U) 
                                                   | (QData)((IData)(__Vtemp_3[0U])));
                        __Vfunc_is_load_mn__50__m = 
                            (0x000001ffU & (__Vtask_pte_perm__43__r[13U] 
                                            >> 0x00000014U));
                        __Vfunc_is_load_mn__50__Vfuncout = 0U;
                        __Vfunc_is_load_mn__50__Vfuncout 
                            = (((((((0x000bU == (IData)(__Vfunc_is_load_mn__50__m)) 
                                    | (0x000cU == (IData)(__Vfunc_is_load_mn__50__m))) 
                                   | (0x000dU == (IData)(__Vfunc_is_load_mn__50__m))) 
                                  | (0x000eU == (IData)(__Vfunc_is_load_mn__50__m))) 
                                 | (0x000fU == (IData)(__Vfunc_is_load_mn__50__m))) 
                                | (0x0010U == (IData)(__Vfunc_is_load_mn__50__m))) 
                               | (0x0011U == (IData)(__Vfunc_is_load_mn__50__m)));
                        __Vtask_pte_perm__43____VlefCall_2__is_load_mn 
                            = __Vfunc_is_load_mn__50__Vfuncout;
                        __Vfunc_is_fp_load__51__m = 
                            (0x000001ffU & (__Vtask_pte_perm__43__r[13U] 
                                            >> 0x00000014U));
                        __Vfunc_is_fp_load__51__Vfuncout = 0U;
                        __Vfunc_is_fp_load__51__Vfuncout 
                            = ((0x0064U == (IData)(__Vfunc_is_fp_load__51__m)) 
                               | (0x0082U == (IData)(__Vfunc_is_fp_load__51__m)));
                        __Vtask_pte_perm__43____VlefCall_3__is_fp_load 
                            = __Vfunc_is_fp_load__51__Vfuncout;
                        __Vtask_pte_perm__43__ld = 
                            ((~ (IData)(__Vtask_pte_perm__43__is_fetch)) 
                             & ((IData)(__Vtask_pte_perm__43____VlefCall_2__is_load_mn) 
                                | (IData)(__Vtask_pte_perm__43____VlefCall_3__is_fp_load)));
                        __Vfunc_is_any_store__52__m 
                            = (0x000001ffU & (__Vtask_pte_perm__43__r[13U] 
                                              >> 0x00000014U));
                        __Vfunc_is_any_store__52__Vfuncout = 0U;
                        __Vfunc_is_store_mn__53__m 
                            = __Vfunc_is_any_store__52__m;
                        __Vfunc_is_store_mn__53__Vfuncout = 0U;
                        __Vfunc_is_store_mn__53__Vfuncout 
                            = ((((0x0012U == (IData)(__Vfunc_is_store_mn__53__m)) 
                                 | (0x0013U == (IData)(__Vfunc_is_store_mn__53__m))) 
                                | (0x0014U == (IData)(__Vfunc_is_store_mn__53__m))) 
                               | (0x0015U == (IData)(__Vfunc_is_store_mn__53__m)));
                        __Vfunc_is_any_store__52____VlefCall_0__is_store_mn 
                            = __Vfunc_is_store_mn__53__Vfuncout;
                        __Vfunc_is_fp_store__54__m 
                            = __Vfunc_is_any_store__52__m;
                        __Vfunc_is_fp_store__54__Vfuncout = 0U;
                        __Vfunc_is_fp_store__54__Vfuncout 
                            = ((0x0065U == (IData)(__Vfunc_is_fp_store__54__m)) 
                               | (0x0083U == (IData)(__Vfunc_is_fp_store__54__m)));
                        __Vfunc_is_any_store__52____VlefCall_1__is_fp_store 
                            = __Vfunc_is_fp_store__54__Vfuncout;
                        __Vfunc_is_any_store__52__Vfuncout 
                            = ((IData)(__Vfunc_is_any_store__52____VlefCall_0__is_store_mn) 
                               | (IData)(__Vfunc_is_any_store__52____VlefCall_1__is_fp_store));
                        __Vtask_pte_perm__43____VlefCall_4__is_any_store 
                            = __Vfunc_is_any_store__52__Vfuncout;
                        __Vtask_pte_perm__43__st = 
                            ((~ (IData)(__Vtask_pte_perm__43__is_fetch)) 
                             & (IData)(__Vtask_pte_perm__43____VlefCall_4__is_any_store));
                        __Vtask_pte_perm__43__pr = 
                            (3U & ((1U & ((~ (IData)(__Vtask_pte_perm__43__is_fetch)) 
                                          & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                             >> 0x00000014U)))
                                    ? ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                        << 0x00000012U) 
                                       | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                          >> 0x0000000eU))
                                    : ((__Vtask_pte_perm__43__r[0U] 
                                        << 0x0000001fU) 
                                       | (__Vtask_pte_perm__43__r[0U] 
                                          >> 1U))));
                        if ((0U == (IData)(__Vtask_pte_perm__43__pr))) {
                            if ((((IData)(__Vtask_pte_perm__43__ld) 
                                  & (0x0000000000000012ULL 
                                     == (0x0000000000000012ULL 
                                         & __Vtask_pte_perm__43__p))) 
                                 & (~ (IData)(__Vtask_pte_perm__43__trapped)))) {
                                __Vtask_s__55__tv = 6U;
                                __Vtask_s__55__mv = 2U;
                                __Vtask_s__55__sf = 4U;
                                __Vtask_s__55__pp = 0U;
                                __Vtask_s__55__wu = 2U;
                                __Vtask_s__55__ad = 6U;
                                __Vtask_s__55__xa = 3U;
                                __Vtask_s__55__ts = 6U;
                                __Vtask_s__55__sw = 5U;
                                __Vtask_s__55__satp_v = 0U;
                                __Vtask_s__55__asidc = 0xffffffffU;
                                __Vtask_s__55__ppnc = 0xffffffffU;
                                __Vtask_s__55__mode = 0U;
                                VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__55__mode, __Vtask_s__55__ppnc, __Vtask_s__55__asidc, (IData)(__Vtask_s__55__satp_v), __Vtask_s__55__sw, (IData)(__Vtask_s__55__ts), __Vtask_s__55__xa, (IData)(__Vtask_s__55__ad), __Vtask_s__55__wu, (IData)(__Vtask_s__55__pp), __Vtask_s__55__sf, (IData)(__Vtask_s__55__mv), __Vtask_s__55__tv);
                            }
                            if ((((IData)(__Vtask_pte_perm__43__st) 
                                  & (0x0000000000000014ULL 
                                     == (0x0000000000000014ULL 
                                         & __Vtask_pte_perm__43__p))) 
                                 & (~ (IData)(__Vtask_pte_perm__43__trapped)))) {
                                __Vtask_s__57__tv = 6U;
                                __Vtask_s__57__mv = 2U;
                                __Vtask_s__57__sf = 4U;
                                __Vtask_s__57__pp = 1U;
                                __Vtask_s__57__wu = 2U;
                                __Vtask_s__57__ad = 6U;
                                __Vtask_s__57__xa = 3U;
                                __Vtask_s__57__ts = 6U;
                                __Vtask_s__57__sw = 5U;
                                __Vtask_s__57__satp_v = 0U;
                                __Vtask_s__57__asidc = 0xffffffffU;
                                __Vtask_s__57__ppnc = 0xffffffffU;
                                __Vtask_s__57__mode = 0U;
                                VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__57__mode, __Vtask_s__57__ppnc, __Vtask_s__57__asidc, (IData)(__Vtask_s__57__satp_v), __Vtask_s__57__sw, (IData)(__Vtask_s__57__ts), __Vtask_s__57__xa, (IData)(__Vtask_s__57__ad), __Vtask_s__57__wu, (IData)(__Vtask_s__57__pp), __Vtask_s__57__sf, (IData)(__Vtask_s__57__mv), __Vtask_s__57__tv);
                            }
                            if ((((IData)(__Vtask_pte_perm__43__is_fetch) 
                                  & (0x0000000000000018ULL 
                                     == (0x0000000000000018ULL 
                                         & __Vtask_pte_perm__43__p))) 
                                 & (~ (IData)(__Vtask_pte_perm__43__trapped)))) {
                                __Vtask_s__59__tv = 6U;
                                __Vtask_s__59__mv = 2U;
                                __Vtask_s__59__sf = 4U;
                                __Vtask_s__59__pp = 2U;
                                __Vtask_s__59__wu = 2U;
                                __Vtask_s__59__ad = 6U;
                                __Vtask_s__59__xa = 3U;
                                __Vtask_s__59__ts = 6U;
                                __Vtask_s__59__sw = 5U;
                                __Vtask_s__59__satp_v = 0U;
                                __Vtask_s__59__asidc = 0xffffffffU;
                                __Vtask_s__59__ppnc = 0xffffffffU;
                                __Vtask_s__59__mode = 0U;
                                VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__59__mode, __Vtask_s__59__ppnc, __Vtask_s__59__asidc, (IData)(__Vtask_s__59__satp_v), __Vtask_s__59__sw, (IData)(__Vtask_s__59__ts), __Vtask_s__59__xa, (IData)(__Vtask_s__59__ad), __Vtask_s__59__wu, (IData)(__Vtask_s__59__pp), __Vtask_s__59__sf, (IData)(__Vtask_s__59__mv), __Vtask_s__59__tv);
                            }
                        }
                        if (((1U == (IData)(__Vtask_pte_perm__43__pr)) 
                             & (IData)(__Vtask_pte_perm__43__ld))) {
                            if ((IData)((((0x0000000000000012ULL 
                                           == (0x0000000000000012ULL 
                                               & __Vtask_pte_perm__43__p)) 
                                          & (~ (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                                >> 0x00000015U))) 
                                         & (IData)(__Vtask_pte_perm__43__pf)))) {
                                __Vtask_s__61__tv = 6U;
                                __Vtask_s__61__mv = 2U;
                                __Vtask_s__61__sf = 4U;
                                __Vtask_s__61__pp = 3U;
                                __Vtask_s__61__wu = 2U;
                                __Vtask_s__61__ad = 6U;
                                __Vtask_s__61__xa = 3U;
                                __Vtask_s__61__ts = 6U;
                                __Vtask_s__61__sw = 5U;
                                __Vtask_s__61__satp_v = 0U;
                                __Vtask_s__61__asidc = 0xffffffffU;
                                __Vtask_s__61__ppnc = 0xffffffffU;
                                __Vtask_s__61__mode = 0U;
                                VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__61__mode, __Vtask_s__61__ppnc, __Vtask_s__61__asidc, (IData)(__Vtask_s__61__satp_v), __Vtask_s__61__sw, (IData)(__Vtask_s__61__ts), __Vtask_s__61__xa, (IData)(__Vtask_s__61__ad), __Vtask_s__61__wu, (IData)(__Vtask_s__61__pp), __Vtask_s__61__sf, (IData)(__Vtask_s__61__mv), __Vtask_s__61__tv);
                            }
                            if ((IData)((((0x0000000000000012ULL 
                                           == (0x0000000000000012ULL 
                                               & __Vtask_pte_perm__43__p)) 
                                          & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                             >> 0x00000015U)) 
                                         & (~ (IData)(__Vtask_pte_perm__43__trapped))))) {
                                __Vtask_s__63__tv = 6U;
                                __Vtask_s__63__mv = 2U;
                                __Vtask_s__63__sf = 4U;
                                __Vtask_s__63__pp = 4U;
                                __Vtask_s__63__wu = 2U;
                                __Vtask_s__63__ad = 6U;
                                __Vtask_s__63__xa = 3U;
                                __Vtask_s__63__ts = 6U;
                                __Vtask_s__63__sw = 5U;
                                __Vtask_s__63__satp_v = 0U;
                                __Vtask_s__63__asidc = 0xffffffffU;
                                __Vtask_s__63__ppnc = 0xffffffffU;
                                __Vtask_s__63__mode = 0U;
                                VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__63__mode, __Vtask_s__63__ppnc, __Vtask_s__63__asidc, (IData)(__Vtask_s__63__satp_v), __Vtask_s__63__sw, (IData)(__Vtask_s__63__ts), __Vtask_s__63__xa, (IData)(__Vtask_s__63__ad), __Vtask_s__63__wu, (IData)(__Vtask_s__63__pp), __Vtask_s__63__sf, (IData)(__Vtask_s__63__mv), __Vtask_s__63__tv);
                            }
                            if ((IData)((((8ULL == 
                                           (0x000000000000001aULL 
                                            & __Vtask_pte_perm__43__p)) 
                                          & (~ (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                                >> 0x00000016U))) 
                                         & (IData)(__Vtask_pte_perm__43__pf)))) {
                                __Vtask_s__65__tv = 6U;
                                __Vtask_s__65__mv = 2U;
                                __Vtask_s__65__sf = 4U;
                                __Vtask_s__65__pp = 5U;
                                __Vtask_s__65__wu = 2U;
                                __Vtask_s__65__ad = 6U;
                                __Vtask_s__65__xa = 3U;
                                __Vtask_s__65__ts = 6U;
                                __Vtask_s__65__sw = 5U;
                                __Vtask_s__65__satp_v = 0U;
                                __Vtask_s__65__asidc = 0xffffffffU;
                                __Vtask_s__65__ppnc = 0xffffffffU;
                                __Vtask_s__65__mode = 0U;
                                VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__65__mode, __Vtask_s__65__ppnc, __Vtask_s__65__asidc, (IData)(__Vtask_s__65__satp_v), __Vtask_s__65__sw, (IData)(__Vtask_s__65__ts), __Vtask_s__65__xa, (IData)(__Vtask_s__65__ad), __Vtask_s__65__wu, (IData)(__Vtask_s__65__pp), __Vtask_s__65__sf, (IData)(__Vtask_s__65__mv), __Vtask_s__65__tv);
                            }
                            if ((IData)((((8ULL == 
                                           (0x000000000000001aULL 
                                            & __Vtask_pte_perm__43__p)) 
                                          & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                             >> 0x00000016U)) 
                                         & (~ (IData)(__Vtask_pte_perm__43__trapped))))) {
                                __Vtask_s__67__tv = 6U;
                                __Vtask_s__67__mv = 2U;
                                __Vtask_s__67__sf = 4U;
                                __Vtask_s__67__pp = 6U;
                                __Vtask_s__67__wu = 2U;
                                __Vtask_s__67__ad = 6U;
                                __Vtask_s__67__xa = 3U;
                                __Vtask_s__67__ts = 6U;
                                __Vtask_s__67__sw = 5U;
                                __Vtask_s__67__satp_v = 0U;
                                __Vtask_s__67__asidc = 0xffffffffU;
                                __Vtask_s__67__ppnc = 0xffffffffU;
                                __Vtask_s__67__mode = 0U;
                                VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__67__mode, __Vtask_s__67__ppnc, __Vtask_s__67__asidc, (IData)(__Vtask_s__67__satp_v), __Vtask_s__67__sw, (IData)(__Vtask_s__67__ts), __Vtask_s__67__xa, (IData)(__Vtask_s__67__ad), __Vtask_s__67__wu, (IData)(__Vtask_s__67__pp), __Vtask_s__67__sf, (IData)(__Vtask_s__67__mv), __Vtask_s__67__tv);
                            }
                        }
                        __Vlabel2: ;
                    }
                }
                __Vfunc_is_mem__69__m = (0x000001ffU 
                                         & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[13U] 
                                            >> 0x00000014U));
                vlSelfRef.__VlemCall_2__is_mem = 0U;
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
                vlSelfRef.__VlemCall_2__is_mem = ((
                                                   ((IData)(__Vfunc_is_mem__69____VlefCall_0__is_any_load) 
                                                    | (IData)(__Vfunc_is_mem__69____VlefCall_1__is_any_store)) 
                                                   | (IData)(__Vfunc_is_mem__69____VlefCall_2__is_sc)) 
                                                  | (IData)(__Vfunc_is_mem__69____VlefCall_3__is_amo_rmw));
                if ((((vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[12U] 
                       >> 0x00000011U) & (IData)(vlSelfRef.__VlemCall_2__is_mem)) 
                     & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[4U] 
                        >> 0x00000010U))) {
                    __Vtask_pte_perm__79__is_fetch = 0U;
                    __Vtask_pte_perm__79__cause = 0ULL;
                    __Vtask_pte_perm__79__trapped = 0U;
                    __Vtask_pte_perm__79__r[0U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[0U];
                    __Vtask_pte_perm__79__r[1U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[1U];
                    __Vtask_pte_perm__79__r[2U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[2U];
                    __Vtask_pte_perm__79__r[3U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[3U];
                    __Vtask_pte_perm__79__r[4U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[4U];
                    __Vtask_pte_perm__79__r[5U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[5U];
                    __Vtask_pte_perm__79__r[6U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[6U];
                    __Vtask_pte_perm__79__r[7U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[7U];
                    __Vtask_pte_perm__79__r[8U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[8U];
                    __Vtask_pte_perm__79__r[9U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[9U];
                    __Vtask_pte_perm__79__r[10U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[10U];
                    __Vtask_pte_perm__79__r[11U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[11U];
                    __Vtask_pte_perm__79__r[12U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[12U];
                    __Vtask_pte_perm__79__r[13U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[13U];
                    __Vtask_pte_perm__79__r[14U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[14U];
                    __Vtask_pte_perm__79__r[15U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[15U];
                    __Vtask_pte_perm__79__r[16U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[16U];
                    __Vtask_pte_perm__79__r[17U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[17U];
                    {
                        __Vtask_pte_perm__79__va = 0;
                        __Vtask_pte_perm__79__vpn = 0;
                        __Vtask_pte_perm__79__p = 0;
                        __Vtask_pte_perm__79__pr = 0;
                        __Vtask_pte_perm__79__ld = 0U;
                        __Vtask_pte_perm__79__st = 0U;
                        __Vtask_pte_perm__79__pf = 0U;
                        if (__Vtask_pte_perm__79__is_fetch) {
                            __Vtask_pte_perm__79____VlefCond_1 
                                = (((QData)((IData)(__Vtask_pte_perm__79__r[16U])) 
                                    << 0x00000021U) 
                                   | (((QData)((IData)(__Vtask_pte_perm__79__r[15U])) 
                                       << 1U) | ((QData)((IData)(__Vtask_pte_perm__79__r[14U])) 
                                                 >> 0x0000001fU)));
                        } else {
                            __Vfunc_is_atomic__80__m 
                                = (0x000001ffU & (__Vtask_pte_perm__79__r[13U] 
                                                  >> 0x00000014U));
                            __Vfunc_is_atomic__80__Vfuncout = 0U;
                            __Vfunc_is_lr__81__m = __Vfunc_is_atomic__80__m;
                            __Vfunc_is_lr__81__Vfuncout = 0U;
                            __Vfunc_is_lr__81__Vfuncout 
                                = ((0x004eU == (IData)(__Vfunc_is_lr__81__m)) 
                                   | (0x0059U == (IData)(__Vfunc_is_lr__81__m)));
                            __Vfunc_is_atomic__80____VlefCall_0__is_lr 
                                = __Vfunc_is_lr__81__Vfuncout;
                            __Vfunc_is_sc__82__m = __Vfunc_is_atomic__80__m;
                            __Vfunc_is_sc__82__Vfuncout = 0U;
                            __Vfunc_is_sc__82__Vfuncout 
                                = ((0x004fU == (IData)(__Vfunc_is_sc__82__m)) 
                                   | (0x005aU == (IData)(__Vfunc_is_sc__82__m)));
                            __Vfunc_is_atomic__80____VlefCall_1__is_sc 
                                = __Vfunc_is_sc__82__Vfuncout;
                            __Vfunc_is_amo_rmw__83__m 
                                = __Vfunc_is_atomic__80__m;
                            __Vfunc_is_amo_rmw__83__Vfuncout = 0U;
                            __Vfunc_is_amo_rmw__83__Vfuncout 
                                = (((0x0050U <= (IData)(__Vfunc_is_amo_rmw__83__m)) 
                                    & (0x0058U >= (IData)(__Vfunc_is_amo_rmw__83__m))) 
                                   | ((0x005bU <= (IData)(__Vfunc_is_amo_rmw__83__m)) 
                                      & (0x0063U >= (IData)(__Vfunc_is_amo_rmw__83__m))));
                            __Vfunc_is_atomic__80____VlefCall_2__is_amo_rmw 
                                = __Vfunc_is_amo_rmw__83__Vfuncout;
                            __Vfunc_is_atomic__80__Vfuncout 
                                = (((IData)(__Vfunc_is_atomic__80____VlefCall_0__is_lr) 
                                    | (IData)(__Vfunc_is_atomic__80____VlefCall_1__is_sc)) 
                                   | (IData)(__Vfunc_is_atomic__80____VlefCall_2__is_amo_rmw));
                            __Vtask_pte_perm__79____VlefCall_0__is_atomic 
                                = __Vfunc_is_atomic__80__Vfuncout;
                            __Vtask_pte_perm__79____VlefCond_1 
                                = ((IData)(__Vtask_pte_perm__79____VlefCall_0__is_atomic)
                                    ? (((QData)((IData)(__Vtask_pte_perm__79__r[12U])) 
                                        << 0x0000002fU) 
                                       | (((QData)((IData)(__Vtask_pte_perm__79__r[11U])) 
                                           << 0x0000000fU) 
                                          | ((QData)((IData)(__Vtask_pte_perm__79__r[10U])) 
                                             >> 0x00000011U)))
                                    : (((QData)((IData)(__Vtask_pte_perm__79__r[6U])) 
                                        << 0x0000002fU) 
                                       | (((QData)((IData)(__Vtask_pte_perm__79__r[5U])) 
                                           << 0x0000000fU) 
                                          | ((QData)((IData)(__Vtask_pte_perm__79__r[4U])) 
                                             >> 0x00000011U))));
                        }
                        __Vtask_pte_perm__79__va = __Vtask_pte_perm__79____VlefCond_1;
                        __Vtask_pte_perm__79__vpn = 
                            (0x07ffffffU & (IData)(
                                                   (__Vtask_pte_perm__79__va 
                                                    >> 0x0cU)));
                        __Vtask_pte_perm__79__pf = 
                            ((IData)(__Vtask_pte_perm__79__trapped) 
                             & (((0x000000000000000cULL 
                                  == __Vtask_pte_perm__79__cause) 
                                 | (0x000000000000000dULL 
                                    == __Vtask_pte_perm__79__cause)) 
                                | (0x000000000000000fULL 
                                   == __Vtask_pte_perm__79__cause)));
                        if ((((IData)(__Vtask_pte_perm__79__pf) 
                              && vlSelfRef.__PVT__vpn_bad.exists(__Vtask_pte_perm__79__vpn)) 
                             & vlSelfRef.__PVT__vpn_bad
                             .at(__Vtask_pte_perm__79__vpn))) {
                            __Vtask_s__84__tv = 6U;
                            __Vtask_s__84__mv = 2U;
                            __Vtask_s__84__sf = 4U;
                            __Vtask_s__84__pp = (vlSelfRef.__PVT__vpn_w1r0
                                                 .at(__Vtask_pte_perm__79__vpn)
                                                  ? 8U
                                                  : 7U);
                            __Vtask_s__84__wu = 2U;
                            __Vtask_s__84__ad = 6U;
                            __Vtask_s__84__xa = 3U;
                            __Vtask_s__84__ts = 6U;
                            __Vtask_s__84__sw = 5U;
                            __Vtask_s__84__satp_v = 0U;
                            __Vtask_s__84__asidc = 0xffffffffU;
                            __Vtask_s__84__ppnc = 0xffffffffU;
                            __Vtask_s__84__mode = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__84__mode, __Vtask_s__84__ppnc, __Vtask_s__84__asidc, (IData)(__Vtask_s__84__satp_v), __Vtask_s__84__sw, (IData)(__Vtask_s__84__ts), __Vtask_s__84__xa, (IData)(__Vtask_s__84__ad), __Vtask_s__84__wu, (IData)(__Vtask_s__84__pp), __Vtask_s__84__sf, (IData)(__Vtask_s__84__mv), __Vtask_s__84__tv);
                            goto __Vlabel3;
                        }
                        if ((! vlSelfRef.__PVT__vpn_map.exists(__Vtask_pte_perm__79__vpn))) {
                            goto __Vlabel3;
                        }
                        VL_ASSIGN_W(120, __Vtemp_4, vlSelfRef.__PVT__vpn_map
                                    .at(__Vtask_pte_perm__79__vpn));
                        __Vtask_pte_perm__79__p = (
                                                   ((QData)((IData)(__Vtemp_4[1U])) 
                                                    << 0x00000020U) 
                                                   | (QData)((IData)(__Vtemp_4[0U])));
                        __Vfunc_is_load_mn__86__m = 
                            (0x000001ffU & (__Vtask_pte_perm__79__r[13U] 
                                            >> 0x00000014U));
                        __Vfunc_is_load_mn__86__Vfuncout = 0U;
                        __Vfunc_is_load_mn__86__Vfuncout 
                            = (((((((0x000bU == (IData)(__Vfunc_is_load_mn__86__m)) 
                                    | (0x000cU == (IData)(__Vfunc_is_load_mn__86__m))) 
                                   | (0x000dU == (IData)(__Vfunc_is_load_mn__86__m))) 
                                  | (0x000eU == (IData)(__Vfunc_is_load_mn__86__m))) 
                                 | (0x000fU == (IData)(__Vfunc_is_load_mn__86__m))) 
                                | (0x0010U == (IData)(__Vfunc_is_load_mn__86__m))) 
                               | (0x0011U == (IData)(__Vfunc_is_load_mn__86__m)));
                        __Vtask_pte_perm__79____VlefCall_2__is_load_mn 
                            = __Vfunc_is_load_mn__86__Vfuncout;
                        __Vfunc_is_fp_load__87__m = 
                            (0x000001ffU & (__Vtask_pte_perm__79__r[13U] 
                                            >> 0x00000014U));
                        __Vfunc_is_fp_load__87__Vfuncout = 0U;
                        __Vfunc_is_fp_load__87__Vfuncout 
                            = ((0x0064U == (IData)(__Vfunc_is_fp_load__87__m)) 
                               | (0x0082U == (IData)(__Vfunc_is_fp_load__87__m)));
                        __Vtask_pte_perm__79____VlefCall_3__is_fp_load 
                            = __Vfunc_is_fp_load__87__Vfuncout;
                        __Vtask_pte_perm__79__ld = 
                            ((~ (IData)(__Vtask_pte_perm__79__is_fetch)) 
                             & ((IData)(__Vtask_pte_perm__79____VlefCall_2__is_load_mn) 
                                | (IData)(__Vtask_pte_perm__79____VlefCall_3__is_fp_load)));
                        __Vfunc_is_any_store__88__m 
                            = (0x000001ffU & (__Vtask_pte_perm__79__r[13U] 
                                              >> 0x00000014U));
                        __Vfunc_is_any_store__88__Vfuncout = 0U;
                        __Vfunc_is_store_mn__89__m 
                            = __Vfunc_is_any_store__88__m;
                        __Vfunc_is_store_mn__89__Vfuncout = 0U;
                        __Vfunc_is_store_mn__89__Vfuncout 
                            = ((((0x0012U == (IData)(__Vfunc_is_store_mn__89__m)) 
                                 | (0x0013U == (IData)(__Vfunc_is_store_mn__89__m))) 
                                | (0x0014U == (IData)(__Vfunc_is_store_mn__89__m))) 
                               | (0x0015U == (IData)(__Vfunc_is_store_mn__89__m)));
                        __Vfunc_is_any_store__88____VlefCall_0__is_store_mn 
                            = __Vfunc_is_store_mn__89__Vfuncout;
                        __Vfunc_is_fp_store__90__m 
                            = __Vfunc_is_any_store__88__m;
                        __Vfunc_is_fp_store__90__Vfuncout = 0U;
                        __Vfunc_is_fp_store__90__Vfuncout 
                            = ((0x0065U == (IData)(__Vfunc_is_fp_store__90__m)) 
                               | (0x0083U == (IData)(__Vfunc_is_fp_store__90__m)));
                        __Vfunc_is_any_store__88____VlefCall_1__is_fp_store 
                            = __Vfunc_is_fp_store__90__Vfuncout;
                        __Vfunc_is_any_store__88__Vfuncout 
                            = ((IData)(__Vfunc_is_any_store__88____VlefCall_0__is_store_mn) 
                               | (IData)(__Vfunc_is_any_store__88____VlefCall_1__is_fp_store));
                        __Vtask_pte_perm__79____VlefCall_4__is_any_store 
                            = __Vfunc_is_any_store__88__Vfuncout;
                        __Vtask_pte_perm__79__st = 
                            ((~ (IData)(__Vtask_pte_perm__79__is_fetch)) 
                             & (IData)(__Vtask_pte_perm__79____VlefCall_4__is_any_store));
                        __Vtask_pte_perm__79__pr = 
                            (3U & ((1U & ((~ (IData)(__Vtask_pte_perm__79__is_fetch)) 
                                          & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                             >> 0x00000014U)))
                                    ? ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                        << 0x00000012U) 
                                       | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                          >> 0x0000000eU))
                                    : ((__Vtask_pte_perm__79__r[0U] 
                                        << 0x0000001fU) 
                                       | (__Vtask_pte_perm__79__r[0U] 
                                          >> 1U))));
                        if ((0U == (IData)(__Vtask_pte_perm__79__pr))) {
                            if ((((IData)(__Vtask_pte_perm__79__ld) 
                                  & (0x0000000000000012ULL 
                                     == (0x0000000000000012ULL 
                                         & __Vtask_pte_perm__79__p))) 
                                 & (~ (IData)(__Vtask_pte_perm__79__trapped)))) {
                                __Vtask_s__91__tv = 6U;
                                __Vtask_s__91__mv = 2U;
                                __Vtask_s__91__sf = 4U;
                                __Vtask_s__91__pp = 0U;
                                __Vtask_s__91__wu = 2U;
                                __Vtask_s__91__ad = 6U;
                                __Vtask_s__91__xa = 3U;
                                __Vtask_s__91__ts = 6U;
                                __Vtask_s__91__sw = 5U;
                                __Vtask_s__91__satp_v = 0U;
                                __Vtask_s__91__asidc = 0xffffffffU;
                                __Vtask_s__91__ppnc = 0xffffffffU;
                                __Vtask_s__91__mode = 0U;
                                VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__91__mode, __Vtask_s__91__ppnc, __Vtask_s__91__asidc, (IData)(__Vtask_s__91__satp_v), __Vtask_s__91__sw, (IData)(__Vtask_s__91__ts), __Vtask_s__91__xa, (IData)(__Vtask_s__91__ad), __Vtask_s__91__wu, (IData)(__Vtask_s__91__pp), __Vtask_s__91__sf, (IData)(__Vtask_s__91__mv), __Vtask_s__91__tv);
                            }
                            if ((((IData)(__Vtask_pte_perm__79__st) 
                                  & (0x0000000000000014ULL 
                                     == (0x0000000000000014ULL 
                                         & __Vtask_pte_perm__79__p))) 
                                 & (~ (IData)(__Vtask_pte_perm__79__trapped)))) {
                                __Vtask_s__93__tv = 6U;
                                __Vtask_s__93__mv = 2U;
                                __Vtask_s__93__sf = 4U;
                                __Vtask_s__93__pp = 1U;
                                __Vtask_s__93__wu = 2U;
                                __Vtask_s__93__ad = 6U;
                                __Vtask_s__93__xa = 3U;
                                __Vtask_s__93__ts = 6U;
                                __Vtask_s__93__sw = 5U;
                                __Vtask_s__93__satp_v = 0U;
                                __Vtask_s__93__asidc = 0xffffffffU;
                                __Vtask_s__93__ppnc = 0xffffffffU;
                                __Vtask_s__93__mode = 0U;
                                VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__93__mode, __Vtask_s__93__ppnc, __Vtask_s__93__asidc, (IData)(__Vtask_s__93__satp_v), __Vtask_s__93__sw, (IData)(__Vtask_s__93__ts), __Vtask_s__93__xa, (IData)(__Vtask_s__93__ad), __Vtask_s__93__wu, (IData)(__Vtask_s__93__pp), __Vtask_s__93__sf, (IData)(__Vtask_s__93__mv), __Vtask_s__93__tv);
                            }
                            if ((((IData)(__Vtask_pte_perm__79__is_fetch) 
                                  & (0x0000000000000018ULL 
                                     == (0x0000000000000018ULL 
                                         & __Vtask_pte_perm__79__p))) 
                                 & (~ (IData)(__Vtask_pte_perm__79__trapped)))) {
                                __Vtask_s__95__tv = 6U;
                                __Vtask_s__95__mv = 2U;
                                __Vtask_s__95__sf = 4U;
                                __Vtask_s__95__pp = 2U;
                                __Vtask_s__95__wu = 2U;
                                __Vtask_s__95__ad = 6U;
                                __Vtask_s__95__xa = 3U;
                                __Vtask_s__95__ts = 6U;
                                __Vtask_s__95__sw = 5U;
                                __Vtask_s__95__satp_v = 0U;
                                __Vtask_s__95__asidc = 0xffffffffU;
                                __Vtask_s__95__ppnc = 0xffffffffU;
                                __Vtask_s__95__mode = 0U;
                                VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__95__mode, __Vtask_s__95__ppnc, __Vtask_s__95__asidc, (IData)(__Vtask_s__95__satp_v), __Vtask_s__95__sw, (IData)(__Vtask_s__95__ts), __Vtask_s__95__xa, (IData)(__Vtask_s__95__ad), __Vtask_s__95__wu, (IData)(__Vtask_s__95__pp), __Vtask_s__95__sf, (IData)(__Vtask_s__95__mv), __Vtask_s__95__tv);
                            }
                        }
                        if (((1U == (IData)(__Vtask_pte_perm__79__pr)) 
                             & (IData)(__Vtask_pte_perm__79__ld))) {
                            if ((IData)((((0x0000000000000012ULL 
                                           == (0x0000000000000012ULL 
                                               & __Vtask_pte_perm__79__p)) 
                                          & (~ (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                                >> 0x00000015U))) 
                                         & (IData)(__Vtask_pte_perm__79__pf)))) {
                                __Vtask_s__97__tv = 6U;
                                __Vtask_s__97__mv = 2U;
                                __Vtask_s__97__sf = 4U;
                                __Vtask_s__97__pp = 3U;
                                __Vtask_s__97__wu = 2U;
                                __Vtask_s__97__ad = 6U;
                                __Vtask_s__97__xa = 3U;
                                __Vtask_s__97__ts = 6U;
                                __Vtask_s__97__sw = 5U;
                                __Vtask_s__97__satp_v = 0U;
                                __Vtask_s__97__asidc = 0xffffffffU;
                                __Vtask_s__97__ppnc = 0xffffffffU;
                                __Vtask_s__97__mode = 0U;
                                VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__97__mode, __Vtask_s__97__ppnc, __Vtask_s__97__asidc, (IData)(__Vtask_s__97__satp_v), __Vtask_s__97__sw, (IData)(__Vtask_s__97__ts), __Vtask_s__97__xa, (IData)(__Vtask_s__97__ad), __Vtask_s__97__wu, (IData)(__Vtask_s__97__pp), __Vtask_s__97__sf, (IData)(__Vtask_s__97__mv), __Vtask_s__97__tv);
                            }
                            if ((IData)((((0x0000000000000012ULL 
                                           == (0x0000000000000012ULL 
                                               & __Vtask_pte_perm__79__p)) 
                                          & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                             >> 0x00000015U)) 
                                         & (~ (IData)(__Vtask_pte_perm__79__trapped))))) {
                                __Vtask_s__99__tv = 6U;
                                __Vtask_s__99__mv = 2U;
                                __Vtask_s__99__sf = 4U;
                                __Vtask_s__99__pp = 4U;
                                __Vtask_s__99__wu = 2U;
                                __Vtask_s__99__ad = 6U;
                                __Vtask_s__99__xa = 3U;
                                __Vtask_s__99__ts = 6U;
                                __Vtask_s__99__sw = 5U;
                                __Vtask_s__99__satp_v = 0U;
                                __Vtask_s__99__asidc = 0xffffffffU;
                                __Vtask_s__99__ppnc = 0xffffffffU;
                                __Vtask_s__99__mode = 0U;
                                VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__99__mode, __Vtask_s__99__ppnc, __Vtask_s__99__asidc, (IData)(__Vtask_s__99__satp_v), __Vtask_s__99__sw, (IData)(__Vtask_s__99__ts), __Vtask_s__99__xa, (IData)(__Vtask_s__99__ad), __Vtask_s__99__wu, (IData)(__Vtask_s__99__pp), __Vtask_s__99__sf, (IData)(__Vtask_s__99__mv), __Vtask_s__99__tv);
                            }
                            if ((IData)((((8ULL == 
                                           (0x000000000000001aULL 
                                            & __Vtask_pte_perm__79__p)) 
                                          & (~ (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                                >> 0x00000016U))) 
                                         & (IData)(__Vtask_pte_perm__79__pf)))) {
                                __Vtask_s__101__tv = 6U;
                                __Vtask_s__101__mv = 2U;
                                __Vtask_s__101__sf = 4U;
                                __Vtask_s__101__pp = 5U;
                                __Vtask_s__101__wu = 2U;
                                __Vtask_s__101__ad = 6U;
                                __Vtask_s__101__xa = 3U;
                                __Vtask_s__101__ts = 6U;
                                __Vtask_s__101__sw = 5U;
                                __Vtask_s__101__satp_v = 0U;
                                __Vtask_s__101__asidc = 0xffffffffU;
                                __Vtask_s__101__ppnc = 0xffffffffU;
                                __Vtask_s__101__mode = 0U;
                                VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__101__mode, __Vtask_s__101__ppnc, __Vtask_s__101__asidc, (IData)(__Vtask_s__101__satp_v), __Vtask_s__101__sw, (IData)(__Vtask_s__101__ts), __Vtask_s__101__xa, (IData)(__Vtask_s__101__ad), __Vtask_s__101__wu, (IData)(__Vtask_s__101__pp), __Vtask_s__101__sf, (IData)(__Vtask_s__101__mv), __Vtask_s__101__tv);
                            }
                            if ((IData)((((8ULL == 
                                           (0x000000000000001aULL 
                                            & __Vtask_pte_perm__79__p)) 
                                          & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                             >> 0x00000016U)) 
                                         & (~ (IData)(__Vtask_pte_perm__79__trapped))))) {
                                __Vtask_s__103__tv = 6U;
                                __Vtask_s__103__mv = 2U;
                                __Vtask_s__103__sf = 4U;
                                __Vtask_s__103__pp = 6U;
                                __Vtask_s__103__wu = 2U;
                                __Vtask_s__103__ad = 6U;
                                __Vtask_s__103__xa = 3U;
                                __Vtask_s__103__ts = 6U;
                                __Vtask_s__103__sw = 5U;
                                __Vtask_s__103__satp_v = 0U;
                                __Vtask_s__103__asidc = 0xffffffffU;
                                __Vtask_s__103__ppnc = 0xffffffffU;
                                __Vtask_s__103__mode = 0U;
                                VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__103__mode, __Vtask_s__103__ppnc, __Vtask_s__103__asidc, (IData)(__Vtask_s__103__satp_v), __Vtask_s__103__sw, (IData)(__Vtask_s__103__ts), __Vtask_s__103__xa, (IData)(__Vtask_s__103__ad), __Vtask_s__103__wu, (IData)(__Vtask_s__103__pp), __Vtask_s__103__sf, (IData)(__Vtask_s__103__mv), __Vtask_s__103__tv);
                            }
                        }
                        __Vlabel3: ;
                    }
                }
                if (((((~ (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[4U] 
                           >> 0x00000010U)) & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[12U] 
                                               >> 0x00000011U)) 
                      & (0x01500000U == (0x1ff00000U 
                                         & vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[13U]))) 
                     && vlSelfRef.__PVT__pa2vpn.exists(
                                                       (0x00ffffffffffffffULL 
                                                        & (((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[6U])) 
                                                            << 0x0000002fU) 
                                                           | (((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[5U])) 
                                                               << 0x0000000fU) 
                                                              | ((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[4U])) 
                                                                 >> 0x00000011U))))))) {
                    vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__unnamedblk11__DOT__vpn 
                        = vlSelfRef.__PVT__pa2vpn.at(
                                                     (0x00ffffffffffffffULL 
                                                      & (((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[6U])) 
                                                          << 0x0000002fU) 
                                                         | (((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[5U])) 
                                                             << 0x0000000fU) 
                                                            | ((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[4U])) 
                                                               >> 0x00000011U)))));
                    VL_ASSIGN_W(120, __Vtemp_5, vlSelfRef.__PVT__vpn_map
                                .at(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__unnamedblk11__DOT__vpn));
                    if ((vlSelfRef.__PVT__vpn_map.exists(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__unnamedblk11__DOT__vpn) 
                         && ((((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[10U])) 
                               << 0x0000002fU) | (((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[9U])) 
                                                   << 0x0000000fU) 
                                                  | ((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[8U])) 
                                                     >> 0x00000011U))) 
                             != (((QData)((IData)(__Vtemp_5[1U])) 
                                  << 0x00000020U) | (QData)((IData)(__Vtemp_5[0U])))))) {
                        vlSelfRef.__PVT__mod_pte.atWrite(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__unnamedblk11__DOT__vpn) 
                            = (((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[10U])) 
                                << 0x0000002fU) | (
                                                   ((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[9U])) 
                                                    << 0x0000000fU) 
                                                   | ((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r[8U])) 
                                                      >> 0x00000011U)));
                        vlSelfRef.__PVT__mod_epoch.atWrite(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__unnamedblk11__DOT__vpn) 
                            = vlSelfRef.__PVT__sfence_epoch;
                    }
                }
            }
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__i 
                = ((IData)(1U) + vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk9__DOT__i);
        }
        if (((~ (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U] 
                 >> 0x00000010U)) & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U] 
                                     >> 0x00000012U))) {
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[0U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[0U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[1U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[1U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[2U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[2U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[3U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[3U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[4U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[4U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[5U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[5U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[6U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[6U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[7U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[7U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[8U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[8U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[9U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[9U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[10U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[10U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[11U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[11U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[12U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[12U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[13U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[13U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[14U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[14U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[15U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[15U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[16U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[16U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[17U] 
                = (0x0000000fU & vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U]);
            if ((IData)(((((0x43a00000U == (0x5ff00000U 
                                            & vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[13U])) 
                           & (0x00000100U == (0x00000300U 
                                              & vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U]))) 
                          & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                             >> 0x00000017U)) & (2ULL 
                                                 == 
                                                 (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U])) 
                                                   << 0x0000002fU) 
                                                  | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[20U])) 
                                                      << 0x0000000fU) 
                                                     | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[19U])) 
                                                        >> 0x00000011U))))))) {
                __Vtask_s__105__tv = 5U;
                __Vtask_s__105__mv = 2U;
                __Vtask_s__105__sf = 4U;
                __Vtask_s__105__pp = 9U;
                __Vtask_s__105__wu = 2U;
                __Vtask_s__105__ad = 6U;
                __Vtask_s__105__xa = 3U;
                __Vtask_s__105__ts = 6U;
                __Vtask_s__105__sw = 5U;
                __Vtask_s__105__satp_v = 0U;
                __Vtask_s__105__asidc = 0xffffffffU;
                __Vtask_s__105__ppnc = 0xffffffffU;
                __Vtask_s__105__mode = 0U;
                VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__105__mode, __Vtask_s__105__ppnc, __Vtask_s__105__asidc, (IData)(__Vtask_s__105__satp_v), __Vtask_s__105__sw, (IData)(__Vtask_s__105__ts), __Vtask_s__105__xa, (IData)(__Vtask_s__105__ad), __Vtask_s__105__wu, (IData)(__Vtask_s__105__pp), __Vtask_s__105__sf, (IData)(__Vtask_s__105__mv), __Vtask_s__105__tv);
            }
            __Vfunc_noncanon__107__va = (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[19U])) 
                                          << 0x0000002fU) 
                                         | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[18U])) 
                                             << 0x0000000fU) 
                                            | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U])) 
                                               >> 0x00000011U)));
            vlSelfRef.__VlemCall_3__noncanon = 0U;
            vlSelfRef.__VlemCall_3__noncanon = (1U 
                                                & (~ 
                                                   ((0x03ffffffU 
                                                     == 
                                                     (0x03ffffffU 
                                                      & (IData)(
                                                                (__Vfunc_noncanon__107__va 
                                                                 >> 0x26U)))) 
                                                    | (~ 
                                                       (0U 
                                                        != 
                                                        (0x03ffffffU 
                                                         & (IData)(
                                                                   (__Vfunc_noncanon__107__va 
                                                                    >> 0x26U))))))));
            if (((((((((1ULL == (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U])) 
                                  << 0x0000002fU) | 
                                 (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[20U])) 
                                   << 0x0000000fU) 
                                  | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[19U])) 
                                     >> 0x00000011U)))) 
                       | (5ULL == (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U])) 
                                    << 0x0000002fU) 
                                   | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[20U])) 
                                       << 0x0000000fU) 
                                      | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[19U])) 
                                         >> 0x00000011U))))) 
                      | (7ULL == (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U])) 
                                   << 0x0000002fU) 
                                  | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[20U])) 
                                      << 0x0000000fU) 
                                     | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[19U])) 
                                        >> 0x00000011U))))) 
                     | (0x000000000000000cULL == (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U])) 
                                                   << 0x0000002fU) 
                                                  | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[20U])) 
                                                      << 0x0000000fU) 
                                                     | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[19U])) 
                                                        >> 0x00000011U))))) 
                    | (0x000000000000000dULL == (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U])) 
                                                  << 0x0000002fU) 
                                                 | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[20U])) 
                                                     << 0x0000000fU) 
                                                    | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[19U])) 
                                                       >> 0x00000011U))))) 
                   | (0x000000000000000fULL == (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U])) 
                                                 << 0x0000002fU) 
                                                | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[20U])) 
                                                    << 0x0000000fU) 
                                                   | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[19U])) 
                                                      >> 0x00000011U))))) 
                  & (IData)(vlSelfRef.__VlemCall_3__noncanon)) 
                 & ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[0U] 
                     >> 1U) | vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[0U]))) {
                __Vtask_s__108__tv = 6U;
                __Vtask_s__108__mv = 2U;
                __Vtask_s__108__sf = 4U;
                __Vtask_s__108__pp = 9U;
                __Vtask_s__108__wu = 2U;
                __Vtask_s__108__ad = 6U;
                __Vtask_s__108__xa = 3U;
                __Vtask_s__108__ts = 5U;
                __Vtask_s__108__sw = 5U;
                __Vtask_s__108__satp_v = 0U;
                __Vtask_s__108__asidc = 0xffffffffU;
                __Vtask_s__108__ppnc = 0xffffffffU;
                __Vtask_s__108__mode = 0U;
                VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__108__mode, __Vtask_s__108__ppnc, __Vtask_s__108__asidc, (IData)(__Vtask_s__108__satp_v), __Vtask_s__108__sw, (IData)(__Vtask_s__108__ts), __Vtask_s__108__xa, (IData)(__Vtask_s__108__ad), __Vtask_s__108__wu, (IData)(__Vtask_s__108__pp), __Vtask_s__108__sf, (IData)(__Vtask_s__108__mv), __Vtask_s__108__tv);
                if ((((1ULL == (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U])) 
                                 << 0x0000002fU) | 
                                (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[20U])) 
                                  << 0x0000000fU) | 
                                 ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[19U])) 
                                  >> 0x00000011U)))) 
                      | (5ULL == (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U])) 
                                   << 0x0000002fU) 
                                  | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[20U])) 
                                      << 0x0000000fU) 
                                     | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[19U])) 
                                        >> 0x00000011U))))) 
                     | (7ULL == (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U])) 
                                  << 0x0000002fU) | 
                                 (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[20U])) 
                                   << 0x0000000fU) 
                                  | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[19U])) 
                                     >> 0x00000011U)))))) {
                    VL_SFORMAT_NX(vlSelfRef.__Vtask_dev_note__110__msg
                                  ,"non-canonical VA 0x%0h @pc=0x%0h -> cause %0d (Sv39: page fault %0d)",4
                                  , '#',64,(((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[19U])) 
                                             << 0x0000002fU) 
                                            | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[18U])) 
                                                << 0x0000000fU) 
                                               | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U])) 
                                                  >> 0x00000011U)))
                                  , '#',64,(((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[16U])) 
                                             << 0x00000021U) 
                                            | (((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[15U])) 
                                                << 1U) 
                                               | ((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[14U])) 
                                                  >> 0x0000001fU)))
                                  , '#',64,(((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U])) 
                                             << 0x0000002fU) 
                                            | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[20U])) 
                                                << 0x0000000fU) 
                                               | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[19U])) 
                                                  >> 0x00000011U)))
                                  , '~',32,((1ULL == 
                                             (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U])) 
                                               << 0x0000002fU) 
                                              | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[20U])) 
                                                  << 0x0000000fU) 
                                                 | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[19U])) 
                                                    >> 0x00000011U))))
                                             ? 0x0000000cU
                                             : ((5ULL 
                                                 == 
                                                 (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U])) 
                                                   << 0x0000002fU) 
                                                  | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[20U])) 
                                                      << 0x0000000fU) 
                                                     | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[19U])) 
                                                        >> 0x00000011U))))
                                                 ? 0x0000000dU
                                                 : 0x0000000fU)));
                    __Vtask_dev_note__110__d = 3U;
                    if (VL_LIKELY(((0x0aU >= (0x0000000fU 
                                              & __Vtask_dev_note__110__d))))) {
                        vlSymsp->TOP__cva6_cov_pkg.dev_cnt[(0x0000000fU 
                                                            & __Vtask_dev_note__110__d)] 
                            = ((IData)(1U) + ((0x0aU 
                                               >= (0x0000000fU 
                                                   & __Vtask_dev_note__110__d))
                                               ? vlSymsp->TOP__cva6_cov_pkg.dev_cnt
                                              [(0x0000000fU 
                                                & __Vtask_dev_note__110__d)]
                                               : 0U));
                    }
                    if (VL_UNLIKELY(((3U >= ((0x0aU 
                                              >= (0x0000000fU 
                                                  & __Vtask_dev_note__110__d))
                                              ? vlSymsp->TOP__cva6_cov_pkg.dev_cnt
                                             [(0x0000000fU 
                                               & __Vtask_dev_note__110__d)]
                                              : 0U))))) {
                        __Vtemp_8 = Variane_testharness___024unit::__Venumtab_enum_name905
                            [(0x0000000fU & __Vtask_dev_note__110__d)];
                        VL_WRITEF_NX("[CVA6_COV][DEVIATION] %s #%0d @%0t: %s\n",5, 'T',-12
                                     , 'S',&(__Vtemp_8)
                                     , '#',32,((0x0aU 
                                                >= 
                                                (0x0000000fU 
                                                 & __Vtask_dev_note__110__d))
                                                ? vlSymsp->TOP__cva6_cov_pkg.dev_cnt
                                               [(0x0000000fU 
                                                 & __Vtask_dev_note__110__d)]
                                                : 0U)
                                     , '#',64,VL_TIME_UNITED_Q(1)
                                     , 'S',&(vlSelfRef.__Vtask_dev_note__110__msg));
                    }
                }
            }
            if (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[0U] 
                  >> 1U) & (0x000000000000000cULL == 
                            (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U])) 
                              << 0x0000002fU) | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[20U])) 
                                                  << 0x0000000fU) 
                                                 | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[19U])) 
                                                    >> 0x00000011U)))))) {
                __Vtask_pte_perm__111__is_fetch = 1U;
                __Vtask_pte_perm__111__cause = (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U])) 
                                                 << 0x0000002fU) 
                                                | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[20U])) 
                                                    << 0x0000000fU) 
                                                   | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[19U])) 
                                                      >> 0x00000011U)));
                __Vtask_pte_perm__111__trapped = 1U;
                __Vtask_pte_perm__111__r[0U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[0U];
                __Vtask_pte_perm__111__r[1U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[1U];
                __Vtask_pte_perm__111__r[2U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[2U];
                __Vtask_pte_perm__111__r[3U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[3U];
                __Vtask_pte_perm__111__r[4U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[4U];
                __Vtask_pte_perm__111__r[5U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[5U];
                __Vtask_pte_perm__111__r[6U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[6U];
                __Vtask_pte_perm__111__r[7U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[7U];
                __Vtask_pte_perm__111__r[8U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[8U];
                __Vtask_pte_perm__111__r[9U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[9U];
                __Vtask_pte_perm__111__r[10U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[10U];
                __Vtask_pte_perm__111__r[11U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[11U];
                __Vtask_pte_perm__111__r[12U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[12U];
                __Vtask_pte_perm__111__r[13U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[13U];
                __Vtask_pte_perm__111__r[14U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[14U];
                __Vtask_pte_perm__111__r[15U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[15U];
                __Vtask_pte_perm__111__r[16U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[16U];
                __Vtask_pte_perm__111__r[17U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[17U];
                {
                    __Vtask_pte_perm__111__va = 0;
                    __Vtask_pte_perm__111__vpn = 0;
                    __Vtask_pte_perm__111__p = 0;
                    __Vtask_pte_perm__111__pr = 0;
                    __Vtask_pte_perm__111__ld = 0U;
                    __Vtask_pte_perm__111__st = 0U;
                    __Vtask_pte_perm__111__pf = 0U;
                    if (__Vtask_pte_perm__111__is_fetch) {
                        __Vtask_pte_perm__111____VlefCond_1 
                            = (((QData)((IData)(__Vtask_pte_perm__111__r[16U])) 
                                << 0x00000021U) | (
                                                   ((QData)((IData)(__Vtask_pte_perm__111__r[15U])) 
                                                    << 1U) 
                                                   | ((QData)((IData)(__Vtask_pte_perm__111__r[14U])) 
                                                      >> 0x0000001fU)));
                    } else {
                        __Vfunc_is_atomic__112__m = 
                            (0x000001ffU & (__Vtask_pte_perm__111__r[13U] 
                                            >> 0x00000014U));
                        __Vfunc_is_atomic__112__Vfuncout = 0U;
                        __Vfunc_is_lr__113__m = __Vfunc_is_atomic__112__m;
                        __Vfunc_is_lr__113__Vfuncout = 0U;
                        __Vfunc_is_lr__113__Vfuncout 
                            = ((0x004eU == (IData)(__Vfunc_is_lr__113__m)) 
                               | (0x0059U == (IData)(__Vfunc_is_lr__113__m)));
                        __Vfunc_is_atomic__112____VlefCall_0__is_lr 
                            = __Vfunc_is_lr__113__Vfuncout;
                        __Vfunc_is_sc__114__m = __Vfunc_is_atomic__112__m;
                        __Vfunc_is_sc__114__Vfuncout = 0U;
                        __Vfunc_is_sc__114__Vfuncout 
                            = ((0x004fU == (IData)(__Vfunc_is_sc__114__m)) 
                               | (0x005aU == (IData)(__Vfunc_is_sc__114__m)));
                        __Vfunc_is_atomic__112____VlefCall_1__is_sc 
                            = __Vfunc_is_sc__114__Vfuncout;
                        __Vfunc_is_amo_rmw__115__m 
                            = __Vfunc_is_atomic__112__m;
                        __Vfunc_is_amo_rmw__115__Vfuncout = 0U;
                        __Vfunc_is_amo_rmw__115__Vfuncout 
                            = (((0x0050U <= (IData)(__Vfunc_is_amo_rmw__115__m)) 
                                & (0x0058U >= (IData)(__Vfunc_is_amo_rmw__115__m))) 
                               | ((0x005bU <= (IData)(__Vfunc_is_amo_rmw__115__m)) 
                                  & (0x0063U >= (IData)(__Vfunc_is_amo_rmw__115__m))));
                        __Vfunc_is_atomic__112____VlefCall_2__is_amo_rmw 
                            = __Vfunc_is_amo_rmw__115__Vfuncout;
                        __Vfunc_is_atomic__112__Vfuncout 
                            = (((IData)(__Vfunc_is_atomic__112____VlefCall_0__is_lr) 
                                | (IData)(__Vfunc_is_atomic__112____VlefCall_1__is_sc)) 
                               | (IData)(__Vfunc_is_atomic__112____VlefCall_2__is_amo_rmw));
                        __Vtask_pte_perm__111____VlefCall_0__is_atomic 
                            = __Vfunc_is_atomic__112__Vfuncout;
                        __Vtask_pte_perm__111____VlefCond_1 
                            = ((IData)(__Vtask_pte_perm__111____VlefCall_0__is_atomic)
                                ? (((QData)((IData)(__Vtask_pte_perm__111__r[12U])) 
                                    << 0x0000002fU) 
                                   | (((QData)((IData)(__Vtask_pte_perm__111__r[11U])) 
                                       << 0x0000000fU) 
                                      | ((QData)((IData)(__Vtask_pte_perm__111__r[10U])) 
                                         >> 0x00000011U)))
                                : (((QData)((IData)(__Vtask_pte_perm__111__r[6U])) 
                                    << 0x0000002fU) 
                                   | (((QData)((IData)(__Vtask_pte_perm__111__r[5U])) 
                                       << 0x0000000fU) 
                                      | ((QData)((IData)(__Vtask_pte_perm__111__r[4U])) 
                                         >> 0x00000011U))));
                    }
                    __Vtask_pte_perm__111__va = __Vtask_pte_perm__111____VlefCond_1;
                    __Vtask_pte_perm__111__vpn = (0x07ffffffU 
                                                  & (IData)(
                                                            (__Vtask_pte_perm__111__va 
                                                             >> 0x0cU)));
                    __Vtask_pte_perm__111__pf = ((IData)(__Vtask_pte_perm__111__trapped) 
                                                 & (((0x000000000000000cULL 
                                                      == __Vtask_pte_perm__111__cause) 
                                                     | (0x000000000000000dULL 
                                                        == __Vtask_pte_perm__111__cause)) 
                                                    | (0x000000000000000fULL 
                                                       == __Vtask_pte_perm__111__cause)));
                    if ((((IData)(__Vtask_pte_perm__111__pf) 
                          && vlSelfRef.__PVT__vpn_bad.exists(__Vtask_pte_perm__111__vpn)) 
                         & vlSelfRef.__PVT__vpn_bad
                         .at(__Vtask_pte_perm__111__vpn))) {
                        __Vtask_s__116__tv = 6U;
                        __Vtask_s__116__mv = 2U;
                        __Vtask_s__116__sf = 4U;
                        __Vtask_s__116__pp = (vlSelfRef.__PVT__vpn_w1r0
                                              .at(__Vtask_pte_perm__111__vpn)
                                               ? 8U
                                               : 7U);
                        __Vtask_s__116__wu = 2U;
                        __Vtask_s__116__ad = 6U;
                        __Vtask_s__116__xa = 3U;
                        __Vtask_s__116__ts = 6U;
                        __Vtask_s__116__sw = 5U;
                        __Vtask_s__116__satp_v = 0U;
                        __Vtask_s__116__asidc = 0xffffffffU;
                        __Vtask_s__116__ppnc = 0xffffffffU;
                        __Vtask_s__116__mode = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__116__mode, __Vtask_s__116__ppnc, __Vtask_s__116__asidc, (IData)(__Vtask_s__116__satp_v), __Vtask_s__116__sw, (IData)(__Vtask_s__116__ts), __Vtask_s__116__xa, (IData)(__Vtask_s__116__ad), __Vtask_s__116__wu, (IData)(__Vtask_s__116__pp), __Vtask_s__116__sf, (IData)(__Vtask_s__116__mv), __Vtask_s__116__tv);
                        goto __Vlabel4;
                    }
                    if ((! vlSelfRef.__PVT__vpn_map.exists(__Vtask_pte_perm__111__vpn))) {
                        goto __Vlabel4;
                    }
                    VL_ASSIGN_W(120, __Vtemp_9, vlSelfRef.__PVT__vpn_map
                                .at(__Vtask_pte_perm__111__vpn));
                    __Vtask_pte_perm__111__p = (((QData)((IData)(__Vtemp_9[1U])) 
                                                 << 0x00000020U) 
                                                | (QData)((IData)(__Vtemp_9[0U])));
                    __Vfunc_is_load_mn__118__m = (0x000001ffU 
                                                  & (__Vtask_pte_perm__111__r[13U] 
                                                     >> 0x00000014U));
                    __Vfunc_is_load_mn__118__Vfuncout = 0U;
                    __Vfunc_is_load_mn__118__Vfuncout 
                        = (((((((0x000bU == (IData)(__Vfunc_is_load_mn__118__m)) 
                                | (0x000cU == (IData)(__Vfunc_is_load_mn__118__m))) 
                               | (0x000dU == (IData)(__Vfunc_is_load_mn__118__m))) 
                              | (0x000eU == (IData)(__Vfunc_is_load_mn__118__m))) 
                             | (0x000fU == (IData)(__Vfunc_is_load_mn__118__m))) 
                            | (0x0010U == (IData)(__Vfunc_is_load_mn__118__m))) 
                           | (0x0011U == (IData)(__Vfunc_is_load_mn__118__m)));
                    __Vtask_pte_perm__111____VlefCall_2__is_load_mn 
                        = __Vfunc_is_load_mn__118__Vfuncout;
                    __Vfunc_is_fp_load__119__m = (0x000001ffU 
                                                  & (__Vtask_pte_perm__111__r[13U] 
                                                     >> 0x00000014U));
                    __Vfunc_is_fp_load__119__Vfuncout = 0U;
                    __Vfunc_is_fp_load__119__Vfuncout 
                        = ((0x0064U == (IData)(__Vfunc_is_fp_load__119__m)) 
                           | (0x0082U == (IData)(__Vfunc_is_fp_load__119__m)));
                    __Vtask_pte_perm__111____VlefCall_3__is_fp_load 
                        = __Vfunc_is_fp_load__119__Vfuncout;
                    __Vtask_pte_perm__111__ld = ((~ (IData)(__Vtask_pte_perm__111__is_fetch)) 
                                                 & ((IData)(__Vtask_pte_perm__111____VlefCall_2__is_load_mn) 
                                                    | (IData)(__Vtask_pte_perm__111____VlefCall_3__is_fp_load)));
                    __Vfunc_is_any_store__120__m = 
                        (0x000001ffU & (__Vtask_pte_perm__111__r[13U] 
                                        >> 0x00000014U));
                    __Vfunc_is_any_store__120__Vfuncout = 0U;
                    __Vfunc_is_store_mn__121__m = __Vfunc_is_any_store__120__m;
                    __Vfunc_is_store_mn__121__Vfuncout = 0U;
                    __Vfunc_is_store_mn__121__Vfuncout 
                        = ((((0x0012U == (IData)(__Vfunc_is_store_mn__121__m)) 
                             | (0x0013U == (IData)(__Vfunc_is_store_mn__121__m))) 
                            | (0x0014U == (IData)(__Vfunc_is_store_mn__121__m))) 
                           | (0x0015U == (IData)(__Vfunc_is_store_mn__121__m)));
                    __Vfunc_is_any_store__120____VlefCall_0__is_store_mn 
                        = __Vfunc_is_store_mn__121__Vfuncout;
                    __Vfunc_is_fp_store__122__m = __Vfunc_is_any_store__120__m;
                    __Vfunc_is_fp_store__122__Vfuncout = 0U;
                    __Vfunc_is_fp_store__122__Vfuncout 
                        = ((0x0065U == (IData)(__Vfunc_is_fp_store__122__m)) 
                           | (0x0083U == (IData)(__Vfunc_is_fp_store__122__m)));
                    __Vfunc_is_any_store__120____VlefCall_1__is_fp_store 
                        = __Vfunc_is_fp_store__122__Vfuncout;
                    __Vfunc_is_any_store__120__Vfuncout 
                        = ((IData)(__Vfunc_is_any_store__120____VlefCall_0__is_store_mn) 
                           | (IData)(__Vfunc_is_any_store__120____VlefCall_1__is_fp_store));
                    __Vtask_pte_perm__111____VlefCall_4__is_any_store 
                        = __Vfunc_is_any_store__120__Vfuncout;
                    __Vtask_pte_perm__111__st = ((~ (IData)(__Vtask_pte_perm__111__is_fetch)) 
                                                 & (IData)(__Vtask_pte_perm__111____VlefCall_4__is_any_store));
                    __Vtask_pte_perm__111__pr = (3U 
                                                 & ((1U 
                                                     & ((~ (IData)(__Vtask_pte_perm__111__is_fetch)) 
                                                        & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                                           >> 0x00000014U)))
                                                     ? 
                                                    ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                                      << 0x00000012U) 
                                                     | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                                        >> 0x0000000eU))
                                                     : 
                                                    ((__Vtask_pte_perm__111__r[0U] 
                                                      << 0x0000001fU) 
                                                     | (__Vtask_pte_perm__111__r[0U] 
                                                        >> 1U))));
                    if ((0U == (IData)(__Vtask_pte_perm__111__pr))) {
                        if ((((IData)(__Vtask_pte_perm__111__ld) 
                              & (0x0000000000000012ULL 
                                 == (0x0000000000000012ULL 
                                     & __Vtask_pte_perm__111__p))) 
                             & (~ (IData)(__Vtask_pte_perm__111__trapped)))) {
                            __Vtask_s__123__tv = 6U;
                            __Vtask_s__123__mv = 2U;
                            __Vtask_s__123__sf = 4U;
                            __Vtask_s__123__pp = 0U;
                            __Vtask_s__123__wu = 2U;
                            __Vtask_s__123__ad = 6U;
                            __Vtask_s__123__xa = 3U;
                            __Vtask_s__123__ts = 6U;
                            __Vtask_s__123__sw = 5U;
                            __Vtask_s__123__satp_v = 0U;
                            __Vtask_s__123__asidc = 0xffffffffU;
                            __Vtask_s__123__ppnc = 0xffffffffU;
                            __Vtask_s__123__mode = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__123__mode, __Vtask_s__123__ppnc, __Vtask_s__123__asidc, (IData)(__Vtask_s__123__satp_v), __Vtask_s__123__sw, (IData)(__Vtask_s__123__ts), __Vtask_s__123__xa, (IData)(__Vtask_s__123__ad), __Vtask_s__123__wu, (IData)(__Vtask_s__123__pp), __Vtask_s__123__sf, (IData)(__Vtask_s__123__mv), __Vtask_s__123__tv);
                        }
                        if ((((IData)(__Vtask_pte_perm__111__st) 
                              & (0x0000000000000014ULL 
                                 == (0x0000000000000014ULL 
                                     & __Vtask_pte_perm__111__p))) 
                             & (~ (IData)(__Vtask_pte_perm__111__trapped)))) {
                            __Vtask_s__125__tv = 6U;
                            __Vtask_s__125__mv = 2U;
                            __Vtask_s__125__sf = 4U;
                            __Vtask_s__125__pp = 1U;
                            __Vtask_s__125__wu = 2U;
                            __Vtask_s__125__ad = 6U;
                            __Vtask_s__125__xa = 3U;
                            __Vtask_s__125__ts = 6U;
                            __Vtask_s__125__sw = 5U;
                            __Vtask_s__125__satp_v = 0U;
                            __Vtask_s__125__asidc = 0xffffffffU;
                            __Vtask_s__125__ppnc = 0xffffffffU;
                            __Vtask_s__125__mode = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__125__mode, __Vtask_s__125__ppnc, __Vtask_s__125__asidc, (IData)(__Vtask_s__125__satp_v), __Vtask_s__125__sw, (IData)(__Vtask_s__125__ts), __Vtask_s__125__xa, (IData)(__Vtask_s__125__ad), __Vtask_s__125__wu, (IData)(__Vtask_s__125__pp), __Vtask_s__125__sf, (IData)(__Vtask_s__125__mv), __Vtask_s__125__tv);
                        }
                        if ((((IData)(__Vtask_pte_perm__111__is_fetch) 
                              & (0x0000000000000018ULL 
                                 == (0x0000000000000018ULL 
                                     & __Vtask_pte_perm__111__p))) 
                             & (~ (IData)(__Vtask_pte_perm__111__trapped)))) {
                            __Vtask_s__127__tv = 6U;
                            __Vtask_s__127__mv = 2U;
                            __Vtask_s__127__sf = 4U;
                            __Vtask_s__127__pp = 2U;
                            __Vtask_s__127__wu = 2U;
                            __Vtask_s__127__ad = 6U;
                            __Vtask_s__127__xa = 3U;
                            __Vtask_s__127__ts = 6U;
                            __Vtask_s__127__sw = 5U;
                            __Vtask_s__127__satp_v = 0U;
                            __Vtask_s__127__asidc = 0xffffffffU;
                            __Vtask_s__127__ppnc = 0xffffffffU;
                            __Vtask_s__127__mode = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__127__mode, __Vtask_s__127__ppnc, __Vtask_s__127__asidc, (IData)(__Vtask_s__127__satp_v), __Vtask_s__127__sw, (IData)(__Vtask_s__127__ts), __Vtask_s__127__xa, (IData)(__Vtask_s__127__ad), __Vtask_s__127__wu, (IData)(__Vtask_s__127__pp), __Vtask_s__127__sf, (IData)(__Vtask_s__127__mv), __Vtask_s__127__tv);
                        }
                    }
                    if (((1U == (IData)(__Vtask_pte_perm__111__pr)) 
                         & (IData)(__Vtask_pte_perm__111__ld))) {
                        if ((IData)((((0x0000000000000012ULL 
                                       == (0x0000000000000012ULL 
                                           & __Vtask_pte_perm__111__p)) 
                                      & (~ (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                            >> 0x00000015U))) 
                                     & (IData)(__Vtask_pte_perm__111__pf)))) {
                            __Vtask_s__129__tv = 6U;
                            __Vtask_s__129__mv = 2U;
                            __Vtask_s__129__sf = 4U;
                            __Vtask_s__129__pp = 3U;
                            __Vtask_s__129__wu = 2U;
                            __Vtask_s__129__ad = 6U;
                            __Vtask_s__129__xa = 3U;
                            __Vtask_s__129__ts = 6U;
                            __Vtask_s__129__sw = 5U;
                            __Vtask_s__129__satp_v = 0U;
                            __Vtask_s__129__asidc = 0xffffffffU;
                            __Vtask_s__129__ppnc = 0xffffffffU;
                            __Vtask_s__129__mode = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__129__mode, __Vtask_s__129__ppnc, __Vtask_s__129__asidc, (IData)(__Vtask_s__129__satp_v), __Vtask_s__129__sw, (IData)(__Vtask_s__129__ts), __Vtask_s__129__xa, (IData)(__Vtask_s__129__ad), __Vtask_s__129__wu, (IData)(__Vtask_s__129__pp), __Vtask_s__129__sf, (IData)(__Vtask_s__129__mv), __Vtask_s__129__tv);
                        }
                        if ((IData)((((0x0000000000000012ULL 
                                       == (0x0000000000000012ULL 
                                           & __Vtask_pte_perm__111__p)) 
                                      & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                         >> 0x00000015U)) 
                                     & (~ (IData)(__Vtask_pte_perm__111__trapped))))) {
                            __Vtask_s__131__tv = 6U;
                            __Vtask_s__131__mv = 2U;
                            __Vtask_s__131__sf = 4U;
                            __Vtask_s__131__pp = 4U;
                            __Vtask_s__131__wu = 2U;
                            __Vtask_s__131__ad = 6U;
                            __Vtask_s__131__xa = 3U;
                            __Vtask_s__131__ts = 6U;
                            __Vtask_s__131__sw = 5U;
                            __Vtask_s__131__satp_v = 0U;
                            __Vtask_s__131__asidc = 0xffffffffU;
                            __Vtask_s__131__ppnc = 0xffffffffU;
                            __Vtask_s__131__mode = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__131__mode, __Vtask_s__131__ppnc, __Vtask_s__131__asidc, (IData)(__Vtask_s__131__satp_v), __Vtask_s__131__sw, (IData)(__Vtask_s__131__ts), __Vtask_s__131__xa, (IData)(__Vtask_s__131__ad), __Vtask_s__131__wu, (IData)(__Vtask_s__131__pp), __Vtask_s__131__sf, (IData)(__Vtask_s__131__mv), __Vtask_s__131__tv);
                        }
                        if ((IData)((((8ULL == (0x000000000000001aULL 
                                                & __Vtask_pte_perm__111__p)) 
                                      & (~ (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                            >> 0x00000016U))) 
                                     & (IData)(__Vtask_pte_perm__111__pf)))) {
                            __Vtask_s__133__tv = 6U;
                            __Vtask_s__133__mv = 2U;
                            __Vtask_s__133__sf = 4U;
                            __Vtask_s__133__pp = 5U;
                            __Vtask_s__133__wu = 2U;
                            __Vtask_s__133__ad = 6U;
                            __Vtask_s__133__xa = 3U;
                            __Vtask_s__133__ts = 6U;
                            __Vtask_s__133__sw = 5U;
                            __Vtask_s__133__satp_v = 0U;
                            __Vtask_s__133__asidc = 0xffffffffU;
                            __Vtask_s__133__ppnc = 0xffffffffU;
                            __Vtask_s__133__mode = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__133__mode, __Vtask_s__133__ppnc, __Vtask_s__133__asidc, (IData)(__Vtask_s__133__satp_v), __Vtask_s__133__sw, (IData)(__Vtask_s__133__ts), __Vtask_s__133__xa, (IData)(__Vtask_s__133__ad), __Vtask_s__133__wu, (IData)(__Vtask_s__133__pp), __Vtask_s__133__sf, (IData)(__Vtask_s__133__mv), __Vtask_s__133__tv);
                        }
                        if ((IData)((((8ULL == (0x000000000000001aULL 
                                                & __Vtask_pte_perm__111__p)) 
                                      & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                         >> 0x00000016U)) 
                                     & (~ (IData)(__Vtask_pte_perm__111__trapped))))) {
                            __Vtask_s__135__tv = 6U;
                            __Vtask_s__135__mv = 2U;
                            __Vtask_s__135__sf = 4U;
                            __Vtask_s__135__pp = 6U;
                            __Vtask_s__135__wu = 2U;
                            __Vtask_s__135__ad = 6U;
                            __Vtask_s__135__xa = 3U;
                            __Vtask_s__135__ts = 6U;
                            __Vtask_s__135__sw = 5U;
                            __Vtask_s__135__satp_v = 0U;
                            __Vtask_s__135__asidc = 0xffffffffU;
                            __Vtask_s__135__ppnc = 0xffffffffU;
                            __Vtask_s__135__mode = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__135__mode, __Vtask_s__135__ppnc, __Vtask_s__135__asidc, (IData)(__Vtask_s__135__satp_v), __Vtask_s__135__sw, (IData)(__Vtask_s__135__ts), __Vtask_s__135__xa, (IData)(__Vtask_s__135__ad), __Vtask_s__135__wu, (IData)(__Vtask_s__135__pp), __Vtask_s__135__sf, (IData)(__Vtask_s__135__mv), __Vtask_s__135__tv);
                        }
                    }
                    __Vlabel4: ;
                }
            }
            __Vfunc_is_mem__137__m = (0x000001ffU & 
                                      (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[13U] 
                                       >> 0x00000014U));
            vlSelfRef.__VlemCall_4__is_mem = 0U;
            __Vfunc_is_any_load__138__m = __Vfunc_is_mem__137__m;
            __Vfunc_is_any_load__138__Vfuncout = 0U;
            __Vfunc_is_load_mn__139__m = __Vfunc_is_any_load__138__m;
            __Vfunc_is_load_mn__139__Vfuncout = 0U;
            __Vfunc_is_load_mn__139__Vfuncout = (((
                                                   ((((0x000bU 
                                                       == (IData)(__Vfunc_is_load_mn__139__m)) 
                                                      | (0x000cU 
                                                         == (IData)(__Vfunc_is_load_mn__139__m))) 
                                                     | (0x000dU 
                                                        == (IData)(__Vfunc_is_load_mn__139__m))) 
                                                    | (0x000eU 
                                                       == (IData)(__Vfunc_is_load_mn__139__m))) 
                                                   | (0x000fU 
                                                      == (IData)(__Vfunc_is_load_mn__139__m))) 
                                                  | (0x0010U 
                                                     == (IData)(__Vfunc_is_load_mn__139__m))) 
                                                 | (0x0011U 
                                                    == (IData)(__Vfunc_is_load_mn__139__m)));
            __Vfunc_is_any_load__138____VlefCall_0__is_load_mn 
                = __Vfunc_is_load_mn__139__Vfuncout;
            __Vfunc_is_fp_load__140__m = __Vfunc_is_any_load__138__m;
            __Vfunc_is_fp_load__140__Vfuncout = 0U;
            __Vfunc_is_fp_load__140__Vfuncout = ((0x0064U 
                                                  == (IData)(__Vfunc_is_fp_load__140__m)) 
                                                 | (0x0082U 
                                                    == (IData)(__Vfunc_is_fp_load__140__m)));
            __Vfunc_is_any_load__138____VlefCall_1__is_fp_load 
                = __Vfunc_is_fp_load__140__Vfuncout;
            __Vfunc_is_lr__141__m = __Vfunc_is_any_load__138__m;
            __Vfunc_is_lr__141__Vfuncout = 0U;
            __Vfunc_is_lr__141__Vfuncout = ((0x004eU 
                                             == (IData)(__Vfunc_is_lr__141__m)) 
                                            | (0x0059U 
                                               == (IData)(__Vfunc_is_lr__141__m)));
            __Vfunc_is_any_load__138____VlefCall_2__is_lr 
                = __Vfunc_is_lr__141__Vfuncout;
            __Vfunc_is_any_load__138__Vfuncout = (((IData)(__Vfunc_is_any_load__138____VlefCall_0__is_load_mn) 
                                                   | (IData)(__Vfunc_is_any_load__138____VlefCall_1__is_fp_load)) 
                                                  | (IData)(__Vfunc_is_any_load__138____VlefCall_2__is_lr));
            __Vfunc_is_mem__137____VlefCall_0__is_any_load 
                = __Vfunc_is_any_load__138__Vfuncout;
            __Vfunc_is_any_store__142__m = __Vfunc_is_mem__137__m;
            __Vfunc_is_any_store__142__Vfuncout = 0U;
            __Vfunc_is_store_mn__143__m = __Vfunc_is_any_store__142__m;
            __Vfunc_is_store_mn__143__Vfuncout = 0U;
            __Vfunc_is_store_mn__143__Vfuncout = ((
                                                   ((0x0012U 
                                                     == (IData)(__Vfunc_is_store_mn__143__m)) 
                                                    | (0x0013U 
                                                       == (IData)(__Vfunc_is_store_mn__143__m))) 
                                                   | (0x0014U 
                                                      == (IData)(__Vfunc_is_store_mn__143__m))) 
                                                  | (0x0015U 
                                                     == (IData)(__Vfunc_is_store_mn__143__m)));
            __Vfunc_is_any_store__142____VlefCall_0__is_store_mn 
                = __Vfunc_is_store_mn__143__Vfuncout;
            __Vfunc_is_fp_store__144__m = __Vfunc_is_any_store__142__m;
            __Vfunc_is_fp_store__144__Vfuncout = 0U;
            __Vfunc_is_fp_store__144__Vfuncout = ((0x0065U 
                                                   == (IData)(__Vfunc_is_fp_store__144__m)) 
                                                  | (0x0083U 
                                                     == (IData)(__Vfunc_is_fp_store__144__m)));
            __Vfunc_is_any_store__142____VlefCall_1__is_fp_store 
                = __Vfunc_is_fp_store__144__Vfuncout;
            __Vfunc_is_any_store__142__Vfuncout = ((IData)(__Vfunc_is_any_store__142____VlefCall_0__is_store_mn) 
                                                   | (IData)(__Vfunc_is_any_store__142____VlefCall_1__is_fp_store));
            __Vfunc_is_mem__137____VlefCall_1__is_any_store 
                = __Vfunc_is_any_store__142__Vfuncout;
            __Vfunc_is_sc__145__m = __Vfunc_is_mem__137__m;
            __Vfunc_is_sc__145__Vfuncout = 0U;
            __Vfunc_is_sc__145__Vfuncout = ((0x004fU 
                                             == (IData)(__Vfunc_is_sc__145__m)) 
                                            | (0x005aU 
                                               == (IData)(__Vfunc_is_sc__145__m)));
            __Vfunc_is_mem__137____VlefCall_2__is_sc 
                = __Vfunc_is_sc__145__Vfuncout;
            __Vfunc_is_amo_rmw__146__m = __Vfunc_is_mem__137__m;
            __Vfunc_is_amo_rmw__146__Vfuncout = 0U;
            __Vfunc_is_amo_rmw__146__Vfuncout = (((0x0050U 
                                                   <= (IData)(__Vfunc_is_amo_rmw__146__m)) 
                                                  & (0x0058U 
                                                     >= (IData)(__Vfunc_is_amo_rmw__146__m))) 
                                                 | ((0x005bU 
                                                     <= (IData)(__Vfunc_is_amo_rmw__146__m)) 
                                                    & (0x0063U 
                                                       >= (IData)(__Vfunc_is_amo_rmw__146__m))));
            __Vfunc_is_mem__137____VlefCall_3__is_amo_rmw 
                = __Vfunc_is_amo_rmw__146__Vfuncout;
            vlSelfRef.__VlemCall_4__is_mem = ((((IData)(__Vfunc_is_mem__137____VlefCall_0__is_any_load) 
                                                | (IData)(__Vfunc_is_mem__137____VlefCall_1__is_any_store)) 
                                               | (IData)(__Vfunc_is_mem__137____VlefCall_2__is_sc)) 
                                              | (IData)(__Vfunc_is_mem__137____VlefCall_3__is_amo_rmw));
            if (((((vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[12U] 
                    >> 0x00000011U) & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[13U] 
                                       >> 0x0000001eU)) 
                  & (IData)(vlSelfRef.__VlemCall_4__is_mem)) 
                 & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[4U] 
                    >> 0x00000010U))) {
                __Vtask_pte_perm__147__is_fetch = 0U;
                __Vtask_pte_perm__147__cause = (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U])) 
                                                 << 0x0000002fU) 
                                                | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[20U])) 
                                                    << 0x0000000fU) 
                                                   | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[19U])) 
                                                      >> 0x00000011U)));
                __Vtask_pte_perm__147__trapped = 1U;
                __Vtask_pte_perm__147__r[0U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[0U];
                __Vtask_pte_perm__147__r[1U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[1U];
                __Vtask_pte_perm__147__r[2U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[2U];
                __Vtask_pte_perm__147__r[3U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[3U];
                __Vtask_pte_perm__147__r[4U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[4U];
                __Vtask_pte_perm__147__r[5U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[5U];
                __Vtask_pte_perm__147__r[6U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[6U];
                __Vtask_pte_perm__147__r[7U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[7U];
                __Vtask_pte_perm__147__r[8U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[8U];
                __Vtask_pte_perm__147__r[9U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[9U];
                __Vtask_pte_perm__147__r[10U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[10U];
                __Vtask_pte_perm__147__r[11U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[11U];
                __Vtask_pte_perm__147__r[12U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[12U];
                __Vtask_pte_perm__147__r[13U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[13U];
                __Vtask_pte_perm__147__r[14U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[14U];
                __Vtask_pte_perm__147__r[15U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[15U];
                __Vtask_pte_perm__147__r[16U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[16U];
                __Vtask_pte_perm__147__r[17U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk12__DOT__r[17U];
                {
                    __Vtask_pte_perm__147__va = 0;
                    __Vtask_pte_perm__147__vpn = 0;
                    __Vtask_pte_perm__147__p = 0;
                    __Vtask_pte_perm__147__pr = 0;
                    __Vtask_pte_perm__147__ld = 0U;
                    __Vtask_pte_perm__147__st = 0U;
                    __Vtask_pte_perm__147__pf = 0U;
                    if (__Vtask_pte_perm__147__is_fetch) {
                        __Vtask_pte_perm__147____VlefCond_1 
                            = (((QData)((IData)(__Vtask_pte_perm__147__r[16U])) 
                                << 0x00000021U) | (
                                                   ((QData)((IData)(__Vtask_pte_perm__147__r[15U])) 
                                                    << 1U) 
                                                   | ((QData)((IData)(__Vtask_pte_perm__147__r[14U])) 
                                                      >> 0x0000001fU)));
                    } else {
                        __Vfunc_is_atomic__148__m = 
                            (0x000001ffU & (__Vtask_pte_perm__147__r[13U] 
                                            >> 0x00000014U));
                        __Vfunc_is_atomic__148__Vfuncout = 0U;
                        __Vfunc_is_lr__149__m = __Vfunc_is_atomic__148__m;
                        __Vfunc_is_lr__149__Vfuncout = 0U;
                        __Vfunc_is_lr__149__Vfuncout 
                            = ((0x004eU == (IData)(__Vfunc_is_lr__149__m)) 
                               | (0x0059U == (IData)(__Vfunc_is_lr__149__m)));
                        __Vfunc_is_atomic__148____VlefCall_0__is_lr 
                            = __Vfunc_is_lr__149__Vfuncout;
                        __Vfunc_is_sc__150__m = __Vfunc_is_atomic__148__m;
                        __Vfunc_is_sc__150__Vfuncout = 0U;
                        __Vfunc_is_sc__150__Vfuncout 
                            = ((0x004fU == (IData)(__Vfunc_is_sc__150__m)) 
                               | (0x005aU == (IData)(__Vfunc_is_sc__150__m)));
                        __Vfunc_is_atomic__148____VlefCall_1__is_sc 
                            = __Vfunc_is_sc__150__Vfuncout;
                        __Vfunc_is_amo_rmw__151__m 
                            = __Vfunc_is_atomic__148__m;
                        __Vfunc_is_amo_rmw__151__Vfuncout = 0U;
                        __Vfunc_is_amo_rmw__151__Vfuncout 
                            = (((0x0050U <= (IData)(__Vfunc_is_amo_rmw__151__m)) 
                                & (0x0058U >= (IData)(__Vfunc_is_amo_rmw__151__m))) 
                               | ((0x005bU <= (IData)(__Vfunc_is_amo_rmw__151__m)) 
                                  & (0x0063U >= (IData)(__Vfunc_is_amo_rmw__151__m))));
                        __Vfunc_is_atomic__148____VlefCall_2__is_amo_rmw 
                            = __Vfunc_is_amo_rmw__151__Vfuncout;
                        __Vfunc_is_atomic__148__Vfuncout 
                            = (((IData)(__Vfunc_is_atomic__148____VlefCall_0__is_lr) 
                                | (IData)(__Vfunc_is_atomic__148____VlefCall_1__is_sc)) 
                               | (IData)(__Vfunc_is_atomic__148____VlefCall_2__is_amo_rmw));
                        __Vtask_pte_perm__147____VlefCall_0__is_atomic 
                            = __Vfunc_is_atomic__148__Vfuncout;
                        __Vtask_pte_perm__147____VlefCond_1 
                            = ((IData)(__Vtask_pte_perm__147____VlefCall_0__is_atomic)
                                ? (((QData)((IData)(__Vtask_pte_perm__147__r[12U])) 
                                    << 0x0000002fU) 
                                   | (((QData)((IData)(__Vtask_pte_perm__147__r[11U])) 
                                       << 0x0000000fU) 
                                      | ((QData)((IData)(__Vtask_pte_perm__147__r[10U])) 
                                         >> 0x00000011U)))
                                : (((QData)((IData)(__Vtask_pte_perm__147__r[6U])) 
                                    << 0x0000002fU) 
                                   | (((QData)((IData)(__Vtask_pte_perm__147__r[5U])) 
                                       << 0x0000000fU) 
                                      | ((QData)((IData)(__Vtask_pte_perm__147__r[4U])) 
                                         >> 0x00000011U))));
                    }
                    __Vtask_pte_perm__147__va = __Vtask_pte_perm__147____VlefCond_1;
                    __Vtask_pte_perm__147__vpn = (0x07ffffffU 
                                                  & (IData)(
                                                            (__Vtask_pte_perm__147__va 
                                                             >> 0x0cU)));
                    __Vtask_pte_perm__147__pf = ((IData)(__Vtask_pte_perm__147__trapped) 
                                                 & (((0x000000000000000cULL 
                                                      == __Vtask_pte_perm__147__cause) 
                                                     | (0x000000000000000dULL 
                                                        == __Vtask_pte_perm__147__cause)) 
                                                    | (0x000000000000000fULL 
                                                       == __Vtask_pte_perm__147__cause)));
                    if ((((IData)(__Vtask_pte_perm__147__pf) 
                          && vlSelfRef.__PVT__vpn_bad.exists(__Vtask_pte_perm__147__vpn)) 
                         & vlSelfRef.__PVT__vpn_bad
                         .at(__Vtask_pte_perm__147__vpn))) {
                        __Vtask_s__152__tv = 6U;
                        __Vtask_s__152__mv = 2U;
                        __Vtask_s__152__sf = 4U;
                        __Vtask_s__152__pp = (vlSelfRef.__PVT__vpn_w1r0
                                              .at(__Vtask_pte_perm__147__vpn)
                                               ? 8U
                                               : 7U);
                        __Vtask_s__152__wu = 2U;
                        __Vtask_s__152__ad = 6U;
                        __Vtask_s__152__xa = 3U;
                        __Vtask_s__152__ts = 6U;
                        __Vtask_s__152__sw = 5U;
                        __Vtask_s__152__satp_v = 0U;
                        __Vtask_s__152__asidc = 0xffffffffU;
                        __Vtask_s__152__ppnc = 0xffffffffU;
                        __Vtask_s__152__mode = 0U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__152__mode, __Vtask_s__152__ppnc, __Vtask_s__152__asidc, (IData)(__Vtask_s__152__satp_v), __Vtask_s__152__sw, (IData)(__Vtask_s__152__ts), __Vtask_s__152__xa, (IData)(__Vtask_s__152__ad), __Vtask_s__152__wu, (IData)(__Vtask_s__152__pp), __Vtask_s__152__sf, (IData)(__Vtask_s__152__mv), __Vtask_s__152__tv);
                        goto __Vlabel5;
                    }
                    if ((! vlSelfRef.__PVT__vpn_map.exists(__Vtask_pte_perm__147__vpn))) {
                        goto __Vlabel5;
                    }
                    VL_ASSIGN_W(120, __Vtemp_10, vlSelfRef.__PVT__vpn_map
                                .at(__Vtask_pte_perm__147__vpn));
                    __Vtask_pte_perm__147__p = (((QData)((IData)(__Vtemp_10[1U])) 
                                                 << 0x00000020U) 
                                                | (QData)((IData)(__Vtemp_10[0U])));
                    __Vfunc_is_load_mn__154__m = (0x000001ffU 
                                                  & (__Vtask_pte_perm__147__r[13U] 
                                                     >> 0x00000014U));
                    __Vfunc_is_load_mn__154__Vfuncout = 0U;
                    __Vfunc_is_load_mn__154__Vfuncout 
                        = (((((((0x000bU == (IData)(__Vfunc_is_load_mn__154__m)) 
                                | (0x000cU == (IData)(__Vfunc_is_load_mn__154__m))) 
                               | (0x000dU == (IData)(__Vfunc_is_load_mn__154__m))) 
                              | (0x000eU == (IData)(__Vfunc_is_load_mn__154__m))) 
                             | (0x000fU == (IData)(__Vfunc_is_load_mn__154__m))) 
                            | (0x0010U == (IData)(__Vfunc_is_load_mn__154__m))) 
                           | (0x0011U == (IData)(__Vfunc_is_load_mn__154__m)));
                    __Vtask_pte_perm__147____VlefCall_2__is_load_mn 
                        = __Vfunc_is_load_mn__154__Vfuncout;
                    __Vfunc_is_fp_load__155__m = (0x000001ffU 
                                                  & (__Vtask_pte_perm__147__r[13U] 
                                                     >> 0x00000014U));
                    __Vfunc_is_fp_load__155__Vfuncout = 0U;
                    __Vfunc_is_fp_load__155__Vfuncout 
                        = ((0x0064U == (IData)(__Vfunc_is_fp_load__155__m)) 
                           | (0x0082U == (IData)(__Vfunc_is_fp_load__155__m)));
                    __Vtask_pte_perm__147____VlefCall_3__is_fp_load 
                        = __Vfunc_is_fp_load__155__Vfuncout;
                    __Vtask_pte_perm__147__ld = ((~ (IData)(__Vtask_pte_perm__147__is_fetch)) 
                                                 & ((IData)(__Vtask_pte_perm__147____VlefCall_2__is_load_mn) 
                                                    | (IData)(__Vtask_pte_perm__147____VlefCall_3__is_fp_load)));
                    __Vfunc_is_any_store__156__m = 
                        (0x000001ffU & (__Vtask_pte_perm__147__r[13U] 
                                        >> 0x00000014U));
                    __Vfunc_is_any_store__156__Vfuncout = 0U;
                    __Vfunc_is_store_mn__157__m = __Vfunc_is_any_store__156__m;
                    __Vfunc_is_store_mn__157__Vfuncout = 0U;
                    __Vfunc_is_store_mn__157__Vfuncout 
                        = ((((0x0012U == (IData)(__Vfunc_is_store_mn__157__m)) 
                             | (0x0013U == (IData)(__Vfunc_is_store_mn__157__m))) 
                            | (0x0014U == (IData)(__Vfunc_is_store_mn__157__m))) 
                           | (0x0015U == (IData)(__Vfunc_is_store_mn__157__m)));
                    __Vfunc_is_any_store__156____VlefCall_0__is_store_mn 
                        = __Vfunc_is_store_mn__157__Vfuncout;
                    __Vfunc_is_fp_store__158__m = __Vfunc_is_any_store__156__m;
                    __Vfunc_is_fp_store__158__Vfuncout = 0U;
                    __Vfunc_is_fp_store__158__Vfuncout 
                        = ((0x0065U == (IData)(__Vfunc_is_fp_store__158__m)) 
                           | (0x0083U == (IData)(__Vfunc_is_fp_store__158__m)));
                    __Vfunc_is_any_store__156____VlefCall_1__is_fp_store 
                        = __Vfunc_is_fp_store__158__Vfuncout;
                    __Vfunc_is_any_store__156__Vfuncout 
                        = ((IData)(__Vfunc_is_any_store__156____VlefCall_0__is_store_mn) 
                           | (IData)(__Vfunc_is_any_store__156____VlefCall_1__is_fp_store));
                    __Vtask_pte_perm__147____VlefCall_4__is_any_store 
                        = __Vfunc_is_any_store__156__Vfuncout;
                    __Vtask_pte_perm__147__st = ((~ (IData)(__Vtask_pte_perm__147__is_fetch)) 
                                                 & (IData)(__Vtask_pte_perm__147____VlefCall_4__is_any_store));
                    __Vtask_pte_perm__147__pr = (3U 
                                                 & ((1U 
                                                     & ((~ (IData)(__Vtask_pte_perm__147__is_fetch)) 
                                                        & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                                           >> 0x00000014U)))
                                                     ? 
                                                    ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                                      << 0x00000012U) 
                                                     | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                                        >> 0x0000000eU))
                                                     : 
                                                    ((__Vtask_pte_perm__147__r[0U] 
                                                      << 0x0000001fU) 
                                                     | (__Vtask_pte_perm__147__r[0U] 
                                                        >> 1U))));
                    if ((0U == (IData)(__Vtask_pte_perm__147__pr))) {
                        if ((((IData)(__Vtask_pte_perm__147__ld) 
                              & (0x0000000000000012ULL 
                                 == (0x0000000000000012ULL 
                                     & __Vtask_pte_perm__147__p))) 
                             & (~ (IData)(__Vtask_pte_perm__147__trapped)))) {
                            __Vtask_s__159__tv = 6U;
                            __Vtask_s__159__mv = 2U;
                            __Vtask_s__159__sf = 4U;
                            __Vtask_s__159__pp = 0U;
                            __Vtask_s__159__wu = 2U;
                            __Vtask_s__159__ad = 6U;
                            __Vtask_s__159__xa = 3U;
                            __Vtask_s__159__ts = 6U;
                            __Vtask_s__159__sw = 5U;
                            __Vtask_s__159__satp_v = 0U;
                            __Vtask_s__159__asidc = 0xffffffffU;
                            __Vtask_s__159__ppnc = 0xffffffffU;
                            __Vtask_s__159__mode = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__159__mode, __Vtask_s__159__ppnc, __Vtask_s__159__asidc, (IData)(__Vtask_s__159__satp_v), __Vtask_s__159__sw, (IData)(__Vtask_s__159__ts), __Vtask_s__159__xa, (IData)(__Vtask_s__159__ad), __Vtask_s__159__wu, (IData)(__Vtask_s__159__pp), __Vtask_s__159__sf, (IData)(__Vtask_s__159__mv), __Vtask_s__159__tv);
                        }
                        if ((((IData)(__Vtask_pte_perm__147__st) 
                              & (0x0000000000000014ULL 
                                 == (0x0000000000000014ULL 
                                     & __Vtask_pte_perm__147__p))) 
                             & (~ (IData)(__Vtask_pte_perm__147__trapped)))) {
                            __Vtask_s__161__tv = 6U;
                            __Vtask_s__161__mv = 2U;
                            __Vtask_s__161__sf = 4U;
                            __Vtask_s__161__pp = 1U;
                            __Vtask_s__161__wu = 2U;
                            __Vtask_s__161__ad = 6U;
                            __Vtask_s__161__xa = 3U;
                            __Vtask_s__161__ts = 6U;
                            __Vtask_s__161__sw = 5U;
                            __Vtask_s__161__satp_v = 0U;
                            __Vtask_s__161__asidc = 0xffffffffU;
                            __Vtask_s__161__ppnc = 0xffffffffU;
                            __Vtask_s__161__mode = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__161__mode, __Vtask_s__161__ppnc, __Vtask_s__161__asidc, (IData)(__Vtask_s__161__satp_v), __Vtask_s__161__sw, (IData)(__Vtask_s__161__ts), __Vtask_s__161__xa, (IData)(__Vtask_s__161__ad), __Vtask_s__161__wu, (IData)(__Vtask_s__161__pp), __Vtask_s__161__sf, (IData)(__Vtask_s__161__mv), __Vtask_s__161__tv);
                        }
                        if ((((IData)(__Vtask_pte_perm__147__is_fetch) 
                              & (0x0000000000000018ULL 
                                 == (0x0000000000000018ULL 
                                     & __Vtask_pte_perm__147__p))) 
                             & (~ (IData)(__Vtask_pte_perm__147__trapped)))) {
                            __Vtask_s__163__tv = 6U;
                            __Vtask_s__163__mv = 2U;
                            __Vtask_s__163__sf = 4U;
                            __Vtask_s__163__pp = 2U;
                            __Vtask_s__163__wu = 2U;
                            __Vtask_s__163__ad = 6U;
                            __Vtask_s__163__xa = 3U;
                            __Vtask_s__163__ts = 6U;
                            __Vtask_s__163__sw = 5U;
                            __Vtask_s__163__satp_v = 0U;
                            __Vtask_s__163__asidc = 0xffffffffU;
                            __Vtask_s__163__ppnc = 0xffffffffU;
                            __Vtask_s__163__mode = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__163__mode, __Vtask_s__163__ppnc, __Vtask_s__163__asidc, (IData)(__Vtask_s__163__satp_v), __Vtask_s__163__sw, (IData)(__Vtask_s__163__ts), __Vtask_s__163__xa, (IData)(__Vtask_s__163__ad), __Vtask_s__163__wu, (IData)(__Vtask_s__163__pp), __Vtask_s__163__sf, (IData)(__Vtask_s__163__mv), __Vtask_s__163__tv);
                        }
                    }
                    if (((1U == (IData)(__Vtask_pte_perm__147__pr)) 
                         & (IData)(__Vtask_pte_perm__147__ld))) {
                        if ((IData)((((0x0000000000000012ULL 
                                       == (0x0000000000000012ULL 
                                           & __Vtask_pte_perm__147__p)) 
                                      & (~ (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                            >> 0x00000015U))) 
                                     & (IData)(__Vtask_pte_perm__147__pf)))) {
                            __Vtask_s__165__tv = 6U;
                            __Vtask_s__165__mv = 2U;
                            __Vtask_s__165__sf = 4U;
                            __Vtask_s__165__pp = 3U;
                            __Vtask_s__165__wu = 2U;
                            __Vtask_s__165__ad = 6U;
                            __Vtask_s__165__xa = 3U;
                            __Vtask_s__165__ts = 6U;
                            __Vtask_s__165__sw = 5U;
                            __Vtask_s__165__satp_v = 0U;
                            __Vtask_s__165__asidc = 0xffffffffU;
                            __Vtask_s__165__ppnc = 0xffffffffU;
                            __Vtask_s__165__mode = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__165__mode, __Vtask_s__165__ppnc, __Vtask_s__165__asidc, (IData)(__Vtask_s__165__satp_v), __Vtask_s__165__sw, (IData)(__Vtask_s__165__ts), __Vtask_s__165__xa, (IData)(__Vtask_s__165__ad), __Vtask_s__165__wu, (IData)(__Vtask_s__165__pp), __Vtask_s__165__sf, (IData)(__Vtask_s__165__mv), __Vtask_s__165__tv);
                        }
                        if ((IData)((((0x0000000000000012ULL 
                                       == (0x0000000000000012ULL 
                                           & __Vtask_pte_perm__147__p)) 
                                      & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                         >> 0x00000015U)) 
                                     & (~ (IData)(__Vtask_pte_perm__147__trapped))))) {
                            __Vtask_s__167__tv = 6U;
                            __Vtask_s__167__mv = 2U;
                            __Vtask_s__167__sf = 4U;
                            __Vtask_s__167__pp = 4U;
                            __Vtask_s__167__wu = 2U;
                            __Vtask_s__167__ad = 6U;
                            __Vtask_s__167__xa = 3U;
                            __Vtask_s__167__ts = 6U;
                            __Vtask_s__167__sw = 5U;
                            __Vtask_s__167__satp_v = 0U;
                            __Vtask_s__167__asidc = 0xffffffffU;
                            __Vtask_s__167__ppnc = 0xffffffffU;
                            __Vtask_s__167__mode = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__167__mode, __Vtask_s__167__ppnc, __Vtask_s__167__asidc, (IData)(__Vtask_s__167__satp_v), __Vtask_s__167__sw, (IData)(__Vtask_s__167__ts), __Vtask_s__167__xa, (IData)(__Vtask_s__167__ad), __Vtask_s__167__wu, (IData)(__Vtask_s__167__pp), __Vtask_s__167__sf, (IData)(__Vtask_s__167__mv), __Vtask_s__167__tv);
                        }
                        if ((IData)((((8ULL == (0x000000000000001aULL 
                                                & __Vtask_pte_perm__147__p)) 
                                      & (~ (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                            >> 0x00000016U))) 
                                     & (IData)(__Vtask_pte_perm__147__pf)))) {
                            __Vtask_s__169__tv = 6U;
                            __Vtask_s__169__mv = 2U;
                            __Vtask_s__169__sf = 4U;
                            __Vtask_s__169__pp = 5U;
                            __Vtask_s__169__wu = 2U;
                            __Vtask_s__169__ad = 6U;
                            __Vtask_s__169__xa = 3U;
                            __Vtask_s__169__ts = 6U;
                            __Vtask_s__169__sw = 5U;
                            __Vtask_s__169__satp_v = 0U;
                            __Vtask_s__169__asidc = 0xffffffffU;
                            __Vtask_s__169__ppnc = 0xffffffffU;
                            __Vtask_s__169__mode = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__169__mode, __Vtask_s__169__ppnc, __Vtask_s__169__asidc, (IData)(__Vtask_s__169__satp_v), __Vtask_s__169__sw, (IData)(__Vtask_s__169__ts), __Vtask_s__169__xa, (IData)(__Vtask_s__169__ad), __Vtask_s__169__wu, (IData)(__Vtask_s__169__pp), __Vtask_s__169__sf, (IData)(__Vtask_s__169__mv), __Vtask_s__169__tv);
                        }
                        if ((IData)((((8ULL == (0x000000000000001aULL 
                                                & __Vtask_pte_perm__147__p)) 
                                      & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                         >> 0x00000016U)) 
                                     & (~ (IData)(__Vtask_pte_perm__147__trapped))))) {
                            __Vtask_s__171__tv = 6U;
                            __Vtask_s__171__mv = 2U;
                            __Vtask_s__171__sf = 4U;
                            __Vtask_s__171__pp = 6U;
                            __Vtask_s__171__wu = 2U;
                            __Vtask_s__171__ad = 6U;
                            __Vtask_s__171__xa = 3U;
                            __Vtask_s__171__ts = 6U;
                            __Vtask_s__171__sw = 5U;
                            __Vtask_s__171__satp_v = 0U;
                            __Vtask_s__171__asidc = 0xffffffffU;
                            __Vtask_s__171__ppnc = 0xffffffffU;
                            __Vtask_s__171__mode = 0U;
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_sv39_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/sv39_cov.sv", 130)->__VnoInFunc_sample(vlSymsp, __Vtask_s__171__mode, __Vtask_s__171__ppnc, __Vtask_s__171__asidc, (IData)(__Vtask_s__171__satp_v), __Vtask_s__171__sw, (IData)(__Vtask_s__171__ts), __Vtask_s__171__xa, (IData)(__Vtask_s__171__ad), __Vtask_s__171__wu, (IData)(__Vtask_s__171__pp), __Vtask_s__171__sf, (IData)(__Vtask_s__171__mv), __Vtask_s__171__tv);
                        }
                    }
                    __Vlabel5: ;
                }
            }
        }
    } else {
        vlSelfRef.__PVT__vpn_map.clear();
        vlSelfRef.__PVT__vpn_bad.clear();
        vlSelfRef.__PVT__vpn_w1r0.clear();
        vlSelfRef.__PVT__ad_fault.clear();
        vlSelfRef.__PVT__pa2vpn.clear();
        vlSelfRef.__PVT__mod_pte.clear();
        vlSelfRef.__PVT__mod_epoch.clear();
        vlSelfRef.__PVT__sfence_epoch = 0U;
        vlSelfRef.__PVT__first_cycle = 1U;
        vlSelfRef.__PVT__sw_pend = 0U;
        vlSelfRef.__PVT__pend_mis_v = 0U;
        vlSelfRef.__PVT__pend_ad_v = 0U;
        vlSelfRef.__PVT__pend_bad_v = 0U;
        vlSelfRef.__PVT__ptw_wrote = 0U;
    }
}
