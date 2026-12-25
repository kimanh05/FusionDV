// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

extern const VlWide<18>/*575:0*/ Variane_testharness__ConstPool__CONST_h523eb417_0;

void Variane_testharness_rv64i_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_rv64i_cov__0(Variane_testharness_rv64i_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_rv64i_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_rv64i_cov__0\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    SData/*8:0*/ __Vfunc_is_rv64i_alu__1__m;
    __Vfunc_is_rv64i_alu__1__m = 0;
    SData/*8:0*/ __Vfunc_is_rtype__2__m;
    __Vfunc_is_rtype__2__m = 0;
    SData/*15:0*/ __Vfunc_c_imm__3__h;
    __Vfunc_c_imm__3__h = 0;
    CData/*6:0*/ __Vfunc_c_imm__3__c;
    __Vfunc_c_imm__3__c = 0;
    QData/*63:0*/ __Vfunc_c_imm__3__v;
    __Vfunc_c_imm__3__v = 0;
    SData/*8:0*/ __Vfunc_is_rv64i_alu__4__m;
    __Vfunc_is_rv64i_alu__4__m = 0;
    QData/*63:0*/ __Vfunc_int_cls__5__v;
    __Vfunc_int_cls__5__v = 0;
    SData/*8:0*/ __Vfunc_is_rtype__7__m;
    __Vfunc_is_rtype__7__m = 0;
    QData/*63:0*/ __Vfunc_int_cls__8__v;
    __Vfunc_int_cls__8__v = 0;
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
            __Vfunc_is_rv64i_alu__1__m = (0x000001ffU 
                                          & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                             >> 0x00000014U));
            vlSelfRef.__VlemCall_0__is_rv64i_alu = 0U;
            vlSelfRef.__VlemCall_0__is_rv64i_alu = 
                (((1U == (IData)(__Vfunc_is_rv64i_alu__1__m)) 
                  | (2U == (IData)(__Vfunc_is_rv64i_alu__1__m))) 
                 | ((0x0016U <= (IData)(__Vfunc_is_rv64i_alu__1__m)) 
                    & (0x0028U >= (IData)(__Vfunc_is_rv64i_alu__1__m))));
            if (((vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[17U] 
                  >> 3U) & ((IData)(vlSelfRef.__VlemCall_0__is_rv64i_alu) 
                            | ((0x0029U <= (0x000001ffU 
                                            & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                               >> 0x00000014U))) 
                               & (0x0031U >= (0x000001ffU 
                                              & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                 >> 0x00000014U))))))) {
                __Vfunc_is_rtype__2__m = (0x000001ffU 
                                          & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                             >> 0x00000014U));
                vlSelfRef.__VlemCall_1__is_rtype = 0U;
                vlSelfRef.__VlemCall_1__is_rtype = 
                    (((((((0x001fU <= (IData)(__Vfunc_is_rtype__2__m)) 
                          & (0x0028U >= (IData)(__Vfunc_is_rtype__2__m))) 
                         | (0x002dU == (IData)(__Vfunc_is_rtype__2__m))) 
                        | (0x002eU == (IData)(__Vfunc_is_rtype__2__m))) 
                       | (0x002fU == (IData)(__Vfunc_is_rtype__2__m))) 
                      | (0x0030U == (IData)(__Vfunc_is_rtype__2__m))) 
                     | (0x0031U == (IData)(__Vfunc_is_rtype__2__m)));
                if (vlSelfRef.__VlemCall_1__is_rtype) {
                    vlSelfRef.__VlemCond_4 = (((0x0029U 
                                                <= 
                                                (0x000001ffU 
                                                 & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                    >> 0x00000014U))) 
                                               & (0x0031U 
                                                  >= 
                                                  (0x000001ffU 
                                                   & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                      >> 0x00000014U))))
                                               ? (0x0000001fU 
                                                  & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[8U] 
                                                     >> 0x00000011U))
                                               : (0x0000003fU 
                                                  & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[8U] 
                                                     >> 0x00000011U)));
                } else {
                    if ((0x20000000U & vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U])) {
                        __Vfunc_c_imm__3__c = (0x0000007fU 
                                               & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                  >> 0x0000000dU));
                        __Vfunc_c_imm__3__h = (0x0000ffffU 
                                               & ((vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[14U] 
                                                   << 1U) 
                                                  | (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                     >> 0x0000001fU)));
                        vlSelfRef.__VlemCall_2__c_imm = 0ULL;
                        __Vfunc_c_imm__3__v = 0;
                        __Vfunc_c_imm__3__v = 0ULL;
                        __Vfunc_c_imm__3__v = ((0x00000040U 
                                                & (IData)(__Vfunc_c_imm__3__c))
                                                ? 0ULL
                                                : (
                                                   (0x00000020U 
                                                    & (IData)(__Vfunc_c_imm__3__c))
                                                    ? 0ULL
                                                    : 
                                                   ((0x00000010U 
                                                     & (IData)(__Vfunc_c_imm__3__c))
                                                     ? 
                                                    ((8U 
                                                      & (IData)(__Vfunc_c_imm__3__c))
                                                      ? 
                                                     ((4U 
                                                       & (IData)(__Vfunc_c_imm__3__c))
                                                       ? 0ULL
                                                       : 
                                                      ((2U 
                                                        & (IData)(__Vfunc_c_imm__3__c))
                                                        ? 
                                                       ((1U 
                                                         & (IData)(__Vfunc_c_imm__3__c))
                                                         ? 
                                                        (((QData)((IData)(
                                                                          (1U 
                                                                           & ((IData)(__Vfunc_c_imm__3__h) 
                                                                              >> 0x0cU)))) 
                                                          << 5U) 
                                                         | (QData)((IData)(
                                                                           (0x0000001fU 
                                                                            & ((IData)(__Vfunc_c_imm__3__h) 
                                                                               >> 2U)))))
                                                         : 0ULL)
                                                        : 0ULL))
                                                      : 
                                                     ((4U 
                                                       & (IData)(__Vfunc_c_imm__3__c))
                                                       ? 0ULL
                                                       : 
                                                      ((2U 
                                                        & (IData)(__Vfunc_c_imm__3__c))
                                                        ? 0ULL
                                                        : 
                                                       ((1U 
                                                         & (IData)(__Vfunc_c_imm__3__c))
                                                         ? 
                                                        (((- (QData)((IData)(
                                                                             (1U 
                                                                              & ((IData)(__Vfunc_c_imm__3__h) 
                                                                                >> 0x0cU))))) 
                                                          << 6U) 
                                                         | (QData)((IData)(
                                                                           ((0x00000020U 
                                                                             & ((IData)(__Vfunc_c_imm__3__h) 
                                                                                >> 7U)) 
                                                                            | (0x0000001fU 
                                                                               & ((IData)(__Vfunc_c_imm__3__h) 
                                                                                >> 2U))))))
                                                         : 
                                                        (((QData)((IData)(
                                                                          (1U 
                                                                           & ((IData)(__Vfunc_c_imm__3__h) 
                                                                              >> 0x0cU)))) 
                                                          << 5U) 
                                                         | (QData)((IData)(
                                                                           (0x0000001fU 
                                                                            & ((IData)(__Vfunc_c_imm__3__h) 
                                                                               >> 2U)))))))))
                                                     : 
                                                    ((8U 
                                                      & (IData)(__Vfunc_c_imm__3__c))
                                                      ? 
                                                     ((4U 
                                                       & (IData)(__Vfunc_c_imm__3__c))
                                                       ? 
                                                      ((2U 
                                                        & (IData)(__Vfunc_c_imm__3__c))
                                                        ? 
                                                       ((1U 
                                                         & (IData)(__Vfunc_c_imm__3__c))
                                                         ? 
                                                        (((QData)((IData)(
                                                                          (1U 
                                                                           & ((IData)(__Vfunc_c_imm__3__h) 
                                                                              >> 0x0cU)))) 
                                                          << 5U) 
                                                         | (QData)((IData)(
                                                                           (0x0000001fU 
                                                                            & ((IData)(__Vfunc_c_imm__3__h) 
                                                                               >> 2U)))))
                                                         : 
                                                        (((- (QData)((IData)(
                                                                             (1U 
                                                                              & ((IData)(__Vfunc_c_imm__3__h) 
                                                                                >> 0x0cU))))) 
                                                          << 0x00000012U) 
                                                         | (QData)((IData)(
                                                                           ((0x00020000U 
                                                                             & ((IData)(__Vfunc_c_imm__3__h) 
                                                                                << 5U)) 
                                                                            | (0x0001f000U 
                                                                               & ((IData)(__Vfunc_c_imm__3__h) 
                                                                                << 0x0000000aU)))))))
                                                        : 
                                                       ((1U 
                                                         & (IData)(__Vfunc_c_imm__3__c))
                                                         ? 
                                                        (((- (QData)((IData)(
                                                                             (1U 
                                                                              & ((IData)(__Vfunc_c_imm__3__h) 
                                                                                >> 0x0cU))))) 
                                                          << 0x0000000aU) 
                                                         | (QData)((IData)(
                                                                           (((((4U 
                                                                                & ((IData)(__Vfunc_c_imm__3__h) 
                                                                                >> 0x0000000aU)) 
                                                                               | (3U 
                                                                                & ((IData)(__Vfunc_c_imm__3__h) 
                                                                                >> 3U))) 
                                                                              << 7U) 
                                                                             | (((2U 
                                                                                & ((IData)(__Vfunc_c_imm__3__h) 
                                                                                >> 4U)) 
                                                                                | (1U 
                                                                                & ((IData)(__Vfunc_c_imm__3__h) 
                                                                                >> 2U))) 
                                                                                << 5U)) 
                                                                            | (0x00000010U 
                                                                               & ((IData)(__Vfunc_c_imm__3__h) 
                                                                                >> 2U))))))
                                                         : 
                                                        (((- (QData)((IData)(
                                                                             (1U 
                                                                              & ((IData)(__Vfunc_c_imm__3__h) 
                                                                                >> 0x0cU))))) 
                                                          << 6U) 
                                                         | (QData)((IData)(
                                                                           ((0x00000020U 
                                                                             & ((IData)(__Vfunc_c_imm__3__h) 
                                                                                >> 7U)) 
                                                                            | (0x0000001fU 
                                                                               & ((IData)(__Vfunc_c_imm__3__h) 
                                                                                >> 2U))))))))
                                                       : 
                                                      ((2U 
                                                        & (IData)(__Vfunc_c_imm__3__c))
                                                        ? 
                                                       (((- (QData)((IData)(
                                                                            (1U 
                                                                             & ((IData)(__Vfunc_c_imm__3__h) 
                                                                                >> 0x0cU))))) 
                                                         << 6U) 
                                                        | (QData)((IData)(
                                                                          ((0x00000020U 
                                                                            & ((IData)(__Vfunc_c_imm__3__h) 
                                                                               >> 7U)) 
                                                                           | (0x0000001fU 
                                                                              & ((IData)(__Vfunc_c_imm__3__h) 
                                                                                >> 2U))))))
                                                        : 
                                                       ((1U 
                                                         & (IData)(__Vfunc_c_imm__3__c))
                                                         ? 
                                                        (((- (QData)((IData)(
                                                                             (1U 
                                                                              & ((IData)(__Vfunc_c_imm__3__h) 
                                                                                >> 0x0cU))))) 
                                                          << 6U) 
                                                         | (QData)((IData)(
                                                                           ((0x00000020U 
                                                                             & ((IData)(__Vfunc_c_imm__3__h) 
                                                                                >> 7U)) 
                                                                            | (0x0000001fU 
                                                                               & ((IData)(__Vfunc_c_imm__3__h) 
                                                                                >> 2U))))))
                                                         : 0ULL)))
                                                      : 
                                                     ((4U 
                                                       & (IData)(__Vfunc_c_imm__3__c))
                                                       ? 0ULL
                                                       : 
                                                      ((2U 
                                                        & (IData)(__Vfunc_c_imm__3__c))
                                                        ? 
                                                       ((1U 
                                                         & (IData)(__Vfunc_c_imm__3__c))
                                                         ? 0ULL
                                                         : (QData)((IData)(
                                                                           ((0x000003c0U 
                                                                             & ((IData)(__Vfunc_c_imm__3__h) 
                                                                                >> 1U)) 
                                                                            | ((((6U 
                                                                                & ((IData)(__Vfunc_c_imm__3__h) 
                                                                                >> 0x0000000aU)) 
                                                                                | (1U 
                                                                                & ((IData)(__Vfunc_c_imm__3__h) 
                                                                                >> 5U))) 
                                                                                << 3U) 
                                                                               | (4U 
                                                                                & ((IData)(__Vfunc_c_imm__3__h) 
                                                                                >> 4U)))))))
                                                        : 0ULL))))));
                        vlSelfRef.__VlemCall_2__c_imm 
                            = __Vfunc_c_imm__3__v;
                        vlSelfRef.__VlemCond_3 = (IData)(vlSelfRef.__VlemCall_2__c_imm);
                    } else {
                        vlSelfRef.__VlemCond_3 = ((
                                                   (0x0029U 
                                                    <= 
                                                    (0x000001ffU 
                                                     & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                        >> 0x00000014U))) 
                                                   & (0x0031U 
                                                      >= 
                                                      (0x000001ffU 
                                                       & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                          >> 0x00000014U))))
                                                   ? 
                                                  (0x0000001fU 
                                                   & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[14U] 
                                                      >> 0x00000013U))
                                                   : 
                                                  (0x0000003fU 
                                                   & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[14U] 
                                                      >> 0x00000013U)));
                    }
                    vlSelfRef.__VlemCond_4 = vlSelfRef.__VlemCond_3;
                }
                vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__sh 
                    = vlSelfRef.__VlemCond_4;
                __Vfunc_is_rv64i_alu__4__m = (0x000001ffU 
                                              & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                 >> 0x00000014U));
                vlSelfRef.__VlemCall_5__is_rv64i_alu = 0U;
                vlSelfRef.__VlemCall_5__is_rv64i_alu 
                    = (((1U == (IData)(__Vfunc_is_rv64i_alu__4__m)) 
                        | (2U == (IData)(__Vfunc_is_rv64i_alu__4__m))) 
                       | ((0x0016U <= (IData)(__Vfunc_is_rv64i_alu__4__m)) 
                          & (0x0028U >= (IData)(__Vfunc_is_rv64i_alu__4__m))));
                vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__src_ok 
                    = (((vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[12U] 
                         >> 0x00000011U) & (IData)(vlSelfRef.__VlemCall_5__is_rv64i_alu)) 
                       & (~ ((1U == (0x000001ffU & 
                                     (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                      >> 0x00000014U))) 
                             | (2U == (0x000001ffU 
                                       & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                          >> 0x00000014U))))));
                __Vfunc_int_cls__5__v = (((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[12U])) 
                                          << 0x0000002fU) 
                                         | (((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[11U])) 
                                             << 0x0000000fU) 
                                            | ((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[10U])) 
                                               >> 0x00000011U)));
                {
                    vlSelfRef.__VlemCall_6__int_cls = 0;
                    if ((0ULL == __Vfunc_int_cls__5__v)) {
                        vlSelfRef.__VlemCall_6__int_cls = 0U;
                        goto __Vlabel0;
                    }
                    if ((1ULL == __Vfunc_int_cls__5__v)) {
                        vlSelfRef.__VlemCall_6__int_cls = 1U;
                        goto __Vlabel0;
                    }
                    if ((0xffffffffffffffffULL == __Vfunc_int_cls__5__v)) {
                        vlSelfRef.__VlemCall_6__int_cls = 2U;
                        goto __Vlabel0;
                    }
                    if ((0x8000000000000000ULL == __Vfunc_int_cls__5__v)) {
                        vlSelfRef.__VlemCall_6__int_cls = 3U;
                        goto __Vlabel0;
                    }
                    if ((0x7fffffffffffffffULL == __Vfunc_int_cls__5__v)) {
                        vlSelfRef.__VlemCall_6__int_cls = 4U;
                        goto __Vlabel0;
                    }
                    vlSelfRef.__VlemCall_6__int_cls = 5U;
                    __Vlabel0: ;
                }
                VL_NULL_CHECK(vlSelfRef.__PVT__cg_rv64i_alu_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 94)->__VnoInFunc_sample(vlSymsp, 
                                                                                (0x000001ffU 
                                                                                & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                                                >> 0x00000014U)), (IData)(vlSelfRef.__VlemCall_6__int_cls), vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__src_ok, vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__sh, 
                                                                                (((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[2U])) 
                                                                                << 0x00000033U) 
                                                                                | (((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[1U])) 
                                                                                << 0x00000013U) 
                                                                                | ((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[0U])) 
                                                                                >> 0x0000000dU))));
                __Vfunc_is_rtype__7__m = (0x000001ffU 
                                          & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                             >> 0x00000014U));
                vlSelfRef.__VlemCall_7__is_rtype = 0U;
                vlSelfRef.__VlemCall_7__is_rtype = 
                    (((((((0x001fU <= (IData)(__Vfunc_is_rtype__7__m)) 
                          & (0x0028U >= (IData)(__Vfunc_is_rtype__7__m))) 
                         | (0x002dU == (IData)(__Vfunc_is_rtype__7__m))) 
                        | (0x002eU == (IData)(__Vfunc_is_rtype__7__m))) 
                       | (0x002fU == (IData)(__Vfunc_is_rtype__7__m))) 
                      | (0x0030U == (IData)(__Vfunc_is_rtype__7__m))) 
                     | (0x0031U == (IData)(__Vfunc_is_rtype__7__m)));
                if (((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__src_ok) 
                     & (IData)(vlSelfRef.__VlemCall_7__is_rtype))) {
                    __Vfunc_int_cls__8__v = (((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[10U])) 
                                              << 0x0000002fU) 
                                             | (((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[9U])) 
                                                 << 0x0000000fU) 
                                                | ((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[8U])) 
                                                   >> 0x00000011U)));
                    {
                        vlSelfRef.__VlemCall_8__int_cls = 0;
                        if ((0ULL == __Vfunc_int_cls__8__v)) {
                            vlSelfRef.__VlemCall_8__int_cls = 0U;
                            goto __Vlabel1;
                        }
                        if ((1ULL == __Vfunc_int_cls__8__v)) {
                            vlSelfRef.__VlemCall_8__int_cls = 1U;
                            goto __Vlabel1;
                        }
                        if ((0xffffffffffffffffULL 
                             == __Vfunc_int_cls__8__v)) {
                            vlSelfRef.__VlemCall_8__int_cls = 2U;
                            goto __Vlabel1;
                        }
                        if ((0x8000000000000000ULL 
                             == __Vfunc_int_cls__8__v)) {
                            vlSelfRef.__VlemCall_8__int_cls = 3U;
                            goto __Vlabel1;
                        }
                        if ((0x7fffffffffffffffULL 
                             == __Vfunc_int_cls__8__v)) {
                            vlSelfRef.__VlemCall_8__int_cls = 4U;
                            goto __Vlabel1;
                        }
                        vlSelfRef.__VlemCall_8__int_cls = 5U;
                        __Vlabel1: ;
                    }
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_rv64i_alu_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 96)->__VnoInFunc_sample(vlSymsp, 
                                                                                (0x000001ffU 
                                                                                & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                                                >> 0x00000014U)), (IData)(vlSelfRef.__VlemCall_8__int_cls), 1U, vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__sh, 
                                                                                (((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[2U])) 
                                                                                << 0x00000033U) 
                                                                                | (((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[1U])) 
                                                                                << 0x00000013U) 
                                                                                | ((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[0U])) 
                                                                                >> 0x0000000dU))));
                }
            }
            vlSelfRef.__PVT__unnamedblk1__DOT__i = 
                ((IData)(1U) + vlSelfRef.__PVT__unnamedblk1__DOT__i);
        }
    }
}
