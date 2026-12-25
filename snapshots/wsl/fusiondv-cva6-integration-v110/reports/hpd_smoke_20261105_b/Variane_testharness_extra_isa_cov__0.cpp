// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

extern const VlWide<18>/*575:0*/ Variane_testharness__ConstPool__CONST_h523eb417_0;

void Variane_testharness_extra_isa_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_extra_isa_cov__0(Variane_testharness_extra_isa_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_extra_isa_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_extra_isa_cov__0\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*3:0*/ __Vfunc_eo_of__1__Vfuncout;
    __Vfunc_eo_of__1__Vfuncout = 0;
    VlWide<18>/*547:0*/ __Vfunc_eo_of__1__r;
    VL_ZERO_W(548, __Vfunc_eo_of__1__r);
    QData/*63:0*/ __Vfunc_int_cls__2__v;
    __Vfunc_int_cls__2__v = 0;
    QData/*63:0*/ __Vfunc_bitpat__3__v;
    __Vfunc_bitpat__3__v = 0;
    QData/*63:0*/ __Vfunc_int_cls__5__v;
    __Vfunc_int_cls__5__v = 0;
    QData/*63:0*/ __Vfunc_bitpat__6__v;
    __Vfunc_bitpat__6__v = 0;
    VlWide<18>/*575:0*/ __Vtemp_1;
    IData/*31:0*/ __VExpandSel_WordIdx_1;
    IData/*31:0*/ __VExpandSel_LoShift_1;
    CData/*0:0*/ __VExpandSel_Aligned_1;
    IData/*31:0*/ __VExpandSel_HiShift_1;
    IData/*31:0*/ __VExpandSel_HiMask_1;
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
            __Vfunc_eo_of__1__r[0U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[0U];
            __Vfunc_eo_of__1__r[1U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[1U];
            __Vfunc_eo_of__1__r[2U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[2U];
            __Vfunc_eo_of__1__r[3U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[3U];
            __Vfunc_eo_of__1__r[4U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[4U];
            __Vfunc_eo_of__1__r[5U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[5U];
            __Vfunc_eo_of__1__r[6U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[6U];
            __Vfunc_eo_of__1__r[7U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[7U];
            __Vfunc_eo_of__1__r[8U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[8U];
            __Vfunc_eo_of__1__r[9U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[9U];
            __Vfunc_eo_of__1__r[10U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[10U];
            __Vfunc_eo_of__1__r[11U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[11U];
            __Vfunc_eo_of__1__r[12U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[12U];
            __Vfunc_eo_of__1__r[13U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U];
            __Vfunc_eo_of__1__r[14U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[14U];
            __Vfunc_eo_of__1__r[15U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[15U];
            __Vfunc_eo_of__1__r[16U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[16U];
            __Vfunc_eo_of__1__r[17U] = vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[17U];
            {
                __Vfunc_eo_of__1__Vfuncout = 0;
                if ((0x00cdU == (0x000001ffU & (__Vfunc_eo_of__1__r[13U] 
                                                >> 0x00000014U)))) {
                    __Vfunc_eo_of__1__Vfuncout = 1U;
                    goto __Vlabel0;
                }
                if ((0x00ceU == (0x000001ffU & (__Vfunc_eo_of__1__r[13U] 
                                                >> 0x00000014U)))) {
                    __Vfunc_eo_of__1__Vfuncout = 2U;
                    goto __Vlabel0;
                }
                if ((1U & (~ (__Vfunc_eo_of__1__r[13U] 
                              >> 0x0000001dU)))) {
                    __Vfunc_eo_of__1__Vfuncout = 0U;
                    goto __Vlabel0;
                }
                __Vfunc_eo_of__1__Vfuncout = ((0x00080000U 
                                               & __Vfunc_eo_of__1__r[13U])
                                               ? 0U
                                               : ((0x00040000U 
                                                   & __Vfunc_eo_of__1__r[13U])
                                                   ? 
                                                  ((0x00020000U 
                                                    & __Vfunc_eo_of__1__r[13U])
                                                    ? 
                                                   ((0x00010000U 
                                                     & __Vfunc_eo_of__1__r[13U])
                                                     ? 0U
                                                     : 
                                                    ((0x00008000U 
                                                      & __Vfunc_eo_of__1__r[13U])
                                                      ? 0U
                                                      : 
                                                     ((0x00004000U 
                                                       & __Vfunc_eo_of__1__r[13U])
                                                       ? 
                                                      ((0x00002000U 
                                                        & __Vfunc_eo_of__1__r[13U])
                                                        ? 0U
                                                        : 0x0eU)
                                                       : 
                                                      ((0x00002000U 
                                                        & __Vfunc_eo_of__1__r[13U])
                                                        ? 0x0dU
                                                        : 0x0cU))))
                                                    : 
                                                   ((0x00010000U 
                                                     & __Vfunc_eo_of__1__r[13U])
                                                     ? 
                                                    ((0x00008000U 
                                                      & __Vfunc_eo_of__1__r[13U])
                                                      ? 
                                                     ((0x00004000U 
                                                       & __Vfunc_eo_of__1__r[13U])
                                                       ? 
                                                      ((0x00002000U 
                                                        & __Vfunc_eo_of__1__r[13U])
                                                        ? 0x0bU
                                                        : 0x0aU)
                                                       : 
                                                      ((0x00002000U 
                                                        & __Vfunc_eo_of__1__r[13U])
                                                        ? 9U
                                                        : 8U))
                                                      : 
                                                     ((0x00004000U 
                                                       & __Vfunc_eo_of__1__r[13U])
                                                       ? 
                                                      ((0x00002000U 
                                                        & __Vfunc_eo_of__1__r[13U])
                                                        ? 7U
                                                        : 6U)
                                                       : 
                                                      ((0x00002000U 
                                                        & __Vfunc_eo_of__1__r[13U])
                                                        ? 5U
                                                        : 4U)))
                                                     : 
                                                    ((0x00008000U 
                                                      & __Vfunc_eo_of__1__r[13U])
                                                      ? 
                                                     ((0x00004000U 
                                                       & __Vfunc_eo_of__1__r[13U])
                                                       ? 
                                                      ((0x00002000U 
                                                        & __Vfunc_eo_of__1__r[13U])
                                                        ? 3U
                                                        : 0U)
                                                       : 0U)
                                                      : 0U)))
                                                   : 0U));
                __Vlabel0: ;
            }
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__eo 
                = __Vfunc_eo_of__1__Vfuncout;
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__zba 
                = ((0x00a2U <= (0x000001ffU & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                               >> 0x00000014U))) 
                   & (0x00a9U >= (0x000001ffU & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                 >> 0x00000014U))));
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__zbb 
                = ((0x00aaU <= (0x000001ffU & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                               >> 0x00000014U))) 
                   & (0x00c1U >= (0x000001ffU & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                 >> 0x00000014U))));
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__zbsc 
                = ((0x00c2U <= (0x000001ffU & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                               >> 0x00000014U))) 
                   & (0x00ccU >= (0x000001ffU & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                 >> 0x00000014U))));
            if (((vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[17U] 
                  >> 3U) & ((((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__zba) 
                              | (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__zbb)) 
                             | (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__zbsc)) 
                            | (0U != (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__eo))))) {
                vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__two_src 
                    = (1U & (~ ((((((((((((((((((0x00a9U 
                                                 == 
                                                 (0x000001ffU 
                                                  & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                     >> 0x00000014U))) 
                                                | (0x00adU 
                                                   == 
                                                   (0x000001ffU 
                                                    & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                       >> 0x00000014U)))) 
                                               | (0x00aeU 
                                                  == 
                                                  (0x000001ffU 
                                                   & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                      >> 0x00000014U)))) 
                                              | (0x00afU 
                                                 == 
                                                 (0x000001ffU 
                                                  & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                     >> 0x00000014U)))) 
                                             | (0x00b0U 
                                                == 
                                                (0x000001ffU 
                                                 & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                    >> 0x00000014U)))) 
                                            | (0x00b1U 
                                               == (0x000001ffU 
                                                   & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                      >> 0x00000014U)))) 
                                           | (0x00b2U 
                                              == (0x000001ffU 
                                                  & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                     >> 0x00000014U)))) 
                                          | (0x00b7U 
                                             == (0x000001ffU 
                                                 & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                    >> 0x00000014U)))) 
                                         | (0x00b8U 
                                            == (0x000001ffU 
                                                & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                   >> 0x00000014U)))) 
                                        | (0x00b9U 
                                           == (0x000001ffU 
                                               & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                  >> 0x00000014U)))) 
                                       | (0x00bdU == 
                                          (0x000001ffU 
                                           & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                              >> 0x00000014U)))) 
                                      | (0x00beU == 
                                         (0x000001ffU 
                                          & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                             >> 0x00000014U)))) 
                                     | (0x00c0U == 
                                        (0x000001ffU 
                                         & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                            >> 0x00000014U)))) 
                                    | (0x00c1U == (0x000001ffU 
                                                   & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                      >> 0x00000014U)))) 
                                   | (0x00c3U == (0x000001ffU 
                                                  & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                     >> 0x00000014U)))) 
                                  | (0x00c5U == (0x000001ffU 
                                                 & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                    >> 0x00000014U)))) 
                                 | (0x00c7U == (0x000001ffU 
                                                & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                   >> 0x00000014U)))) 
                                | (0x00c9U == (0x000001ffU 
                                               & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                  >> 0x00000014U))))));
                __Vfunc_int_cls__2__v = (((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[12U])) 
                                          << 0x0000002fU) 
                                         | (((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[11U])) 
                                             << 0x0000000fU) 
                                            | ((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[10U])) 
                                               >> 0x00000011U)));
                {
                    vlSelfRef.__VlemCall_0__int_cls = 0;
                    if ((0ULL == __Vfunc_int_cls__2__v)) {
                        vlSelfRef.__VlemCall_0__int_cls = 0U;
                        goto __Vlabel1;
                    }
                    if ((1ULL == __Vfunc_int_cls__2__v)) {
                        vlSelfRef.__VlemCall_0__int_cls = 1U;
                        goto __Vlabel1;
                    }
                    if ((0xffffffffffffffffULL == __Vfunc_int_cls__2__v)) {
                        vlSelfRef.__VlemCall_0__int_cls = 2U;
                        goto __Vlabel1;
                    }
                    if ((0x8000000000000000ULL == __Vfunc_int_cls__2__v)) {
                        vlSelfRef.__VlemCall_0__int_cls = 3U;
                        goto __Vlabel1;
                    }
                    if ((0x7fffffffffffffffULL == __Vfunc_int_cls__2__v)) {
                        vlSelfRef.__VlemCall_0__int_cls = 4U;
                        goto __Vlabel1;
                    }
                    vlSelfRef.__VlemCall_0__int_cls = 5U;
                    __Vlabel1: ;
                }
                __Vfunc_bitpat__3__v = (((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[12U])) 
                                         << 0x0000002fU) 
                                        | (((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[11U])) 
                                            << 0x0000000fU) 
                                           | ((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[10U])) 
                                              >> 0x00000011U)));
                {
                    vlSelfRef.__VlemCall_1__bitpat = 0;
                    if ((0ULL == __Vfunc_bitpat__3__v)) {
                        vlSelfRef.__VlemCall_1__bitpat = 0U;
                        goto __Vlabel2;
                    }
                    if ((1ULL == __Vfunc_bitpat__3__v)) {
                        vlSelfRef.__VlemCall_1__bitpat = 1U;
                        goto __Vlabel2;
                    }
                    if ((0xffffffffffffffffULL == __Vfunc_bitpat__3__v)) {
                        vlSelfRef.__VlemCall_1__bitpat = 2U;
                        goto __Vlabel2;
                    }
                    if (VL_ONEHOT_Q(__Vfunc_bitpat__3__v)) {
                        vlSelfRef.__VlemCall_1__bitpat = 3U;
                        goto __Vlabel2;
                    }
                    if (VL_ONEHOT_Q((~ __Vfunc_bitpat__3__v))) {
                        vlSelfRef.__VlemCall_1__bitpat = 4U;
                        goto __Vlabel2;
                    }
                    vlSelfRef.__VlemCall_1__bitpat = 5U;
                    __Vlabel2: ;
                }
                VL_NULL_CHECK(vlSelfRef.__PVT__cg_extra_isa_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 107)->__VnoInFunc_sample(vlSymsp, 
                                                                                (0x000001ffU 
                                                                                & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                                                >> 0x00000014U)), (IData)(vlSelfRef.__VlemCall_0__int_cls), 
                                                                                ((vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[12U] 
                                                                                >> 0x00000011U) 
                                                                                & ((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__zba) 
                                                                                | (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__zbb))), (IData)(vlSelfRef.__VlemCall_1__bitpat), 
                                                                                ((vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[12U] 
                                                                                >> 0x00000011U) 
                                                                                & (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__zbsc)), 
                                                                                (1U 
                                                                                & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                                                >> 0x0000001dU)), (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__eo), 
                                                                                (0ULL 
                                                                                == 
                                                                                (((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[10U])) 
                                                                                << 0x0000002fU) 
                                                                                | (((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[9U])) 
                                                                                << 0x0000000fU) 
                                                                                | ((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[8U])) 
                                                                                >> 0x00000011U)))), 
                                                                                ((vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[12U] 
                                                                                >> 0x00000011U) 
                                                                                & ((0x00cdU 
                                                                                == 
                                                                                (0x000001ffU 
                                                                                & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                                                >> 0x00000014U))) 
                                                                                | (0x00ceU 
                                                                                == 
                                                                                (0x000001ffU 
                                                                                & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                                                >> 0x00000014U))))));
                if (((vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[12U] 
                      >> 0x00000011U) & (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__two_src))) {
                    __Vfunc_int_cls__5__v = (((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[10U])) 
                                              << 0x0000002fU) 
                                             | (((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[9U])) 
                                                 << 0x0000000fU) 
                                                | ((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[8U])) 
                                                   >> 0x00000011U)));
                    {
                        vlSelfRef.__VlemCall_2__int_cls = 0;
                        if ((0ULL == __Vfunc_int_cls__5__v)) {
                            vlSelfRef.__VlemCall_2__int_cls = 0U;
                            goto __Vlabel3;
                        }
                        if ((1ULL == __Vfunc_int_cls__5__v)) {
                            vlSelfRef.__VlemCall_2__int_cls = 1U;
                            goto __Vlabel3;
                        }
                        if ((0xffffffffffffffffULL 
                             == __Vfunc_int_cls__5__v)) {
                            vlSelfRef.__VlemCall_2__int_cls = 2U;
                            goto __Vlabel3;
                        }
                        if ((0x8000000000000000ULL 
                             == __Vfunc_int_cls__5__v)) {
                            vlSelfRef.__VlemCall_2__int_cls = 3U;
                            goto __Vlabel3;
                        }
                        if ((0x7fffffffffffffffULL 
                             == __Vfunc_int_cls__5__v)) {
                            vlSelfRef.__VlemCall_2__int_cls = 4U;
                            goto __Vlabel3;
                        }
                        vlSelfRef.__VlemCall_2__int_cls = 5U;
                        __Vlabel3: ;
                    }
                    __Vfunc_bitpat__6__v = (((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[10U])) 
                                             << 0x0000002fU) 
                                            | (((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[9U])) 
                                                << 0x0000000fU) 
                                               | ((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[8U])) 
                                                  >> 0x00000011U)));
                    {
                        vlSelfRef.__VlemCall_3__bitpat = 0;
                        if ((0ULL == __Vfunc_bitpat__6__v)) {
                            vlSelfRef.__VlemCall_3__bitpat = 0U;
                            goto __Vlabel4;
                        }
                        if ((1ULL == __Vfunc_bitpat__6__v)) {
                            vlSelfRef.__VlemCall_3__bitpat = 1U;
                            goto __Vlabel4;
                        }
                        if ((0xffffffffffffffffULL 
                             == __Vfunc_bitpat__6__v)) {
                            vlSelfRef.__VlemCall_3__bitpat = 2U;
                            goto __Vlabel4;
                        }
                        if (VL_ONEHOT_Q(__Vfunc_bitpat__6__v)) {
                            vlSelfRef.__VlemCall_3__bitpat = 3U;
                            goto __Vlabel4;
                        }
                        if (VL_ONEHOT_Q((~ __Vfunc_bitpat__6__v))) {
                            vlSelfRef.__VlemCall_3__bitpat = 4U;
                            goto __Vlabel4;
                        }
                        vlSelfRef.__VlemCall_3__bitpat = 5U;
                        __Vlabel4: ;
                    }
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_extra_isa_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/extra_isa_cov.sv", 111)->__VnoInFunc_sample(vlSymsp, 
                                                                                (0x000001ffU 
                                                                                & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                                                >> 0x00000014U)), (IData)(vlSelfRef.__VlemCall_2__int_cls), 
                                                                                ((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__zba) 
                                                                                | (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__zbb)), (IData)(vlSelfRef.__VlemCall_3__bitpat), vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__zbsc, 
                                                                                (1U 
                                                                                & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                                                >> 0x0000001dU)), (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__eo), 
                                                                                (0ULL 
                                                                                == 
                                                                                (((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[10U])) 
                                                                                << 0x0000002fU) 
                                                                                | (((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[9U])) 
                                                                                << 0x0000000fU) 
                                                                                | ((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[8U])) 
                                                                                >> 0x00000011U)))), 0U);
                }
            }
            vlSelfRef.__PVT__unnamedblk1__DOT__i = 
                ((IData)(1U) + vlSelfRef.__PVT__unnamedblk1__DOT__i);
        }
    }
}
