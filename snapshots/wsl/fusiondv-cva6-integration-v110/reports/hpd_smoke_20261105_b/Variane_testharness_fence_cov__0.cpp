// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

extern const VlWide<18>/*575:0*/ Variane_testharness__ConstPool__CONST_h523eb417_0;

void Variane_testharness_fence_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_fence_cov__0(Variane_testharness_fence_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_fence_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_fence_cov__0\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    VlWide<18>/*547:0*/ __Vfunc_check_smc__1__r;
    VL_ZERO_W(548, __Vfunc_check_smc__1__r);
    IData/*31:0*/ __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx;
    __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx = 0;
    CData/*0:0*/ __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered;
    __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 0;
    CData/*0:0*/ __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal;
    __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 0;
    IData/*31:0*/ __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b;
    __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b = 0;
    IData/*31:0*/ __Vfunc_check_smc__1__len;
    __Vfunc_check_smc__1__len = 0;
    IData/*31:0*/ __Vfunc_check_smc__1__off;
    __Vfunc_check_smc__1__off = 0;
    SData/*8:0*/ __Vfunc_is_store_mn__3__m;
    __Vfunc_is_store_mn__3__m = 0;
    SData/*8:0*/ __Vfunc_mem_size_log2__4__m;
    __Vfunc_mem_size_log2__4__m = 0;
    VlWide<18>/*575:0*/ __Vtemp_1;
    IData/*31:0*/ __VExpandSel_WordIdx_1;
    IData/*31:0*/ __VExpandSel_LoShift_1;
    CData/*0:0*/ __VExpandSel_Aligned_1;
    IData/*31:0*/ __VExpandSel_HiShift_1;
    IData/*31:0*/ __VExpandSel_HiMask_1;
    IData/*31:0*/ __VExpandSel_Lsb_2;
    IData/*31:0*/ __VExpandSel_Lsb_3;
    IData/*31:0*/ __VExpandSel_Lsb_4;
    IData/*31:0*/ __VExpandSel_Lsb_5;
    IData/*31:0*/ __VExpandSel_Lsb_6;
    IData/*31:0*/ __VExpandSel_Lsb_7;
    IData/*31:0*/ __VExpandSel_Lsb_8;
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
    // Body
    if ((8U & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_rstgen_main__DOT__i_rstgen_bypass__DOT__synch_regs_q))) {
        vlSelfRef.__PVT__unnamedblk6__DOT__i = 0U;
        while ((2U > vlSelfRef.__PVT__unnamedblk6__DOT__i)) {
            if ((0x0447U >= (0x000007ffU & ((IData)(0x00000224U) 
                                            * vlSelfRef.__PVT__unnamedblk6__DOT__i)))) {
                __VExpandSel_WordIdx_1 = (0x0000003fU 
                                          & (((IData)(0x00000224U) 
                                              * vlSelfRef.__PVT__unnamedblk6__DOT__i) 
                                             >> 5U));
                __VExpandSel_LoShift_1 = (0x0000001fU 
                                          & ((IData)(0x00000224U) 
                                             * vlSelfRef.__PVT__unnamedblk6__DOT__i));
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
            vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[0U] 
                = __Vtemp_1[0U];
            vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[1U] 
                = __Vtemp_1[1U];
            vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[2U] 
                = __Vtemp_1[2U];
            vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[3U] 
                = __Vtemp_1[3U];
            vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[4U] 
                = __Vtemp_1[4U];
            vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[5U] 
                = __Vtemp_1[5U];
            vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[6U] 
                = __Vtemp_1[6U];
            vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[7U] 
                = __Vtemp_1[7U];
            vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[8U] 
                = __Vtemp_1[8U];
            vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[9U] 
                = __Vtemp_1[9U];
            vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[10U] 
                = __Vtemp_1[10U];
            vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[11U] 
                = __Vtemp_1[11U];
            vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[12U] 
                = __Vtemp_1[12U];
            vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[13U] 
                = __Vtemp_1[13U];
            vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[14U] 
                = __Vtemp_1[14U];
            vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[15U] 
                = __Vtemp_1[15U];
            vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[16U] 
                = __Vtemp_1[16U];
            vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[17U] 
                = (0x0000000fU & __Vtemp_1[17U]);
            if ((8U & vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[17U])) {
                if ((0x40000000U & vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[13U])) {
                    __Vfunc_check_smc__1__r[0U] = vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[0U];
                    __Vfunc_check_smc__1__r[1U] = vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[1U];
                    __Vfunc_check_smc__1__r[2U] = vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[2U];
                    __Vfunc_check_smc__1__r[3U] = vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[3U];
                    __Vfunc_check_smc__1__r[4U] = vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[4U];
                    __Vfunc_check_smc__1__r[5U] = vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[5U];
                    __Vfunc_check_smc__1__r[6U] = vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[6U];
                    __Vfunc_check_smc__1__r[7U] = vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[7U];
                    __Vfunc_check_smc__1__r[8U] = vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[8U];
                    __Vfunc_check_smc__1__r[9U] = vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[9U];
                    __Vfunc_check_smc__1__r[10U] = vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[10U];
                    __Vfunc_check_smc__1__r[11U] = vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[11U];
                    __Vfunc_check_smc__1__r[12U] = vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[12U];
                    __Vfunc_check_smc__1__r[13U] = vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[13U];
                    __Vfunc_check_smc__1__r[14U] = vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[14U];
                    __Vfunc_check_smc__1__r[15U] = vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[15U];
                    __Vfunc_check_smc__1__r[16U] = vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[16U];
                    __Vfunc_check_smc__1__r[17U] = vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[17U];
                    {
                        vlSelfRef.__VlemCall_0__check_smc = 0U;
                        __Vfunc_check_smc__1__len = 0U;
                        __Vfunc_check_smc__1__off = 0U;
                        __Vfunc_check_smc__1__len = 
                            ((0x20000000U & __Vfunc_check_smc__1__r[13U])
                              ? 2U : 4U);
                        __Vfunc_check_smc__1__off = 
                            (7U & ((__Vfunc_check_smc__1__r[15U] 
                                    << 1U) | (__Vfunc_check_smc__1__r[14U] 
                                              >> 0x0000001fU)));
                        if ((8U < (__Vfunc_check_smc__1__off 
                                   + __Vfunc_check_smc__1__len))) {
                            vlSelfRef.__VlemCall_0__check_smc = 0U;
                            goto __Vlabel0;
                        }
                        __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx = 0U;
                        __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx 
                            = (0x0000000fU & ((IData)(0x0000000fU) 
                                              + vlSelfRef.__PVT__smc_wp));
                        if ((vlSelfRef.__PVT__smc[(0x0000000fU 
                                                   & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                             .__PVT__vld & (vlSelfRef.__PVT__smc
                                            [(0x0000000fU 
                                              & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                            .__PVT__addr8 
                                            == (0xfffffffffffffff8ULL 
                                                & (((QData)((IData)(__Vfunc_check_smc__1__r[16U])) 
                                                    << 0x00000021U) 
                                                   | (0xfffffffffffffff8ULL 
                                                      & ((QData)((IData)(__Vfunc_check_smc__1__r[15U])) 
                                                         << 1U))))))) {
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 1U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 1U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b = 0U;
                            while ((__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b 
                                    < __Vfunc_check_smc__1__len)) {
                                if ((1U & (~ (vlSelfRef.__PVT__smc
                                              [(0x0000000fU 
                                                & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                              .__PVT__be 
                                              >> (7U 
                                                  & (__Vfunc_check_smc__1__off 
                                                     + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b)))))) {
                                    __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 0U;
                                }
                                __VExpandSel_Lsb_2 
                                    = ((IData)(0x000001bfU) 
                                       + (0x0000001fU 
                                          & VL_MULS_III(32, (IData)(8U), __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b)));
                                if (((0x000000ffU & (IData)(
                                                            (vlSelfRef.__PVT__smc
                                                             [
                                                             (0x0000000fU 
                                                              & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                                             .__PVT__data 
                                                             >> 
                                                             (0x0000003fU 
                                                              & ((__Vfunc_check_smc__1__off 
                                                                  + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b) 
                                                                 << 3U))))) 
                                     != (0x000000ffU 
                                         & (((0U == 
                                              (0x0000001fU 
                                               & __VExpandSel_Lsb_2))
                                              ? 0U : 
                                             (__Vfunc_check_smc__1__r
                                              [(((IData)(7U) 
                                                 + __VExpandSel_Lsb_2) 
                                                >> 5U)] 
                                              << ((IData)(0x00000020U) 
                                                  - 
                                                  (0x0000001fU 
                                                   & __VExpandSel_Lsb_2)))) 
                                            | (__Vfunc_check_smc__1__r
                                               [(__VExpandSel_Lsb_2 
                                                 >> 5U)] 
                                               >> (0x0000001fU 
                                                   & __VExpandSel_Lsb_2)))))) {
                                    __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 0U;
                                }
                                __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b 
                                    = ((IData)(1U) 
                                       + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b);
                            }
                            if ((1U & (~ (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered)))) {
                                vlSelfRef.__VlemCall_0__check_smc = 0U;
                                goto __Vlabel0;
                            }
                            if (((vlSelfRef.__PVT__smc
                                  [(0x0000000fU & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                  .__PVT__epoch == vlSelfRef.__PVT__fencei_epoch) 
                                 & (~ (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal)))) {
                                vlSelfRef.__VlemCall_0__check_smc = 1U;
                                goto __Vlabel0;
                            }
                            if (((vlSelfRef.__PVT__smc
                                  [(0x0000000fU & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                  .__PVT__epoch < vlSelfRef.__PVT__fencei_epoch) 
                                 & (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal))) {
                                vlSelfRef.__VlemCall_0__check_smc = 2U;
                                goto __Vlabel0;
                            }
                            vlSelfRef.__VlemCall_0__check_smc = 0U;
                            goto __Vlabel0;
                        }
                        __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx = 0U;
                        __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx 
                            = (0x0000000fU & ((IData)(0x0000000eU) 
                                              + vlSelfRef.__PVT__smc_wp));
                        if ((vlSelfRef.__PVT__smc[(0x0000000fU 
                                                   & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                             .__PVT__vld & (vlSelfRef.__PVT__smc
                                            [(0x0000000fU 
                                              & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                            .__PVT__addr8 
                                            == (0xfffffffffffffff8ULL 
                                                & (((QData)((IData)(__Vfunc_check_smc__1__r[16U])) 
                                                    << 0x00000021U) 
                                                   | (0xfffffffffffffff8ULL 
                                                      & ((QData)((IData)(__Vfunc_check_smc__1__r[15U])) 
                                                         << 1U))))))) {
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 1U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 1U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b = 0U;
                            while ((__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b 
                                    < __Vfunc_check_smc__1__len)) {
                                if ((1U & (~ (vlSelfRef.__PVT__smc
                                              [(0x0000000fU 
                                                & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                              .__PVT__be 
                                              >> (7U 
                                                  & (__Vfunc_check_smc__1__off 
                                                     + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b)))))) {
                                    __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 0U;
                                }
                                __VExpandSel_Lsb_3 
                                    = ((IData)(0x000001bfU) 
                                       + (0x0000001fU 
                                          & VL_MULS_III(32, (IData)(8U), __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b)));
                                if (((0x000000ffU & (IData)(
                                                            (vlSelfRef.__PVT__smc
                                                             [
                                                             (0x0000000fU 
                                                              & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                                             .__PVT__data 
                                                             >> 
                                                             (0x0000003fU 
                                                              & ((__Vfunc_check_smc__1__off 
                                                                  + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b) 
                                                                 << 3U))))) 
                                     != (0x000000ffU 
                                         & (((0U == 
                                              (0x0000001fU 
                                               & __VExpandSel_Lsb_3))
                                              ? 0U : 
                                             (__Vfunc_check_smc__1__r
                                              [(((IData)(7U) 
                                                 + __VExpandSel_Lsb_3) 
                                                >> 5U)] 
                                              << ((IData)(0x00000020U) 
                                                  - 
                                                  (0x0000001fU 
                                                   & __VExpandSel_Lsb_3)))) 
                                            | (__Vfunc_check_smc__1__r
                                               [(__VExpandSel_Lsb_3 
                                                 >> 5U)] 
                                               >> (0x0000001fU 
                                                   & __VExpandSel_Lsb_3)))))) {
                                    __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 0U;
                                }
                                __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b 
                                    = ((IData)(1U) 
                                       + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b);
                            }
                            if ((1U & (~ (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered)))) {
                                vlSelfRef.__VlemCall_0__check_smc = 0U;
                                goto __Vlabel0;
                            }
                            if (((vlSelfRef.__PVT__smc
                                  [(0x0000000fU & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                  .__PVT__epoch == vlSelfRef.__PVT__fencei_epoch) 
                                 & (~ (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal)))) {
                                vlSelfRef.__VlemCall_0__check_smc = 1U;
                                goto __Vlabel0;
                            }
                            if (((vlSelfRef.__PVT__smc
                                  [(0x0000000fU & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                  .__PVT__epoch < vlSelfRef.__PVT__fencei_epoch) 
                                 & (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal))) {
                                vlSelfRef.__VlemCall_0__check_smc = 2U;
                                goto __Vlabel0;
                            }
                            vlSelfRef.__VlemCall_0__check_smc = 0U;
                            goto __Vlabel0;
                        }
                        __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx = 0U;
                        __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx 
                            = (0x0000000fU & ((IData)(0x0000000dU) 
                                              + vlSelfRef.__PVT__smc_wp));
                        if ((vlSelfRef.__PVT__smc[(0x0000000fU 
                                                   & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                             .__PVT__vld & (vlSelfRef.__PVT__smc
                                            [(0x0000000fU 
                                              & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                            .__PVT__addr8 
                                            == (0xfffffffffffffff8ULL 
                                                & (((QData)((IData)(__Vfunc_check_smc__1__r[16U])) 
                                                    << 0x00000021U) 
                                                   | (0xfffffffffffffff8ULL 
                                                      & ((QData)((IData)(__Vfunc_check_smc__1__r[15U])) 
                                                         << 1U))))))) {
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 1U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 1U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b = 0U;
                            while ((__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b 
                                    < __Vfunc_check_smc__1__len)) {
                                if ((1U & (~ (vlSelfRef.__PVT__smc
                                              [(0x0000000fU 
                                                & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                              .__PVT__be 
                                              >> (7U 
                                                  & (__Vfunc_check_smc__1__off 
                                                     + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b)))))) {
                                    __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 0U;
                                }
                                __VExpandSel_Lsb_4 
                                    = ((IData)(0x000001bfU) 
                                       + (0x0000001fU 
                                          & VL_MULS_III(32, (IData)(8U), __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b)));
                                if (((0x000000ffU & (IData)(
                                                            (vlSelfRef.__PVT__smc
                                                             [
                                                             (0x0000000fU 
                                                              & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                                             .__PVT__data 
                                                             >> 
                                                             (0x0000003fU 
                                                              & ((__Vfunc_check_smc__1__off 
                                                                  + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b) 
                                                                 << 3U))))) 
                                     != (0x000000ffU 
                                         & (((0U == 
                                              (0x0000001fU 
                                               & __VExpandSel_Lsb_4))
                                              ? 0U : 
                                             (__Vfunc_check_smc__1__r
                                              [(((IData)(7U) 
                                                 + __VExpandSel_Lsb_4) 
                                                >> 5U)] 
                                              << ((IData)(0x00000020U) 
                                                  - 
                                                  (0x0000001fU 
                                                   & __VExpandSel_Lsb_4)))) 
                                            | (__Vfunc_check_smc__1__r
                                               [(__VExpandSel_Lsb_4 
                                                 >> 5U)] 
                                               >> (0x0000001fU 
                                                   & __VExpandSel_Lsb_4)))))) {
                                    __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 0U;
                                }
                                __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b 
                                    = ((IData)(1U) 
                                       + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b);
                            }
                            if ((1U & (~ (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered)))) {
                                vlSelfRef.__VlemCall_0__check_smc = 0U;
                                goto __Vlabel0;
                            }
                            if (((vlSelfRef.__PVT__smc
                                  [(0x0000000fU & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                  .__PVT__epoch == vlSelfRef.__PVT__fencei_epoch) 
                                 & (~ (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal)))) {
                                vlSelfRef.__VlemCall_0__check_smc = 1U;
                                goto __Vlabel0;
                            }
                            if (((vlSelfRef.__PVT__smc
                                  [(0x0000000fU & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                  .__PVT__epoch < vlSelfRef.__PVT__fencei_epoch) 
                                 & (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal))) {
                                vlSelfRef.__VlemCall_0__check_smc = 2U;
                                goto __Vlabel0;
                            }
                            vlSelfRef.__VlemCall_0__check_smc = 0U;
                            goto __Vlabel0;
                        }
                        __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx = 0U;
                        __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx 
                            = (0x0000000fU & ((IData)(0x0000000cU) 
                                              + vlSelfRef.__PVT__smc_wp));
                        if ((vlSelfRef.__PVT__smc[(0x0000000fU 
                                                   & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                             .__PVT__vld & (vlSelfRef.__PVT__smc
                                            [(0x0000000fU 
                                              & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                            .__PVT__addr8 
                                            == (0xfffffffffffffff8ULL 
                                                & (((QData)((IData)(__Vfunc_check_smc__1__r[16U])) 
                                                    << 0x00000021U) 
                                                   | (0xfffffffffffffff8ULL 
                                                      & ((QData)((IData)(__Vfunc_check_smc__1__r[15U])) 
                                                         << 1U))))))) {
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 1U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 1U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b = 0U;
                            while ((__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b 
                                    < __Vfunc_check_smc__1__len)) {
                                if ((1U & (~ (vlSelfRef.__PVT__smc
                                              [(0x0000000fU 
                                                & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                              .__PVT__be 
                                              >> (7U 
                                                  & (__Vfunc_check_smc__1__off 
                                                     + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b)))))) {
                                    __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 0U;
                                }
                                __VExpandSel_Lsb_5 
                                    = ((IData)(0x000001bfU) 
                                       + (0x0000001fU 
                                          & VL_MULS_III(32, (IData)(8U), __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b)));
                                if (((0x000000ffU & (IData)(
                                                            (vlSelfRef.__PVT__smc
                                                             [
                                                             (0x0000000fU 
                                                              & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                                             .__PVT__data 
                                                             >> 
                                                             (0x0000003fU 
                                                              & ((__Vfunc_check_smc__1__off 
                                                                  + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b) 
                                                                 << 3U))))) 
                                     != (0x000000ffU 
                                         & (((0U == 
                                              (0x0000001fU 
                                               & __VExpandSel_Lsb_5))
                                              ? 0U : 
                                             (__Vfunc_check_smc__1__r
                                              [(((IData)(7U) 
                                                 + __VExpandSel_Lsb_5) 
                                                >> 5U)] 
                                              << ((IData)(0x00000020U) 
                                                  - 
                                                  (0x0000001fU 
                                                   & __VExpandSel_Lsb_5)))) 
                                            | (__Vfunc_check_smc__1__r
                                               [(__VExpandSel_Lsb_5 
                                                 >> 5U)] 
                                               >> (0x0000001fU 
                                                   & __VExpandSel_Lsb_5)))))) {
                                    __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 0U;
                                }
                                __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b 
                                    = ((IData)(1U) 
                                       + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b);
                            }
                            if ((1U & (~ (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered)))) {
                                vlSelfRef.__VlemCall_0__check_smc = 0U;
                                goto __Vlabel0;
                            }
                            if (((vlSelfRef.__PVT__smc
                                  [(0x0000000fU & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                  .__PVT__epoch == vlSelfRef.__PVT__fencei_epoch) 
                                 & (~ (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal)))) {
                                vlSelfRef.__VlemCall_0__check_smc = 1U;
                                goto __Vlabel0;
                            }
                            if (((vlSelfRef.__PVT__smc
                                  [(0x0000000fU & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                  .__PVT__epoch < vlSelfRef.__PVT__fencei_epoch) 
                                 & (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal))) {
                                vlSelfRef.__VlemCall_0__check_smc = 2U;
                                goto __Vlabel0;
                            }
                            vlSelfRef.__VlemCall_0__check_smc = 0U;
                            goto __Vlabel0;
                        }
                        __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx = 0U;
                        __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx 
                            = (0x0000000fU & ((IData)(0x0000000bU) 
                                              + vlSelfRef.__PVT__smc_wp));
                        if ((vlSelfRef.__PVT__smc[(0x0000000fU 
                                                   & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                             .__PVT__vld & (vlSelfRef.__PVT__smc
                                            [(0x0000000fU 
                                              & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                            .__PVT__addr8 
                                            == (0xfffffffffffffff8ULL 
                                                & (((QData)((IData)(__Vfunc_check_smc__1__r[16U])) 
                                                    << 0x00000021U) 
                                                   | (0xfffffffffffffff8ULL 
                                                      & ((QData)((IData)(__Vfunc_check_smc__1__r[15U])) 
                                                         << 1U))))))) {
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 1U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 1U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b = 0U;
                            while ((__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b 
                                    < __Vfunc_check_smc__1__len)) {
                                if ((1U & (~ (vlSelfRef.__PVT__smc
                                              [(0x0000000fU 
                                                & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                              .__PVT__be 
                                              >> (7U 
                                                  & (__Vfunc_check_smc__1__off 
                                                     + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b)))))) {
                                    __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 0U;
                                }
                                __VExpandSel_Lsb_6 
                                    = ((IData)(0x000001bfU) 
                                       + (0x0000001fU 
                                          & VL_MULS_III(32, (IData)(8U), __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b)));
                                if (((0x000000ffU & (IData)(
                                                            (vlSelfRef.__PVT__smc
                                                             [
                                                             (0x0000000fU 
                                                              & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                                             .__PVT__data 
                                                             >> 
                                                             (0x0000003fU 
                                                              & ((__Vfunc_check_smc__1__off 
                                                                  + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b) 
                                                                 << 3U))))) 
                                     != (0x000000ffU 
                                         & (((0U == 
                                              (0x0000001fU 
                                               & __VExpandSel_Lsb_6))
                                              ? 0U : 
                                             (__Vfunc_check_smc__1__r
                                              [(((IData)(7U) 
                                                 + __VExpandSel_Lsb_6) 
                                                >> 5U)] 
                                              << ((IData)(0x00000020U) 
                                                  - 
                                                  (0x0000001fU 
                                                   & __VExpandSel_Lsb_6)))) 
                                            | (__Vfunc_check_smc__1__r
                                               [(__VExpandSel_Lsb_6 
                                                 >> 5U)] 
                                               >> (0x0000001fU 
                                                   & __VExpandSel_Lsb_6)))))) {
                                    __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 0U;
                                }
                                __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b 
                                    = ((IData)(1U) 
                                       + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b);
                            }
                            if ((1U & (~ (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered)))) {
                                vlSelfRef.__VlemCall_0__check_smc = 0U;
                                goto __Vlabel0;
                            }
                            if (((vlSelfRef.__PVT__smc
                                  [(0x0000000fU & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                  .__PVT__epoch == vlSelfRef.__PVT__fencei_epoch) 
                                 & (~ (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal)))) {
                                vlSelfRef.__VlemCall_0__check_smc = 1U;
                                goto __Vlabel0;
                            }
                            if (((vlSelfRef.__PVT__smc
                                  [(0x0000000fU & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                  .__PVT__epoch < vlSelfRef.__PVT__fencei_epoch) 
                                 & (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal))) {
                                vlSelfRef.__VlemCall_0__check_smc = 2U;
                                goto __Vlabel0;
                            }
                            vlSelfRef.__VlemCall_0__check_smc = 0U;
                            goto __Vlabel0;
                        }
                        __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx = 0U;
                        __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx 
                            = (0x0000000fU & ((IData)(0x0000000aU) 
                                              + vlSelfRef.__PVT__smc_wp));
                        if ((vlSelfRef.__PVT__smc[(0x0000000fU 
                                                   & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                             .__PVT__vld & (vlSelfRef.__PVT__smc
                                            [(0x0000000fU 
                                              & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                            .__PVT__addr8 
                                            == (0xfffffffffffffff8ULL 
                                                & (((QData)((IData)(__Vfunc_check_smc__1__r[16U])) 
                                                    << 0x00000021U) 
                                                   | (0xfffffffffffffff8ULL 
                                                      & ((QData)((IData)(__Vfunc_check_smc__1__r[15U])) 
                                                         << 1U))))))) {
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 1U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 1U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b = 0U;
                            while ((__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b 
                                    < __Vfunc_check_smc__1__len)) {
                                if ((1U & (~ (vlSelfRef.__PVT__smc
                                              [(0x0000000fU 
                                                & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                              .__PVT__be 
                                              >> (7U 
                                                  & (__Vfunc_check_smc__1__off 
                                                     + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b)))))) {
                                    __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 0U;
                                }
                                __VExpandSel_Lsb_7 
                                    = ((IData)(0x000001bfU) 
                                       + (0x0000001fU 
                                          & VL_MULS_III(32, (IData)(8U), __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b)));
                                if (((0x000000ffU & (IData)(
                                                            (vlSelfRef.__PVT__smc
                                                             [
                                                             (0x0000000fU 
                                                              & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                                             .__PVT__data 
                                                             >> 
                                                             (0x0000003fU 
                                                              & ((__Vfunc_check_smc__1__off 
                                                                  + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b) 
                                                                 << 3U))))) 
                                     != (0x000000ffU 
                                         & (((0U == 
                                              (0x0000001fU 
                                               & __VExpandSel_Lsb_7))
                                              ? 0U : 
                                             (__Vfunc_check_smc__1__r
                                              [(((IData)(7U) 
                                                 + __VExpandSel_Lsb_7) 
                                                >> 5U)] 
                                              << ((IData)(0x00000020U) 
                                                  - 
                                                  (0x0000001fU 
                                                   & __VExpandSel_Lsb_7)))) 
                                            | (__Vfunc_check_smc__1__r
                                               [(__VExpandSel_Lsb_7 
                                                 >> 5U)] 
                                               >> (0x0000001fU 
                                                   & __VExpandSel_Lsb_7)))))) {
                                    __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 0U;
                                }
                                __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b 
                                    = ((IData)(1U) 
                                       + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b);
                            }
                            if ((1U & (~ (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered)))) {
                                vlSelfRef.__VlemCall_0__check_smc = 0U;
                                goto __Vlabel0;
                            }
                            if (((vlSelfRef.__PVT__smc
                                  [(0x0000000fU & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                  .__PVT__epoch == vlSelfRef.__PVT__fencei_epoch) 
                                 & (~ (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal)))) {
                                vlSelfRef.__VlemCall_0__check_smc = 1U;
                                goto __Vlabel0;
                            }
                            if (((vlSelfRef.__PVT__smc
                                  [(0x0000000fU & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                  .__PVT__epoch < vlSelfRef.__PVT__fencei_epoch) 
                                 & (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal))) {
                                vlSelfRef.__VlemCall_0__check_smc = 2U;
                                goto __Vlabel0;
                            }
                            vlSelfRef.__VlemCall_0__check_smc = 0U;
                            goto __Vlabel0;
                        }
                        __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx = 0U;
                        __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx 
                            = (0x0000000fU & ((IData)(9U) 
                                              + vlSelfRef.__PVT__smc_wp));
                        if ((vlSelfRef.__PVT__smc[(0x0000000fU 
                                                   & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                             .__PVT__vld & (vlSelfRef.__PVT__smc
                                            [(0x0000000fU 
                                              & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                            .__PVT__addr8 
                                            == (0xfffffffffffffff8ULL 
                                                & (((QData)((IData)(__Vfunc_check_smc__1__r[16U])) 
                                                    << 0x00000021U) 
                                                   | (0xfffffffffffffff8ULL 
                                                      & ((QData)((IData)(__Vfunc_check_smc__1__r[15U])) 
                                                         << 1U))))))) {
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 1U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 1U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b = 0U;
                            while ((__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b 
                                    < __Vfunc_check_smc__1__len)) {
                                if ((1U & (~ (vlSelfRef.__PVT__smc
                                              [(0x0000000fU 
                                                & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                              .__PVT__be 
                                              >> (7U 
                                                  & (__Vfunc_check_smc__1__off 
                                                     + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b)))))) {
                                    __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 0U;
                                }
                                __VExpandSel_Lsb_8 
                                    = ((IData)(0x000001bfU) 
                                       + (0x0000001fU 
                                          & VL_MULS_III(32, (IData)(8U), __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b)));
                                if (((0x000000ffU & (IData)(
                                                            (vlSelfRef.__PVT__smc
                                                             [
                                                             (0x0000000fU 
                                                              & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                                             .__PVT__data 
                                                             >> 
                                                             (0x0000003fU 
                                                              & ((__Vfunc_check_smc__1__off 
                                                                  + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b) 
                                                                 << 3U))))) 
                                     != (0x000000ffU 
                                         & (((0U == 
                                              (0x0000001fU 
                                               & __VExpandSel_Lsb_8))
                                              ? 0U : 
                                             (__Vfunc_check_smc__1__r
                                              [(((IData)(7U) 
                                                 + __VExpandSel_Lsb_8) 
                                                >> 5U)] 
                                              << ((IData)(0x00000020U) 
                                                  - 
                                                  (0x0000001fU 
                                                   & __VExpandSel_Lsb_8)))) 
                                            | (__Vfunc_check_smc__1__r
                                               [(__VExpandSel_Lsb_8 
                                                 >> 5U)] 
                                               >> (0x0000001fU 
                                                   & __VExpandSel_Lsb_8)))))) {
                                    __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 0U;
                                }
                                __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b 
                                    = ((IData)(1U) 
                                       + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b);
                            }
                            if ((1U & (~ (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered)))) {
                                vlSelfRef.__VlemCall_0__check_smc = 0U;
                                goto __Vlabel0;
                            }
                            if (((vlSelfRef.__PVT__smc
                                  [(0x0000000fU & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                  .__PVT__epoch == vlSelfRef.__PVT__fencei_epoch) 
                                 & (~ (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal)))) {
                                vlSelfRef.__VlemCall_0__check_smc = 1U;
                                goto __Vlabel0;
                            }
                            if (((vlSelfRef.__PVT__smc
                                  [(0x0000000fU & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                  .__PVT__epoch < vlSelfRef.__PVT__fencei_epoch) 
                                 & (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal))) {
                                vlSelfRef.__VlemCall_0__check_smc = 2U;
                                goto __Vlabel0;
                            }
                            vlSelfRef.__VlemCall_0__check_smc = 0U;
                            goto __Vlabel0;
                        }
                        __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx = 0U;
                        __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx 
                            = (0x0000000fU & ((IData)(8U) 
                                              + vlSelfRef.__PVT__smc_wp));
                        if ((vlSelfRef.__PVT__smc[(0x0000000fU 
                                                   & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                             .__PVT__vld & (vlSelfRef.__PVT__smc
                                            [(0x0000000fU 
                                              & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                            .__PVT__addr8 
                                            == (0xfffffffffffffff8ULL 
                                                & (((QData)((IData)(__Vfunc_check_smc__1__r[16U])) 
                                                    << 0x00000021U) 
                                                   | (0xfffffffffffffff8ULL 
                                                      & ((QData)((IData)(__Vfunc_check_smc__1__r[15U])) 
                                                         << 1U))))))) {
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 1U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 1U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b = 0U;
                            while ((__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b 
                                    < __Vfunc_check_smc__1__len)) {
                                if ((1U & (~ (vlSelfRef.__PVT__smc
                                              [(0x0000000fU 
                                                & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                              .__PVT__be 
                                              >> (7U 
                                                  & (__Vfunc_check_smc__1__off 
                                                     + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b)))))) {
                                    __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 0U;
                                }
                                __VExpandSel_Lsb_9 
                                    = ((IData)(0x000001bfU) 
                                       + (0x0000001fU 
                                          & VL_MULS_III(32, (IData)(8U), __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b)));
                                if (((0x000000ffU & (IData)(
                                                            (vlSelfRef.__PVT__smc
                                                             [
                                                             (0x0000000fU 
                                                              & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                                             .__PVT__data 
                                                             >> 
                                                             (0x0000003fU 
                                                              & ((__Vfunc_check_smc__1__off 
                                                                  + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b) 
                                                                 << 3U))))) 
                                     != (0x000000ffU 
                                         & (((0U == 
                                              (0x0000001fU 
                                               & __VExpandSel_Lsb_9))
                                              ? 0U : 
                                             (__Vfunc_check_smc__1__r
                                              [(((IData)(7U) 
                                                 + __VExpandSel_Lsb_9) 
                                                >> 5U)] 
                                              << ((IData)(0x00000020U) 
                                                  - 
                                                  (0x0000001fU 
                                                   & __VExpandSel_Lsb_9)))) 
                                            | (__Vfunc_check_smc__1__r
                                               [(__VExpandSel_Lsb_9 
                                                 >> 5U)] 
                                               >> (0x0000001fU 
                                                   & __VExpandSel_Lsb_9)))))) {
                                    __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 0U;
                                }
                                __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b 
                                    = ((IData)(1U) 
                                       + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b);
                            }
                            if ((1U & (~ (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered)))) {
                                vlSelfRef.__VlemCall_0__check_smc = 0U;
                                goto __Vlabel0;
                            }
                            if (((vlSelfRef.__PVT__smc
                                  [(0x0000000fU & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                  .__PVT__epoch == vlSelfRef.__PVT__fencei_epoch) 
                                 & (~ (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal)))) {
                                vlSelfRef.__VlemCall_0__check_smc = 1U;
                                goto __Vlabel0;
                            }
                            if (((vlSelfRef.__PVT__smc
                                  [(0x0000000fU & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                  .__PVT__epoch < vlSelfRef.__PVT__fencei_epoch) 
                                 & (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal))) {
                                vlSelfRef.__VlemCall_0__check_smc = 2U;
                                goto __Vlabel0;
                            }
                            vlSelfRef.__VlemCall_0__check_smc = 0U;
                            goto __Vlabel0;
                        }
                        __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx = 0U;
                        __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx 
                            = (0x0000000fU & ((IData)(7U) 
                                              + vlSelfRef.__PVT__smc_wp));
                        if ((vlSelfRef.__PVT__smc[(0x0000000fU 
                                                   & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                             .__PVT__vld & (vlSelfRef.__PVT__smc
                                            [(0x0000000fU 
                                              & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                            .__PVT__addr8 
                                            == (0xfffffffffffffff8ULL 
                                                & (((QData)((IData)(__Vfunc_check_smc__1__r[16U])) 
                                                    << 0x00000021U) 
                                                   | (0xfffffffffffffff8ULL 
                                                      & ((QData)((IData)(__Vfunc_check_smc__1__r[15U])) 
                                                         << 1U))))))) {
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 1U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 1U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b = 0U;
                            while ((__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b 
                                    < __Vfunc_check_smc__1__len)) {
                                if ((1U & (~ (vlSelfRef.__PVT__smc
                                              [(0x0000000fU 
                                                & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                              .__PVT__be 
                                              >> (7U 
                                                  & (__Vfunc_check_smc__1__off 
                                                     + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b)))))) {
                                    __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 0U;
                                }
                                __VExpandSel_Lsb_10 
                                    = ((IData)(0x000001bfU) 
                                       + (0x0000001fU 
                                          & VL_MULS_III(32, (IData)(8U), __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b)));
                                if (((0x000000ffU & (IData)(
                                                            (vlSelfRef.__PVT__smc
                                                             [
                                                             (0x0000000fU 
                                                              & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                                             .__PVT__data 
                                                             >> 
                                                             (0x0000003fU 
                                                              & ((__Vfunc_check_smc__1__off 
                                                                  + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b) 
                                                                 << 3U))))) 
                                     != (0x000000ffU 
                                         & (((0U == 
                                              (0x0000001fU 
                                               & __VExpandSel_Lsb_10))
                                              ? 0U : 
                                             (__Vfunc_check_smc__1__r
                                              [(((IData)(7U) 
                                                 + __VExpandSel_Lsb_10) 
                                                >> 5U)] 
                                              << ((IData)(0x00000020U) 
                                                  - 
                                                  (0x0000001fU 
                                                   & __VExpandSel_Lsb_10)))) 
                                            | (__Vfunc_check_smc__1__r
                                               [(__VExpandSel_Lsb_10 
                                                 >> 5U)] 
                                               >> (0x0000001fU 
                                                   & __VExpandSel_Lsb_10)))))) {
                                    __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 0U;
                                }
                                __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b 
                                    = ((IData)(1U) 
                                       + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b);
                            }
                            if ((1U & (~ (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered)))) {
                                vlSelfRef.__VlemCall_0__check_smc = 0U;
                                goto __Vlabel0;
                            }
                            if (((vlSelfRef.__PVT__smc
                                  [(0x0000000fU & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                  .__PVT__epoch == vlSelfRef.__PVT__fencei_epoch) 
                                 & (~ (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal)))) {
                                vlSelfRef.__VlemCall_0__check_smc = 1U;
                                goto __Vlabel0;
                            }
                            if (((vlSelfRef.__PVT__smc
                                  [(0x0000000fU & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                  .__PVT__epoch < vlSelfRef.__PVT__fencei_epoch) 
                                 & (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal))) {
                                vlSelfRef.__VlemCall_0__check_smc = 2U;
                                goto __Vlabel0;
                            }
                            vlSelfRef.__VlemCall_0__check_smc = 0U;
                            goto __Vlabel0;
                        }
                        __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx = 0U;
                        __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx 
                            = (0x0000000fU & ((IData)(6U) 
                                              + vlSelfRef.__PVT__smc_wp));
                        if ((vlSelfRef.__PVT__smc[(0x0000000fU 
                                                   & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                             .__PVT__vld & (vlSelfRef.__PVT__smc
                                            [(0x0000000fU 
                                              & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                            .__PVT__addr8 
                                            == (0xfffffffffffffff8ULL 
                                                & (((QData)((IData)(__Vfunc_check_smc__1__r[16U])) 
                                                    << 0x00000021U) 
                                                   | (0xfffffffffffffff8ULL 
                                                      & ((QData)((IData)(__Vfunc_check_smc__1__r[15U])) 
                                                         << 1U))))))) {
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 1U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 1U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b = 0U;
                            while ((__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b 
                                    < __Vfunc_check_smc__1__len)) {
                                if ((1U & (~ (vlSelfRef.__PVT__smc
                                              [(0x0000000fU 
                                                & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                              .__PVT__be 
                                              >> (7U 
                                                  & (__Vfunc_check_smc__1__off 
                                                     + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b)))))) {
                                    __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 0U;
                                }
                                __VExpandSel_Lsb_11 
                                    = ((IData)(0x000001bfU) 
                                       + (0x0000001fU 
                                          & VL_MULS_III(32, (IData)(8U), __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b)));
                                if (((0x000000ffU & (IData)(
                                                            (vlSelfRef.__PVT__smc
                                                             [
                                                             (0x0000000fU 
                                                              & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                                             .__PVT__data 
                                                             >> 
                                                             (0x0000003fU 
                                                              & ((__Vfunc_check_smc__1__off 
                                                                  + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b) 
                                                                 << 3U))))) 
                                     != (0x000000ffU 
                                         & (((0U == 
                                              (0x0000001fU 
                                               & __VExpandSel_Lsb_11))
                                              ? 0U : 
                                             (__Vfunc_check_smc__1__r
                                              [(((IData)(7U) 
                                                 + __VExpandSel_Lsb_11) 
                                                >> 5U)] 
                                              << ((IData)(0x00000020U) 
                                                  - 
                                                  (0x0000001fU 
                                                   & __VExpandSel_Lsb_11)))) 
                                            | (__Vfunc_check_smc__1__r
                                               [(__VExpandSel_Lsb_11 
                                                 >> 5U)] 
                                               >> (0x0000001fU 
                                                   & __VExpandSel_Lsb_11)))))) {
                                    __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 0U;
                                }
                                __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b 
                                    = ((IData)(1U) 
                                       + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b);
                            }
                            if ((1U & (~ (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered)))) {
                                vlSelfRef.__VlemCall_0__check_smc = 0U;
                                goto __Vlabel0;
                            }
                            if (((vlSelfRef.__PVT__smc
                                  [(0x0000000fU & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                  .__PVT__epoch == vlSelfRef.__PVT__fencei_epoch) 
                                 & (~ (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal)))) {
                                vlSelfRef.__VlemCall_0__check_smc = 1U;
                                goto __Vlabel0;
                            }
                            if (((vlSelfRef.__PVT__smc
                                  [(0x0000000fU & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                  .__PVT__epoch < vlSelfRef.__PVT__fencei_epoch) 
                                 & (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal))) {
                                vlSelfRef.__VlemCall_0__check_smc = 2U;
                                goto __Vlabel0;
                            }
                            vlSelfRef.__VlemCall_0__check_smc = 0U;
                            goto __Vlabel0;
                        }
                        __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx = 0U;
                        __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx 
                            = (0x0000000fU & ((IData)(5U) 
                                              + vlSelfRef.__PVT__smc_wp));
                        if ((vlSelfRef.__PVT__smc[(0x0000000fU 
                                                   & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                             .__PVT__vld & (vlSelfRef.__PVT__smc
                                            [(0x0000000fU 
                                              & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                            .__PVT__addr8 
                                            == (0xfffffffffffffff8ULL 
                                                & (((QData)((IData)(__Vfunc_check_smc__1__r[16U])) 
                                                    << 0x00000021U) 
                                                   | (0xfffffffffffffff8ULL 
                                                      & ((QData)((IData)(__Vfunc_check_smc__1__r[15U])) 
                                                         << 1U))))))) {
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 1U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 1U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b = 0U;
                            while ((__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b 
                                    < __Vfunc_check_smc__1__len)) {
                                if ((1U & (~ (vlSelfRef.__PVT__smc
                                              [(0x0000000fU 
                                                & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                              .__PVT__be 
                                              >> (7U 
                                                  & (__Vfunc_check_smc__1__off 
                                                     + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b)))))) {
                                    __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 0U;
                                }
                                __VExpandSel_Lsb_12 
                                    = ((IData)(0x000001bfU) 
                                       + (0x0000001fU 
                                          & VL_MULS_III(32, (IData)(8U), __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b)));
                                if (((0x000000ffU & (IData)(
                                                            (vlSelfRef.__PVT__smc
                                                             [
                                                             (0x0000000fU 
                                                              & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                                             .__PVT__data 
                                                             >> 
                                                             (0x0000003fU 
                                                              & ((__Vfunc_check_smc__1__off 
                                                                  + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b) 
                                                                 << 3U))))) 
                                     != (0x000000ffU 
                                         & (((0U == 
                                              (0x0000001fU 
                                               & __VExpandSel_Lsb_12))
                                              ? 0U : 
                                             (__Vfunc_check_smc__1__r
                                              [(((IData)(7U) 
                                                 + __VExpandSel_Lsb_12) 
                                                >> 5U)] 
                                              << ((IData)(0x00000020U) 
                                                  - 
                                                  (0x0000001fU 
                                                   & __VExpandSel_Lsb_12)))) 
                                            | (__Vfunc_check_smc__1__r
                                               [(__VExpandSel_Lsb_12 
                                                 >> 5U)] 
                                               >> (0x0000001fU 
                                                   & __VExpandSel_Lsb_12)))))) {
                                    __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 0U;
                                }
                                __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b 
                                    = ((IData)(1U) 
                                       + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b);
                            }
                            if ((1U & (~ (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered)))) {
                                vlSelfRef.__VlemCall_0__check_smc = 0U;
                                goto __Vlabel0;
                            }
                            if (((vlSelfRef.__PVT__smc
                                  [(0x0000000fU & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                  .__PVT__epoch == vlSelfRef.__PVT__fencei_epoch) 
                                 & (~ (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal)))) {
                                vlSelfRef.__VlemCall_0__check_smc = 1U;
                                goto __Vlabel0;
                            }
                            if (((vlSelfRef.__PVT__smc
                                  [(0x0000000fU & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                  .__PVT__epoch < vlSelfRef.__PVT__fencei_epoch) 
                                 & (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal))) {
                                vlSelfRef.__VlemCall_0__check_smc = 2U;
                                goto __Vlabel0;
                            }
                            vlSelfRef.__VlemCall_0__check_smc = 0U;
                            goto __Vlabel0;
                        }
                        __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx = 0U;
                        __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx 
                            = (0x0000000fU & ((IData)(4U) 
                                              + vlSelfRef.__PVT__smc_wp));
                        if ((vlSelfRef.__PVT__smc[(0x0000000fU 
                                                   & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                             .__PVT__vld & (vlSelfRef.__PVT__smc
                                            [(0x0000000fU 
                                              & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                            .__PVT__addr8 
                                            == (0xfffffffffffffff8ULL 
                                                & (((QData)((IData)(__Vfunc_check_smc__1__r[16U])) 
                                                    << 0x00000021U) 
                                                   | (0xfffffffffffffff8ULL 
                                                      & ((QData)((IData)(__Vfunc_check_smc__1__r[15U])) 
                                                         << 1U))))))) {
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 1U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 1U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b = 0U;
                            while ((__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b 
                                    < __Vfunc_check_smc__1__len)) {
                                if ((1U & (~ (vlSelfRef.__PVT__smc
                                              [(0x0000000fU 
                                                & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                              .__PVT__be 
                                              >> (7U 
                                                  & (__Vfunc_check_smc__1__off 
                                                     + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b)))))) {
                                    __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 0U;
                                }
                                __VExpandSel_Lsb_13 
                                    = ((IData)(0x000001bfU) 
                                       + (0x0000001fU 
                                          & VL_MULS_III(32, (IData)(8U), __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b)));
                                if (((0x000000ffU & (IData)(
                                                            (vlSelfRef.__PVT__smc
                                                             [
                                                             (0x0000000fU 
                                                              & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                                             .__PVT__data 
                                                             >> 
                                                             (0x0000003fU 
                                                              & ((__Vfunc_check_smc__1__off 
                                                                  + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b) 
                                                                 << 3U))))) 
                                     != (0x000000ffU 
                                         & (((0U == 
                                              (0x0000001fU 
                                               & __VExpandSel_Lsb_13))
                                              ? 0U : 
                                             (__Vfunc_check_smc__1__r
                                              [(((IData)(7U) 
                                                 + __VExpandSel_Lsb_13) 
                                                >> 5U)] 
                                              << ((IData)(0x00000020U) 
                                                  - 
                                                  (0x0000001fU 
                                                   & __VExpandSel_Lsb_13)))) 
                                            | (__Vfunc_check_smc__1__r
                                               [(__VExpandSel_Lsb_13 
                                                 >> 5U)] 
                                               >> (0x0000001fU 
                                                   & __VExpandSel_Lsb_13)))))) {
                                    __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 0U;
                                }
                                __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b 
                                    = ((IData)(1U) 
                                       + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b);
                            }
                            if ((1U & (~ (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered)))) {
                                vlSelfRef.__VlemCall_0__check_smc = 0U;
                                goto __Vlabel0;
                            }
                            if (((vlSelfRef.__PVT__smc
                                  [(0x0000000fU & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                  .__PVT__epoch == vlSelfRef.__PVT__fencei_epoch) 
                                 & (~ (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal)))) {
                                vlSelfRef.__VlemCall_0__check_smc = 1U;
                                goto __Vlabel0;
                            }
                            if (((vlSelfRef.__PVT__smc
                                  [(0x0000000fU & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                  .__PVT__epoch < vlSelfRef.__PVT__fencei_epoch) 
                                 & (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal))) {
                                vlSelfRef.__VlemCall_0__check_smc = 2U;
                                goto __Vlabel0;
                            }
                            vlSelfRef.__VlemCall_0__check_smc = 0U;
                            goto __Vlabel0;
                        }
                        __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx = 0U;
                        __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx 
                            = (0x0000000fU & ((IData)(3U) 
                                              + vlSelfRef.__PVT__smc_wp));
                        if ((vlSelfRef.__PVT__smc[(0x0000000fU 
                                                   & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                             .__PVT__vld & (vlSelfRef.__PVT__smc
                                            [(0x0000000fU 
                                              & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                            .__PVT__addr8 
                                            == (0xfffffffffffffff8ULL 
                                                & (((QData)((IData)(__Vfunc_check_smc__1__r[16U])) 
                                                    << 0x00000021U) 
                                                   | (0xfffffffffffffff8ULL 
                                                      & ((QData)((IData)(__Vfunc_check_smc__1__r[15U])) 
                                                         << 1U))))))) {
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 1U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 1U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b = 0U;
                            while ((__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b 
                                    < __Vfunc_check_smc__1__len)) {
                                if ((1U & (~ (vlSelfRef.__PVT__smc
                                              [(0x0000000fU 
                                                & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                              .__PVT__be 
                                              >> (7U 
                                                  & (__Vfunc_check_smc__1__off 
                                                     + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b)))))) {
                                    __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 0U;
                                }
                                __VExpandSel_Lsb_14 
                                    = ((IData)(0x000001bfU) 
                                       + (0x0000001fU 
                                          & VL_MULS_III(32, (IData)(8U), __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b)));
                                if (((0x000000ffU & (IData)(
                                                            (vlSelfRef.__PVT__smc
                                                             [
                                                             (0x0000000fU 
                                                              & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                                             .__PVT__data 
                                                             >> 
                                                             (0x0000003fU 
                                                              & ((__Vfunc_check_smc__1__off 
                                                                  + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b) 
                                                                 << 3U))))) 
                                     != (0x000000ffU 
                                         & (((0U == 
                                              (0x0000001fU 
                                               & __VExpandSel_Lsb_14))
                                              ? 0U : 
                                             (__Vfunc_check_smc__1__r
                                              [(((IData)(7U) 
                                                 + __VExpandSel_Lsb_14) 
                                                >> 5U)] 
                                              << ((IData)(0x00000020U) 
                                                  - 
                                                  (0x0000001fU 
                                                   & __VExpandSel_Lsb_14)))) 
                                            | (__Vfunc_check_smc__1__r
                                               [(__VExpandSel_Lsb_14 
                                                 >> 5U)] 
                                               >> (0x0000001fU 
                                                   & __VExpandSel_Lsb_14)))))) {
                                    __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 0U;
                                }
                                __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b 
                                    = ((IData)(1U) 
                                       + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b);
                            }
                            if ((1U & (~ (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered)))) {
                                vlSelfRef.__VlemCall_0__check_smc = 0U;
                                goto __Vlabel0;
                            }
                            if (((vlSelfRef.__PVT__smc
                                  [(0x0000000fU & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                  .__PVT__epoch == vlSelfRef.__PVT__fencei_epoch) 
                                 & (~ (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal)))) {
                                vlSelfRef.__VlemCall_0__check_smc = 1U;
                                goto __Vlabel0;
                            }
                            if (((vlSelfRef.__PVT__smc
                                  [(0x0000000fU & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                  .__PVT__epoch < vlSelfRef.__PVT__fencei_epoch) 
                                 & (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal))) {
                                vlSelfRef.__VlemCall_0__check_smc = 2U;
                                goto __Vlabel0;
                            }
                            vlSelfRef.__VlemCall_0__check_smc = 0U;
                            goto __Vlabel0;
                        }
                        __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx = 0U;
                        __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx 
                            = (0x0000000fU & ((IData)(2U) 
                                              + vlSelfRef.__PVT__smc_wp));
                        if ((vlSelfRef.__PVT__smc[(0x0000000fU 
                                                   & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                             .__PVT__vld & (vlSelfRef.__PVT__smc
                                            [(0x0000000fU 
                                              & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                            .__PVT__addr8 
                                            == (0xfffffffffffffff8ULL 
                                                & (((QData)((IData)(__Vfunc_check_smc__1__r[16U])) 
                                                    << 0x00000021U) 
                                                   | (0xfffffffffffffff8ULL 
                                                      & ((QData)((IData)(__Vfunc_check_smc__1__r[15U])) 
                                                         << 1U))))))) {
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 1U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 1U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b = 0U;
                            while ((__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b 
                                    < __Vfunc_check_smc__1__len)) {
                                if ((1U & (~ (vlSelfRef.__PVT__smc
                                              [(0x0000000fU 
                                                & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                              .__PVT__be 
                                              >> (7U 
                                                  & (__Vfunc_check_smc__1__off 
                                                     + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b)))))) {
                                    __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 0U;
                                }
                                __VExpandSel_Lsb_15 
                                    = ((IData)(0x000001bfU) 
                                       + (0x0000001fU 
                                          & VL_MULS_III(32, (IData)(8U), __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b)));
                                if (((0x000000ffU & (IData)(
                                                            (vlSelfRef.__PVT__smc
                                                             [
                                                             (0x0000000fU 
                                                              & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                                             .__PVT__data 
                                                             >> 
                                                             (0x0000003fU 
                                                              & ((__Vfunc_check_smc__1__off 
                                                                  + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b) 
                                                                 << 3U))))) 
                                     != (0x000000ffU 
                                         & (((0U == 
                                              (0x0000001fU 
                                               & __VExpandSel_Lsb_15))
                                              ? 0U : 
                                             (__Vfunc_check_smc__1__r
                                              [(((IData)(7U) 
                                                 + __VExpandSel_Lsb_15) 
                                                >> 5U)] 
                                              << ((IData)(0x00000020U) 
                                                  - 
                                                  (0x0000001fU 
                                                   & __VExpandSel_Lsb_15)))) 
                                            | (__Vfunc_check_smc__1__r
                                               [(__VExpandSel_Lsb_15 
                                                 >> 5U)] 
                                               >> (0x0000001fU 
                                                   & __VExpandSel_Lsb_15)))))) {
                                    __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 0U;
                                }
                                __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b 
                                    = ((IData)(1U) 
                                       + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b);
                            }
                            if ((1U & (~ (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered)))) {
                                vlSelfRef.__VlemCall_0__check_smc = 0U;
                                goto __Vlabel0;
                            }
                            if (((vlSelfRef.__PVT__smc
                                  [(0x0000000fU & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                  .__PVT__epoch == vlSelfRef.__PVT__fencei_epoch) 
                                 & (~ (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal)))) {
                                vlSelfRef.__VlemCall_0__check_smc = 1U;
                                goto __Vlabel0;
                            }
                            if (((vlSelfRef.__PVT__smc
                                  [(0x0000000fU & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                  .__PVT__epoch < vlSelfRef.__PVT__fencei_epoch) 
                                 & (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal))) {
                                vlSelfRef.__VlemCall_0__check_smc = 2U;
                                goto __Vlabel0;
                            }
                            vlSelfRef.__VlemCall_0__check_smc = 0U;
                            goto __Vlabel0;
                        }
                        __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx = 0U;
                        __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx 
                            = (0x0000000fU & ((IData)(1U) 
                                              + vlSelfRef.__PVT__smc_wp));
                        if ((vlSelfRef.__PVT__smc[(0x0000000fU 
                                                   & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                             .__PVT__vld & (vlSelfRef.__PVT__smc
                                            [(0x0000000fU 
                                              & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                            .__PVT__addr8 
                                            == (0xfffffffffffffff8ULL 
                                                & (((QData)((IData)(__Vfunc_check_smc__1__r[16U])) 
                                                    << 0x00000021U) 
                                                   | (0xfffffffffffffff8ULL 
                                                      & ((QData)((IData)(__Vfunc_check_smc__1__r[15U])) 
                                                         << 1U))))))) {
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 1U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 1U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b = 0U;
                            while ((__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b 
                                    < __Vfunc_check_smc__1__len)) {
                                if ((1U & (~ (vlSelfRef.__PVT__smc
                                              [(0x0000000fU 
                                                & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                              .__PVT__be 
                                              >> (7U 
                                                  & (__Vfunc_check_smc__1__off 
                                                     + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b)))))) {
                                    __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 0U;
                                }
                                __VExpandSel_Lsb_16 
                                    = ((IData)(0x000001bfU) 
                                       + (0x0000001fU 
                                          & VL_MULS_III(32, (IData)(8U), __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b)));
                                if (((0x000000ffU & (IData)(
                                                            (vlSelfRef.__PVT__smc
                                                             [
                                                             (0x0000000fU 
                                                              & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                                             .__PVT__data 
                                                             >> 
                                                             (0x0000003fU 
                                                              & ((__Vfunc_check_smc__1__off 
                                                                  + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b) 
                                                                 << 3U))))) 
                                     != (0x000000ffU 
                                         & (((0U == 
                                              (0x0000001fU 
                                               & __VExpandSel_Lsb_16))
                                              ? 0U : 
                                             (__Vfunc_check_smc__1__r
                                              [(((IData)(7U) 
                                                 + __VExpandSel_Lsb_16) 
                                                >> 5U)] 
                                              << ((IData)(0x00000020U) 
                                                  - 
                                                  (0x0000001fU 
                                                   & __VExpandSel_Lsb_16)))) 
                                            | (__Vfunc_check_smc__1__r
                                               [(__VExpandSel_Lsb_16 
                                                 >> 5U)] 
                                               >> (0x0000001fU 
                                                   & __VExpandSel_Lsb_16)))))) {
                                    __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 0U;
                                }
                                __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b 
                                    = ((IData)(1U) 
                                       + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b);
                            }
                            if ((1U & (~ (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered)))) {
                                vlSelfRef.__VlemCall_0__check_smc = 0U;
                                goto __Vlabel0;
                            }
                            if (((vlSelfRef.__PVT__smc
                                  [(0x0000000fU & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                  .__PVT__epoch == vlSelfRef.__PVT__fencei_epoch) 
                                 & (~ (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal)))) {
                                vlSelfRef.__VlemCall_0__check_smc = 1U;
                                goto __Vlabel0;
                            }
                            if (((vlSelfRef.__PVT__smc
                                  [(0x0000000fU & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                  .__PVT__epoch < vlSelfRef.__PVT__fencei_epoch) 
                                 & (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal))) {
                                vlSelfRef.__VlemCall_0__check_smc = 2U;
                                goto __Vlabel0;
                            }
                            vlSelfRef.__VlemCall_0__check_smc = 0U;
                            goto __Vlabel0;
                        }
                        __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx = 0U;
                        __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx 
                            = (0x0000000fU & vlSelfRef.__PVT__smc_wp);
                        if ((vlSelfRef.__PVT__smc[(0x0000000fU 
                                                   & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                             .__PVT__vld & (vlSelfRef.__PVT__smc
                                            [(0x0000000fU 
                                              & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                            .__PVT__addr8 
                                            == (0xfffffffffffffff8ULL 
                                                & (((QData)((IData)(__Vfunc_check_smc__1__r[16U])) 
                                                    << 0x00000021U) 
                                                   | (0xfffffffffffffff8ULL 
                                                      & ((QData)((IData)(__Vfunc_check_smc__1__r[15U])) 
                                                         << 1U))))))) {
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 1U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 1U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b = 0U;
                            __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b = 0U;
                            while ((__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b 
                                    < __Vfunc_check_smc__1__len)) {
                                if ((1U & (~ (vlSelfRef.__PVT__smc
                                              [(0x0000000fU 
                                                & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                              .__PVT__be 
                                              >> (7U 
                                                  & (__Vfunc_check_smc__1__off 
                                                     + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b)))))) {
                                    __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered = 0U;
                                }
                                __VExpandSel_Lsb_17 
                                    = ((IData)(0x000001bfU) 
                                       + (0x0000001fU 
                                          & VL_MULS_III(32, (IData)(8U), __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b)));
                                if (((0x000000ffU & (IData)(
                                                            (vlSelfRef.__PVT__smc
                                                             [
                                                             (0x0000000fU 
                                                              & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                                             .__PVT__data 
                                                             >> 
                                                             (0x0000003fU 
                                                              & ((__Vfunc_check_smc__1__off 
                                                                  + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b) 
                                                                 << 3U))))) 
                                     != (0x000000ffU 
                                         & (((0U == 
                                              (0x0000001fU 
                                               & __VExpandSel_Lsb_17))
                                              ? 0U : 
                                             (__Vfunc_check_smc__1__r
                                              [(((IData)(7U) 
                                                 + __VExpandSel_Lsb_17) 
                                                >> 5U)] 
                                              << ((IData)(0x00000020U) 
                                                  - 
                                                  (0x0000001fU 
                                                   & __VExpandSel_Lsb_17)))) 
                                            | (__Vfunc_check_smc__1__r
                                               [(__VExpandSel_Lsb_17 
                                                 >> 5U)] 
                                               >> (0x0000001fU 
                                                   & __VExpandSel_Lsb_17)))))) {
                                    __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal = 0U;
                                }
                                __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b 
                                    = ((IData)(1U) 
                                       + __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__b);
                            }
                            if ((1U & (~ (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__covered)))) {
                                vlSelfRef.__VlemCall_0__check_smc = 0U;
                                goto __Vlabel0;
                            }
                            if (((vlSelfRef.__PVT__smc
                                  [(0x0000000fU & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                  .__PVT__epoch == vlSelfRef.__PVT__fencei_epoch) 
                                 & (~ (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal)))) {
                                vlSelfRef.__VlemCall_0__check_smc = 1U;
                                goto __Vlabel0;
                            }
                            if (((vlSelfRef.__PVT__smc
                                  [(0x0000000fU & __Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__idx)]
                                  .__PVT__epoch < vlSelfRef.__PVT__fencei_epoch) 
                                 & (IData)(__Vfunc_check_smc__1__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__equal))) {
                                vlSelfRef.__VlemCall_0__check_smc = 2U;
                                goto __Vlabel0;
                            }
                            vlSelfRef.__VlemCall_0__check_smc = 0U;
                            goto __Vlabel0;
                        }
                        vlSelfRef.__VlemCall_0__check_smc = 0U;
                        __Vlabel0: ;
                    }
                    vlSelfRef.__VlemCond_1 = vlSelfRef.__VlemCall_0__check_smc;
                } else {
                    vlSelfRef.__VlemCond_1 = 0U;
                }
                vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__unnamedblk8__DOT__vis 
                    = vlSelfRef.__VlemCond_1;
                VL_NULL_CHECK(vlSelfRef.__PVT__cg_fence_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fence_cov.sv", 88)->__VnoInFunc_sample(vlSymsp, 
                                                                                (0x0032U 
                                                                                == 
                                                                                (0x000001ffU 
                                                                                & (vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[13U] 
                                                                                >> 0x00000014U))), 
                                                                                (0x0000000fU 
                                                                                & (vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[14U] 
                                                                                >> 0x00000017U)), 
                                                                                (0x0000000fU 
                                                                                & (vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[14U] 
                                                                                >> 0x00000013U)), vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__unnamedblk8__DOT__vis);
                if ((0x0033U == (0x000001ffU & (vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[13U] 
                                                >> 0x00000014U)))) {
                    vlSelfRef.__PVT__fencei_epoch = 
                        ((IData)(1U) + vlSelfRef.__PVT__fencei_epoch);
                }
                __Vfunc_is_store_mn__3__m = (0x000001ffU 
                                             & (vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[13U] 
                                                >> 0x00000014U));
                vlSelfRef.__VlemCall_2__is_store_mn = 0U;
                vlSelfRef.__VlemCall_2__is_store_mn 
                    = ((((0x0012U == (IData)(__Vfunc_is_store_mn__3__m)) 
                         | (0x0013U == (IData)(__Vfunc_is_store_mn__3__m))) 
                        | (0x0014U == (IData)(__Vfunc_is_store_mn__3__m))) 
                       | (0x0015U == (IData)(__Vfunc_is_store_mn__3__m)));
                if ((((IData)(vlSelfRef.__VlemCall_2__is_store_mn) 
                      & (vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[12U] 
                         >> 0x00000011U)) & (~ (vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[4U] 
                                                >> 0x00000010U)))) {
                    __Vfunc_mem_size_log2__4__m = (0x000001ffU 
                                                   & (vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[13U] 
                                                      >> 0x00000014U));
                    vlSelfRef.__VlemCall_3__mem_size_log2 = 0U;
                    vlSelfRef.__VlemCall_3__mem_size_log2 
                        = ((0x00000100U & (IData)(__Vfunc_mem_size_log2__4__m))
                            ? 3U : ((0x00000080U & (IData)(__Vfunc_mem_size_log2__4__m))
                                     ? 3U : ((0x00000040U 
                                              & (IData)(__Vfunc_mem_size_log2__4__m))
                                              ? ((0x00000020U 
                                                  & (IData)(__Vfunc_mem_size_log2__4__m))
                                                  ? 
                                                 ((0x00000010U 
                                                   & (IData)(__Vfunc_mem_size_log2__4__m))
                                                   ? 3U
                                                   : 
                                                  ((8U 
                                                    & (IData)(__Vfunc_mem_size_log2__4__m))
                                                    ? 3U
                                                    : 
                                                   ((4U 
                                                     & (IData)(__Vfunc_mem_size_log2__4__m))
                                                     ? 
                                                    ((2U 
                                                      & (IData)(__Vfunc_mem_size_log2__4__m))
                                                      ? 3U
                                                      : 2U)
                                                     : 3U)))
                                                  : 
                                                 ((0x00000010U 
                                                   & (IData)(__Vfunc_mem_size_log2__4__m))
                                                   ? 
                                                  ((8U 
                                                    & (IData)(__Vfunc_mem_size_log2__4__m))
                                                    ? 
                                                   ((4U 
                                                     & (IData)(__Vfunc_mem_size_log2__4__m))
                                                     ? 3U
                                                     : 
                                                    ((2U 
                                                      & (IData)(__Vfunc_mem_size_log2__4__m))
                                                      ? 3U
                                                      : 
                                                     ((1U 
                                                       & (IData)(__Vfunc_mem_size_log2__4__m))
                                                       ? 3U
                                                       : 2U)))
                                                    : 2U)
                                                   : 
                                                  ((8U 
                                                    & (IData)(__Vfunc_mem_size_log2__4__m))
                                                    ? 
                                                   ((4U 
                                                     & (IData)(__Vfunc_mem_size_log2__4__m))
                                                     ? 
                                                    ((2U 
                                                      & (IData)(__Vfunc_mem_size_log2__4__m))
                                                      ? 2U
                                                      : 3U)
                                                     : 3U)
                                                    : 3U)))
                                              : ((0x00000020U 
                                                  & (IData)(__Vfunc_mem_size_log2__4__m))
                                                  ? 3U
                                                  : 
                                                 ((0x00000010U 
                                                   & (IData)(__Vfunc_mem_size_log2__4__m))
                                                   ? 
                                                  ((8U 
                                                    & (IData)(__Vfunc_mem_size_log2__4__m))
                                                    ? 3U
                                                    : 
                                                   ((4U 
                                                     & (IData)(__Vfunc_mem_size_log2__4__m))
                                                     ? 
                                                    ((2U 
                                                      & (IData)(__Vfunc_mem_size_log2__4__m))
                                                      ? 3U
                                                      : 
                                                     ((1U 
                                                       & (IData)(__Vfunc_mem_size_log2__4__m))
                                                       ? 3U
                                                       : 2U))
                                                     : 
                                                    ((2U 
                                                      & (IData)(__Vfunc_mem_size_log2__4__m))
                                                      ? 
                                                     ((1U 
                                                       & (IData)(__Vfunc_mem_size_log2__4__m))
                                                       ? 1U
                                                       : 0U)
                                                      : 
                                                     ((1U 
                                                       & (IData)(__Vfunc_mem_size_log2__4__m))
                                                       ? 2U
                                                       : 1U))))
                                                   : 
                                                  ((8U 
                                                    & (IData)(__Vfunc_mem_size_log2__4__m))
                                                    ? 
                                                   ((4U 
                                                     & (IData)(__Vfunc_mem_size_log2__4__m))
                                                     ? 
                                                    ((2U 
                                                      & (IData)(__Vfunc_mem_size_log2__4__m))
                                                      ? 
                                                     ((1U 
                                                       & (IData)(__Vfunc_mem_size_log2__4__m))
                                                       ? 0U
                                                       : 3U)
                                                      : 
                                                     ((1U 
                                                       & (IData)(__Vfunc_mem_size_log2__4__m))
                                                       ? 2U
                                                       : 1U))
                                                     : 
                                                    ((2U 
                                                      & (IData)(__Vfunc_mem_size_log2__4__m))
                                                      ? 
                                                     ((1U 
                                                       & (IData)(__Vfunc_mem_size_log2__4__m))
                                                       ? 0U
                                                       : 3U)
                                                      : 3U))
                                                    : 3U))))));
                    vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__unnamedblk8__DOT__unnamedblk9__DOT__sz 
                        = VL_SHIFTL_III(32,32,32, (IData)(1U), vlSelfRef.__VlemCall_3__mem_size_log2);
                    vlSelfRef.__PVT__smc[(0x0000000fU 
                                          & vlSelfRef.__PVT__smc_wp)].__PVT__vld = 1U;
                    vlSelfRef.__PVT__smc[(0x0000000fU 
                                          & vlSelfRef.__PVT__smc_wp)].__PVT__addr8 
                        = (0xfffffffffffffff8ULL & 
                           (((QData)((IData)(vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[6U])) 
                             << 0x0000002fU) | (((QData)((IData)(vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[5U])) 
                                                 << 0x0000000fU) 
                                                | (0x00007ffffffffff8ULL 
                                                   & ((QData)((IData)(vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[4U])) 
                                                      >> 0x00000011U)))));
                    vlSelfRef.__PVT__smc[(0x0000000fU 
                                          & vlSelfRef.__PVT__smc_wp)].__PVT__data = 0ULL;
                    vlSelfRef.__PVT__smc[(0x0000000fU 
                                          & vlSelfRef.__PVT__smc_wp)].__PVT__be = 0U;
                    vlSelfRef.__PVT__smc[(0x0000000fU 
                                          & vlSelfRef.__PVT__smc_wp)].__PVT__epoch 
                        = vlSelfRef.__PVT__fencei_epoch;
                    vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__unnamedblk8__DOT__unnamedblk9__DOT__unnamedblk10__DOT__b = 0U;
                    while ((vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__unnamedblk8__DOT__unnamedblk9__DOT__unnamedblk10__DOT__b 
                            < vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__unnamedblk8__DOT__unnamedblk9__DOT__sz)) {
                        vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__unnamedblk8__DOT__unnamedblk9__DOT__lane 
                            = ((7U & (vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r[4U] 
                                      >> 0x00000011U)) 
                               + vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__unnamedblk8__DOT__unnamedblk9__DOT__unnamedblk10__DOT__b);
                        if ((8U > vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__unnamedblk8__DOT__unnamedblk9__DOT__lane)) {
                            __VExpandSel_Lsb_18 = ((IData)(0x00000111U) 
                                                   + 
                                                   (0x0000003fU 
                                                    & VL_MULS_III(32, (IData)(8U), vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__unnamedblk8__DOT__unnamedblk9__DOT__unnamedblk10__DOT__b)));
                            vlSelfRef.__PVT__smc[(0x0000000fU 
                                                  & vlSelfRef.__PVT__smc_wp)].__PVT__data 
                                = (((~ (0x00000000000000ffULL 
                                        << (0x0000003fU 
                                            & (vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__unnamedblk8__DOT__unnamedblk9__DOT__lane 
                                               << 3U)))) 
                                    & vlSelfRef.__PVT__smc
                                    [(0x0000000fU & vlSelfRef.__PVT__smc_wp)]
                                    .__PVT__data) | 
                                   ((QData)((IData)(
                                                    (0x000000ffU 
                                                     & (((0U 
                                                          == 
                                                          (0x0000001fU 
                                                           & __VExpandSel_Lsb_18))
                                                          ? 0U
                                                          : 
                                                         (vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r
                                                          [
                                                          (((IData)(7U) 
                                                            + __VExpandSel_Lsb_18) 
                                                           >> 5U)] 
                                                          << 
                                                          ((IData)(0x00000020U) 
                                                           - 
                                                           (0x0000001fU 
                                                            & __VExpandSel_Lsb_18)))) 
                                                        | (vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__r
                                                           [
                                                           (__VExpandSel_Lsb_18 
                                                            >> 5U)] 
                                                           >> 
                                                           (0x0000001fU 
                                                            & __VExpandSel_Lsb_18)))))) 
                                    << (0x0000003fU 
                                        & (vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__unnamedblk8__DOT__unnamedblk9__DOT__lane 
                                           << 3U))));
                            vlSelfRef.__PVT__smc[(0x0000000fU 
                                                  & vlSelfRef.__PVT__smc_wp)].__PVT__be 
                                = (vlSelfRef.__PVT__smc
                                   [(0x0000000fU & vlSelfRef.__PVT__smc_wp)]
                                   .__PVT__be | (0x00ffU 
                                                 & ((IData)(1U) 
                                                    << 
                                                    (7U 
                                                     & vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__unnamedblk8__DOT__unnamedblk9__DOT__lane))));
                        }
                        vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__unnamedblk8__DOT__unnamedblk9__DOT__unnamedblk10__DOT__b 
                            = ((IData)(1U) + vlSelfRef.__PVT__unnamedblk6__DOT__unnamedblk7__DOT__unnamedblk8__DOT__unnamedblk9__DOT__unnamedblk10__DOT__b);
                    }
                    vlSelfRef.__PVT__smc_wp = (0x0000000fU 
                                               & ((IData)(1U) 
                                                  + vlSelfRef.__PVT__smc_wp));
                }
            }
            vlSelfRef.__PVT__unnamedblk6__DOT__i = 
                ((IData)(1U) + vlSelfRef.__PVT__unnamedblk6__DOT__i);
        }
    } else {
        vlSelfRef.__PVT__smc[0U].__PVT__vld = 0U;
        vlSelfRef.__PVT__smc[1U].__PVT__vld = 0U;
        vlSelfRef.__PVT__smc[2U].__PVT__vld = 0U;
        vlSelfRef.__PVT__smc[3U].__PVT__vld = 0U;
        vlSelfRef.__PVT__smc[4U].__PVT__vld = 0U;
        vlSelfRef.__PVT__smc[5U].__PVT__vld = 0U;
        vlSelfRef.__PVT__smc[6U].__PVT__vld = 0U;
        vlSelfRef.__PVT__smc[7U].__PVT__vld = 0U;
        vlSelfRef.__PVT__smc[8U].__PVT__vld = 0U;
        vlSelfRef.__PVT__smc[9U].__PVT__vld = 0U;
        vlSelfRef.__PVT__smc[10U].__PVT__vld = 0U;
        vlSelfRef.__PVT__smc[11U].__PVT__vld = 0U;
        vlSelfRef.__PVT__smc[12U].__PVT__vld = 0U;
        vlSelfRef.__PVT__smc[13U].__PVT__vld = 0U;
        vlSelfRef.__PVT__smc[14U].__PVT__vld = 0U;
        vlSelfRef.__PVT__smc[15U].__PVT__vld = 0U;
        vlSelfRef.__PVT__smc_wp = 0U;
        vlSelfRef.__PVT__fencei_epoch = 0U;
    }
}
