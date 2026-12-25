// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

extern const VlWide<18>/*575:0*/ Variane_testharness__ConstPool__CONST_h523eb417_0;

void Variane_testharness_fp_ctrl_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_fp_ctrl_cov__0(Variane_testharness_fp_ctrl_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_fp_ctrl_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_fp_ctrl_cov__0\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    QData/*63:0*/ __Vfunc_walk_code__1__v;
    __Vfunc_walk_code__1__v = 0;
    IData/*31:0*/ __Vfunc_walk_code__1__width;
    __Vfunc_walk_code__1__width = 0;
    IData/*31:0*/ __Vfunc_walk_code__1__unnamedblk5__DOT__k;
    __Vfunc_walk_code__1__unnamedblk5__DOT__k = 0;
    QData/*63:0*/ __Vfunc_walk_code__1__m;
    __Vfunc_walk_code__1__m = 0;
    SData/*8:0*/ __Vfunc_is_fp_mn__3__m;
    __Vfunc_is_fp_mn__3__m = 0;
    SData/*8:0*/ __Vfunc_is_fp_mn__5__m;
    __Vfunc_is_fp_mn__5__m = 0;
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
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__reads 
                = (IData)(((0U != (0x0000f800U & vlSelfRef.__PVT__unnamedblk1__DOT__c[8U])) 
                           | (((0U == (3U & (vlSelfRef.__PVT__unnamedblk1__DOT__c[8U] 
                                             >> 4U))) 
                               | (2U == (3U & (vlSelfRef.__PVT__unnamedblk1__DOT__c[8U] 
                                               >> 4U)))) 
                              | (3U == (3U & (vlSelfRef.__PVT__unnamedblk1__DOT__c[8U] 
                                              >> 4U))))));
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__writes 
                = (0U != (3U & (vlSelfRef.__PVT__unnamedblk1__DOT__c[8U] 
                                >> 4U)));
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__al = 4U;
            if ((((~ (vlSelfRef.__PVT__unnamedblk1__DOT__c[8U] 
                      >> 3U)) & (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__reads)) 
                 & (IData)(vlSelfRef.__PVT__last_wr_vld))) {
                if ((IData)((((0x00030000U == (0x0fff0000U 
                                               & vlSelfRef.__PVT__unnamedblk1__DOT__c[8U])) 
                              & (1U == (IData)(vlSelfRef.__PVT__last_wr_csr))) 
                             & ((0x0000001fU & (vlSelfRef.__PVT__unnamedblk1__DOT__c[4U] 
                                                >> 3U)) 
                                == (0x0000001fU & (IData)(vlSelfRef.__PVT__last_wr_val)))))) {
                    vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__al = 0U;
                }
                if ((IData)((((0x00030000U == (0x0fff0000U 
                                               & vlSelfRef.__PVT__unnamedblk1__DOT__c[8U])) 
                              & (2U == (IData)(vlSelfRef.__PVT__last_wr_csr))) 
                             & ((7U & (vlSelfRef.__PVT__unnamedblk1__DOT__c[4U] 
                                       >> 8U)) == (7U 
                                                   & (IData)(vlSelfRef.__PVT__last_wr_val)))))) {
                    vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__al = 1U;
                }
                if ((IData)((((0x00010000U == (0x0fff0000U 
                                               & vlSelfRef.__PVT__unnamedblk1__DOT__c[8U])) 
                              & (3U == (IData)(vlSelfRef.__PVT__last_wr_csr))) 
                             & ((0x0000001fU & (vlSelfRef.__PVT__unnamedblk1__DOT__c[4U] 
                                                >> 3U)) 
                                == (0x0000001fU & (IData)(vlSelfRef.__PVT__last_wr_val)))))) {
                    vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__al = 2U;
                }
                if ((IData)((((0x00020000U == (0x0fff0000U 
                                               & vlSelfRef.__PVT__unnamedblk1__DOT__c[8U])) 
                              & (3U == (IData)(vlSelfRef.__PVT__last_wr_csr))) 
                             & ((7U & (vlSelfRef.__PVT__unnamedblk1__DOT__c[4U] 
                                       >> 3U)) == (7U 
                                                   & ((IData)(vlSelfRef.__PVT__last_wr_val) 
                                                      >> 5U)))))) {
                    vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__al = 3U;
                }
            }
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__rmv 
                = (7U & ((2U == (0x00000fffU & (vlSelfRef.__PVT__unnamedblk1__DOT__c[8U] 
                                                >> 0x00000010U)))
                          ? ((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__writes)
                              ? ((vlSelfRef.__PVT__unnamedblk1__DOT__c[2U] 
                                  << 0x0000001dU) | 
                                 (vlSelfRef.__PVT__unnamedblk1__DOT__c[2U] 
                                  >> 3U)) : ((vlSelfRef.__PVT__unnamedblk1__DOT__c[4U] 
                                              << 0x0000001dU) 
                                             | (vlSelfRef.__PVT__unnamedblk1__DOT__c[4U] 
                                                >> 3U)))
                          : ((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__writes)
                              ? ((vlSelfRef.__PVT__unnamedblk1__DOT__c[2U] 
                                  << 0x00000018U) | 
                                 (vlSelfRef.__PVT__unnamedblk1__DOT__c[2U] 
                                  >> 8U)) : ((vlSelfRef.__PVT__unnamedblk1__DOT__c[4U] 
                                              << 0x00000018U) 
                                             | (vlSelfRef.__PVT__unnamedblk1__DOT__c[4U] 
                                                >> 8U)))));
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__ffv 
                = (0x0000001fU & ((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__writes)
                                   ? ((vlSelfRef.__PVT__unnamedblk1__DOT__c[2U] 
                                       << 0x0000001dU) 
                                      | (vlSelfRef.__PVT__unnamedblk1__DOT__c[2U] 
                                         >> 3U)) : 
                                  ((vlSelfRef.__PVT__unnamedblk1__DOT__c[4U] 
                                    << 0x0000001dU) 
                                   | (vlSelfRef.__PVT__unnamedblk1__DOT__c[4U] 
                                      >> 3U))));
            __Vfunc_walk_code__1__width = 7U;
            __Vfunc_walk_code__1__v = (((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__c[4U])) 
                                        << 0x0000003dU) 
                                       | (((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__c[3U])) 
                                           << 0x0000001dU) 
                                          | ((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__c[2U])) 
                                             >> 3U)));
            {
                vlSelfRef.__VlemCall_0__walk_code = 0U;
                __Vfunc_walk_code__1__m = 0;
                __Vfunc_walk_code__1__m = ((0x00000040U 
                                            <= __Vfunc_walk_code__1__width)
                                            ? 0xffffffffffffffffULL
                                            : (VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_walk_code__1__width) 
                                               - 1ULL));
                __Vfunc_walk_code__1__v = (__Vfunc_walk_code__1__v 
                                           & __Vfunc_walk_code__1__m);
                if ((0ULL == __Vfunc_walk_code__1__v)) {
                    vlSelfRef.__VlemCall_0__walk_code = 0U;
                    goto __Vlabel0;
                }
                if ((__Vfunc_walk_code__1__v == __Vfunc_walk_code__1__m)) {
                    vlSelfRef.__VlemCall_0__walk_code = 1U;
                    goto __Vlabel0;
                }
                if (VL_ONEHOT_Q(__Vfunc_walk_code__1__v)) {
                    __Vfunc_walk_code__1__unnamedblk5__DOT__k = 0U;
                    __Vfunc_walk_code__1__unnamedblk5__DOT__k = 0U;
                    while ((__Vfunc_walk_code__1__unnamedblk5__DOT__k 
                            < __Vfunc_walk_code__1__width)) {
                        if ((1U & (IData)((__Vfunc_walk_code__1__v 
                                           >> (0x0000003fU 
                                               & __Vfunc_walk_code__1__unnamedblk5__DOT__k))))) {
                            vlSelfRef.__VlemCall_0__walk_code 
                                = ((IData)(2U) + __Vfunc_walk_code__1__unnamedblk5__DOT__k);
                            goto __Vlabel0;
                        }
                        __Vfunc_walk_code__1__unnamedblk5__DOT__k 
                            = ((IData)(1U) + __Vfunc_walk_code__1__unnamedblk5__DOT__k);
                    }
                }
                vlSelfRef.__VlemCall_0__walk_code = 0xffffffffU;
                __Vlabel0: ;
            }
            VL_NULL_CHECK(vlSelfRef.__PVT__cg_fp_ctrl_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv", 93)->__VnoInFunc_sample(vlSymsp, 
                                                                                (3U 
                                                                                & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                                                                >> 0x00000010U)), 1U, 
                                                                                (0x00000fffU 
                                                                                & (vlSelfRef.__PVT__unnamedblk1__DOT__c[8U] 
                                                                                >> 0x00000010U)), 1U, (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__al), vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__rmv, 
                                                                                ((~ 
                                                                                (vlSelfRef.__PVT__unnamedblk1__DOT__c[8U] 
                                                                                >> 3U)) 
                                                                                & ((2U 
                                                                                == 
                                                                                (0x00000fffU 
                                                                                & (vlSelfRef.__PVT__unnamedblk1__DOT__c[8U] 
                                                                                >> 0x00000010U))) 
                                                                                | (3U 
                                                                                == 
                                                                                (0x00000fffU 
                                                                                & (vlSelfRef.__PVT__unnamedblk1__DOT__c[8U] 
                                                                                >> 0x00000010U))))), (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__ffv), 
                                                                                ((~ 
                                                                                (vlSelfRef.__PVT__unnamedblk1__DOT__c[8U] 
                                                                                >> 3U)) 
                                                                                & ((1U 
                                                                                == 
                                                                                (0x00000fffU 
                                                                                & (vlSelfRef.__PVT__unnamedblk1__DOT__c[8U] 
                                                                                >> 0x00000010U))) 
                                                                                | (3U 
                                                                                == 
                                                                                (0x00000fffU 
                                                                                & (vlSelfRef.__PVT__unnamedblk1__DOT__c[8U] 
                                                                                >> 0x00000010U))))), vlSelfRef.__VlemCall_0__walk_code, (IData)(
                                                                                ((0x08000000U 
                                                                                == 
                                                                                (0x0fff0008U 
                                                                                & vlSelfRef.__PVT__unnamedblk1__DOT__c[8U])) 
                                                                                & (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__writes))), 
                                                                                ((vlSelfRef.__PVT__unnamedblk1__DOT__c[8U] 
                                                                                >> 3U) 
                                                                                & (0U 
                                                                                == 
                                                                                (0x00030000U 
                                                                                & vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U]))));
            if ((((~ (vlSelfRef.__PVT__unnamedblk1__DOT__c[8U] 
                      >> 3U)) & (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__writes)) 
                 & (0x0800U != (0x00000fffU & (vlSelfRef.__PVT__unnamedblk1__DOT__c[8U] 
                                               >> 0x00000010U))))) {
                vlSelfRef.__PVT__last_wr_csr = (0x00000fffU 
                                                & (vlSelfRef.__PVT__unnamedblk1__DOT__c[8U] 
                                                   >> 0x00000010U));
                vlSelfRef.__PVT__last_wr_val = (0x000000ffU 
                                                & ((2U 
                                                    == 
                                                    (0x00000fffU 
                                                     & (vlSelfRef.__PVT__unnamedblk1__DOT__c[8U] 
                                                        >> 0x00000010U)))
                                                    ? 
                                                   (0x000000e0U 
                                                    & (vlSelfRef.__PVT__unnamedblk1__DOT__c[2U] 
                                                       << 2U))
                                                    : 
                                                   ((vlSelfRef.__PVT__unnamedblk1__DOT__c[2U] 
                                                     << 0x0000001dU) 
                                                    | (vlSelfRef.__PVT__unnamedblk1__DOT__c[2U] 
                                                       >> 3U))));
                vlSelfRef.__PVT__last_wr_vld = 1U;
            }
        }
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
            __Vfunc_is_fp_mn__3__m = (0x000001ffU & 
                                      (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk3__DOT__unnamedblk4__DOT__r[13U] 
                                       >> 0x00000014U));
            vlSelfRef.__VlemCall_1__is_fp_mn = 0U;
            vlSelfRef.__VlemCall_1__is_fp_mn = ((0x0064U 
                                                 <= (IData)(__Vfunc_is_fp_mn__3__m)) 
                                                & (0x00a1U 
                                                   >= (IData)(__Vfunc_is_fp_mn__3__m)));
            if (((vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk3__DOT__unnamedblk4__DOT__r[17U] 
                  >> 3U) & (IData)(vlSelfRef.__VlemCall_1__is_fp_mn))) {
                VL_NULL_CHECK(vlSelfRef.__PVT__cg_fp_ctrl_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv", 109)->__VnoInFunc_sample(vlSymsp, 
                                                                                (3U 
                                                                                & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                                                                >> 0x00000010U)), 1U, 0U, 0U, 4U, 0U, 0U, 0U, 0U, 0U, 0U, 0U);
                if ((0U != (0x0000001fU & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk3__DOT__unnamedblk4__DOT__r[0U] 
                                           >> 6U)))) {
                    vlSelfRef.__PVT__last_wr_vld = 0U;
                }
            }
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk3__DOT__i 
                = ((IData)(1U) + vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk3__DOT__i);
        }
        __Vfunc_is_fp_mn__5__m = (0x000001ffU & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[13U] 
                                                 >> 0x00000014U));
        vlSelfRef.__VlemCall_2__is_fp_mn = 0U;
        vlSelfRef.__VlemCall_2__is_fp_mn = ((0x0064U 
                                             <= (IData)(__Vfunc_is_fp_mn__5__m)) 
                                            & (0x00a1U 
                                               >= (IData)(__Vfunc_is_fp_mn__5__m)));
        if (((((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U] 
                >> 0x00000012U) & (~ (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U] 
                                      >> 0x00000010U))) 
              & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[13U] 
                 >> 0x0000001eU)) & (IData)(vlSelfRef.__VlemCall_2__is_fp_mn))) {
            VL_NULL_CHECK(vlSelfRef.__PVT__cg_fp_ctrl_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/fp_ctrl_cov.sv", 114)->__VnoInFunc_sample(vlSymsp, 
                                                                                (3U 
                                                                                & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                                                                >> 0x00000010U)), 1U, 0U, 0U, 4U, 0U, 0U, 0U, 0U, 0U, 0U, (IData)(
                                                                                ((0U 
                                                                                == 
                                                                                (0x00030000U 
                                                                                & vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U])) 
                                                                                & (2ULL 
                                                                                == 
                                                                                (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U])) 
                                                                                << 0x0000002fU) 
                                                                                | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[20U])) 
                                                                                << 0x0000000fU) 
                                                                                | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[19U])) 
                                                                                >> 0x00000011U)))))));
        }
    } else {
        vlSelfRef.__PVT__last_wr_vld = 0U;
    }
}
