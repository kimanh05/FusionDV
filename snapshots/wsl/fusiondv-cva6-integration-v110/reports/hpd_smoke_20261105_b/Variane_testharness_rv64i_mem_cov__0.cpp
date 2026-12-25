// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

extern const VlWide<18>/*575:0*/ Variane_testharness__ConstPool__CONST_h523eb417_0;

void Variane_testharness_rv64i_mem_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_rv64i_mem_cov__0(Variane_testharness_rv64i_mem_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_rv64i_mem_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_rv64i_mem_cov__0\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*0:0*/ __Vfunc_is_load_mn__1__Vfuncout;
    __Vfunc_is_load_mn__1__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_load_mn__1__m;
    __Vfunc_is_load_mn__1__m = 0;
    CData/*0:0*/ __Vfunc_is_store_mn__2__Vfuncout;
    __Vfunc_is_store_mn__2__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_is_store_mn__2__m;
    __Vfunc_is_store_mn__2__m = 0;
    IData/*31:0*/ __Vfunc_mem_size_log2__3__Vfuncout;
    __Vfunc_mem_size_log2__3__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_mem_size_log2__3__m;
    __Vfunc_mem_size_log2__3__m = 0;
    VlWide<18>/*575:0*/ __Vtemp_1;
    IData/*31:0*/ __VExpandSel_WordIdx_1;
    IData/*31:0*/ __VExpandSel_LoShift_1;
    CData/*0:0*/ __VExpandSel_Aligned_1;
    IData/*31:0*/ __VExpandSel_HiShift_1;
    IData/*31:0*/ __VExpandSel_HiMask_1;
    IData/*31:0*/ __VExpandSel_Lsb_2;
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
            __Vfunc_is_load_mn__1__m = (0x000001ffU 
                                        & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                           >> 0x00000014U));
            __Vfunc_is_load_mn__1__Vfuncout = 0U;
            __Vfunc_is_load_mn__1__Vfuncout = (((((
                                                   ((0x000bU 
                                                     == (IData)(__Vfunc_is_load_mn__1__m)) 
                                                    | (0x000cU 
                                                       == (IData)(__Vfunc_is_load_mn__1__m))) 
                                                   | (0x000dU 
                                                      == (IData)(__Vfunc_is_load_mn__1__m))) 
                                                  | (0x000eU 
                                                     == (IData)(__Vfunc_is_load_mn__1__m))) 
                                                 | (0x000fU 
                                                    == (IData)(__Vfunc_is_load_mn__1__m))) 
                                                | (0x0010U 
                                                   == (IData)(__Vfunc_is_load_mn__1__m))) 
                                               | (0x0011U 
                                                  == (IData)(__Vfunc_is_load_mn__1__m)));
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__ld 
                = __Vfunc_is_load_mn__1__Vfuncout;
            __Vfunc_is_store_mn__2__m = (0x000001ffU 
                                         & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                            >> 0x00000014U));
            __Vfunc_is_store_mn__2__Vfuncout = 0U;
            __Vfunc_is_store_mn__2__Vfuncout = ((((0x0012U 
                                                   == (IData)(__Vfunc_is_store_mn__2__m)) 
                                                  | (0x0013U 
                                                     == (IData)(__Vfunc_is_store_mn__2__m))) 
                                                 | (0x0014U 
                                                    == (IData)(__Vfunc_is_store_mn__2__m))) 
                                                | (0x0015U 
                                                   == (IData)(__Vfunc_is_store_mn__2__m)));
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__st 
                = __Vfunc_is_store_mn__2__Vfuncout;
            if ((((vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[17U] 
                   >> 3U) & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[12U] 
                             >> 0x00000011U)) & ((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__ld) 
                                                 | (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__st)))) {
                __Vfunc_mem_size_log2__3__m = (0x000001ffU 
                                               & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                  >> 0x00000014U));
                __Vfunc_mem_size_log2__3__Vfuncout = 0U;
                __Vfunc_mem_size_log2__3__Vfuncout 
                    = ((0x00000100U & (IData)(__Vfunc_mem_size_log2__3__m))
                        ? 3U : ((0x00000080U & (IData)(__Vfunc_mem_size_log2__3__m))
                                 ? 3U : ((0x00000040U 
                                          & (IData)(__Vfunc_mem_size_log2__3__m))
                                          ? ((0x00000020U 
                                              & (IData)(__Vfunc_mem_size_log2__3__m))
                                              ? ((0x00000010U 
                                                  & (IData)(__Vfunc_mem_size_log2__3__m))
                                                  ? 3U
                                                  : 
                                                 ((8U 
                                                   & (IData)(__Vfunc_mem_size_log2__3__m))
                                                   ? 3U
                                                   : 
                                                  ((4U 
                                                    & (IData)(__Vfunc_mem_size_log2__3__m))
                                                    ? 
                                                   ((2U 
                                                     & (IData)(__Vfunc_mem_size_log2__3__m))
                                                     ? 3U
                                                     : 2U)
                                                    : 3U)))
                                              : ((0x00000010U 
                                                  & (IData)(__Vfunc_mem_size_log2__3__m))
                                                  ? 
                                                 ((8U 
                                                   & (IData)(__Vfunc_mem_size_log2__3__m))
                                                   ? 
                                                  ((4U 
                                                    & (IData)(__Vfunc_mem_size_log2__3__m))
                                                    ? 3U
                                                    : 
                                                   ((2U 
                                                     & (IData)(__Vfunc_mem_size_log2__3__m))
                                                     ? 3U
                                                     : 
                                                    ((1U 
                                                      & (IData)(__Vfunc_mem_size_log2__3__m))
                                                      ? 3U
                                                      : 2U)))
                                                   : 2U)
                                                  : 
                                                 ((8U 
                                                   & (IData)(__Vfunc_mem_size_log2__3__m))
                                                   ? 
                                                  ((4U 
                                                    & (IData)(__Vfunc_mem_size_log2__3__m))
                                                    ? 
                                                   ((2U 
                                                     & (IData)(__Vfunc_mem_size_log2__3__m))
                                                     ? 2U
                                                     : 3U)
                                                    : 3U)
                                                   : 3U)))
                                          : ((0x00000020U 
                                              & (IData)(__Vfunc_mem_size_log2__3__m))
                                              ? 3U : 
                                             ((0x00000010U 
                                               & (IData)(__Vfunc_mem_size_log2__3__m))
                                               ? ((8U 
                                                   & (IData)(__Vfunc_mem_size_log2__3__m))
                                                   ? 3U
                                                   : 
                                                  ((4U 
                                                    & (IData)(__Vfunc_mem_size_log2__3__m))
                                                    ? 
                                                   ((2U 
                                                     & (IData)(__Vfunc_mem_size_log2__3__m))
                                                     ? 3U
                                                     : 
                                                    ((1U 
                                                      & (IData)(__Vfunc_mem_size_log2__3__m))
                                                      ? 3U
                                                      : 2U))
                                                    : 
                                                   ((2U 
                                                     & (IData)(__Vfunc_mem_size_log2__3__m))
                                                     ? 
                                                    ((1U 
                                                      & (IData)(__Vfunc_mem_size_log2__3__m))
                                                      ? 1U
                                                      : 0U)
                                                     : 
                                                    ((1U 
                                                      & (IData)(__Vfunc_mem_size_log2__3__m))
                                                      ? 2U
                                                      : 1U))))
                                               : ((8U 
                                                   & (IData)(__Vfunc_mem_size_log2__3__m))
                                                   ? 
                                                  ((4U 
                                                    & (IData)(__Vfunc_mem_size_log2__3__m))
                                                    ? 
                                                   ((2U 
                                                     & (IData)(__Vfunc_mem_size_log2__3__m))
                                                     ? 
                                                    ((1U 
                                                      & (IData)(__Vfunc_mem_size_log2__3__m))
                                                      ? 0U
                                                      : 3U)
                                                     : 
                                                    ((1U 
                                                      & (IData)(__Vfunc_mem_size_log2__3__m))
                                                      ? 2U
                                                      : 1U))
                                                    : 
                                                   ((2U 
                                                     & (IData)(__Vfunc_mem_size_log2__3__m))
                                                     ? 
                                                    ((1U 
                                                      & (IData)(__Vfunc_mem_size_log2__3__m))
                                                      ? 0U
                                                      : 3U)
                                                     : 3U))
                                                   : 3U))))));
                vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__lg 
                    = __Vfunc_mem_size_log2__3__Vfuncout;
                __VExpandSel_Lsb_2 = ((IData)(0x0000000dU) 
                                      + (0x0000003fU 
                                         & (VL_SHIFTL_III(6,32,32, (IData)(8U), vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__lg) 
                                            - (IData)(1U))));
                vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__msb 
                    = (1U & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r
                             [(__VExpandSel_Lsb_2 >> 5U)] 
                             >> (0x0000001fU & __VExpandSel_Lsb_2)));
                VL_NULL_CHECK(vlSelfRef.__PVT__cg_rv64i_mem_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_mem_cov.sv", 58)->__VnoInFunc_sample(vlSymsp, 
                                                                                (0x000001ffU 
                                                                                & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                                                >> 0x00000014U)), (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__ld), vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__st, (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__msb), 
                                                                                ((0x00000018U 
                                                                                & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__lg 
                                                                                << 3U)) 
                                                                                | (7U 
                                                                                & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[4U] 
                                                                                >> 0x00000011U))));
            }
            vlSelfRef.__PVT__unnamedblk1__DOT__i = 
                ((IData)(1U) + vlSelfRef.__PVT__unnamedblk1__DOT__i);
        }
    }
}
