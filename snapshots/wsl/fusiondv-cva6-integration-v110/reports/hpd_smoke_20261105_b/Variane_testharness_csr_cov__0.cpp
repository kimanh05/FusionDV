// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

extern const VlWide<10>/*319:0*/ Variane_testharness__ConstPool__CONST_hd7b6eff2_0;
extern const VlWide<18>/*575:0*/ Variane_testharness__ConstPool__CONST_h523eb417_0;

void Variane_testharness_csr_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_csr_cov__0(Variane_testharness_csr_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_csr_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_csr_cov__0\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    SData/*11:0*/ __Vfunc_csr_class__1__a;
    __Vfunc_csr_class__1__a = 0;
    SData/*11:0*/ __Vfunc_csr_class__3__a;
    __Vfunc_csr_class__3__a = 0;
    CData/*3:0*/ __Vtask_s_field__5__f;
    __Vtask_s_field__5__f = 0;
    CData/*1:0*/ __Vtask_s_field__5__v;
    __Vtask_s_field__5__v = 0;
    CData/*2:0*/ __Vtask_s_field__5__d;
    __Vtask_s_field__5__d = 0;
    VlWide<10>/*293:0*/ __Vtask_s_field__5__z;
    VL_ZERO_W(294, __Vtask_s_field__5__z);
    CData/*3:0*/ __Vtask_s_field__7__f;
    __Vtask_s_field__7__f = 0;
    CData/*1:0*/ __Vtask_s_field__7__v;
    __Vtask_s_field__7__v = 0;
    CData/*2:0*/ __Vtask_s_field__7__d;
    __Vtask_s_field__7__d = 0;
    VlWide<10>/*293:0*/ __Vtask_s_field__7__z;
    VL_ZERO_W(294, __Vtask_s_field__7__z);
    CData/*3:0*/ __Vtask_s_field__9__f;
    __Vtask_s_field__9__f = 0;
    CData/*1:0*/ __Vtask_s_field__9__v;
    __Vtask_s_field__9__v = 0;
    CData/*2:0*/ __Vtask_s_field__9__d;
    __Vtask_s_field__9__d = 0;
    VlWide<10>/*293:0*/ __Vtask_s_field__9__z;
    VL_ZERO_W(294, __Vtask_s_field__9__z);
    CData/*3:0*/ __Vtask_s_field__11__f;
    __Vtask_s_field__11__f = 0;
    CData/*1:0*/ __Vtask_s_field__11__v;
    __Vtask_s_field__11__v = 0;
    CData/*2:0*/ __Vtask_s_field__11__d;
    __Vtask_s_field__11__d = 0;
    VlWide<10>/*293:0*/ __Vtask_s_field__11__z;
    VL_ZERO_W(294, __Vtask_s_field__11__z);
    CData/*3:0*/ __Vtask_s_field__13__f;
    __Vtask_s_field__13__f = 0;
    CData/*1:0*/ __Vtask_s_field__13__v;
    __Vtask_s_field__13__v = 0;
    CData/*2:0*/ __Vtask_s_field__13__d;
    __Vtask_s_field__13__d = 0;
    VlWide<10>/*293:0*/ __Vtask_s_field__13__z;
    VL_ZERO_W(294, __Vtask_s_field__13__z);
    CData/*3:0*/ __Vtask_s_field__15__f;
    __Vtask_s_field__15__f = 0;
    CData/*1:0*/ __Vtask_s_field__15__v;
    __Vtask_s_field__15__v = 0;
    CData/*2:0*/ __Vtask_s_field__15__d;
    __Vtask_s_field__15__d = 0;
    VlWide<10>/*293:0*/ __Vtask_s_field__15__z;
    VL_ZERO_W(294, __Vtask_s_field__15__z);
    SData/*8:0*/ __Vfunc_is_mem__17__m;
    __Vfunc_is_mem__17__m = 0;
    CData/*0:0*/ __Vfunc_is_mem__17____VlefCall_3__is_amo_rmw;
    __Vfunc_is_mem__17____VlefCall_3__is_amo_rmw = 0;
    CData/*0:0*/ __Vfunc_is_mem__17____VlefCall_2__is_sc;
    __Vfunc_is_mem__17____VlefCall_2__is_sc = 0;
    CData/*0:0*/ __Vfunc_is_mem__17____VlefCall_1__is_any_store;
    __Vfunc_is_mem__17____VlefCall_1__is_any_store = 0;
    CData/*0:0*/ __Vfunc_is_mem__17____VlefCall_0__is_any_load;
    __Vfunc_is_mem__17____VlefCall_0__is_any_load = 0;
    CData/*0:0*/ __Vfunc_is_any_load__18__Vfuncout;
    __Vfunc_is_any_load__18__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_any_load__18__m;
    __Vfunc_is_any_load__18__m = 0;
    CData/*0:0*/ __Vfunc_is_any_load__18____VlefCall_2__is_lr;
    __Vfunc_is_any_load__18____VlefCall_2__is_lr = 0;
    CData/*0:0*/ __Vfunc_is_any_load__18____VlefCall_1__is_fp_load;
    __Vfunc_is_any_load__18____VlefCall_1__is_fp_load = 0;
    CData/*0:0*/ __Vfunc_is_any_load__18____VlefCall_0__is_load_mn;
    __Vfunc_is_any_load__18____VlefCall_0__is_load_mn = 0;
    CData/*0:0*/ __Vfunc_is_load_mn__19__Vfuncout;
    __Vfunc_is_load_mn__19__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_load_mn__19__m;
    __Vfunc_is_load_mn__19__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_load__20__Vfuncout;
    __Vfunc_is_fp_load__20__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_load__20__m;
    __Vfunc_is_fp_load__20__m = 0;
    CData/*0:0*/ __Vfunc_is_lr__21__Vfuncout;
    __Vfunc_is_lr__21__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_lr__21__m;
    __Vfunc_is_lr__21__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__22__Vfuncout;
    __Vfunc_is_any_store__22__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_any_store__22__m;
    __Vfunc_is_any_store__22__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__22____VlefCall_1__is_fp_store;
    __Vfunc_is_any_store__22____VlefCall_1__is_fp_store = 0;
    CData/*0:0*/ __Vfunc_is_any_store__22____VlefCall_0__is_store_mn;
    __Vfunc_is_any_store__22____VlefCall_0__is_store_mn = 0;
    CData/*0:0*/ __Vfunc_is_store_mn__23__Vfuncout;
    __Vfunc_is_store_mn__23__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_store_mn__23__m;
    __Vfunc_is_store_mn__23__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_store__24__Vfuncout;
    __Vfunc_is_fp_store__24__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_store__24__m;
    __Vfunc_is_fp_store__24__m = 0;
    CData/*0:0*/ __Vfunc_is_sc__25__Vfuncout;
    __Vfunc_is_sc__25__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_sc__25__m;
    __Vfunc_is_sc__25__m = 0;
    CData/*0:0*/ __Vfunc_is_amo_rmw__26__Vfuncout;
    __Vfunc_is_amo_rmw__26__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_amo_rmw__26__m;
    __Vfunc_is_amo_rmw__26__m = 0;
    CData/*3:0*/ __Vtask_s_field__27__f;
    __Vtask_s_field__27__f = 0;
    CData/*1:0*/ __Vtask_s_field__27__v;
    __Vtask_s_field__27__v = 0;
    CData/*2:0*/ __Vtask_s_field__27__d;
    __Vtask_s_field__27__d = 0;
    VlWide<10>/*293:0*/ __Vtask_s_field__27__z;
    VL_ZERO_W(294, __Vtask_s_field__27__z);
    CData/*3:0*/ __Vtask_s_field__29__f;
    __Vtask_s_field__29__f = 0;
    CData/*1:0*/ __Vtask_s_field__29__v;
    __Vtask_s_field__29__v = 0;
    CData/*2:0*/ __Vtask_s_field__29__d;
    __Vtask_s_field__29__d = 0;
    VlWide<10>/*293:0*/ __Vtask_s_field__29__z;
    VL_ZERO_W(294, __Vtask_s_field__29__z);
    CData/*3:0*/ __Vtask_s_field__31__f;
    __Vtask_s_field__31__f = 0;
    CData/*1:0*/ __Vtask_s_field__31__v;
    __Vtask_s_field__31__v = 0;
    CData/*2:0*/ __Vtask_s_field__31__d;
    __Vtask_s_field__31__d = 0;
    VlWide<10>/*293:0*/ __Vtask_s_field__31__z;
    VL_ZERO_W(294, __Vtask_s_field__31__z);
    SData/*8:0*/ __Vfunc_is_fp_mn__33__m;
    __Vfunc_is_fp_mn__33__m = 0;
    CData/*3:0*/ __Vtask_s_field__34__f;
    __Vtask_s_field__34__f = 0;
    CData/*1:0*/ __Vtask_s_field__34__v;
    __Vtask_s_field__34__v = 0;
    CData/*2:0*/ __Vtask_s_field__34__d;
    __Vtask_s_field__34__d = 0;
    VlWide<10>/*293:0*/ __Vtask_s_field__34__z;
    VL_ZERO_W(294, __Vtask_s_field__34__z);
    SData/*8:0*/ __Vfunc_is_mem__36__m;
    __Vfunc_is_mem__36__m = 0;
    CData/*0:0*/ __Vfunc_is_mem__36____VlefCall_3__is_amo_rmw;
    __Vfunc_is_mem__36____VlefCall_3__is_amo_rmw = 0;
    CData/*0:0*/ __Vfunc_is_mem__36____VlefCall_2__is_sc;
    __Vfunc_is_mem__36____VlefCall_2__is_sc = 0;
    CData/*0:0*/ __Vfunc_is_mem__36____VlefCall_1__is_any_store;
    __Vfunc_is_mem__36____VlefCall_1__is_any_store = 0;
    CData/*0:0*/ __Vfunc_is_mem__36____VlefCall_0__is_any_load;
    __Vfunc_is_mem__36____VlefCall_0__is_any_load = 0;
    CData/*0:0*/ __Vfunc_is_any_load__37__Vfuncout;
    __Vfunc_is_any_load__37__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_any_load__37__m;
    __Vfunc_is_any_load__37__m = 0;
    CData/*0:0*/ __Vfunc_is_any_load__37____VlefCall_2__is_lr;
    __Vfunc_is_any_load__37____VlefCall_2__is_lr = 0;
    CData/*0:0*/ __Vfunc_is_any_load__37____VlefCall_1__is_fp_load;
    __Vfunc_is_any_load__37____VlefCall_1__is_fp_load = 0;
    CData/*0:0*/ __Vfunc_is_any_load__37____VlefCall_0__is_load_mn;
    __Vfunc_is_any_load__37____VlefCall_0__is_load_mn = 0;
    CData/*0:0*/ __Vfunc_is_load_mn__38__Vfuncout;
    __Vfunc_is_load_mn__38__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_load_mn__38__m;
    __Vfunc_is_load_mn__38__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_load__39__Vfuncout;
    __Vfunc_is_fp_load__39__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_load__39__m;
    __Vfunc_is_fp_load__39__m = 0;
    CData/*0:0*/ __Vfunc_is_lr__40__Vfuncout;
    __Vfunc_is_lr__40__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_lr__40__m;
    __Vfunc_is_lr__40__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__41__Vfuncout;
    __Vfunc_is_any_store__41__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_any_store__41__m;
    __Vfunc_is_any_store__41__m = 0;
    CData/*0:0*/ __Vfunc_is_any_store__41____VlefCall_1__is_fp_store;
    __Vfunc_is_any_store__41____VlefCall_1__is_fp_store = 0;
    CData/*0:0*/ __Vfunc_is_any_store__41____VlefCall_0__is_store_mn;
    __Vfunc_is_any_store__41____VlefCall_0__is_store_mn = 0;
    CData/*0:0*/ __Vfunc_is_store_mn__42__Vfuncout;
    __Vfunc_is_store_mn__42__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_store_mn__42__m;
    __Vfunc_is_store_mn__42__m = 0;
    CData/*0:0*/ __Vfunc_is_fp_store__43__Vfuncout;
    __Vfunc_is_fp_store__43__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_fp_store__43__m;
    __Vfunc_is_fp_store__43__m = 0;
    CData/*0:0*/ __Vfunc_is_sc__44__Vfuncout;
    __Vfunc_is_sc__44__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_sc__44__m;
    __Vfunc_is_sc__44__m = 0;
    CData/*0:0*/ __Vfunc_is_amo_rmw__45__Vfuncout;
    __Vfunc_is_amo_rmw__45__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_amo_rmw__45__m;
    __Vfunc_is_amo_rmw__45__m = 0;
    CData/*3:0*/ __Vtask_s_field__46__f;
    __Vtask_s_field__46__f = 0;
    CData/*1:0*/ __Vtask_s_field__46__v;
    __Vtask_s_field__46__v = 0;
    CData/*2:0*/ __Vtask_s_field__46__d;
    __Vtask_s_field__46__d = 0;
    VlWide<10>/*293:0*/ __Vtask_s_field__46__z;
    VL_ZERO_W(294, __Vtask_s_field__46__z);
    CData/*3:0*/ __Vtask_s_field__48__f;
    __Vtask_s_field__48__f = 0;
    CData/*1:0*/ __Vtask_s_field__48__v;
    __Vtask_s_field__48__v = 0;
    CData/*2:0*/ __Vtask_s_field__48__d;
    __Vtask_s_field__48__d = 0;
    VlWide<10>/*293:0*/ __Vtask_s_field__48__z;
    VL_ZERO_W(294, __Vtask_s_field__48__z);
    CData/*3:0*/ __Vtask_s_field__50__f;
    __Vtask_s_field__50__f = 0;
    CData/*1:0*/ __Vtask_s_field__50__v;
    __Vtask_s_field__50__v = 0;
    CData/*2:0*/ __Vtask_s_field__50__d;
    __Vtask_s_field__50__d = 0;
    VlWide<10>/*293:0*/ __Vtask_s_field__50__z;
    VL_ZERO_W(294, __Vtask_s_field__50__z);
    SData/*8:0*/ __Vfunc_is_fp_mn__52__m;
    __Vfunc_is_fp_mn__52__m = 0;
    CData/*3:0*/ __Vtask_s_field__53__f;
    __Vtask_s_field__53__f = 0;
    CData/*1:0*/ __Vtask_s_field__53__v;
    __Vtask_s_field__53__v = 0;
    CData/*2:0*/ __Vtask_s_field__53__d;
    __Vtask_s_field__53__d = 0;
    VlWide<10>/*293:0*/ __Vtask_s_field__53__z;
    VL_ZERO_W(294, __Vtask_s_field__53__z);
    CData/*3:0*/ __Vtask_s_field__55__f;
    __Vtask_s_field__55__f = 0;
    CData/*1:0*/ __Vtask_s_field__55__v;
    __Vtask_s_field__55__v = 0;
    CData/*2:0*/ __Vtask_s_field__55__d;
    __Vtask_s_field__55__d = 0;
    VlWide<10>/*293:0*/ __Vtask_s_field__55__z;
    VL_ZERO_W(294, __Vtask_s_field__55__z);
    VlWide<18>/*575:0*/ __Vtemp_1;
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
        vlSelfRef.__PVT__unnamedblk1__DOT__ms = (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[88U])) 
                                                  << 0x0000003dU) 
                                                 | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[87U])) 
                                                     << 0x0000001dU) 
                                                    | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U])) 
                                                       >> 3U)));
        if ((0x00000020U & vlSelfRef.__PVT__unnamedblk1__DOT__c[9U])) {
            vlSelfRef.__PVT__unnamedblk1__DOT__cak = 3U;
            vlSelfRef.__PVT__unnamedblk1__DOT__cval = 0U;
            if (((~ (vlSelfRef.__PVT__unnamedblk1__DOT__c[8U] 
                     >> 3U)) & ((0x07c0U == (0x00000fffU 
                                             & (vlSelfRef.__PVT__unnamedblk1__DOT__c[8U] 
                                                >> 0x00000010U))) 
                                | (0x07c1U == (0x00000fffU 
                                               & (vlSelfRef.__PVT__unnamedblk1__DOT__c[8U] 
                                                  >> 0x00000010U)))))) {
                vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__touched 
                    = ((0x07c0U == (0x00000fffU & (vlSelfRef.__PVT__unnamedblk1__DOT__c[8U] 
                                                   >> 0x00000010U)))
                        ? (IData)(vlSelfRef.__PVT__icache_touched)
                        : (IData)(vlSelfRef.__PVT__dcache_touched));
                if ((0U != (3U & (vlSelfRef.__PVT__unnamedblk1__DOT__c[8U] 
                                  >> 4U)))) {
                    vlSelfRef.__PVT__unnamedblk1__DOT__cak = 2U;
                    vlSelfRef.__PVT__unnamedblk1__DOT__cval 
                        = (1U & (vlSelfRef.__PVT__unnamedblk1__DOT__c[2U] 
                                 >> 3U));
                    if ((0U != (0x0000001fU & (vlSelfRef.__PVT__unnamedblk1__DOT__c[8U] 
                                               >> 0x0000000bU)))) {
                        __Vfunc_csr_class__1__a = (0x00000fffU 
                                                   & (vlSelfRef.__PVT__unnamedblk1__DOT__c[8U] 
                                                      >> 0x00000010U));
                        {
                            vlSelfRef.__VlemCall_0__csr_class = 0;
                            if ((((0x0301U == (IData)(__Vfunc_csr_class__1__a)) 
                                  | ((0x0b09U <= (IData)(__Vfunc_csr_class__1__a)) 
                                     & (0x0b1fU >= (IData)(__Vfunc_csr_class__1__a)))) 
                                 | ((0x0329U <= (IData)(__Vfunc_csr_class__1__a)) 
                                    & (0x033fU >= (IData)(__Vfunc_csr_class__1__a))))) {
                                vlSelfRef.__VlemCall_0__csr_class = 2U;
                                goto __Vlabel0;
                            }
                            if (((((((((0x0f11U == (IData)(__Vfunc_csr_class__1__a)) 
                                       | (0x0f12U == (IData)(__Vfunc_csr_class__1__a))) 
                                      | (0x0f13U == (IData)(__Vfunc_csr_class__1__a))) 
                                     | (0x0f14U == (IData)(__Vfunc_csr_class__1__a))) 
                                    | (0x0f15U == (IData)(__Vfunc_csr_class__1__a))) 
                                   | (0x0c00U == (IData)(__Vfunc_csr_class__1__a))) 
                                  | (0x0c02U == (IData)(__Vfunc_csr_class__1__a))) 
                                 | ((0x0c03U <= (IData)(__Vfunc_csr_class__1__a)) 
                                    & (0x0c1fU >= (IData)(__Vfunc_csr_class__1__a))))) {
                                vlSelfRef.__VlemCall_0__csr_class = 1U;
                                goto __Vlabel0;
                            }
                            if ((((((((((((((((((((
                                                   (((((((((((((((((((((((((1U 
                                                                            == (IData)(__Vfunc_csr_class__1__a)) 
                                                                           | (2U 
                                                                              == (IData)(__Vfunc_csr_class__1__a))) 
                                                                          | (3U 
                                                                             == (IData)(__Vfunc_csr_class__1__a))) 
                                                                         | (0x0800U 
                                                                            == (IData)(__Vfunc_csr_class__1__a))) 
                                                                        | (0x07b0U 
                                                                           == (IData)(__Vfunc_csr_class__1__a))) 
                                                                       | (0x07b1U 
                                                                          == (IData)(__Vfunc_csr_class__1__a))) 
                                                                      | (0x07b2U 
                                                                         == (IData)(__Vfunc_csr_class__1__a))) 
                                                                     | (0x07b3U 
                                                                        == (IData)(__Vfunc_csr_class__1__a))) 
                                                                    | (0x0100U 
                                                                       == (IData)(__Vfunc_csr_class__1__a))) 
                                                                   | (0x0104U 
                                                                      == (IData)(__Vfunc_csr_class__1__a))) 
                                                                  | (0x0105U 
                                                                     == (IData)(__Vfunc_csr_class__1__a))) 
                                                                 | (0x0106U 
                                                                    == (IData)(__Vfunc_csr_class__1__a))) 
                                                                | (0x010aU 
                                                                   == (IData)(__Vfunc_csr_class__1__a))) 
                                                               | (0x0140U 
                                                                  == (IData)(__Vfunc_csr_class__1__a))) 
                                                              | (0x0141U 
                                                                 == (IData)(__Vfunc_csr_class__1__a))) 
                                                             | (0x0142U 
                                                                == (IData)(__Vfunc_csr_class__1__a))) 
                                                            | (0x0143U 
                                                               == (IData)(__Vfunc_csr_class__1__a))) 
                                                           | (0x0144U 
                                                              == (IData)(__Vfunc_csr_class__1__a))) 
                                                          | (0x0180U 
                                                             == (IData)(__Vfunc_csr_class__1__a))) 
                                                         | (0x0300U 
                                                            == (IData)(__Vfunc_csr_class__1__a))) 
                                                        | (0x0302U 
                                                           == (IData)(__Vfunc_csr_class__1__a))) 
                                                       | (0x0303U 
                                                          == (IData)(__Vfunc_csr_class__1__a))) 
                                                      | (0x0304U 
                                                         == (IData)(__Vfunc_csr_class__1__a))) 
                                                     | (0x0305U 
                                                        == (IData)(__Vfunc_csr_class__1__a))) 
                                                    | (0x0306U 
                                                       == (IData)(__Vfunc_csr_class__1__a))) 
                                                   | (0x0307U 
                                                      == (IData)(__Vfunc_csr_class__1__a))) 
                                                  | (0x030aU 
                                                     == (IData)(__Vfunc_csr_class__1__a))) 
                                                 | (0x0320U 
                                                    == (IData)(__Vfunc_csr_class__1__a))) 
                                                | (0x0340U 
                                                   == (IData)(__Vfunc_csr_class__1__a))) 
                                               | (0x0341U 
                                                  == (IData)(__Vfunc_csr_class__1__a))) 
                                              | (0x0342U 
                                                 == (IData)(__Vfunc_csr_class__1__a))) 
                                             | (0x0343U 
                                                == (IData)(__Vfunc_csr_class__1__a))) 
                                            | (0x0344U 
                                               == (IData)(__Vfunc_csr_class__1__a))) 
                                           | (0x03a0U 
                                              == (IData)(__Vfunc_csr_class__1__a))) 
                                          | (0x03a2U 
                                             == (IData)(__Vfunc_csr_class__1__a))) 
                                         | ((0x03b0U 
                                             <= (IData)(__Vfunc_csr_class__1__a)) 
                                            & (0x03bfU 
                                               >= (IData)(__Vfunc_csr_class__1__a)))) 
                                        | (0x0b00U 
                                           == (IData)(__Vfunc_csr_class__1__a))) 
                                       | (0x0b02U == (IData)(__Vfunc_csr_class__1__a))) 
                                      | ((0x0b03U <= (IData)(__Vfunc_csr_class__1__a)) 
                                         & (0x0b08U 
                                            >= (IData)(__Vfunc_csr_class__1__a)))) 
                                     | ((0x0323U <= (IData)(__Vfunc_csr_class__1__a)) 
                                        & (0x0328U 
                                           >= (IData)(__Vfunc_csr_class__1__a)))) 
                                    | (0x07c0U == (IData)(__Vfunc_csr_class__1__a))) 
                                   | (0x07c1U == (IData)(__Vfunc_csr_class__1__a))) 
                                  | (0x07c3U == (IData)(__Vfunc_csr_class__1__a))) 
                                 | (0x07c4U == (IData)(__Vfunc_csr_class__1__a)))) {
                                vlSelfRef.__VlemCall_0__csr_class = 0U;
                                goto __Vlabel0;
                            }
                            vlSelfRef.__VlemCall_0__csr_class = 3U;
                            __Vlabel0: ;
                        }
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_csr_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 141)->__VnoInFunc_sample(vlSymsp, vlSelfRef.__PVT__unnamedblk1__DOT__c, 1U, (IData)(vlSelfRef.__VlemCall_0__csr_class), 0x0aU, 0U, 4U, 
                                                                                ((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__touched)
                                                                                 ? 1U
                                                                                 : 0U), 
                                                                                (1U 
                                                                                & (vlSelfRef.__PVT__unnamedblk1__DOT__c[4U] 
                                                                                >> 3U)));
                    }
                    if ((0x07c0U == (0x00000fffU & 
                                     (vlSelfRef.__PVT__unnamedblk1__DOT__c[8U] 
                                      >> 0x00000010U)))) {
                        vlSelfRef.__PVT__icache_touched = 1U;
                    } else {
                        vlSelfRef.__PVT__dcache_touched = 1U;
                    }
                } else {
                    vlSelfRef.__PVT__unnamedblk1__DOT__cak 
                        = ((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__touched)
                            ? 1U : 0U);
                    vlSelfRef.__PVT__unnamedblk1__DOT__cval 
                        = (1U & (vlSelfRef.__PVT__unnamedblk1__DOT__c[4U] 
                                 >> 3U));
                }
            }
            __Vfunc_csr_class__3__a = (0x00000fffU 
                                       & (vlSelfRef.__PVT__unnamedblk1__DOT__c[8U] 
                                          >> 0x00000010U));
            {
                vlSelfRef.__VlemCall_1__csr_class = 0;
                if ((((0x0301U == (IData)(__Vfunc_csr_class__3__a)) 
                      | ((0x0b09U <= (IData)(__Vfunc_csr_class__3__a)) 
                         & (0x0b1fU >= (IData)(__Vfunc_csr_class__3__a)))) 
                     | ((0x0329U <= (IData)(__Vfunc_csr_class__3__a)) 
                        & (0x033fU >= (IData)(__Vfunc_csr_class__3__a))))) {
                    vlSelfRef.__VlemCall_1__csr_class = 2U;
                    goto __Vlabel1;
                }
                if (((((((((0x0f11U == (IData)(__Vfunc_csr_class__3__a)) 
                           | (0x0f12U == (IData)(__Vfunc_csr_class__3__a))) 
                          | (0x0f13U == (IData)(__Vfunc_csr_class__3__a))) 
                         | (0x0f14U == (IData)(__Vfunc_csr_class__3__a))) 
                        | (0x0f15U == (IData)(__Vfunc_csr_class__3__a))) 
                       | (0x0c00U == (IData)(__Vfunc_csr_class__3__a))) 
                      | (0x0c02U == (IData)(__Vfunc_csr_class__3__a))) 
                     | ((0x0c03U <= (IData)(__Vfunc_csr_class__3__a)) 
                        & (0x0c1fU >= (IData)(__Vfunc_csr_class__3__a))))) {
                    vlSelfRef.__VlemCall_1__csr_class = 1U;
                    goto __Vlabel1;
                }
                if ((((((((((((((((((((((((((((((((
                                                   (((((((((((((1U 
                                                                == (IData)(__Vfunc_csr_class__3__a)) 
                                                               | (2U 
                                                                  == (IData)(__Vfunc_csr_class__3__a))) 
                                                              | (3U 
                                                                 == (IData)(__Vfunc_csr_class__3__a))) 
                                                             | (0x0800U 
                                                                == (IData)(__Vfunc_csr_class__3__a))) 
                                                            | (0x07b0U 
                                                               == (IData)(__Vfunc_csr_class__3__a))) 
                                                           | (0x07b1U 
                                                              == (IData)(__Vfunc_csr_class__3__a))) 
                                                          | (0x07b2U 
                                                             == (IData)(__Vfunc_csr_class__3__a))) 
                                                         | (0x07b3U 
                                                            == (IData)(__Vfunc_csr_class__3__a))) 
                                                        | (0x0100U 
                                                           == (IData)(__Vfunc_csr_class__3__a))) 
                                                       | (0x0104U 
                                                          == (IData)(__Vfunc_csr_class__3__a))) 
                                                      | (0x0105U 
                                                         == (IData)(__Vfunc_csr_class__3__a))) 
                                                     | (0x0106U 
                                                        == (IData)(__Vfunc_csr_class__3__a))) 
                                                    | (0x010aU 
                                                       == (IData)(__Vfunc_csr_class__3__a))) 
                                                   | (0x0140U 
                                                      == (IData)(__Vfunc_csr_class__3__a))) 
                                                  | (0x0141U 
                                                     == (IData)(__Vfunc_csr_class__3__a))) 
                                                 | (0x0142U 
                                                    == (IData)(__Vfunc_csr_class__3__a))) 
                                                | (0x0143U 
                                                   == (IData)(__Vfunc_csr_class__3__a))) 
                                               | (0x0144U 
                                                  == (IData)(__Vfunc_csr_class__3__a))) 
                                              | (0x0180U 
                                                 == (IData)(__Vfunc_csr_class__3__a))) 
                                             | (0x0300U 
                                                == (IData)(__Vfunc_csr_class__3__a))) 
                                            | (0x0302U 
                                               == (IData)(__Vfunc_csr_class__3__a))) 
                                           | (0x0303U 
                                              == (IData)(__Vfunc_csr_class__3__a))) 
                                          | (0x0304U 
                                             == (IData)(__Vfunc_csr_class__3__a))) 
                                         | (0x0305U 
                                            == (IData)(__Vfunc_csr_class__3__a))) 
                                        | (0x0306U 
                                           == (IData)(__Vfunc_csr_class__3__a))) 
                                       | (0x0307U == (IData)(__Vfunc_csr_class__3__a))) 
                                      | (0x030aU == (IData)(__Vfunc_csr_class__3__a))) 
                                     | (0x0320U == (IData)(__Vfunc_csr_class__3__a))) 
                                    | (0x0340U == (IData)(__Vfunc_csr_class__3__a))) 
                                   | (0x0341U == (IData)(__Vfunc_csr_class__3__a))) 
                                  | (0x0342U == (IData)(__Vfunc_csr_class__3__a))) 
                                 | (0x0343U == (IData)(__Vfunc_csr_class__3__a))) 
                                | (0x0344U == (IData)(__Vfunc_csr_class__3__a))) 
                               | (0x03a0U == (IData)(__Vfunc_csr_class__3__a))) 
                              | (0x03a2U == (IData)(__Vfunc_csr_class__3__a))) 
                             | ((0x03b0U <= (IData)(__Vfunc_csr_class__3__a)) 
                                & (0x03bfU >= (IData)(__Vfunc_csr_class__3__a)))) 
                            | (0x0b00U == (IData)(__Vfunc_csr_class__3__a))) 
                           | (0x0b02U == (IData)(__Vfunc_csr_class__3__a))) 
                          | ((0x0b03U <= (IData)(__Vfunc_csr_class__3__a)) 
                             & (0x0b08U >= (IData)(__Vfunc_csr_class__3__a)))) 
                         | ((0x0323U <= (IData)(__Vfunc_csr_class__3__a)) 
                            & (0x0328U >= (IData)(__Vfunc_csr_class__3__a)))) 
                        | (0x07c0U == (IData)(__Vfunc_csr_class__3__a))) 
                       | (0x07c1U == (IData)(__Vfunc_csr_class__3__a))) 
                      | (0x07c3U == (IData)(__Vfunc_csr_class__3__a))) 
                     | (0x07c4U == (IData)(__Vfunc_csr_class__3__a)))) {
                    vlSelfRef.__VlemCall_1__csr_class = 0U;
                    goto __Vlabel1;
                }
                vlSelfRef.__VlemCall_1__csr_class = 3U;
                __Vlabel1: ;
            }
            VL_NULL_CHECK(vlSelfRef.__PVT__cg_csr_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 148)->__VnoInFunc_sample(vlSymsp, vlSelfRef.__PVT__unnamedblk1__DOT__c, 1U, (IData)(vlSelfRef.__VlemCall_1__csr_class), 0x0aU, 0U, 4U, (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__cak), vlSelfRef.__PVT__unnamedblk1__DOT__cval);
        }
        vlSelfRef.__PVT__unnamedblk1__DOT__irq_pe = 
            (0U != (((((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[76U])) 
                       << 0x0000003dU) | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[75U])) 
                                           << 0x0000001dU) 
                                          | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[74U])) 
                                             >> 3U))) 
                     | ((QData)((IData)((1U & ((IData)(vlSymsp->TOP.ariane_testharness__DOT__irqs) 
                                               >> 1U)))) 
                        << 9U)) & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[74U])) 
                                    << 0x0000003dU) 
                                   | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[73U])) 
                                       << 0x0000001dU) 
                                      | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[72U])) 
                                         >> 3U)))));
        if ((1U & (((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__irq_pe) 
                    & (~ (IData)(vlSelfRef.__PVT__irq_pe_q))) 
                   | ((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U] 
                       >> 0x00000012U) & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U] 
                                          >> 0x00000010U))))) {
            __Vtask_s_field__5__d = 0U;
            __Vtask_s_field__5__v = (1U & (IData)((vlSelfRef.__PVT__unnamedblk1__DOT__ms 
                                                   >> 3U)));
            __Vtask_s_field__5__f = 0U;
            VL_ZERO_W(294, __Vtask_s_field__5__z);
            VL_ASSIGN_W(294, __Vtask_s_field__5__z, Variane_testharness__ConstPool__CONST_hd7b6eff2_0);
            VL_NULL_CHECK(vlSelfRef.__PVT__cg_csr_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 115)->__VnoInFunc_sample(vlSymsp, __Vtask_s_field__5__z, 0U, 3U, (IData)(__Vtask_s_field__5__f), __Vtask_s_field__5__v, (IData)(__Vtask_s_field__5__d), 3U, 0U);
            __Vtask_s_field__7__d = 0U;
            __Vtask_s_field__7__v = (1U & (IData)((vlSelfRef.__PVT__unnamedblk1__DOT__ms 
                                                   >> 1U)));
            __Vtask_s_field__7__f = 1U;
            VL_ZERO_W(294, __Vtask_s_field__7__z);
            VL_ASSIGN_W(294, __Vtask_s_field__7__z, Variane_testharness__ConstPool__CONST_hd7b6eff2_0);
            VL_NULL_CHECK(vlSelfRef.__PVT__cg_csr_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 115)->__VnoInFunc_sample(vlSymsp, __Vtask_s_field__7__z, 0U, 3U, (IData)(__Vtask_s_field__7__f), __Vtask_s_field__7__v, (IData)(__Vtask_s_field__7__d), 3U, 0U);
        }
        vlSelfRef.__PVT__irq_pe_q = vlSelfRef.__PVT__unnamedblk1__DOT__irq_pe;
        vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk3__DOT__i = 0U;
        while ((2U > vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk3__DOT__i)) {
            if ((0x0447U >= (0x000007ffU & ((IData)(0x00000224U) 
                                            * vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk3__DOT__i)))) {
                __VExpandSel_WordIdx_1 = (0x0000003fU 
                                          & (((IData)(0x00000224U) 
                                              * vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk3__DOT__i) 
                                             >> 5U));
                __VExpandSel_LoShift_1 = (0x0000001fU 
                                          & ((IData)(0x00000224U) 
                                             * vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk3__DOT__i));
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
                                   [((IData)(1U) + __VExpandSel_WordIdx_1)] 
                                   << __VExpandSel_HiShift_1) 
                                  & __VExpandSel_HiMask_1) 
                                 | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [__VExpandSel_WordIdx_1] 
                                    >> __VExpandSel_LoShift_1));
                __Vtemp_1[1U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                   [((IData)(2U) + __VExpandSel_WordIdx_1)] 
                                   << __VExpandSel_HiShift_1) 
                                  & __VExpandSel_HiMask_1) 
                                 | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(1U) + __VExpandSel_WordIdx_1)] 
                                    >> __VExpandSel_LoShift_1));
                __Vtemp_1[2U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                   [((IData)(3U) + __VExpandSel_WordIdx_1)] 
                                   << __VExpandSel_HiShift_1) 
                                  & __VExpandSel_HiMask_1) 
                                 | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(2U) + __VExpandSel_WordIdx_1)] 
                                    >> __VExpandSel_LoShift_1));
                __Vtemp_1[3U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                   [((IData)(4U) + __VExpandSel_WordIdx_1)] 
                                   << __VExpandSel_HiShift_1) 
                                  & __VExpandSel_HiMask_1) 
                                 | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(3U) + __VExpandSel_WordIdx_1)] 
                                    >> __VExpandSel_LoShift_1));
                __Vtemp_1[4U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                   [((IData)(5U) + __VExpandSel_WordIdx_1)] 
                                   << __VExpandSel_HiShift_1) 
                                  & __VExpandSel_HiMask_1) 
                                 | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(4U) + __VExpandSel_WordIdx_1)] 
                                    >> __VExpandSel_LoShift_1));
                __Vtemp_1[5U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                   [((IData)(6U) + __VExpandSel_WordIdx_1)] 
                                   << __VExpandSel_HiShift_1) 
                                  & __VExpandSel_HiMask_1) 
                                 | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(5U) + __VExpandSel_WordIdx_1)] 
                                    >> __VExpandSel_LoShift_1));
                __Vtemp_1[6U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                   [((IData)(7U) + __VExpandSel_WordIdx_1)] 
                                   << __VExpandSel_HiShift_1) 
                                  & __VExpandSel_HiMask_1) 
                                 | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(6U) + __VExpandSel_WordIdx_1)] 
                                    >> __VExpandSel_LoShift_1));
                __Vtemp_1[7U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                   [((IData)(8U) + __VExpandSel_WordIdx_1)] 
                                   << __VExpandSel_HiShift_1) 
                                  & __VExpandSel_HiMask_1) 
                                 | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(7U) + __VExpandSel_WordIdx_1)] 
                                    >> __VExpandSel_LoShift_1));
                __Vtemp_1[8U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                   [((IData)(9U) + __VExpandSel_WordIdx_1)] 
                                   << __VExpandSel_HiShift_1) 
                                  & __VExpandSel_HiMask_1) 
                                 | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(8U) + __VExpandSel_WordIdx_1)] 
                                    >> __VExpandSel_LoShift_1));
                __Vtemp_1[9U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                   [((IData)(0x0000000aU) 
                                     + __VExpandSel_WordIdx_1)] 
                                   << __VExpandSel_HiShift_1) 
                                  & __VExpandSel_HiMask_1) 
                                 | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                    [((IData)(9U) + __VExpandSel_WordIdx_1)] 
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
                __Vtemp_1[17U] = (((((0x00000011U <= __VExpandSel_WordIdx_1)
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
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk3__DOT__unnamedblk4__DOT__r[0U] 
                = __Vtemp_1[0U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk3__DOT__unnamedblk4__DOT__r[1U] 
                = __Vtemp_1[1U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk3__DOT__unnamedblk4__DOT__r[2U] 
                = __Vtemp_1[2U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk3__DOT__unnamedblk4__DOT__r[3U] 
                = __Vtemp_1[3U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk3__DOT__unnamedblk4__DOT__r[4U] 
                = __Vtemp_1[4U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk3__DOT__unnamedblk4__DOT__r[5U] 
                = __Vtemp_1[5U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk3__DOT__unnamedblk4__DOT__r[6U] 
                = __Vtemp_1[6U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk3__DOT__unnamedblk4__DOT__r[7U] 
                = __Vtemp_1[7U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk3__DOT__unnamedblk4__DOT__r[8U] 
                = __Vtemp_1[8U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk3__DOT__unnamedblk4__DOT__r[9U] 
                = __Vtemp_1[9U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk3__DOT__unnamedblk4__DOT__r[10U] 
                = __Vtemp_1[10U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk3__DOT__unnamedblk4__DOT__r[11U] 
                = __Vtemp_1[11U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk3__DOT__unnamedblk4__DOT__r[12U] 
                = __Vtemp_1[12U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk3__DOT__unnamedblk4__DOT__r[13U] 
                = __Vtemp_1[13U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk3__DOT__unnamedblk4__DOT__r[14U] 
                = __Vtemp_1[14U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk3__DOT__unnamedblk4__DOT__r[15U] 
                = __Vtemp_1[15U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk3__DOT__unnamedblk4__DOT__r[16U] 
                = __Vtemp_1[16U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk3__DOT__unnamedblk4__DOT__r[17U] 
                = (0x0000000fU & __Vtemp_1[17U]);
            if ((8U & vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk3__DOT__unnamedblk4__DOT__r[17U])) {
                if ((0x0036U == (0x000001ffU & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk3__DOT__unnamedblk4__DOT__r[13U] 
                                                >> 0x00000014U)))) {
                    __Vtask_s_field__9__d = 1U;
                    __Vtask_s_field__9__v = (1U & (IData)(
                                                          (vlSelfRef.__PVT__unnamedblk1__DOT__ms 
                                                           >> 7U)));
                    __Vtask_s_field__9__f = 2U;
                    VL_ZERO_W(294, __Vtask_s_field__9__z);
                    VL_ASSIGN_W(294, __Vtask_s_field__9__z, Variane_testharness__ConstPool__CONST_hd7b6eff2_0);
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_csr_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 115)->__VnoInFunc_sample(vlSymsp, __Vtask_s_field__9__z, 0U, 3U, (IData)(__Vtask_s_field__9__f), __Vtask_s_field__9__v, (IData)(__Vtask_s_field__9__d), 3U, 0U);
                    __Vtask_s_field__11__d = 1U;
                    __Vtask_s_field__11__v = (3U & (IData)(
                                                           (vlSelfRef.__PVT__unnamedblk1__DOT__ms 
                                                            >> 0x0000000bU)));
                    __Vtask_s_field__11__f = 4U;
                    VL_ZERO_W(294, __Vtask_s_field__11__z);
                    VL_ASSIGN_W(294, __Vtask_s_field__11__z, Variane_testharness__ConstPool__CONST_hd7b6eff2_0);
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_csr_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 115)->__VnoInFunc_sample(vlSymsp, __Vtask_s_field__11__z, 0U, 3U, (IData)(__Vtask_s_field__11__f), __Vtask_s_field__11__v, (IData)(__Vtask_s_field__11__d), 3U, 0U);
                }
                if ((0x0037U == (0x000001ffU & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk3__DOT__unnamedblk4__DOT__r[13U] 
                                                >> 0x00000014U)))) {
                    __Vtask_s_field__13__d = 1U;
                    __Vtask_s_field__13__v = (1U & (IData)(
                                                           (vlSelfRef.__PVT__unnamedblk1__DOT__ms 
                                                            >> 5U)));
                    __Vtask_s_field__13__f = 3U;
                    VL_ZERO_W(294, __Vtask_s_field__13__z);
                    VL_ASSIGN_W(294, __Vtask_s_field__13__z, Variane_testharness__ConstPool__CONST_hd7b6eff2_0);
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_csr_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 115)->__VnoInFunc_sample(vlSymsp, __Vtask_s_field__13__z, 0U, 3U, (IData)(__Vtask_s_field__13__f), __Vtask_s_field__13__v, (IData)(__Vtask_s_field__13__d), 3U, 0U);
                    __Vtask_s_field__15__d = 1U;
                    __Vtask_s_field__15__v = (1U & (IData)(
                                                           (vlSelfRef.__PVT__unnamedblk1__DOT__ms 
                                                            >> 8U)));
                    __Vtask_s_field__15__f = 5U;
                    VL_ZERO_W(294, __Vtask_s_field__15__z);
                    VL_ASSIGN_W(294, __Vtask_s_field__15__z, Variane_testharness__ConstPool__CONST_hd7b6eff2_0);
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_csr_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 115)->__VnoInFunc_sample(vlSymsp, __Vtask_s_field__15__z, 0U, 3U, (IData)(__Vtask_s_field__15__f), __Vtask_s_field__15__v, (IData)(__Vtask_s_field__15__d), 3U, 0U);
                }
                __Vfunc_is_mem__17__m = (0x000001ffU 
                                         & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk3__DOT__unnamedblk4__DOT__r[13U] 
                                            >> 0x00000014U));
                vlSelfRef.__VlemCall_2__is_mem = 0U;
                __Vfunc_is_any_load__18__m = __Vfunc_is_mem__17__m;
                __Vfunc_is_any_load__18__Vfuncout = 0U;
                __Vfunc_is_load_mn__19__m = __Vfunc_is_any_load__18__m;
                __Vfunc_is_load_mn__19__Vfuncout = 0U;
                __Vfunc_is_load_mn__19__Vfuncout = 
                    (((((((0x000bU == (IData)(__Vfunc_is_load_mn__19__m)) 
                          | (0x000cU == (IData)(__Vfunc_is_load_mn__19__m))) 
                         | (0x000dU == (IData)(__Vfunc_is_load_mn__19__m))) 
                        | (0x000eU == (IData)(__Vfunc_is_load_mn__19__m))) 
                       | (0x000fU == (IData)(__Vfunc_is_load_mn__19__m))) 
                      | (0x0010U == (IData)(__Vfunc_is_load_mn__19__m))) 
                     | (0x0011U == (IData)(__Vfunc_is_load_mn__19__m)));
                __Vfunc_is_any_load__18____VlefCall_0__is_load_mn 
                    = __Vfunc_is_load_mn__19__Vfuncout;
                __Vfunc_is_fp_load__20__m = __Vfunc_is_any_load__18__m;
                __Vfunc_is_fp_load__20__Vfuncout = 0U;
                __Vfunc_is_fp_load__20__Vfuncout = 
                    ((0x0064U == (IData)(__Vfunc_is_fp_load__20__m)) 
                     | (0x0082U == (IData)(__Vfunc_is_fp_load__20__m)));
                __Vfunc_is_any_load__18____VlefCall_1__is_fp_load 
                    = __Vfunc_is_fp_load__20__Vfuncout;
                __Vfunc_is_lr__21__m = __Vfunc_is_any_load__18__m;
                __Vfunc_is_lr__21__Vfuncout = 0U;
                __Vfunc_is_lr__21__Vfuncout = ((0x004eU 
                                                == (IData)(__Vfunc_is_lr__21__m)) 
                                               | (0x0059U 
                                                  == (IData)(__Vfunc_is_lr__21__m)));
                __Vfunc_is_any_load__18____VlefCall_2__is_lr 
                    = __Vfunc_is_lr__21__Vfuncout;
                __Vfunc_is_any_load__18__Vfuncout = 
                    (((IData)(__Vfunc_is_any_load__18____VlefCall_0__is_load_mn) 
                      | (IData)(__Vfunc_is_any_load__18____VlefCall_1__is_fp_load)) 
                     | (IData)(__Vfunc_is_any_load__18____VlefCall_2__is_lr));
                __Vfunc_is_mem__17____VlefCall_0__is_any_load 
                    = __Vfunc_is_any_load__18__Vfuncout;
                __Vfunc_is_any_store__22__m = __Vfunc_is_mem__17__m;
                __Vfunc_is_any_store__22__Vfuncout = 0U;
                __Vfunc_is_store_mn__23__m = __Vfunc_is_any_store__22__m;
                __Vfunc_is_store_mn__23__Vfuncout = 0U;
                __Vfunc_is_store_mn__23__Vfuncout = 
                    ((((0x0012U == (IData)(__Vfunc_is_store_mn__23__m)) 
                       | (0x0013U == (IData)(__Vfunc_is_store_mn__23__m))) 
                      | (0x0014U == (IData)(__Vfunc_is_store_mn__23__m))) 
                     | (0x0015U == (IData)(__Vfunc_is_store_mn__23__m)));
                __Vfunc_is_any_store__22____VlefCall_0__is_store_mn 
                    = __Vfunc_is_store_mn__23__Vfuncout;
                __Vfunc_is_fp_store__24__m = __Vfunc_is_any_store__22__m;
                __Vfunc_is_fp_store__24__Vfuncout = 0U;
                __Vfunc_is_fp_store__24__Vfuncout = 
                    ((0x0065U == (IData)(__Vfunc_is_fp_store__24__m)) 
                     | (0x0083U == (IData)(__Vfunc_is_fp_store__24__m)));
                __Vfunc_is_any_store__22____VlefCall_1__is_fp_store 
                    = __Vfunc_is_fp_store__24__Vfuncout;
                __Vfunc_is_any_store__22__Vfuncout 
                    = ((IData)(__Vfunc_is_any_store__22____VlefCall_0__is_store_mn) 
                       | (IData)(__Vfunc_is_any_store__22____VlefCall_1__is_fp_store));
                __Vfunc_is_mem__17____VlefCall_1__is_any_store 
                    = __Vfunc_is_any_store__22__Vfuncout;
                __Vfunc_is_sc__25__m = __Vfunc_is_mem__17__m;
                __Vfunc_is_sc__25__Vfuncout = 0U;
                __Vfunc_is_sc__25__Vfuncout = ((0x004fU 
                                                == (IData)(__Vfunc_is_sc__25__m)) 
                                               | (0x005aU 
                                                  == (IData)(__Vfunc_is_sc__25__m)));
                __Vfunc_is_mem__17____VlefCall_2__is_sc 
                    = __Vfunc_is_sc__25__Vfuncout;
                __Vfunc_is_amo_rmw__26__m = __Vfunc_is_mem__17__m;
                __Vfunc_is_amo_rmw__26__Vfuncout = 0U;
                __Vfunc_is_amo_rmw__26__Vfuncout = 
                    (((0x0050U <= (IData)(__Vfunc_is_amo_rmw__26__m)) 
                      & (0x0058U >= (IData)(__Vfunc_is_amo_rmw__26__m))) 
                     | ((0x005bU <= (IData)(__Vfunc_is_amo_rmw__26__m)) 
                        & (0x0063U >= (IData)(__Vfunc_is_amo_rmw__26__m))));
                __Vfunc_is_mem__17____VlefCall_3__is_amo_rmw 
                    = __Vfunc_is_amo_rmw__26__Vfuncout;
                vlSelfRef.__VlemCall_2__is_mem = ((
                                                   ((IData)(__Vfunc_is_mem__17____VlefCall_0__is_any_load) 
                                                    | (IData)(__Vfunc_is_mem__17____VlefCall_1__is_any_store)) 
                                                   | (IData)(__Vfunc_is_mem__17____VlefCall_2__is_sc)) 
                                                  | (IData)(__Vfunc_is_mem__17____VlefCall_3__is_amo_rmw));
                if (vlSelfRef.__VlemCall_2__is_mem) {
                    __Vtask_s_field__27__d = 2U;
                    __Vtask_s_field__27__v = (1U & (IData)(
                                                           (vlSelfRef.__PVT__unnamedblk1__DOT__ms 
                                                            >> 0x00000011U)));
                    __Vtask_s_field__27__f = 6U;
                    VL_ZERO_W(294, __Vtask_s_field__27__z);
                    VL_ASSIGN_W(294, __Vtask_s_field__27__z, Variane_testharness__ConstPool__CONST_hd7b6eff2_0);
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_csr_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 115)->__VnoInFunc_sample(vlSymsp, __Vtask_s_field__27__z, 0U, 3U, (IData)(__Vtask_s_field__27__f), __Vtask_s_field__27__v, (IData)(__Vtask_s_field__27__d), 3U, 0U);
                    __Vtask_s_field__29__d = 2U;
                    __Vtask_s_field__29__v = (1U & (IData)(
                                                           (vlSelfRef.__PVT__unnamedblk1__DOT__ms 
                                                            >> 0x00000012U)));
                    __Vtask_s_field__29__f = 7U;
                    VL_ZERO_W(294, __Vtask_s_field__29__z);
                    VL_ASSIGN_W(294, __Vtask_s_field__29__z, Variane_testharness__ConstPool__CONST_hd7b6eff2_0);
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_csr_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 115)->__VnoInFunc_sample(vlSymsp, __Vtask_s_field__29__z, 0U, 3U, (IData)(__Vtask_s_field__29__f), __Vtask_s_field__29__v, (IData)(__Vtask_s_field__29__d), 3U, 0U);
                    __Vtask_s_field__31__d = 2U;
                    __Vtask_s_field__31__v = (1U & (IData)(
                                                           (vlSelfRef.__PVT__unnamedblk1__DOT__ms 
                                                            >> 0x00000013U)));
                    __Vtask_s_field__31__f = 8U;
                    VL_ZERO_W(294, __Vtask_s_field__31__z);
                    VL_ASSIGN_W(294, __Vtask_s_field__31__z, Variane_testharness__ConstPool__CONST_hd7b6eff2_0);
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_csr_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 115)->__VnoInFunc_sample(vlSymsp, __Vtask_s_field__31__z, 0U, 3U, (IData)(__Vtask_s_field__31__f), __Vtask_s_field__31__v, (IData)(__Vtask_s_field__31__d), 3U, 0U);
                }
                __Vfunc_is_fp_mn__33__m = (0x000001ffU 
                                           & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk3__DOT__unnamedblk4__DOT__r[13U] 
                                              >> 0x00000014U));
                vlSelfRef.__VlemCall_3__is_fp_mn = 0U;
                vlSelfRef.__VlemCall_3__is_fp_mn = 
                    ((0x0064U <= (IData)(__Vfunc_is_fp_mn__33__m)) 
                     & (0x00a1U >= (IData)(__Vfunc_is_fp_mn__33__m)));
                if (vlSelfRef.__VlemCall_3__is_fp_mn) {
                    __Vtask_s_field__34__d = 3U;
                    __Vtask_s_field__34__v = (3U & (IData)(
                                                           (vlSelfRef.__PVT__unnamedblk1__DOT__ms 
                                                            >> 0x0000000dU)));
                    __Vtask_s_field__34__f = 9U;
                    VL_ZERO_W(294, __Vtask_s_field__34__z);
                    VL_ASSIGN_W(294, __Vtask_s_field__34__z, Variane_testharness__ConstPool__CONST_hd7b6eff2_0);
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_csr_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 115)->__VnoInFunc_sample(vlSymsp, __Vtask_s_field__34__z, 0U, 3U, (IData)(__Vtask_s_field__34__f), __Vtask_s_field__34__v, (IData)(__Vtask_s_field__34__d), 3U, 0U);
                }
            }
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk3__DOT__i 
                = ((IData)(1U) + vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk3__DOT__i);
        }
        if ((((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[13U] 
               >> 0x0000001eU) & (~ (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U] 
                                     >> 0x00000010U))) 
             & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U] 
                >> 0x00000012U))) {
            __Vfunc_is_mem__36__m = (0x000001ffU & 
                                     (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[13U] 
                                      >> 0x00000014U));
            vlSelfRef.__VlemCall_4__is_mem = 0U;
            __Vfunc_is_any_load__37__m = __Vfunc_is_mem__36__m;
            __Vfunc_is_any_load__37__Vfuncout = 0U;
            __Vfunc_is_load_mn__38__m = __Vfunc_is_any_load__37__m;
            __Vfunc_is_load_mn__38__Vfuncout = 0U;
            __Vfunc_is_load_mn__38__Vfuncout = ((((
                                                   (((0x000bU 
                                                      == (IData)(__Vfunc_is_load_mn__38__m)) 
                                                     | (0x000cU 
                                                        == (IData)(__Vfunc_is_load_mn__38__m))) 
                                                    | (0x000dU 
                                                       == (IData)(__Vfunc_is_load_mn__38__m))) 
                                                   | (0x000eU 
                                                      == (IData)(__Vfunc_is_load_mn__38__m))) 
                                                  | (0x000fU 
                                                     == (IData)(__Vfunc_is_load_mn__38__m))) 
                                                 | (0x0010U 
                                                    == (IData)(__Vfunc_is_load_mn__38__m))) 
                                                | (0x0011U 
                                                   == (IData)(__Vfunc_is_load_mn__38__m)));
            __Vfunc_is_any_load__37____VlefCall_0__is_load_mn 
                = __Vfunc_is_load_mn__38__Vfuncout;
            __Vfunc_is_fp_load__39__m = __Vfunc_is_any_load__37__m;
            __Vfunc_is_fp_load__39__Vfuncout = 0U;
            __Vfunc_is_fp_load__39__Vfuncout = ((0x0064U 
                                                 == (IData)(__Vfunc_is_fp_load__39__m)) 
                                                | (0x0082U 
                                                   == (IData)(__Vfunc_is_fp_load__39__m)));
            __Vfunc_is_any_load__37____VlefCall_1__is_fp_load 
                = __Vfunc_is_fp_load__39__Vfuncout;
            __Vfunc_is_lr__40__m = __Vfunc_is_any_load__37__m;
            __Vfunc_is_lr__40__Vfuncout = 0U;
            __Vfunc_is_lr__40__Vfuncout = ((0x004eU 
                                            == (IData)(__Vfunc_is_lr__40__m)) 
                                           | (0x0059U 
                                              == (IData)(__Vfunc_is_lr__40__m)));
            __Vfunc_is_any_load__37____VlefCall_2__is_lr 
                = __Vfunc_is_lr__40__Vfuncout;
            __Vfunc_is_any_load__37__Vfuncout = (((IData)(__Vfunc_is_any_load__37____VlefCall_0__is_load_mn) 
                                                  | (IData)(__Vfunc_is_any_load__37____VlefCall_1__is_fp_load)) 
                                                 | (IData)(__Vfunc_is_any_load__37____VlefCall_2__is_lr));
            __Vfunc_is_mem__36____VlefCall_0__is_any_load 
                = __Vfunc_is_any_load__37__Vfuncout;
            __Vfunc_is_any_store__41__m = __Vfunc_is_mem__36__m;
            __Vfunc_is_any_store__41__Vfuncout = 0U;
            __Vfunc_is_store_mn__42__m = __Vfunc_is_any_store__41__m;
            __Vfunc_is_store_mn__42__Vfuncout = 0U;
            __Vfunc_is_store_mn__42__Vfuncout = (((
                                                   (0x0012U 
                                                    == (IData)(__Vfunc_is_store_mn__42__m)) 
                                                   | (0x0013U 
                                                      == (IData)(__Vfunc_is_store_mn__42__m))) 
                                                  | (0x0014U 
                                                     == (IData)(__Vfunc_is_store_mn__42__m))) 
                                                 | (0x0015U 
                                                    == (IData)(__Vfunc_is_store_mn__42__m)));
            __Vfunc_is_any_store__41____VlefCall_0__is_store_mn 
                = __Vfunc_is_store_mn__42__Vfuncout;
            __Vfunc_is_fp_store__43__m = __Vfunc_is_any_store__41__m;
            __Vfunc_is_fp_store__43__Vfuncout = 0U;
            __Vfunc_is_fp_store__43__Vfuncout = ((0x0065U 
                                                  == (IData)(__Vfunc_is_fp_store__43__m)) 
                                                 | (0x0083U 
                                                    == (IData)(__Vfunc_is_fp_store__43__m)));
            __Vfunc_is_any_store__41____VlefCall_1__is_fp_store 
                = __Vfunc_is_fp_store__43__Vfuncout;
            __Vfunc_is_any_store__41__Vfuncout = ((IData)(__Vfunc_is_any_store__41____VlefCall_0__is_store_mn) 
                                                  | (IData)(__Vfunc_is_any_store__41____VlefCall_1__is_fp_store));
            __Vfunc_is_mem__36____VlefCall_1__is_any_store 
                = __Vfunc_is_any_store__41__Vfuncout;
            __Vfunc_is_sc__44__m = __Vfunc_is_mem__36__m;
            __Vfunc_is_sc__44__Vfuncout = 0U;
            __Vfunc_is_sc__44__Vfuncout = ((0x004fU 
                                            == (IData)(__Vfunc_is_sc__44__m)) 
                                           | (0x005aU 
                                              == (IData)(__Vfunc_is_sc__44__m)));
            __Vfunc_is_mem__36____VlefCall_2__is_sc 
                = __Vfunc_is_sc__44__Vfuncout;
            __Vfunc_is_amo_rmw__45__m = __Vfunc_is_mem__36__m;
            __Vfunc_is_amo_rmw__45__Vfuncout = 0U;
            __Vfunc_is_amo_rmw__45__Vfuncout = (((0x0050U 
                                                  <= (IData)(__Vfunc_is_amo_rmw__45__m)) 
                                                 & (0x0058U 
                                                    >= (IData)(__Vfunc_is_amo_rmw__45__m))) 
                                                | ((0x005bU 
                                                    <= (IData)(__Vfunc_is_amo_rmw__45__m)) 
                                                   & (0x0063U 
                                                      >= (IData)(__Vfunc_is_amo_rmw__45__m))));
            __Vfunc_is_mem__36____VlefCall_3__is_amo_rmw 
                = __Vfunc_is_amo_rmw__45__Vfuncout;
            vlSelfRef.__VlemCall_4__is_mem = ((((IData)(__Vfunc_is_mem__36____VlefCall_0__is_any_load) 
                                                | (IData)(__Vfunc_is_mem__36____VlefCall_1__is_any_store)) 
                                               | (IData)(__Vfunc_is_mem__36____VlefCall_2__is_sc)) 
                                              | (IData)(__Vfunc_is_mem__36____VlefCall_3__is_amo_rmw));
            if (vlSelfRef.__VlemCall_4__is_mem) {
                __Vtask_s_field__46__d = 2U;
                __Vtask_s_field__46__v = (1U & (IData)(
                                                       (vlSelfRef.__PVT__unnamedblk1__DOT__ms 
                                                        >> 0x00000011U)));
                __Vtask_s_field__46__f = 6U;
                VL_ZERO_W(294, __Vtask_s_field__46__z);
                VL_ASSIGN_W(294, __Vtask_s_field__46__z, Variane_testharness__ConstPool__CONST_hd7b6eff2_0);
                VL_NULL_CHECK(vlSelfRef.__PVT__cg_csr_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 115)->__VnoInFunc_sample(vlSymsp, __Vtask_s_field__46__z, 0U, 3U, (IData)(__Vtask_s_field__46__f), __Vtask_s_field__46__v, (IData)(__Vtask_s_field__46__d), 3U, 0U);
                __Vtask_s_field__48__d = 2U;
                __Vtask_s_field__48__v = (1U & (IData)(
                                                       (vlSelfRef.__PVT__unnamedblk1__DOT__ms 
                                                        >> 0x00000012U)));
                __Vtask_s_field__48__f = 7U;
                VL_ZERO_W(294, __Vtask_s_field__48__z);
                VL_ASSIGN_W(294, __Vtask_s_field__48__z, Variane_testharness__ConstPool__CONST_hd7b6eff2_0);
                VL_NULL_CHECK(vlSelfRef.__PVT__cg_csr_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 115)->__VnoInFunc_sample(vlSymsp, __Vtask_s_field__48__z, 0U, 3U, (IData)(__Vtask_s_field__48__f), __Vtask_s_field__48__v, (IData)(__Vtask_s_field__48__d), 3U, 0U);
                __Vtask_s_field__50__d = 2U;
                __Vtask_s_field__50__v = (1U & (IData)(
                                                       (vlSelfRef.__PVT__unnamedblk1__DOT__ms 
                                                        >> 0x00000013U)));
                __Vtask_s_field__50__f = 8U;
                VL_ZERO_W(294, __Vtask_s_field__50__z);
                VL_ASSIGN_W(294, __Vtask_s_field__50__z, Variane_testharness__ConstPool__CONST_hd7b6eff2_0);
                VL_NULL_CHECK(vlSelfRef.__PVT__cg_csr_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 115)->__VnoInFunc_sample(vlSymsp, __Vtask_s_field__50__z, 0U, 3U, (IData)(__Vtask_s_field__50__f), __Vtask_s_field__50__v, (IData)(__Vtask_s_field__50__d), 3U, 0U);
            }
            __Vfunc_is_fp_mn__52__m = (0x000001ffU 
                                       & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[13U] 
                                          >> 0x00000014U));
            vlSelfRef.__VlemCall_5__is_fp_mn = 0U;
            vlSelfRef.__VlemCall_5__is_fp_mn = ((0x0064U 
                                                 <= (IData)(__Vfunc_is_fp_mn__52__m)) 
                                                & (0x00a1U 
                                                   >= (IData)(__Vfunc_is_fp_mn__52__m)));
            if (vlSelfRef.__VlemCall_5__is_fp_mn) {
                __Vtask_s_field__53__d = 3U;
                __Vtask_s_field__53__v = (3U & (IData)(
                                                       (vlSelfRef.__PVT__unnamedblk1__DOT__ms 
                                                        >> 0x0000000dU)));
                __Vtask_s_field__53__f = 9U;
                VL_ZERO_W(294, __Vtask_s_field__53__z);
                VL_ASSIGN_W(294, __Vtask_s_field__53__z, Variane_testharness__ConstPool__CONST_hd7b6eff2_0);
                VL_NULL_CHECK(vlSelfRef.__PVT__cg_csr_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 115)->__VnoInFunc_sample(vlSymsp, __Vtask_s_field__53__z, 0U, 3U, (IData)(__Vtask_s_field__53__f), __Vtask_s_field__53__v, (IData)(__Vtask_s_field__53__d), 3U, 0U);
            }
        }
        if (((vlSelfRef.__PVT__unnamedblk1__DOT__c[9U] 
              >> 5U) & ((((1U == (0x00000fffU & (vlSelfRef.__PVT__unnamedblk1__DOT__c[8U] 
                                                 >> 0x00000010U))) 
                          | (2U == (0x00000fffU & (vlSelfRef.__PVT__unnamedblk1__DOT__c[8U] 
                                                   >> 0x00000010U)))) 
                         | (3U == (0x00000fffU & (vlSelfRef.__PVT__unnamedblk1__DOT__c[8U] 
                                                  >> 0x00000010U)))) 
                        | (0x0800U == (0x00000fffU 
                                       & (vlSelfRef.__PVT__unnamedblk1__DOT__c[8U] 
                                          >> 0x00000010U)))))) {
            __Vtask_s_field__55__d = 3U;
            __Vtask_s_field__55__v = (3U & (IData)(
                                                   (vlSelfRef.__PVT__unnamedblk1__DOT__ms 
                                                    >> 0x0000000dU)));
            __Vtask_s_field__55__f = 9U;
            VL_ZERO_W(294, __Vtask_s_field__55__z);
            VL_ASSIGN_W(294, __Vtask_s_field__55__z, Variane_testharness__ConstPool__CONST_hd7b6eff2_0);
            VL_NULL_CHECK(vlSelfRef.__PVT__cg_csr_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/csr_cov.sv", 115)->__VnoInFunc_sample(vlSymsp, __Vtask_s_field__55__z, 0U, 3U, (IData)(__Vtask_s_field__55__f), __Vtask_s_field__55__v, (IData)(__Vtask_s_field__55__d), 3U, 0U);
        }
    } else {
        vlSelfRef.__PVT__icache_touched = 0U;
        vlSelfRef.__PVT__dcache_touched = 0U;
        vlSelfRef.__PVT__irq_pe_q = 0U;
    }
}
