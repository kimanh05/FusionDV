// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

extern const VlWide<18>/*575:0*/ Variane_testharness__ConstPool__CONST_h523eb417_0;
extern const VlWide<640>/*20479:0*/ Variane_testharness__ConstPool__CONST_h463581af_0;

void Variane_testharness_compressed_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_compressed_cov__0(Variane_testharness_compressed_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_compressed_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_compressed_cov__0\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    VlWide<18>/*547:0*/ __Vtask_do_sample__1__r;
    VL_ZERO_W(548, __Vtask_do_sample__1__r);
    CData/*1:0*/ __Vtask_do_sample__1__tr;
    __Vtask_do_sample__1__tr = 0;
    CData/*0:0*/ __Vtask_do_sample__1__tr_v;
    __Vtask_do_sample__1__tr_v = 0;
    CData/*1:0*/ __Vtask_do_sample__1____VlefCall_0__reg_cls;
    __Vtask_do_sample__1____VlefCall_0__reg_cls = 0;
    CData/*1:0*/ __Vtask_do_sample__1__ic;
    __Vtask_do_sample__1__ic = 0;
    CData/*0:0*/ __Vtask_do_sample__1__ic_v;
    __Vtask_do_sample__1__ic_v = 0;
    QData/*63:0*/ __Vtask_do_sample__1__v;
    __Vtask_do_sample__1__v = 0;
    QData/*63:0*/ __Vtask_do_sample__1__mn;
    __Vtask_do_sample__1__mn = 0;
    QData/*63:0*/ __Vtask_do_sample__1__mx;
    __Vtask_do_sample__1__mx = 0;
    QData/*63:0*/ __Vfunc_c_imm__2__Vfuncout;
    __Vfunc_c_imm__2__Vfuncout = 0;
    SData/*15:0*/ __Vfunc_c_imm__2__h;
    __Vfunc_c_imm__2__h = 0;
    CData/*6:0*/ __Vfunc_c_imm__2__c;
    __Vfunc_c_imm__2__c = 0;
    QData/*63:0*/ __Vfunc_c_imm__2__v;
    __Vfunc_c_imm__2__v = 0;
    CData/*6:0*/ __Vtask_c_imm_range__3__c;
    __Vtask_c_imm_range__3__c = 0;
    QData/*63:0*/ __Vtask_c_imm_range__3__mn;
    __Vtask_c_imm_range__3__mn = 0;
    QData/*63:0*/ __Vtask_c_imm_range__3__mx;
    __Vtask_c_imm_range__3__mx = 0;
    CData/*1:0*/ __Vfunc_reg_cls__4__Vfuncout;
    __Vfunc_reg_cls__4__Vfuncout = 0;
    CData/*4:0*/ __Vfunc_reg_cls__4__r;
    __Vfunc_reg_cls__4__r = 0;
    VlWide<18>/*547:0*/ __Vtask_do_sample__6__r;
    VL_ZERO_W(548, __Vtask_do_sample__6__r);
    CData/*1:0*/ __Vtask_do_sample__6____VlefCall_0__reg_cls;
    __Vtask_do_sample__6____VlefCall_0__reg_cls = 0;
    CData/*1:0*/ __Vtask_do_sample__6__ic;
    __Vtask_do_sample__6__ic = 0;
    CData/*0:0*/ __Vtask_do_sample__6__ic_v;
    __Vtask_do_sample__6__ic_v = 0;
    QData/*63:0*/ __Vtask_do_sample__6__v;
    __Vtask_do_sample__6__v = 0;
    QData/*63:0*/ __Vtask_do_sample__6__mn;
    __Vtask_do_sample__6__mn = 0;
    QData/*63:0*/ __Vtask_do_sample__6__mx;
    __Vtask_do_sample__6__mx = 0;
    QData/*63:0*/ __Vfunc_c_imm__7__Vfuncout;
    __Vfunc_c_imm__7__Vfuncout = 0;
    SData/*15:0*/ __Vfunc_c_imm__7__h;
    __Vfunc_c_imm__7__h = 0;
    CData/*6:0*/ __Vfunc_c_imm__7__c;
    __Vfunc_c_imm__7__c = 0;
    QData/*63:0*/ __Vfunc_c_imm__7__v;
    __Vfunc_c_imm__7__v = 0;
    CData/*6:0*/ __Vtask_c_imm_range__8__c;
    __Vtask_c_imm_range__8__c = 0;
    QData/*63:0*/ __Vtask_c_imm_range__8__mn;
    __Vtask_c_imm_range__8__mn = 0;
    QData/*63:0*/ __Vtask_c_imm_range__8__mx;
    __Vtask_c_imm_range__8__mx = 0;
    CData/*1:0*/ __Vfunc_reg_cls__9__Vfuncout;
    __Vfunc_reg_cls__9__Vfuncout = 0;
    CData/*4:0*/ __Vfunc_reg_cls__9__r;
    __Vfunc_reg_cls__9__r = 0;
    VlWide<18>/*575:0*/ __Vtemp_1;
    IData/*31:0*/ __VExpandSel_WordIdx_1;
    IData/*31:0*/ __VExpandSel_LoShift_1;
    CData/*0:0*/ __VExpandSel_Aligned_1;
    IData/*31:0*/ __VExpandSel_HiShift_1;
    IData/*31:0*/ __VExpandSel_HiMask_1;
    IData/*31:0*/ __VExpandSel_WordIdx_2;
    IData/*31:0*/ __VExpandSel_WordIdx_3;
    // Body
    if ((8U & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_rstgen_main__DOT__i_rstgen_bypass__DOT__synch_regs_q))) {
        vlSelfRef.__PVT__unnamedblk1__DOT__i = 0U;
        while ((2U > vlSelfRef.__PVT__unnamedblk1__DOT__i)) {
            if ((0x0447U >= (0x000007ffU & ((IData)(0x00000224U) 
                                            * vlSelfRef.__PVT__unnamedblk1__DOT__i)))) {
                __VExpandSel_WordIdx_1 = (0x0000003fU 
                                          & (((IData)(0x00000224U) 
                                              * vlSelfRef.__PVT__unnamedblk1__DOT__i) 
                                             >> 5U));
                __VExpandSel_LoShift_1 = (0x0000001fU 
                                          & ((IData)(0x00000224U) 
                                             * vlSelfRef.__PVT__unnamedblk1__DOT__i));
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
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[0U] 
                = __Vtemp_1[0U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[1U] 
                = __Vtemp_1[1U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[2U] 
                = __Vtemp_1[2U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[3U] 
                = __Vtemp_1[3U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[4U] 
                = __Vtemp_1[4U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[5U] 
                = __Vtemp_1[5U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[6U] 
                = __Vtemp_1[6U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[7U] 
                = __Vtemp_1[7U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[8U] 
                = __Vtemp_1[8U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[9U] 
                = __Vtemp_1[9U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[10U] 
                = __Vtemp_1[10U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[11U] 
                = __Vtemp_1[11U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[12U] 
                = __Vtemp_1[12U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                = __Vtemp_1[13U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[14U] 
                = __Vtemp_1[14U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[15U] 
                = __Vtemp_1[15U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[16U] 
                = __Vtemp_1[16U];
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[17U] 
                = (0x0000000fU & __Vtemp_1[17U]);
            if ((8U & vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[17U])) {
                __Vtask_do_sample__1__tr_v = vlSelfRef.__PVT__prev_vld;
                __Vtask_do_sample__1__tr = (((IData)(vlSelfRef.__PVT__prev_is_c) 
                                             << 1U) 
                                            | (1U & 
                                               (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                >> 0x0000001dU)));
                __Vtask_do_sample__1__r[0U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[0U];
                __Vtask_do_sample__1__r[1U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[1U];
                __Vtask_do_sample__1__r[2U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[2U];
                __Vtask_do_sample__1__r[3U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[3U];
                __Vtask_do_sample__1__r[4U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[4U];
                __Vtask_do_sample__1__r[5U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[5U];
                __Vtask_do_sample__1__r[6U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[6U];
                __Vtask_do_sample__1__r[7U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[7U];
                __Vtask_do_sample__1__r[8U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[8U];
                __Vtask_do_sample__1__r[9U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[9U];
                __Vtask_do_sample__1__r[10U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[10U];
                __Vtask_do_sample__1__r[11U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[11U];
                __Vtask_do_sample__1__r[12U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[12U];
                __Vtask_do_sample__1__r[13U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U];
                __Vtask_do_sample__1__r[14U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[14U];
                __Vtask_do_sample__1__r[15U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[15U];
                __Vtask_do_sample__1__r[16U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[16U];
                __Vtask_do_sample__1__r[17U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[17U];
                __Vtask_do_sample__1__ic = 0;
                __Vtask_do_sample__1__ic_v = 0U;
                __Vtask_do_sample__1__v = 0ULL;
                __Vtask_do_sample__1__mn = 0ULL;
                __Vtask_do_sample__1__mx = 0ULL;
                __Vtask_do_sample__1__ic = 3U;
                __Vtask_do_sample__1__ic_v = 0U;
                if (((__Vtask_do_sample__1__r[13U] 
                      >> 0x0000001dU) & (((((((((((9U 
                                                   == 
                                                   (0x0000007fU 
                                                    & (__Vtask_do_sample__1__r[13U] 
                                                       >> 0x0000000dU))) 
                                                  | (0x0aU 
                                                     == 
                                                     (0x0000007fU 
                                                      & (__Vtask_do_sample__1__r[13U] 
                                                         >> 0x0000000dU)))) 
                                                 | (0x0bU 
                                                    == 
                                                    (0x0000007fU 
                                                     & (__Vtask_do_sample__1__r[13U] 
                                                        >> 0x0000000dU)))) 
                                                | (0x0cU 
                                                   == 
                                                   (0x0000007fU 
                                                    & (__Vtask_do_sample__1__r[13U] 
                                                       >> 0x0000000dU)))) 
                                               | (0x0eU 
                                                  == 
                                                  (0x0000007fU 
                                                   & (__Vtask_do_sample__1__r[13U] 
                                                      >> 0x0000000dU)))) 
                                              | (0x0dU 
                                                 == 
                                                 (0x0000007fU 
                                                  & (__Vtask_do_sample__1__r[13U] 
                                                     >> 0x0000000dU)))) 
                                             | (2U 
                                                == 
                                                (0x0000007fU 
                                                 & (__Vtask_do_sample__1__r[13U] 
                                                    >> 0x0000000dU)))) 
                                            | (0x1bU 
                                               == (0x0000007fU 
                                                   & (__Vtask_do_sample__1__r[13U] 
                                                      >> 0x0000000dU)))) 
                                           | (0x0fU 
                                              == (0x0000007fU 
                                                  & (__Vtask_do_sample__1__r[13U] 
                                                     >> 0x0000000dU)))) 
                                          | (0x10U 
                                             == (0x0000007fU 
                                                 & (__Vtask_do_sample__1__r[13U] 
                                                    >> 0x0000000dU)))) 
                                         | (0x11U == 
                                            (0x0000007fU 
                                             & (__Vtask_do_sample__1__r[13U] 
                                                >> 0x0000000dU)))))) {
                    __Vfunc_c_imm__2__c = (0x0000007fU 
                                           & (__Vtask_do_sample__1__r[13U] 
                                              >> 0x0000000dU));
                    __Vfunc_c_imm__2__h = (0x0000ffffU 
                                           & ((__Vtask_do_sample__1__r[14U] 
                                               << 1U) 
                                              | (__Vtask_do_sample__1__r[13U] 
                                                 >> 0x0000001fU)));
                    __Vtask_do_sample__1__ic_v = 1U;
                    __Vfunc_c_imm__2__Vfuncout = 0ULL;
                    __Vfunc_c_imm__2__v = 0;
                    __Vfunc_c_imm__2__v = 0ULL;
                    __Vfunc_c_imm__2__v = ((0x00000040U 
                                            & (IData)(__Vfunc_c_imm__2__c))
                                            ? 0ULL : 
                                           ((0x00000020U 
                                             & (IData)(__Vfunc_c_imm__2__c))
                                             ? 0ULL
                                             : ((0x00000010U 
                                                 & (IData)(__Vfunc_c_imm__2__c))
                                                 ? 
                                                ((8U 
                                                  & (IData)(__Vfunc_c_imm__2__c))
                                                  ? 
                                                 ((4U 
                                                   & (IData)(__Vfunc_c_imm__2__c))
                                                   ? 0ULL
                                                   : 
                                                  ((2U 
                                                    & (IData)(__Vfunc_c_imm__2__c))
                                                    ? 
                                                   ((1U 
                                                     & (IData)(__Vfunc_c_imm__2__c))
                                                     ? 
                                                    (((QData)((IData)(
                                                                      (1U 
                                                                       & ((IData)(__Vfunc_c_imm__2__h) 
                                                                          >> 0x0cU)))) 
                                                      << 5U) 
                                                     | (QData)((IData)(
                                                                       (0x0000001fU 
                                                                        & ((IData)(__Vfunc_c_imm__2__h) 
                                                                           >> 2U)))))
                                                     : 0ULL)
                                                    : 0ULL))
                                                  : 
                                                 ((4U 
                                                   & (IData)(__Vfunc_c_imm__2__c))
                                                   ? 0ULL
                                                   : 
                                                  ((2U 
                                                    & (IData)(__Vfunc_c_imm__2__c))
                                                    ? 0ULL
                                                    : 
                                                   ((1U 
                                                     & (IData)(__Vfunc_c_imm__2__c))
                                                     ? 
                                                    (((- (QData)((IData)(
                                                                         (1U 
                                                                          & ((IData)(__Vfunc_c_imm__2__h) 
                                                                             >> 0x0cU))))) 
                                                      << 6U) 
                                                     | (QData)((IData)(
                                                                       ((0x00000020U 
                                                                         & ((IData)(__Vfunc_c_imm__2__h) 
                                                                            >> 7U)) 
                                                                        | (0x0000001fU 
                                                                           & ((IData)(__Vfunc_c_imm__2__h) 
                                                                              >> 2U))))))
                                                     : 
                                                    (((QData)((IData)(
                                                                      (1U 
                                                                       & ((IData)(__Vfunc_c_imm__2__h) 
                                                                          >> 0x0cU)))) 
                                                      << 5U) 
                                                     | (QData)((IData)(
                                                                       (0x0000001fU 
                                                                        & ((IData)(__Vfunc_c_imm__2__h) 
                                                                           >> 2U)))))))))
                                                 : 
                                                ((8U 
                                                  & (IData)(__Vfunc_c_imm__2__c))
                                                  ? 
                                                 ((4U 
                                                   & (IData)(__Vfunc_c_imm__2__c))
                                                   ? 
                                                  ((2U 
                                                    & (IData)(__Vfunc_c_imm__2__c))
                                                    ? 
                                                   ((1U 
                                                     & (IData)(__Vfunc_c_imm__2__c))
                                                     ? 
                                                    (((QData)((IData)(
                                                                      (1U 
                                                                       & ((IData)(__Vfunc_c_imm__2__h) 
                                                                          >> 0x0cU)))) 
                                                      << 5U) 
                                                     | (QData)((IData)(
                                                                       (0x0000001fU 
                                                                        & ((IData)(__Vfunc_c_imm__2__h) 
                                                                           >> 2U)))))
                                                     : 
                                                    (((- (QData)((IData)(
                                                                         (1U 
                                                                          & ((IData)(__Vfunc_c_imm__2__h) 
                                                                             >> 0x0cU))))) 
                                                      << 0x00000012U) 
                                                     | (QData)((IData)(
                                                                       ((0x00020000U 
                                                                         & ((IData)(__Vfunc_c_imm__2__h) 
                                                                            << 5U)) 
                                                                        | (0x0001f000U 
                                                                           & ((IData)(__Vfunc_c_imm__2__h) 
                                                                              << 0x0000000aU)))))))
                                                    : 
                                                   ((1U 
                                                     & (IData)(__Vfunc_c_imm__2__c))
                                                     ? 
                                                    (((- (QData)((IData)(
                                                                         (1U 
                                                                          & ((IData)(__Vfunc_c_imm__2__h) 
                                                                             >> 0x0cU))))) 
                                                      << 0x0000000aU) 
                                                     | (QData)((IData)(
                                                                       (((((4U 
                                                                            & ((IData)(__Vfunc_c_imm__2__h) 
                                                                               >> 0x0000000aU)) 
                                                                           | (3U 
                                                                              & ((IData)(__Vfunc_c_imm__2__h) 
                                                                                >> 3U))) 
                                                                          << 7U) 
                                                                         | (((2U 
                                                                              & ((IData)(__Vfunc_c_imm__2__h) 
                                                                                >> 4U)) 
                                                                             | (1U 
                                                                                & ((IData)(__Vfunc_c_imm__2__h) 
                                                                                >> 2U))) 
                                                                            << 5U)) 
                                                                        | (0x00000010U 
                                                                           & ((IData)(__Vfunc_c_imm__2__h) 
                                                                              >> 2U))))))
                                                     : 
                                                    (((- (QData)((IData)(
                                                                         (1U 
                                                                          & ((IData)(__Vfunc_c_imm__2__h) 
                                                                             >> 0x0cU))))) 
                                                      << 6U) 
                                                     | (QData)((IData)(
                                                                       ((0x00000020U 
                                                                         & ((IData)(__Vfunc_c_imm__2__h) 
                                                                            >> 7U)) 
                                                                        | (0x0000001fU 
                                                                           & ((IData)(__Vfunc_c_imm__2__h) 
                                                                              >> 2U))))))))
                                                   : 
                                                  ((2U 
                                                    & (IData)(__Vfunc_c_imm__2__c))
                                                    ? 
                                                   (((- (QData)((IData)(
                                                                        (1U 
                                                                         & ((IData)(__Vfunc_c_imm__2__h) 
                                                                            >> 0x0cU))))) 
                                                     << 6U) 
                                                    | (QData)((IData)(
                                                                      ((0x00000020U 
                                                                        & ((IData)(__Vfunc_c_imm__2__h) 
                                                                           >> 7U)) 
                                                                       | (0x0000001fU 
                                                                          & ((IData)(__Vfunc_c_imm__2__h) 
                                                                             >> 2U))))))
                                                    : 
                                                   ((1U 
                                                     & (IData)(__Vfunc_c_imm__2__c))
                                                     ? 
                                                    (((- (QData)((IData)(
                                                                         (1U 
                                                                          & ((IData)(__Vfunc_c_imm__2__h) 
                                                                             >> 0x0cU))))) 
                                                      << 6U) 
                                                     | (QData)((IData)(
                                                                       ((0x00000020U 
                                                                         & ((IData)(__Vfunc_c_imm__2__h) 
                                                                            >> 7U)) 
                                                                        | (0x0000001fU 
                                                                           & ((IData)(__Vfunc_c_imm__2__h) 
                                                                              >> 2U))))))
                                                     : 0ULL)))
                                                  : 
                                                 ((4U 
                                                   & (IData)(__Vfunc_c_imm__2__c))
                                                   ? 0ULL
                                                   : 
                                                  ((2U 
                                                    & (IData)(__Vfunc_c_imm__2__c))
                                                    ? 
                                                   ((1U 
                                                     & (IData)(__Vfunc_c_imm__2__c))
                                                     ? 0ULL
                                                     : (QData)((IData)(
                                                                       ((0x000003c0U 
                                                                         & ((IData)(__Vfunc_c_imm__2__h) 
                                                                            >> 1U)) 
                                                                        | ((((6U 
                                                                              & ((IData)(__Vfunc_c_imm__2__h) 
                                                                                >> 0x0000000aU)) 
                                                                             | (1U 
                                                                                & ((IData)(__Vfunc_c_imm__2__h) 
                                                                                >> 5U))) 
                                                                            << 3U) 
                                                                           | (4U 
                                                                              & ((IData)(__Vfunc_c_imm__2__h) 
                                                                                >> 4U)))))))
                                                    : 0ULL))))));
                    __Vfunc_c_imm__2__Vfuncout = __Vfunc_c_imm__2__v;
                    __Vtask_do_sample__1__v = __Vfunc_c_imm__2__Vfuncout;
                    __Vtask_c_imm_range__3__c = (0x0000007fU 
                                                 & (__Vtask_do_sample__1__r[13U] 
                                                    >> 0x0000000dU));
                    __Vtask_c_imm_range__3__mn = 0ULL;
                    __Vtask_c_imm_range__3__mx = 0ULL;
                    __Vtask_c_imm_range__3__mn = 0ULL;
                    __Vtask_c_imm_range__3__mx = 0ULL;
                    __VExpandSel_WordIdx_2 = (((IData)(0x000000a0U) 
                                               * (IData)(__Vtask_c_imm_range__3__c)) 
                                              >> 5U);
                    vlSymsp->TOP__cva6_cov_pkg.__VcaseTableOut65[0U] 
                        = Variane_testharness__ConstPool__CONST_h463581af_0
                        [__VExpandSel_WordIdx_2];
                    vlSymsp->TOP__cva6_cov_pkg.__VcaseTableOut65[1U] 
                        = Variane_testharness__ConstPool__CONST_h463581af_0
                        [((IData)(1U) + __VExpandSel_WordIdx_2)];
                    vlSymsp->TOP__cva6_cov_pkg.__VcaseTableOut65[2U] 
                        = Variane_testharness__ConstPool__CONST_h463581af_0
                        [((IData)(2U) + __VExpandSel_WordIdx_2)];
                    vlSymsp->TOP__cva6_cov_pkg.__VcaseTableOut65[3U] 
                        = Variane_testharness__ConstPool__CONST_h463581af_0
                        [((IData)(3U) + __VExpandSel_WordIdx_2)];
                    vlSymsp->TOP__cva6_cov_pkg.__VcaseTableOut65[4U] 
                        = Variane_testharness__ConstPool__CONST_h463581af_0
                        [((IData)(4U) + __VExpandSel_WordIdx_2)];
                    __Vtask_c_imm_range__3__mx = (((QData)((IData)(vlSymsp->TOP__cva6_cov_pkg.__VcaseTableOut65[2U])) 
                                                   << 0x00000020U) 
                                                  | (QData)((IData)(vlSymsp->TOP__cva6_cov_pkg.__VcaseTableOut65[1U])));
                    __Vtask_c_imm_range__3__mn = (((QData)((IData)(vlSymsp->TOP__cva6_cov_pkg.__VcaseTableOut65[4U])) 
                                                   << 0x00000020U) 
                                                  | (QData)((IData)(vlSymsp->TOP__cva6_cov_pkg.__VcaseTableOut65[3U])));
                    __Vtask_do_sample__1__mn = __Vtask_c_imm_range__3__mn;
                    __Vtask_do_sample__1__mx = __Vtask_c_imm_range__3__mx;
                    __Vtask_do_sample__1__ic = ((0ULL 
                                                 == __Vtask_do_sample__1__v)
                                                 ? 0U
                                                 : 
                                                ((__Vtask_do_sample__1__v 
                                                  == __Vtask_do_sample__1__mn)
                                                  ? 1U
                                                  : 
                                                 ((__Vtask_do_sample__1__v 
                                                   == __Vtask_do_sample__1__mx)
                                                   ? 2U
                                                   : 3U)));
                }
                __Vfunc_reg_cls__4__r = (0x0000001fU 
                                         & ((__Vtask_do_sample__1__r[13U] 
                                             << 4U) 
                                            | (__Vtask_do_sample__1__r[12U] 
                                               >> 0x0000001cU)));
                {
                    __Vfunc_reg_cls__4__Vfuncout = 0;
                    if (((8U <= (IData)(__Vfunc_reg_cls__4__r)) 
                         & (0x0fU >= (IData)(__Vfunc_reg_cls__4__r)))) {
                        __Vfunc_reg_cls__4__Vfuncout = 0U;
                        goto __Vlabel0;
                    }
                    if ((2U == (IData)(__Vfunc_reg_cls__4__r))) {
                        __Vfunc_reg_cls__4__Vfuncout = 1U;
                        goto __Vlabel0;
                    }
                    __Vfunc_reg_cls__4__Vfuncout = 2U;
                    __Vlabel0: ;
                }
                __Vtask_do_sample__1____VlefCall_0__reg_cls 
                    = __Vfunc_reg_cls__4__Vfuncout;
                VL_NULL_CHECK(vlSelfRef.__PVT__cg_compressed_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 107)->__VnoInFunc_sample(vlSymsp, 
                                                                                ((0x20000000U 
                                                                                & __Vtask_do_sample__1__r[13U])
                                                                                 ? 
                                                                                (0x0000007fU 
                                                                                & (__Vtask_do_sample__1__r[13U] 
                                                                                >> 0x0000000dU))
                                                                                 : 0U), (IData)(__Vtask_do_sample__1__ic), __Vtask_do_sample__1__ic_v, (IData)(__Vtask_do_sample__1____VlefCall_0__reg_cls), 
                                                                                (1U 
                                                                                & (__Vtask_do_sample__1__r[4U] 
                                                                                >> 0x0000000eU)), (IData)(__Vtask_do_sample__1__tr), __Vtask_do_sample__1__tr_v, 
                                                                                (1U 
                                                                                & __Vtask_do_sample__1__r[15U]));
                vlSelfRef.__PVT__prev_vld = 1U;
                vlSelfRef.__PVT__prev_is_c = (1U & 
                                              (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                               >> 0x0000001dU));
            }
            vlSelfRef.__PVT__unnamedblk1__DOT__i = 
                ((IData)(1U) + vlSelfRef.__PVT__unnamedblk1__DOT__i);
        }
        if ((IData)(((0x60042000U == (0x600fe000U & vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[13U])) 
                     & ((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U] 
                         >> 0x00000012U) | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U] 
                                            >> 4U))))) {
            __Vtask_do_sample__6__r[0U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[0U];
            __Vtask_do_sample__6__r[1U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[1U];
            __Vtask_do_sample__6__r[2U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[2U];
            __Vtask_do_sample__6__r[3U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[3U];
            __Vtask_do_sample__6__r[4U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[4U];
            __Vtask_do_sample__6__r[5U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[5U];
            __Vtask_do_sample__6__r[6U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[6U];
            __Vtask_do_sample__6__r[7U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[7U];
            __Vtask_do_sample__6__r[8U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[8U];
            __Vtask_do_sample__6__r[9U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[9U];
            __Vtask_do_sample__6__r[10U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[10U];
            __Vtask_do_sample__6__r[11U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[11U];
            __Vtask_do_sample__6__r[12U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[12U];
            __Vtask_do_sample__6__r[13U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[13U];
            __Vtask_do_sample__6__r[14U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[14U];
            __Vtask_do_sample__6__r[15U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[15U];
            __Vtask_do_sample__6__r[16U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[16U];
            __Vtask_do_sample__6__r[17U] = (0x0000000fU 
                                            & vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U]);
            __Vtask_do_sample__6__v = 0ULL;
            __Vtask_do_sample__6__mn = 0ULL;
            __Vtask_do_sample__6__mx = 0ULL;
            __Vtask_do_sample__6__ic = 3U;
            __Vtask_do_sample__6__ic_v = 0U;
            if (((__Vtask_do_sample__6__r[13U] >> 0x0000001dU) 
                 & (((((((((((9U == (0x0000007fU & 
                                     (__Vtask_do_sample__6__r[13U] 
                                      >> 0x0000000dU))) 
                             | (0x0aU == (0x0000007fU 
                                          & (__Vtask_do_sample__6__r[13U] 
                                             >> 0x0000000dU)))) 
                            | (0x0bU == (0x0000007fU 
                                         & (__Vtask_do_sample__6__r[13U] 
                                            >> 0x0000000dU)))) 
                           | (0x0cU == (0x0000007fU 
                                        & (__Vtask_do_sample__6__r[13U] 
                                           >> 0x0000000dU)))) 
                          | (0x0eU == (0x0000007fU 
                                       & (__Vtask_do_sample__6__r[13U] 
                                          >> 0x0000000dU)))) 
                         | (0x0dU == (0x0000007fU & 
                                      (__Vtask_do_sample__6__r[13U] 
                                       >> 0x0000000dU)))) 
                        | (2U == (0x0000007fU & (__Vtask_do_sample__6__r[13U] 
                                                 >> 0x0000000dU)))) 
                       | (0x1bU == (0x0000007fU & (__Vtask_do_sample__6__r[13U] 
                                                   >> 0x0000000dU)))) 
                      | (0x0fU == (0x0000007fU & (__Vtask_do_sample__6__r[13U] 
                                                  >> 0x0000000dU)))) 
                     | (0x10U == (0x0000007fU & (__Vtask_do_sample__6__r[13U] 
                                                 >> 0x0000000dU)))) 
                    | (0x11U == (0x0000007fU & (__Vtask_do_sample__6__r[13U] 
                                                >> 0x0000000dU)))))) {
                __Vfunc_c_imm__7__c = (0x0000007fU 
                                       & (__Vtask_do_sample__6__r[13U] 
                                          >> 0x0000000dU));
                __Vfunc_c_imm__7__h = (0x0000ffffU 
                                       & ((__Vtask_do_sample__6__r[14U] 
                                           << 1U) | 
                                          (__Vtask_do_sample__6__r[13U] 
                                           >> 0x0000001fU)));
                __Vfunc_c_imm__7__v = ((0x00000040U 
                                        & (IData)(__Vfunc_c_imm__7__c))
                                        ? 0ULL : ((0x00000020U 
                                                   & (IData)(__Vfunc_c_imm__7__c))
                                                   ? 0ULL
                                                   : 
                                                  ((0x00000010U 
                                                    & (IData)(__Vfunc_c_imm__7__c))
                                                    ? 
                                                   ((8U 
                                                     & (IData)(__Vfunc_c_imm__7__c))
                                                     ? 
                                                    ((4U 
                                                      & (IData)(__Vfunc_c_imm__7__c))
                                                      ? 0ULL
                                                      : 
                                                     ((2U 
                                                       & (IData)(__Vfunc_c_imm__7__c))
                                                       ? 
                                                      ((1U 
                                                        & (IData)(__Vfunc_c_imm__7__c))
                                                        ? 
                                                       (((QData)((IData)(
                                                                         (1U 
                                                                          & ((IData)(__Vfunc_c_imm__7__h) 
                                                                             >> 0x0cU)))) 
                                                         << 5U) 
                                                        | (QData)((IData)(
                                                                          (0x0000001fU 
                                                                           & ((IData)(__Vfunc_c_imm__7__h) 
                                                                              >> 2U)))))
                                                        : 0ULL)
                                                       : 0ULL))
                                                     : 
                                                    ((4U 
                                                      & (IData)(__Vfunc_c_imm__7__c))
                                                      ? 0ULL
                                                      : 
                                                     ((2U 
                                                       & (IData)(__Vfunc_c_imm__7__c))
                                                       ? 0ULL
                                                       : 
                                                      ((1U 
                                                        & (IData)(__Vfunc_c_imm__7__c))
                                                        ? 
                                                       (((- (QData)((IData)(
                                                                            (1U 
                                                                             & ((IData)(__Vfunc_c_imm__7__h) 
                                                                                >> 0x0cU))))) 
                                                         << 6U) 
                                                        | (QData)((IData)(
                                                                          ((0x00000020U 
                                                                            & ((IData)(__Vfunc_c_imm__7__h) 
                                                                               >> 7U)) 
                                                                           | (0x0000001fU 
                                                                              & ((IData)(__Vfunc_c_imm__7__h) 
                                                                                >> 2U))))))
                                                        : 
                                                       (((QData)((IData)(
                                                                         (1U 
                                                                          & ((IData)(__Vfunc_c_imm__7__h) 
                                                                             >> 0x0cU)))) 
                                                         << 5U) 
                                                        | (QData)((IData)(
                                                                          (0x0000001fU 
                                                                           & ((IData)(__Vfunc_c_imm__7__h) 
                                                                              >> 2U)))))))))
                                                    : 
                                                   ((8U 
                                                     & (IData)(__Vfunc_c_imm__7__c))
                                                     ? 
                                                    ((4U 
                                                      & (IData)(__Vfunc_c_imm__7__c))
                                                      ? 
                                                     ((2U 
                                                       & (IData)(__Vfunc_c_imm__7__c))
                                                       ? 
                                                      ((1U 
                                                        & (IData)(__Vfunc_c_imm__7__c))
                                                        ? 
                                                       (((QData)((IData)(
                                                                         (1U 
                                                                          & ((IData)(__Vfunc_c_imm__7__h) 
                                                                             >> 0x0cU)))) 
                                                         << 5U) 
                                                        | (QData)((IData)(
                                                                          (0x0000001fU 
                                                                           & ((IData)(__Vfunc_c_imm__7__h) 
                                                                              >> 2U)))))
                                                        : 
                                                       (((- (QData)((IData)(
                                                                            (1U 
                                                                             & ((IData)(__Vfunc_c_imm__7__h) 
                                                                                >> 0x0cU))))) 
                                                         << 0x00000012U) 
                                                        | (QData)((IData)(
                                                                          ((0x00020000U 
                                                                            & ((IData)(__Vfunc_c_imm__7__h) 
                                                                               << 5U)) 
                                                                           | (0x0001f000U 
                                                                              & ((IData)(__Vfunc_c_imm__7__h) 
                                                                                << 0x0000000aU)))))))
                                                       : 
                                                      ((1U 
                                                        & (IData)(__Vfunc_c_imm__7__c))
                                                        ? 
                                                       (((- (QData)((IData)(
                                                                            (1U 
                                                                             & ((IData)(__Vfunc_c_imm__7__h) 
                                                                                >> 0x0cU))))) 
                                                         << 0x0000000aU) 
                                                        | (QData)((IData)(
                                                                          (((((4U 
                                                                               & ((IData)(__Vfunc_c_imm__7__h) 
                                                                                >> 0x0000000aU)) 
                                                                              | (3U 
                                                                                & ((IData)(__Vfunc_c_imm__7__h) 
                                                                                >> 3U))) 
                                                                             << 7U) 
                                                                            | (((2U 
                                                                                & ((IData)(__Vfunc_c_imm__7__h) 
                                                                                >> 4U)) 
                                                                                | (1U 
                                                                                & ((IData)(__Vfunc_c_imm__7__h) 
                                                                                >> 2U))) 
                                                                               << 5U)) 
                                                                           | (0x00000010U 
                                                                              & ((IData)(__Vfunc_c_imm__7__h) 
                                                                                >> 2U))))))
                                                        : 
                                                       (((- (QData)((IData)(
                                                                            (1U 
                                                                             & ((IData)(__Vfunc_c_imm__7__h) 
                                                                                >> 0x0cU))))) 
                                                         << 6U) 
                                                        | (QData)((IData)(
                                                                          ((0x00000020U 
                                                                            & ((IData)(__Vfunc_c_imm__7__h) 
                                                                               >> 7U)) 
                                                                           | (0x0000001fU 
                                                                              & ((IData)(__Vfunc_c_imm__7__h) 
                                                                                >> 2U))))))))
                                                      : 
                                                     ((2U 
                                                       & (IData)(__Vfunc_c_imm__7__c))
                                                       ? 
                                                      (((- (QData)((IData)(
                                                                           (1U 
                                                                            & ((IData)(__Vfunc_c_imm__7__h) 
                                                                               >> 0x0cU))))) 
                                                        << 6U) 
                                                       | (QData)((IData)(
                                                                         ((0x00000020U 
                                                                           & ((IData)(__Vfunc_c_imm__7__h) 
                                                                              >> 7U)) 
                                                                          | (0x0000001fU 
                                                                             & ((IData)(__Vfunc_c_imm__7__h) 
                                                                                >> 2U))))))
                                                       : 
                                                      ((1U 
                                                        & (IData)(__Vfunc_c_imm__7__c))
                                                        ? 
                                                       (((- (QData)((IData)(
                                                                            (1U 
                                                                             & ((IData)(__Vfunc_c_imm__7__h) 
                                                                                >> 0x0cU))))) 
                                                         << 6U) 
                                                        | (QData)((IData)(
                                                                          ((0x00000020U 
                                                                            & ((IData)(__Vfunc_c_imm__7__h) 
                                                                               >> 7U)) 
                                                                           | (0x0000001fU 
                                                                              & ((IData)(__Vfunc_c_imm__7__h) 
                                                                                >> 2U))))))
                                                        : 0ULL)))
                                                     : 
                                                    ((4U 
                                                      & (IData)(__Vfunc_c_imm__7__c))
                                                      ? 0ULL
                                                      : 
                                                     ((2U 
                                                       & (IData)(__Vfunc_c_imm__7__c))
                                                       ? 
                                                      ((1U 
                                                        & (IData)(__Vfunc_c_imm__7__c))
                                                        ? 0ULL
                                                        : (QData)((IData)(
                                                                          ((0x000003c0U 
                                                                            & ((IData)(__Vfunc_c_imm__7__h) 
                                                                               >> 1U)) 
                                                                           | ((((6U 
                                                                                & ((IData)(__Vfunc_c_imm__7__h) 
                                                                                >> 0x0000000aU)) 
                                                                                | (1U 
                                                                                & ((IData)(__Vfunc_c_imm__7__h) 
                                                                                >> 5U))) 
                                                                               << 3U) 
                                                                              | (4U 
                                                                                & ((IData)(__Vfunc_c_imm__7__h) 
                                                                                >> 4U)))))))
                                                       : 0ULL))))));
                __Vfunc_c_imm__7__Vfuncout = __Vfunc_c_imm__7__v;
                __Vtask_do_sample__6__v = __Vfunc_c_imm__7__Vfuncout;
                __Vtask_c_imm_range__8__c = (0x0000007fU 
                                             & (__Vtask_do_sample__6__r[13U] 
                                                >> 0x0000000dU));
                __VExpandSel_WordIdx_3 = (((IData)(0x000000a0U) 
                                           * (IData)(__Vtask_c_imm_range__8__c)) 
                                          >> 5U);
                vlSymsp->TOP__cva6_cov_pkg.__VcaseTableOut65[0U] 
                    = Variane_testharness__ConstPool__CONST_h463581af_0
                    [__VExpandSel_WordIdx_3];
                vlSymsp->TOP__cva6_cov_pkg.__VcaseTableOut65[1U] 
                    = Variane_testharness__ConstPool__CONST_h463581af_0
                    [((IData)(1U) + __VExpandSel_WordIdx_3)];
                vlSymsp->TOP__cva6_cov_pkg.__VcaseTableOut65[2U] 
                    = Variane_testharness__ConstPool__CONST_h463581af_0
                    [((IData)(2U) + __VExpandSel_WordIdx_3)];
                vlSymsp->TOP__cva6_cov_pkg.__VcaseTableOut65[3U] 
                    = Variane_testharness__ConstPool__CONST_h463581af_0
                    [((IData)(3U) + __VExpandSel_WordIdx_3)];
                vlSymsp->TOP__cva6_cov_pkg.__VcaseTableOut65[4U] 
                    = Variane_testharness__ConstPool__CONST_h463581af_0
                    [((IData)(4U) + __VExpandSel_WordIdx_3)];
                __Vtask_c_imm_range__8__mx = (((QData)((IData)(vlSymsp->TOP__cva6_cov_pkg.__VcaseTableOut65[2U])) 
                                               << 0x00000020U) 
                                              | (QData)((IData)(vlSymsp->TOP__cva6_cov_pkg.__VcaseTableOut65[1U])));
                __Vtask_c_imm_range__8__mn = (((QData)((IData)(vlSymsp->TOP__cva6_cov_pkg.__VcaseTableOut65[4U])) 
                                               << 0x00000020U) 
                                              | (QData)((IData)(vlSymsp->TOP__cva6_cov_pkg.__VcaseTableOut65[3U])));
                __Vtask_do_sample__6__mn = __Vtask_c_imm_range__8__mn;
                __Vtask_do_sample__6__mx = __Vtask_c_imm_range__8__mx;
                __Vtask_do_sample__6__ic_v = 1U;
                __Vtask_do_sample__6__ic = ((0ULL == __Vtask_do_sample__6__v)
                                             ? 0U : 
                                            ((__Vtask_do_sample__6__v 
                                              == __Vtask_do_sample__6__mn)
                                              ? 1U : 
                                             ((__Vtask_do_sample__6__v 
                                               == __Vtask_do_sample__6__mx)
                                               ? 2U
                                               : 3U)));
            }
            __Vfunc_reg_cls__9__r = (0x0000001fU & 
                                     ((__Vtask_do_sample__6__r[13U] 
                                       << 4U) | (__Vtask_do_sample__6__r[12U] 
                                                 >> 0x0000001cU)));
            {
                __Vfunc_reg_cls__9__Vfuncout = 0;
                if (((8U <= (IData)(__Vfunc_reg_cls__9__r)) 
                     & (0x0fU >= (IData)(__Vfunc_reg_cls__9__r)))) {
                    __Vfunc_reg_cls__9__Vfuncout = 0U;
                    goto __Vlabel1;
                }
                if ((2U == (IData)(__Vfunc_reg_cls__9__r))) {
                    __Vfunc_reg_cls__9__Vfuncout = 1U;
                    goto __Vlabel1;
                }
                __Vfunc_reg_cls__9__Vfuncout = 2U;
                __Vlabel1: ;
            }
            __Vtask_do_sample__6____VlefCall_0__reg_cls 
                = __Vfunc_reg_cls__9__Vfuncout;
            VL_NULL_CHECK(vlSelfRef.__PVT__cg_compressed_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/compressed_cov.sv", 107)->__VnoInFunc_sample(vlSymsp, 
                                                                                ((0x20000000U 
                                                                                & __Vtask_do_sample__6__r[13U])
                                                                                 ? 
                                                                                (0x0000007fU 
                                                                                & (__Vtask_do_sample__6__r[13U] 
                                                                                >> 0x0000000dU))
                                                                                 : 0U), (IData)(__Vtask_do_sample__6__ic), __Vtask_do_sample__6__ic_v, (IData)(__Vtask_do_sample__6____VlefCall_0__reg_cls), 
                                                                                (1U 
                                                                                & (__Vtask_do_sample__6__r[4U] 
                                                                                >> 0x0000000eU)), 0U, 0U, 
                                                                                (1U 
                                                                                & __Vtask_do_sample__6__r[15U]));
        }
        if ((IData)((0U != (0x00060000U & vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U])))) {
            vlSelfRef.__PVT__prev_vld = 0U;
        }
    } else {
        vlSelfRef.__PVT__prev_vld = 0U;
    }
}
