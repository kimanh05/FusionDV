// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

extern const VlWide<18>/*575:0*/ Variane_testharness__ConstPool__CONST_h523eb417_0;

void Variane_testharness_atomic_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_atomic_cov__0(Variane_testharness_atomic_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_atomic_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_atomic_cov__0\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    SData/*8:0*/ __Vfunc_is_atomic__2__m;
    __Vfunc_is_atomic__2__m = 0;
    CData/*0:0*/ __Vfunc_is_atomic__2____VlefCall_2__is_amo_rmw;
    __Vfunc_is_atomic__2____VlefCall_2__is_amo_rmw = 0;
    CData/*0:0*/ __Vfunc_is_atomic__2____VlefCall_1__is_sc;
    __Vfunc_is_atomic__2____VlefCall_1__is_sc = 0;
    CData/*0:0*/ __Vfunc_is_atomic__2____VlefCall_0__is_lr;
    __Vfunc_is_atomic__2____VlefCall_0__is_lr = 0;
    CData/*0:0*/ __Vfunc_is_lr__3__Vfuncout;
    __Vfunc_is_lr__3__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_lr__3__m;
    __Vfunc_is_lr__3__m = 0;
    CData/*0:0*/ __Vfunc_is_sc__4__Vfuncout;
    __Vfunc_is_sc__4__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_sc__4__m;
    __Vfunc_is_sc__4__m = 0;
    CData/*0:0*/ __Vfunc_is_amo_rmw__5__Vfuncout;
    __Vfunc_is_amo_rmw__5__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_amo_rmw__5__m;
    __Vfunc_is_amo_rmw__5__m = 0;
    VlWide<18>/*547:0*/ __Vtask_do_sample__6__r;
    VL_ZERO_W(548, __Vtask_do_sample__6__r);
    CData/*0:0*/ __Vtask_do_sample__6__retired;
    __Vtask_do_sample__6__retired = 0;
    QData/*63:0*/ __Vtask_do_sample__6__cause;
    __Vtask_do_sample__6__cause = 0;
    CData/*1:0*/ __Vtask_do_sample__6__k;
    __Vtask_do_sample__6__k = 0;
    CData/*2:0*/ __Vtask_do_sample__6__cap;
    __Vtask_do_sample__6__cap = 0;
    CData/*0:0*/ __Vtask_do_sample__6__region_ok;
    __Vtask_do_sample__6__region_ok = 0;
    CData/*0:0*/ __Vtask_do_sample__6__page_den;
    __Vtask_do_sample__6__page_den = 0;
    CData/*0:0*/ __Vtask_do_sample__6__acc_den;
    __Vtask_do_sample__6__acc_den = 0;
    CData/*1:0*/ __Vfunc_kind_of__7__Vfuncout;
    __Vfunc_kind_of__7__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_kind_of__7__m;
    __Vfunc_kind_of__7__m = 0;
    CData/*0:0*/ __Vfunc_kind_of__7____VlefCall_2__is_amo_rmw;
    __Vfunc_kind_of__7____VlefCall_2__is_amo_rmw = 0;
    CData/*0:0*/ __Vfunc_kind_of__7____VlefCall_1__is_sc;
    __Vfunc_kind_of__7____VlefCall_1__is_sc = 0;
    CData/*0:0*/ __Vfunc_kind_of__7____VlefCall_0__is_lr;
    __Vfunc_kind_of__7____VlefCall_0__is_lr = 0;
    CData/*0:0*/ __Vfunc_is_lr__8__Vfuncout;
    __Vfunc_is_lr__8__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_lr__8__m;
    __Vfunc_is_lr__8__m = 0;
    CData/*0:0*/ __Vfunc_is_sc__9__Vfuncout;
    __Vfunc_is_sc__9__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_sc__9__m;
    __Vfunc_is_sc__9__m = 0;
    CData/*0:0*/ __Vfunc_is_amo_rmw__10__Vfuncout;
    __Vfunc_is_amo_rmw__10__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_amo_rmw__10__m;
    __Vfunc_is_amo_rmw__10__m = 0;
    CData/*2:0*/ __Vfunc_cap_of__11__Vfuncout;
    __Vfunc_cap_of__11__Vfuncout = 0;
    QData/*63:0*/ __Vfunc_cap_of__11__a;
    __Vfunc_cap_of__11__a = 0;
    CData/*3:0*/ __Vfunc_cap_of__11____VlefCall_0__region_of;
    __Vfunc_cap_of__11____VlefCall_0__region_of = 0;
    CData/*3:0*/ __Vfunc_region_of__12__Vfuncout;
    __Vfunc_region_of__12__Vfuncout = 0;
    QData/*63:0*/ __Vfunc_region_of__12__a;
    __Vfunc_region_of__12__a = 0;
    SData/*8:0*/ __Vfunc_is_atomic__24__m;
    __Vfunc_is_atomic__24__m = 0;
    CData/*0:0*/ __Vfunc_is_atomic__24____VlefCall_2__is_amo_rmw;
    __Vfunc_is_atomic__24____VlefCall_2__is_amo_rmw = 0;
    CData/*0:0*/ __Vfunc_is_atomic__24____VlefCall_1__is_sc;
    __Vfunc_is_atomic__24____VlefCall_1__is_sc = 0;
    CData/*0:0*/ __Vfunc_is_atomic__24____VlefCall_0__is_lr;
    __Vfunc_is_atomic__24____VlefCall_0__is_lr = 0;
    CData/*0:0*/ __Vfunc_is_lr__25__Vfuncout;
    __Vfunc_is_lr__25__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_lr__25__m;
    __Vfunc_is_lr__25__m = 0;
    CData/*0:0*/ __Vfunc_is_sc__26__Vfuncout;
    __Vfunc_is_sc__26__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_sc__26__m;
    __Vfunc_is_sc__26__m = 0;
    CData/*0:0*/ __Vfunc_is_amo_rmw__27__Vfuncout;
    __Vfunc_is_amo_rmw__27__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_amo_rmw__27__m;
    __Vfunc_is_amo_rmw__27__m = 0;
    VlWide<18>/*547:0*/ __Vtask_do_sample__28__r;
    VL_ZERO_W(548, __Vtask_do_sample__28__r);
    CData/*0:0*/ __Vtask_do_sample__28__retired;
    __Vtask_do_sample__28__retired = 0;
    QData/*63:0*/ __Vtask_do_sample__28__cause;
    __Vtask_do_sample__28__cause = 0;
    CData/*1:0*/ __Vtask_do_sample__28__k;
    __Vtask_do_sample__28__k = 0;
    CData/*2:0*/ __Vtask_do_sample__28__cap;
    __Vtask_do_sample__28__cap = 0;
    CData/*0:0*/ __Vtask_do_sample__28__region_ok;
    __Vtask_do_sample__28__region_ok = 0;
    CData/*0:0*/ __Vtask_do_sample__28__page_den;
    __Vtask_do_sample__28__page_den = 0;
    CData/*0:0*/ __Vtask_do_sample__28__acc_den;
    __Vtask_do_sample__28__acc_den = 0;
    CData/*1:0*/ __Vfunc_kind_of__29__Vfuncout;
    __Vfunc_kind_of__29__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_kind_of__29__m;
    __Vfunc_kind_of__29__m = 0;
    CData/*0:0*/ __Vfunc_kind_of__29____VlefCall_2__is_amo_rmw;
    __Vfunc_kind_of__29____VlefCall_2__is_amo_rmw = 0;
    CData/*0:0*/ __Vfunc_kind_of__29____VlefCall_1__is_sc;
    __Vfunc_kind_of__29____VlefCall_1__is_sc = 0;
    CData/*0:0*/ __Vfunc_kind_of__29____VlefCall_0__is_lr;
    __Vfunc_kind_of__29____VlefCall_0__is_lr = 0;
    CData/*0:0*/ __Vfunc_is_lr__30__Vfuncout;
    __Vfunc_is_lr__30__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_lr__30__m;
    __Vfunc_is_lr__30__m = 0;
    CData/*0:0*/ __Vfunc_is_sc__31__Vfuncout;
    __Vfunc_is_sc__31__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_sc__31__m;
    __Vfunc_is_sc__31__m = 0;
    CData/*0:0*/ __Vfunc_is_amo_rmw__32__Vfuncout;
    __Vfunc_is_amo_rmw__32__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_amo_rmw__32__m;
    __Vfunc_is_amo_rmw__32__m = 0;
    CData/*2:0*/ __Vfunc_cap_of__33__Vfuncout;
    __Vfunc_cap_of__33__Vfuncout = 0;
    QData/*63:0*/ __Vfunc_cap_of__33__a;
    __Vfunc_cap_of__33__a = 0;
    CData/*3:0*/ __Vfunc_cap_of__33____VlefCall_0__region_of;
    __Vfunc_cap_of__33____VlefCall_0__region_of = 0;
    CData/*3:0*/ __Vfunc_region_of__34__Vfuncout;
    __Vfunc_region_of__34__Vfuncout = 0;
    QData/*63:0*/ __Vfunc_region_of__34__a;
    __Vfunc_region_of__34__a = 0;
    VlWide<18>/*575:0*/ __Vtemp_1;
    IData/*31:0*/ __VExpandSel_Lsb_1;
    IData/*31:0*/ __VExpandSel_WordIdx_2;
    IData/*31:0*/ __VExpandSel_LoShift_2;
    CData/*0:0*/ __VExpandSel_Aligned_2;
    IData/*31:0*/ __VExpandSel_HiShift_2;
    IData/*31:0*/ __VExpandSel_HiMask_2;
    // Body
    if ((8U & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_rstgen_main__DOT__i_rstgen_bypass__DOT__synch_regs_q))) {
        vlSelfRef.__PVT__unnamedblk1__DOT__i = 0U;
        while ((2U > vlSelfRef.__PVT__unnamedblk1__DOT__i)) {
            __VExpandSel_Lsb_1 = ((IData)(0x000001b4U) 
                                  + (0x000007ffU & 
                                     ((IData)(0x00000224U) 
                                      * vlSelfRef.__PVT__unnamedblk1__DOT__i)));
            __Vfunc_is_atomic__2__m = (0x000001ffU 
                                       & (((0U == (0x0000001fU 
                                                   & __VExpandSel_Lsb_1))
                                            ? 0U : 
                                           (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                            [(((IData)(8U) 
                                               + __VExpandSel_Lsb_1) 
                                              >> 5U)] 
                                            << ((IData)(0x00000020U) 
                                                - (0x0000001fU 
                                                   & __VExpandSel_Lsb_1)))) 
                                          | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                             [(__VExpandSel_Lsb_1 
                                               >> 5U)] 
                                             >> (0x0000001fU 
                                                 & __VExpandSel_Lsb_1))));
            vlSelfRef.__VlemCall_0__is_atomic = 0U;
            __Vfunc_is_lr__3__m = __Vfunc_is_atomic__2__m;
            __Vfunc_is_lr__3__Vfuncout = 0U;
            __Vfunc_is_lr__3__Vfuncout = ((0x004eU 
                                           == (IData)(__Vfunc_is_lr__3__m)) 
                                          | (0x0059U 
                                             == (IData)(__Vfunc_is_lr__3__m)));
            __Vfunc_is_atomic__2____VlefCall_0__is_lr 
                = __Vfunc_is_lr__3__Vfuncout;
            __Vfunc_is_sc__4__m = __Vfunc_is_atomic__2__m;
            __Vfunc_is_sc__4__Vfuncout = 0U;
            __Vfunc_is_sc__4__Vfuncout = ((0x004fU 
                                           == (IData)(__Vfunc_is_sc__4__m)) 
                                          | (0x005aU 
                                             == (IData)(__Vfunc_is_sc__4__m)));
            __Vfunc_is_atomic__2____VlefCall_1__is_sc 
                = __Vfunc_is_sc__4__Vfuncout;
            __Vfunc_is_amo_rmw__5__m = __Vfunc_is_atomic__2__m;
            __Vfunc_is_amo_rmw__5__Vfuncout = 0U;
            __Vfunc_is_amo_rmw__5__Vfuncout = (((0x0050U 
                                                 <= (IData)(__Vfunc_is_amo_rmw__5__m)) 
                                                & (0x0058U 
                                                   >= (IData)(__Vfunc_is_amo_rmw__5__m))) 
                                               | ((0x005bU 
                                                   <= (IData)(__Vfunc_is_amo_rmw__5__m)) 
                                                  & (0x0063U 
                                                     >= (IData)(__Vfunc_is_amo_rmw__5__m))));
            __Vfunc_is_atomic__2____VlefCall_2__is_amo_rmw 
                = __Vfunc_is_amo_rmw__5__Vfuncout;
            vlSelfRef.__VlemCall_0__is_atomic = (((IData)(__Vfunc_is_atomic__2____VlefCall_0__is_lr) 
                                                  | (IData)(__Vfunc_is_atomic__2____VlefCall_1__is_sc)) 
                                                 | (IData)(__Vfunc_is_atomic__2____VlefCall_2__is_amo_rmw));
            if ((((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                   [(((IData)(0x00000223U) + (0x000007ffU 
                                              & ((IData)(0x00000224U) 
                                                 * vlSelfRef.__PVT__unnamedblk1__DOT__i))) 
                     >> 5U)] >> (0x0000001fU & ((IData)(0x00000223U) 
                                                + (0x000007ffU 
                                                   & ((IData)(0x00000224U) 
                                                      * vlSelfRef.__PVT__unnamedblk1__DOT__i))))) 
                  & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                     [(((IData)(0x00000191U) + (0x000007ffU 
                                                & ((IData)(0x00000224U) 
                                                   * vlSelfRef.__PVT__unnamedblk1__DOT__i))) 
                       >> 5U)] >> (0x0000001fU & ((IData)(0x00000191U) 
                                                  + 
                                                  (0x000007ffU 
                                                   & ((IData)(0x00000224U) 
                                                      * vlSelfRef.__PVT__unnamedblk1__DOT__i)))))) 
                 & (IData)(vlSelfRef.__VlemCall_0__is_atomic))) {
                __Vtask_do_sample__6__cause = 0ULL;
                __Vtask_do_sample__6__retired = 1U;
                if ((0x0447U >= (0x000007ffU & ((IData)(0x00000224U) 
                                                * vlSelfRef.__PVT__unnamedblk1__DOT__i)))) {
                    __VExpandSel_WordIdx_2 = (0x0000003fU 
                                              & (((IData)(0x00000224U) 
                                                  * vlSelfRef.__PVT__unnamedblk1__DOT__i) 
                                                 >> 5U));
                    __VExpandSel_LoShift_2 = (0x0000001fU 
                                              & ((IData)(0x00000224U) 
                                                 * vlSelfRef.__PVT__unnamedblk1__DOT__i));
                    __VExpandSel_Aligned_2 = (0U == __VExpandSel_LoShift_2);
                    if (__VExpandSel_Aligned_2) {
                        __VExpandSel_HiShift_2 = 0U;
                        __VExpandSel_HiMask_2 = 0U;
                    } else {
                        __VExpandSel_HiShift_2 = ((IData)(0x00000020U) 
                                                  - __VExpandSel_LoShift_2);
                        __VExpandSel_HiMask_2 = 0xffffffffU;
                    }
                    __Vtemp_1[0U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                       [((IData)(1U) 
                                         + __VExpandSel_WordIdx_2)] 
                                       << __VExpandSel_HiShift_2) 
                                      & __VExpandSel_HiMask_2) 
                                     | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [__VExpandSel_WordIdx_2] 
                                        >> __VExpandSel_LoShift_2));
                    __Vtemp_1[1U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                       [((IData)(2U) 
                                         + __VExpandSel_WordIdx_2)] 
                                       << __VExpandSel_HiShift_2) 
                                      & __VExpandSel_HiMask_2) 
                                     | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(1U) 
                                          + __VExpandSel_WordIdx_2)] 
                                        >> __VExpandSel_LoShift_2));
                    __Vtemp_1[2U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                       [((IData)(3U) 
                                         + __VExpandSel_WordIdx_2)] 
                                       << __VExpandSel_HiShift_2) 
                                      & __VExpandSel_HiMask_2) 
                                     | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(2U) 
                                          + __VExpandSel_WordIdx_2)] 
                                        >> __VExpandSel_LoShift_2));
                    __Vtemp_1[3U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                       [((IData)(4U) 
                                         + __VExpandSel_WordIdx_2)] 
                                       << __VExpandSel_HiShift_2) 
                                      & __VExpandSel_HiMask_2) 
                                     | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(3U) 
                                          + __VExpandSel_WordIdx_2)] 
                                        >> __VExpandSel_LoShift_2));
                    __Vtemp_1[4U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                       [((IData)(5U) 
                                         + __VExpandSel_WordIdx_2)] 
                                       << __VExpandSel_HiShift_2) 
                                      & __VExpandSel_HiMask_2) 
                                     | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(4U) 
                                          + __VExpandSel_WordIdx_2)] 
                                        >> __VExpandSel_LoShift_2));
                    __Vtemp_1[5U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                       [((IData)(6U) 
                                         + __VExpandSel_WordIdx_2)] 
                                       << __VExpandSel_HiShift_2) 
                                      & __VExpandSel_HiMask_2) 
                                     | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(5U) 
                                          + __VExpandSel_WordIdx_2)] 
                                        >> __VExpandSel_LoShift_2));
                    __Vtemp_1[6U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                       [((IData)(7U) 
                                         + __VExpandSel_WordIdx_2)] 
                                       << __VExpandSel_HiShift_2) 
                                      & __VExpandSel_HiMask_2) 
                                     | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(6U) 
                                          + __VExpandSel_WordIdx_2)] 
                                        >> __VExpandSel_LoShift_2));
                    __Vtemp_1[7U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                       [((IData)(8U) 
                                         + __VExpandSel_WordIdx_2)] 
                                       << __VExpandSel_HiShift_2) 
                                      & __VExpandSel_HiMask_2) 
                                     | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(7U) 
                                          + __VExpandSel_WordIdx_2)] 
                                        >> __VExpandSel_LoShift_2));
                    __Vtemp_1[8U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                       [((IData)(9U) 
                                         + __VExpandSel_WordIdx_2)] 
                                       << __VExpandSel_HiShift_2) 
                                      & __VExpandSel_HiMask_2) 
                                     | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(8U) 
                                          + __VExpandSel_WordIdx_2)] 
                                        >> __VExpandSel_LoShift_2));
                    __Vtemp_1[9U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                       [((IData)(0x0000000aU) 
                                         + __VExpandSel_WordIdx_2)] 
                                       << __VExpandSel_HiShift_2) 
                                      & __VExpandSel_HiMask_2) 
                                     | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(9U) 
                                          + __VExpandSel_WordIdx_2)] 
                                        >> __VExpandSel_LoShift_2));
                    __Vtemp_1[10U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(0x0000000bU) 
                                          + __VExpandSel_WordIdx_2)] 
                                        << __VExpandSel_HiShift_2) 
                                       & __VExpandSel_HiMask_2) 
                                      | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                         [((IData)(0x0000000aU) 
                                           + __VExpandSel_WordIdx_2)] 
                                         >> __VExpandSel_LoShift_2));
                    __Vtemp_1[11U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(0x0000000cU) 
                                          + __VExpandSel_WordIdx_2)] 
                                        << __VExpandSel_HiShift_2) 
                                       & __VExpandSel_HiMask_2) 
                                      | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                         [((IData)(0x0000000bU) 
                                           + __VExpandSel_WordIdx_2)] 
                                         >> __VExpandSel_LoShift_2));
                    __Vtemp_1[12U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(0x0000000dU) 
                                          + __VExpandSel_WordIdx_2)] 
                                        << __VExpandSel_HiShift_2) 
                                       & __VExpandSel_HiMask_2) 
                                      | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                         [((IData)(0x0000000cU) 
                                           + __VExpandSel_WordIdx_2)] 
                                         >> __VExpandSel_LoShift_2));
                    __Vtemp_1[13U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(0x0000000eU) 
                                          + __VExpandSel_WordIdx_2)] 
                                        << __VExpandSel_HiShift_2) 
                                       & __VExpandSel_HiMask_2) 
                                      | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                         [((IData)(0x0000000dU) 
                                           + __VExpandSel_WordIdx_2)] 
                                         >> __VExpandSel_LoShift_2));
                    __Vtemp_1[14U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(0x0000000fU) 
                                          + __VExpandSel_WordIdx_2)] 
                                        << __VExpandSel_HiShift_2) 
                                       & __VExpandSel_HiMask_2) 
                                      | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                         [((IData)(0x0000000eU) 
                                           + __VExpandSel_WordIdx_2)] 
                                         >> __VExpandSel_LoShift_2));
                    __Vtemp_1[15U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(0x00000010U) 
                                          + __VExpandSel_WordIdx_2)] 
                                        << __VExpandSel_HiShift_2) 
                                       & __VExpandSel_HiMask_2) 
                                      | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                         [((IData)(0x0000000fU) 
                                           + __VExpandSel_WordIdx_2)] 
                                         >> __VExpandSel_LoShift_2));
                    __Vtemp_1[16U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(0x00000011U) 
                                          + __VExpandSel_WordIdx_2)] 
                                        << __VExpandSel_HiShift_2) 
                                       & __VExpandSel_HiMask_2) 
                                      | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                         [((IData)(0x00000010U) 
                                           + __VExpandSel_WordIdx_2)] 
                                         >> __VExpandSel_LoShift_2));
                    __Vtemp_1[17U] = (((((0x00000011U 
                                          <= __VExpandSel_WordIdx_2)
                                          ? 0U : vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                         [((IData)(0x00000012U) 
                                           + __VExpandSel_WordIdx_2)]) 
                                        << __VExpandSel_HiShift_2) 
                                       & __VExpandSel_HiMask_2) 
                                      | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                         [((IData)(0x00000011U) 
                                           + __VExpandSel_WordIdx_2)] 
                                         >> __VExpandSel_LoShift_2));
                } else {
                    VL_ASSIGN_W(548, __Vtemp_1, Variane_testharness__ConstPool__CONST_h523eb417_0);
                }
                __Vtask_do_sample__6__r[0U] = __Vtemp_1[0U];
                __Vtask_do_sample__6__r[1U] = __Vtemp_1[1U];
                __Vtask_do_sample__6__r[2U] = __Vtemp_1[2U];
                __Vtask_do_sample__6__r[3U] = __Vtemp_1[3U];
                __Vtask_do_sample__6__r[4U] = __Vtemp_1[4U];
                __Vtask_do_sample__6__r[5U] = __Vtemp_1[5U];
                __Vtask_do_sample__6__r[6U] = __Vtemp_1[6U];
                __Vtask_do_sample__6__r[7U] = __Vtemp_1[7U];
                __Vtask_do_sample__6__r[8U] = __Vtemp_1[8U];
                __Vtask_do_sample__6__r[9U] = __Vtemp_1[9U];
                __Vtask_do_sample__6__r[10U] = __Vtemp_1[10U];
                __Vtask_do_sample__6__r[11U] = __Vtemp_1[11U];
                __Vtask_do_sample__6__r[12U] = __Vtemp_1[12U];
                __Vtask_do_sample__6__r[13U] = __Vtemp_1[13U];
                __Vtask_do_sample__6__r[14U] = __Vtemp_1[14U];
                __Vtask_do_sample__6__r[15U] = __Vtemp_1[15U];
                __Vtask_do_sample__6__r[16U] = __Vtemp_1[16U];
                __Vtask_do_sample__6__r[17U] = (0x0000000fU 
                                                & __Vtemp_1[17U]);
                {
                    __Vtask_do_sample__6__k = 0;
                    __Vtask_do_sample__6__cap = 0;
                    __Vtask_do_sample__6__region_ok = 0U;
                    __Vtask_do_sample__6__page_den = 0U;
                    __Vtask_do_sample__6__acc_den = 0U;
                    __Vfunc_kind_of__7__m = (0x000001ffU 
                                             & (__Vtask_do_sample__6__r[13U] 
                                                >> 0x00000014U));
                    {
                        __Vfunc_kind_of__7__Vfuncout = 0;
                        __Vfunc_is_lr__8__m = __Vfunc_kind_of__7__m;
                        __Vfunc_is_lr__8__Vfuncout = 0U;
                        __Vfunc_is_lr__8__Vfuncout 
                            = ((0x004eU == (IData)(__Vfunc_is_lr__8__m)) 
                               | (0x0059U == (IData)(__Vfunc_is_lr__8__m)));
                        __Vfunc_kind_of__7____VlefCall_0__is_lr 
                            = __Vfunc_is_lr__8__Vfuncout;
                        if (__Vfunc_kind_of__7____VlefCall_0__is_lr) {
                            __Vfunc_kind_of__7__Vfuncout = 0U;
                            goto __Vlabel1;
                        }
                        __Vfunc_is_sc__9__m = __Vfunc_kind_of__7__m;
                        __Vfunc_is_sc__9__Vfuncout = 0U;
                        __Vfunc_is_sc__9__Vfuncout 
                            = ((0x004fU == (IData)(__Vfunc_is_sc__9__m)) 
                               | (0x005aU == (IData)(__Vfunc_is_sc__9__m)));
                        __Vfunc_kind_of__7____VlefCall_1__is_sc 
                            = __Vfunc_is_sc__9__Vfuncout;
                        if (__Vfunc_kind_of__7____VlefCall_1__is_sc) {
                            __Vfunc_kind_of__7__Vfuncout = 1U;
                            goto __Vlabel1;
                        }
                        __Vfunc_is_amo_rmw__10__m = __Vfunc_kind_of__7__m;
                        __Vfunc_is_amo_rmw__10__Vfuncout = 0U;
                        __Vfunc_is_amo_rmw__10__Vfuncout 
                            = (((0x0050U <= (IData)(__Vfunc_is_amo_rmw__10__m)) 
                                & (0x0058U >= (IData)(__Vfunc_is_amo_rmw__10__m))) 
                               | ((0x005bU <= (IData)(__Vfunc_is_amo_rmw__10__m)) 
                                  & (0x0063U >= (IData)(__Vfunc_is_amo_rmw__10__m))));
                        __Vfunc_kind_of__7____VlefCall_2__is_amo_rmw 
                            = __Vfunc_is_amo_rmw__10__Vfuncout;
                        if (__Vfunc_kind_of__7____VlefCall_2__is_amo_rmw) {
                            __Vfunc_kind_of__7__Vfuncout = 2U;
                            goto __Vlabel1;
                        }
                        __Vfunc_kind_of__7__Vfuncout = 3U;
                        __Vlabel1: ;
                    }
                    __Vtask_do_sample__6__k = __Vfunc_kind_of__7__Vfuncout;
                    if ((3U == (IData)(__Vtask_do_sample__6__k))) {
                        goto __Vlabel0;
                    }
                    __Vfunc_cap_of__11__a = (((QData)((IData)(__Vtask_do_sample__6__r[12U])) 
                                              << 0x0000002fU) 
                                             | (((QData)((IData)(__Vtask_do_sample__6__r[11U])) 
                                                 << 0x0000000fU) 
                                                | ((QData)((IData)(__Vtask_do_sample__6__r[10U])) 
                                                   >> 0x00000011U)));
                    __Vfunc_cap_of__11__Vfuncout = 0;
                    __Vfunc_region_of__12__a = __Vfunc_cap_of__11__a;
                    {
                        __Vfunc_region_of__12__Vfuncout = 0;
                        if (((0x0000000080000000ULL 
                              <= __Vfunc_region_of__12__a) 
                             & (0x0000000090000000ULL 
                                > __Vfunc_region_of__12__a))) {
                            __Vfunc_region_of__12__Vfuncout = 0U;
                            goto __Vlabel2;
                        }
                        if (((0x0000000008000000ULL 
                              <= __Vfunc_region_of__12__a) 
                             & (0x0000000008010000ULL 
                                > __Vfunc_region_of__12__a))) {
                            __Vfunc_region_of__12__Vfuncout = 1U;
                            goto __Vlabel2;
                        }
                        if (((0x0000000010020000ULL 
                              <= __Vfunc_region_of__12__a) 
                             & (0x0000000010021000ULL 
                                > __Vfunc_region_of__12__a))) {
                            __Vfunc_region_of__12__Vfuncout = 2U;
                            goto __Vlabel2;
                        }
                        if (((0x000000000c000000ULL 
                              <= __Vfunc_region_of__12__a) 
                             & (0x0000000010000000ULL 
                                > __Vfunc_region_of__12__a))) {
                            __Vfunc_region_of__12__Vfuncout = 3U;
                            goto __Vlabel2;
                        }
                        if (((0x0000000002000000ULL 
                              <= __Vfunc_region_of__12__a) 
                             & (0x0000000002010000ULL 
                                > __Vfunc_region_of__12__a))) {
                            __Vfunc_region_of__12__Vfuncout = 4U;
                            goto __Vlabel2;
                        }
                        if (((0x0000000002010000ULL 
                              <= __Vfunc_region_of__12__a) 
                             & (0x0000000002011000ULL 
                                > __Vfunc_region_of__12__a))) {
                            __Vfunc_region_of__12__Vfuncout = 5U;
                            goto __Vlabel2;
                        }
                        if (((0x0000000000110000ULL 
                              <= __Vfunc_region_of__12__a) 
                             & (0x0000000000111000ULL 
                                > __Vfunc_region_of__12__a))) {
                            __Vfunc_region_of__12__Vfuncout = 6U;
                            goto __Vlabel2;
                        }
                        if (((0x0000000000100000ULL 
                              <= __Vfunc_region_of__12__a) 
                             & (0x0000000000101000ULL 
                                > __Vfunc_region_of__12__a))) {
                            __Vfunc_region_of__12__Vfuncout = 7U;
                            goto __Vlabel2;
                        }
                        if (((0x0000000000001000ULL 
                              <= __Vfunc_region_of__12__a) 
                             & (0x0000000000002000ULL 
                                > __Vfunc_region_of__12__a))) {
                            __Vfunc_region_of__12__Vfuncout = 8U;
                            goto __Vlabel2;
                        }
                        if (((0x0000000000010000ULL 
                              <= __Vfunc_region_of__12__a) 
                             & (0x0000000000020000ULL 
                                > __Vfunc_region_of__12__a))) {
                            __Vfunc_region_of__12__Vfuncout = 9U;
                            goto __Vlabel2;
                        }
                        if ((0x0000000000001000ULL 
                             > __Vfunc_region_of__12__a)) {
                            __Vfunc_region_of__12__Vfuncout = 0x0aU;
                            goto __Vlabel2;
                        }
                        __Vfunc_region_of__12__Vfuncout = 0x0bU;
                        __Vlabel2: ;
                    }
                    __Vfunc_cap_of__11____VlefCall_0__region_of 
                        = __Vfunc_region_of__12__Vfuncout;
                    __Vfunc_cap_of__11__Vfuncout = 
                        ((8U & (IData)(__Vfunc_cap_of__11____VlefCall_0__region_of))
                          ? ((4U & (IData)(__Vfunc_cap_of__11____VlefCall_0__region_of))
                              ? 4U : ((2U & (IData)(__Vfunc_cap_of__11____VlefCall_0__region_of))
                                       ? 4U : ((1U 
                                                & (IData)(__Vfunc_cap_of__11____VlefCall_0__region_of))
                                                ? 3U
                                                : 2U)))
                          : ((4U & (IData)(__Vfunc_cap_of__11____VlefCall_0__region_of))
                              ? 2U : ((2U & (IData)(__Vfunc_cap_of__11____VlefCall_0__region_of))
                                       ? 2U : ((1U 
                                                & (IData)(__Vfunc_cap_of__11____VlefCall_0__region_of))
                                                ? 1U
                                                : 0U))));
                    __Vtask_do_sample__6__cap = __Vfunc_cap_of__11__Vfuncout;
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_atomic_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 139)->__VnoInFunc_sample(vlSymsp, 
                                                                                (0x000001ffU 
                                                                                & (__Vtask_do_sample__6__r[13U] 
                                                                                >> 0x00000014U)), (IData)(__Vtask_do_sample__6__k), __Vtask_do_sample__6__retired, 
                                                                                (((QData)((IData)(__Vtask_do_sample__6__r[2U])) 
                                                                                << 0x00000033U) 
                                                                                | (((QData)((IData)(__Vtask_do_sample__6__r[1U])) 
                                                                                << 0x00000013U) 
                                                                                | ((QData)((IData)(__Vtask_do_sample__6__r[0U])) 
                                                                                >> 0x0000000dU))), 
                                                                                (3U 
                                                                                & (__Vtask_do_sample__6__r[14U] 
                                                                                >> 0x00000018U)), (IData)(__Vtask_do_sample__6__cap));
                    __Vtask_do_sample__6__region_ok 
                        = ((2U == (IData)(__Vtask_do_sample__6__k))
                            ? (((0U == (IData)(__Vtask_do_sample__6__cap)) 
                                | (1U == (IData)(__Vtask_do_sample__6__cap))) 
                               | (2U == (IData)(__Vtask_do_sample__6__cap)))
                            : ((0U == (IData)(__Vtask_do_sample__6__cap)) 
                               | (1U == (IData)(__Vtask_do_sample__6__cap))));
                    __Vtask_do_sample__6__page_den 
                        = ((~ (IData)(__Vtask_do_sample__6__retired)) 
                           & ((0x000000000000000dULL 
                               == __Vtask_do_sample__6__cause) 
                              | (0x000000000000000fULL 
                                 == __Vtask_do_sample__6__cause)));
                    __Vtask_do_sample__6__acc_den = 
                        ((~ (IData)(__Vtask_do_sample__6__retired)) 
                         & ((5ULL == __Vtask_do_sample__6__cause) 
                            | (7ULL == __Vtask_do_sample__6__cause)));
                    if ((0U == (IData)(__Vtask_do_sample__6__k))) {
                        if (__Vtask_do_sample__6__retired) {
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_atomic_permission_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 146)->__VnoInFunc_sample(vlSymsp, 0U, 0U, 
                                                                                (3U 
                                                                                & (__Vtask_do_sample__6__r[14U] 
                                                                                >> 0x00000018U)));
                        }
                        if (((IData)(__Vtask_do_sample__6__page_den) 
                             | ((IData)(__Vtask_do_sample__6__acc_den) 
                                & (IData)(__Vtask_do_sample__6__region_ok)))) {
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_atomic_permission_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 147)->__VnoInFunc_sample(vlSymsp, 1U, 0U, 
                                                                                (3U 
                                                                                & (__Vtask_do_sample__6__r[14U] 
                                                                                >> 0x00000018U)));
                        }
                    } else if ((1U == (IData)(__Vtask_do_sample__6__k))) {
                        if (__Vtask_do_sample__6__retired) {
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_atomic_permission_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 150)->__VnoInFunc_sample(vlSymsp, 2U, 0U, 
                                                                                (3U 
                                                                                & (__Vtask_do_sample__6__r[14U] 
                                                                                >> 0x00000018U)));
                        }
                        if (((IData)(__Vtask_do_sample__6__page_den) 
                             | ((IData)(__Vtask_do_sample__6__acc_den) 
                                & (IData)(__Vtask_do_sample__6__region_ok)))) {
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_atomic_permission_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 151)->__VnoInFunc_sample(vlSymsp, 3U, 0U, 
                                                                                (3U 
                                                                                & (__Vtask_do_sample__6__r[14U] 
                                                                                >> 0x00000018U)));
                        }
                    } else if ((2U == (IData)(__Vtask_do_sample__6__k))) {
                        if (__Vtask_do_sample__6__retired) {
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_atomic_permission_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 154)->__VnoInFunc_sample(vlSymsp, 6U, 1U, 
                                                                                (3U 
                                                                                & (__Vtask_do_sample__6__r[14U] 
                                                                                >> 0x00000018U)));
                        }
                        if (((IData)(__Vtask_do_sample__6__page_den) 
                             | ((IData)(__Vtask_do_sample__6__acc_den) 
                                & (IData)(__Vtask_do_sample__6__region_ok)))) {
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_atomic_permission_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 155)->__VnoInFunc_sample(vlSymsp, 7U, 1U, 
                                                                                (3U 
                                                                                & (__Vtask_do_sample__6__r[14U] 
                                                                                >> 0x00000018U)));
                        }
                        if (((IData)(__Vtask_do_sample__6__retired) 
                             & (IData)(__Vtask_do_sample__6__region_ok))) {
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_atomic_permission_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 156)->__VnoInFunc_sample(vlSymsp, 8U, 1U, 
                                                                                (3U 
                                                                                & (__Vtask_do_sample__6__r[14U] 
                                                                                >> 0x00000018U)));
                        }
                        if (((IData)(__Vtask_do_sample__6__acc_den) 
                             & (~ (IData)(__Vtask_do_sample__6__region_ok)))) {
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_atomic_permission_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 157)->__VnoInFunc_sample(vlSymsp, 9U, 1U, 
                                                                                (3U 
                                                                                & (__Vtask_do_sample__6__r[14U] 
                                                                                >> 0x00000018U)));
                        }
                    }
                    if (((0U == (IData)(__Vtask_do_sample__6__k)) 
                         | (1U == (IData)(__Vtask_do_sample__6__k)))) {
                        if (((IData)(__Vtask_do_sample__6__retired) 
                             & (IData)(__Vtask_do_sample__6__region_ok))) {
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_atomic_permission_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 162)->__VnoInFunc_sample(vlSymsp, 4U, 0U, 
                                                                                (3U 
                                                                                & (__Vtask_do_sample__6__r[14U] 
                                                                                >> 0x00000018U)));
                        }
                        if (((IData)(__Vtask_do_sample__6__acc_den) 
                             & (~ (IData)(__Vtask_do_sample__6__region_ok)))) {
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_atomic_permission_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 163)->__VnoInFunc_sample(vlSymsp, 5U, 0U, 
                                                                                (3U 
                                                                                & (__Vtask_do_sample__6__r[14U] 
                                                                                >> 0x00000018U)));
                        }
                    }
                    __Vlabel0: ;
                }
            }
            vlSelfRef.__PVT__unnamedblk1__DOT__i = 
                ((IData)(1U) + vlSelfRef.__PVT__unnamedblk1__DOT__i);
        }
        __Vfunc_is_atomic__24__m = (0x000001ffU & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[13U] 
                                                   >> 0x00000014U));
        __Vfunc_is_lr__25__m = __Vfunc_is_atomic__24__m;
        __Vfunc_is_lr__25__Vfuncout = ((0x004eU == (IData)(__Vfunc_is_lr__25__m)) 
                                       | (0x0059U == (IData)(__Vfunc_is_lr__25__m)));
        __Vfunc_is_atomic__24____VlefCall_0__is_lr 
            = __Vfunc_is_lr__25__Vfuncout;
        __Vfunc_is_sc__26__m = __Vfunc_is_atomic__24__m;
        __Vfunc_is_sc__26__Vfuncout = ((0x004fU == (IData)(__Vfunc_is_sc__26__m)) 
                                       | (0x005aU == (IData)(__Vfunc_is_sc__26__m)));
        __Vfunc_is_atomic__24____VlefCall_1__is_sc 
            = __Vfunc_is_sc__26__Vfuncout;
        __Vfunc_is_amo_rmw__27__m = __Vfunc_is_atomic__24__m;
        __Vfunc_is_amo_rmw__27__Vfuncout = (((0x0050U 
                                              <= (IData)(__Vfunc_is_amo_rmw__27__m)) 
                                             & (0x0058U 
                                                >= (IData)(__Vfunc_is_amo_rmw__27__m))) 
                                            | ((0x005bU 
                                                <= (IData)(__Vfunc_is_amo_rmw__27__m)) 
                                               & (0x0063U 
                                                  >= (IData)(__Vfunc_is_amo_rmw__27__m))));
        __Vfunc_is_atomic__24____VlefCall_2__is_amo_rmw 
            = __Vfunc_is_amo_rmw__27__Vfuncout;
        vlSelfRef.__VlemCall_1__is_atomic = (((IData)(__Vfunc_is_atomic__24____VlefCall_0__is_lr) 
                                              | (IData)(__Vfunc_is_atomic__24____VlefCall_1__is_sc)) 
                                             | (IData)(__Vfunc_is_atomic__24____VlefCall_2__is_amo_rmw));
        if (((((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[12U] 
                >> 0x00000011U) & (0U == (0x00010020U 
                                          & vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U]))) 
              & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U] 
                 >> 0x00000012U)) & (IData)(vlSelfRef.__VlemCall_1__is_atomic))) {
            __Vtask_do_sample__28__cause = (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U])) 
                                             << 0x0000002fU) 
                                            | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[20U])) 
                                                << 0x0000000fU) 
                                               | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[19U])) 
                                                  >> 0x00000011U)));
            __Vtask_do_sample__28__retired = 0U;
            __Vtask_do_sample__28__r[0U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[0U];
            __Vtask_do_sample__28__r[1U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[1U];
            __Vtask_do_sample__28__r[2U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[2U];
            __Vtask_do_sample__28__r[3U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[3U];
            __Vtask_do_sample__28__r[4U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[4U];
            __Vtask_do_sample__28__r[5U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[5U];
            __Vtask_do_sample__28__r[6U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[6U];
            __Vtask_do_sample__28__r[7U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[7U];
            __Vtask_do_sample__28__r[8U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[8U];
            __Vtask_do_sample__28__r[9U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[9U];
            __Vtask_do_sample__28__r[10U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[10U];
            __Vtask_do_sample__28__r[11U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[11U];
            __Vtask_do_sample__28__r[12U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[12U];
            __Vtask_do_sample__28__r[13U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[13U];
            __Vtask_do_sample__28__r[14U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[14U];
            __Vtask_do_sample__28__r[15U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[15U];
            __Vtask_do_sample__28__r[16U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[16U];
            __Vtask_do_sample__28__r[17U] = (0x0000000fU 
                                             & vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U]);
            {
                __Vtask_do_sample__28__k = 0;
                __Vtask_do_sample__28__cap = 0;
                __Vtask_do_sample__28__region_ok = 0U;
                __Vtask_do_sample__28__page_den = 0U;
                __Vtask_do_sample__28__acc_den = 0U;
                __Vfunc_kind_of__29__m = (0x000001ffU 
                                          & (__Vtask_do_sample__28__r[13U] 
                                             >> 0x00000014U));
                {
                    __Vfunc_kind_of__29__Vfuncout = 0;
                    __Vfunc_is_lr__30__m = __Vfunc_kind_of__29__m;
                    __Vfunc_is_lr__30__Vfuncout = 0U;
                    __Vfunc_is_lr__30__Vfuncout = (
                                                   (0x004eU 
                                                    == (IData)(__Vfunc_is_lr__30__m)) 
                                                   | (0x0059U 
                                                      == (IData)(__Vfunc_is_lr__30__m)));
                    __Vfunc_kind_of__29____VlefCall_0__is_lr 
                        = __Vfunc_is_lr__30__Vfuncout;
                    if (__Vfunc_kind_of__29____VlefCall_0__is_lr) {
                        __Vfunc_kind_of__29__Vfuncout = 0U;
                        goto __Vlabel4;
                    }
                    __Vfunc_is_sc__31__m = __Vfunc_kind_of__29__m;
                    __Vfunc_is_sc__31__Vfuncout = 0U;
                    __Vfunc_is_sc__31__Vfuncout = (
                                                   (0x004fU 
                                                    == (IData)(__Vfunc_is_sc__31__m)) 
                                                   | (0x005aU 
                                                      == (IData)(__Vfunc_is_sc__31__m)));
                    __Vfunc_kind_of__29____VlefCall_1__is_sc 
                        = __Vfunc_is_sc__31__Vfuncout;
                    if (__Vfunc_kind_of__29____VlefCall_1__is_sc) {
                        __Vfunc_kind_of__29__Vfuncout = 1U;
                        goto __Vlabel4;
                    }
                    __Vfunc_is_amo_rmw__32__m = __Vfunc_kind_of__29__m;
                    __Vfunc_is_amo_rmw__32__Vfuncout = 0U;
                    __Vfunc_is_amo_rmw__32__Vfuncout 
                        = (((0x0050U <= (IData)(__Vfunc_is_amo_rmw__32__m)) 
                            & (0x0058U >= (IData)(__Vfunc_is_amo_rmw__32__m))) 
                           | ((0x005bU <= (IData)(__Vfunc_is_amo_rmw__32__m)) 
                              & (0x0063U >= (IData)(__Vfunc_is_amo_rmw__32__m))));
                    __Vfunc_kind_of__29____VlefCall_2__is_amo_rmw 
                        = __Vfunc_is_amo_rmw__32__Vfuncout;
                    if (__Vfunc_kind_of__29____VlefCall_2__is_amo_rmw) {
                        __Vfunc_kind_of__29__Vfuncout = 2U;
                        goto __Vlabel4;
                    }
                    __Vfunc_kind_of__29__Vfuncout = 3U;
                    __Vlabel4: ;
                }
                __Vtask_do_sample__28__k = __Vfunc_kind_of__29__Vfuncout;
                if ((3U == (IData)(__Vtask_do_sample__28__k))) {
                    goto __Vlabel3;
                }
                __Vfunc_cap_of__33__a = (((QData)((IData)(__Vtask_do_sample__28__r[12U])) 
                                          << 0x0000002fU) 
                                         | (((QData)((IData)(__Vtask_do_sample__28__r[11U])) 
                                             << 0x0000000fU) 
                                            | ((QData)((IData)(__Vtask_do_sample__28__r[10U])) 
                                               >> 0x00000011U)));
                __Vfunc_cap_of__33__Vfuncout = 0;
                __Vfunc_region_of__34__a = __Vfunc_cap_of__33__a;
                {
                    __Vfunc_region_of__34__Vfuncout = 0;
                    if (((0x0000000080000000ULL <= __Vfunc_region_of__34__a) 
                         & (0x0000000090000000ULL > __Vfunc_region_of__34__a))) {
                        __Vfunc_region_of__34__Vfuncout = 0U;
                        goto __Vlabel5;
                    }
                    if (((0x0000000008000000ULL <= __Vfunc_region_of__34__a) 
                         & (0x0000000008010000ULL > __Vfunc_region_of__34__a))) {
                        __Vfunc_region_of__34__Vfuncout = 1U;
                        goto __Vlabel5;
                    }
                    if (((0x0000000010020000ULL <= __Vfunc_region_of__34__a) 
                         & (0x0000000010021000ULL > __Vfunc_region_of__34__a))) {
                        __Vfunc_region_of__34__Vfuncout = 2U;
                        goto __Vlabel5;
                    }
                    if (((0x000000000c000000ULL <= __Vfunc_region_of__34__a) 
                         & (0x0000000010000000ULL > __Vfunc_region_of__34__a))) {
                        __Vfunc_region_of__34__Vfuncout = 3U;
                        goto __Vlabel5;
                    }
                    if (((0x0000000002000000ULL <= __Vfunc_region_of__34__a) 
                         & (0x0000000002010000ULL > __Vfunc_region_of__34__a))) {
                        __Vfunc_region_of__34__Vfuncout = 4U;
                        goto __Vlabel5;
                    }
                    if (((0x0000000002010000ULL <= __Vfunc_region_of__34__a) 
                         & (0x0000000002011000ULL > __Vfunc_region_of__34__a))) {
                        __Vfunc_region_of__34__Vfuncout = 5U;
                        goto __Vlabel5;
                    }
                    if (((0x0000000000110000ULL <= __Vfunc_region_of__34__a) 
                         & (0x0000000000111000ULL > __Vfunc_region_of__34__a))) {
                        __Vfunc_region_of__34__Vfuncout = 6U;
                        goto __Vlabel5;
                    }
                    if (((0x0000000000100000ULL <= __Vfunc_region_of__34__a) 
                         & (0x0000000000101000ULL > __Vfunc_region_of__34__a))) {
                        __Vfunc_region_of__34__Vfuncout = 7U;
                        goto __Vlabel5;
                    }
                    if (((0x0000000000001000ULL <= __Vfunc_region_of__34__a) 
                         & (0x0000000000002000ULL > __Vfunc_region_of__34__a))) {
                        __Vfunc_region_of__34__Vfuncout = 8U;
                        goto __Vlabel5;
                    }
                    if (((0x0000000000010000ULL <= __Vfunc_region_of__34__a) 
                         & (0x0000000000020000ULL > __Vfunc_region_of__34__a))) {
                        __Vfunc_region_of__34__Vfuncout = 9U;
                        goto __Vlabel5;
                    }
                    if ((0x0000000000001000ULL > __Vfunc_region_of__34__a)) {
                        __Vfunc_region_of__34__Vfuncout = 0x0aU;
                        goto __Vlabel5;
                    }
                    __Vfunc_region_of__34__Vfuncout = 0x0bU;
                    __Vlabel5: ;
                }
                __Vfunc_cap_of__33____VlefCall_0__region_of 
                    = __Vfunc_region_of__34__Vfuncout;
                __Vfunc_cap_of__33__Vfuncout = ((8U 
                                                 & (IData)(__Vfunc_cap_of__33____VlefCall_0__region_of))
                                                 ? 
                                                ((4U 
                                                  & (IData)(__Vfunc_cap_of__33____VlefCall_0__region_of))
                                                  ? 4U
                                                  : 
                                                 ((2U 
                                                   & (IData)(__Vfunc_cap_of__33____VlefCall_0__region_of))
                                                   ? 4U
                                                   : 
                                                  ((1U 
                                                    & (IData)(__Vfunc_cap_of__33____VlefCall_0__region_of))
                                                    ? 3U
                                                    : 2U)))
                                                 : 
                                                ((4U 
                                                  & (IData)(__Vfunc_cap_of__33____VlefCall_0__region_of))
                                                  ? 2U
                                                  : 
                                                 ((2U 
                                                   & (IData)(__Vfunc_cap_of__33____VlefCall_0__region_of))
                                                   ? 2U
                                                   : 
                                                  ((1U 
                                                    & (IData)(__Vfunc_cap_of__33____VlefCall_0__region_of))
                                                    ? 1U
                                                    : 0U))));
                __Vtask_do_sample__28__cap = __Vfunc_cap_of__33__Vfuncout;
                VL_NULL_CHECK(vlSelfRef.__PVT__cg_atomic_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 139)->__VnoInFunc_sample(vlSymsp, 
                                                                                (0x000001ffU 
                                                                                & (__Vtask_do_sample__28__r[13U] 
                                                                                >> 0x00000014U)), (IData)(__Vtask_do_sample__28__k), __Vtask_do_sample__28__retired, 
                                                                                (((QData)((IData)(__Vtask_do_sample__28__r[2U])) 
                                                                                << 0x00000033U) 
                                                                                | (((QData)((IData)(__Vtask_do_sample__28__r[1U])) 
                                                                                << 0x00000013U) 
                                                                                | ((QData)((IData)(__Vtask_do_sample__28__r[0U])) 
                                                                                >> 0x0000000dU))), 
                                                                                (3U 
                                                                                & (__Vtask_do_sample__28__r[14U] 
                                                                                >> 0x00000018U)), (IData)(__Vtask_do_sample__28__cap));
                __Vtask_do_sample__28__region_ok = 
                    ((2U == (IData)(__Vtask_do_sample__28__k))
                      ? (((0U == (IData)(__Vtask_do_sample__28__cap)) 
                          | (1U == (IData)(__Vtask_do_sample__28__cap))) 
                         | (2U == (IData)(__Vtask_do_sample__28__cap)))
                      : ((0U == (IData)(__Vtask_do_sample__28__cap)) 
                         | (1U == (IData)(__Vtask_do_sample__28__cap))));
                __Vtask_do_sample__28__page_den = (
                                                   (~ (IData)(__Vtask_do_sample__28__retired)) 
                                                   & ((0x000000000000000dULL 
                                                       == __Vtask_do_sample__28__cause) 
                                                      | (0x000000000000000fULL 
                                                         == __Vtask_do_sample__28__cause)));
                __Vtask_do_sample__28__acc_den = ((~ (IData)(__Vtask_do_sample__28__retired)) 
                                                  & ((5ULL 
                                                      == __Vtask_do_sample__28__cause) 
                                                     | (7ULL 
                                                        == __Vtask_do_sample__28__cause)));
                if ((0U == (IData)(__Vtask_do_sample__28__k))) {
                    if (__Vtask_do_sample__28__retired) {
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_atomic_permission_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 146)->__VnoInFunc_sample(vlSymsp, 0U, 0U, 
                                                                                (3U 
                                                                                & (__Vtask_do_sample__28__r[14U] 
                                                                                >> 0x00000018U)));
                    }
                    if (((IData)(__Vtask_do_sample__28__page_den) 
                         | ((IData)(__Vtask_do_sample__28__acc_den) 
                            & (IData)(__Vtask_do_sample__28__region_ok)))) {
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_atomic_permission_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 147)->__VnoInFunc_sample(vlSymsp, 1U, 0U, 
                                                                                (3U 
                                                                                & (__Vtask_do_sample__28__r[14U] 
                                                                                >> 0x00000018U)));
                    }
                } else if ((1U == (IData)(__Vtask_do_sample__28__k))) {
                    if (__Vtask_do_sample__28__retired) {
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_atomic_permission_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 150)->__VnoInFunc_sample(vlSymsp, 2U, 0U, 
                                                                                (3U 
                                                                                & (__Vtask_do_sample__28__r[14U] 
                                                                                >> 0x00000018U)));
                    }
                    if (((IData)(__Vtask_do_sample__28__page_den) 
                         | ((IData)(__Vtask_do_sample__28__acc_den) 
                            & (IData)(__Vtask_do_sample__28__region_ok)))) {
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_atomic_permission_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 151)->__VnoInFunc_sample(vlSymsp, 3U, 0U, 
                                                                                (3U 
                                                                                & (__Vtask_do_sample__28__r[14U] 
                                                                                >> 0x00000018U)));
                    }
                } else if ((2U == (IData)(__Vtask_do_sample__28__k))) {
                    if (__Vtask_do_sample__28__retired) {
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_atomic_permission_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 154)->__VnoInFunc_sample(vlSymsp, 6U, 1U, 
                                                                                (3U 
                                                                                & (__Vtask_do_sample__28__r[14U] 
                                                                                >> 0x00000018U)));
                    }
                    if (((IData)(__Vtask_do_sample__28__page_den) 
                         | ((IData)(__Vtask_do_sample__28__acc_den) 
                            & (IData)(__Vtask_do_sample__28__region_ok)))) {
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_atomic_permission_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 155)->__VnoInFunc_sample(vlSymsp, 7U, 1U, 
                                                                                (3U 
                                                                                & (__Vtask_do_sample__28__r[14U] 
                                                                                >> 0x00000018U)));
                    }
                    if (((IData)(__Vtask_do_sample__28__retired) 
                         & (IData)(__Vtask_do_sample__28__region_ok))) {
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_atomic_permission_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 156)->__VnoInFunc_sample(vlSymsp, 8U, 1U, 
                                                                                (3U 
                                                                                & (__Vtask_do_sample__28__r[14U] 
                                                                                >> 0x00000018U)));
                    }
                    if (((IData)(__Vtask_do_sample__28__acc_den) 
                         & (~ (IData)(__Vtask_do_sample__28__region_ok)))) {
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_atomic_permission_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 157)->__VnoInFunc_sample(vlSymsp, 9U, 1U, 
                                                                                (3U 
                                                                                & (__Vtask_do_sample__28__r[14U] 
                                                                                >> 0x00000018U)));
                    }
                }
                if (((0U == (IData)(__Vtask_do_sample__28__k)) 
                     | (1U == (IData)(__Vtask_do_sample__28__k)))) {
                    if (((IData)(__Vtask_do_sample__28__retired) 
                         & (IData)(__Vtask_do_sample__28__region_ok))) {
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_atomic_permission_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 162)->__VnoInFunc_sample(vlSymsp, 4U, 0U, 
                                                                                (3U 
                                                                                & (__Vtask_do_sample__28__r[14U] 
                                                                                >> 0x00000018U)));
                    }
                    if (((IData)(__Vtask_do_sample__28__acc_den) 
                         & (~ (IData)(__Vtask_do_sample__28__region_ok)))) {
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_atomic_permission_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/atomic_cov.sv", 163)->__VnoInFunc_sample(vlSymsp, 5U, 0U, 
                                                                                (3U 
                                                                                & (__Vtask_do_sample__28__r[14U] 
                                                                                >> 0x00000018U)));
                    }
                }
                __Vlabel3: ;
            }
        }
    }
}
