// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

extern const VlWide<18>/*575:0*/ Variane_testharness__ConstPool__CONST_h523eb417_0;

void Variane_testharness_core_config_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_core_config_cov__0(Variane_testharness_core_config_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_core_config_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_core_config_cov__0\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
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
            if ((8U & vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[17U])) {
                VL_NULL_CHECK(vlSelfRef.__PVT__cg_core_config_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/core_config_cov.sv", 85)->__VnoInFunc_sample(vlSymsp, 2U, 
                                                                                (3U 
                                                                                & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[0U] 
                                                                                >> 1U)), 
                                                                                (0x0000000fU 
                                                                                & ((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                                                                << 1U) 
                                                                                | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[85U] 
                                                                                >> 0x0000001fU))));
                VL_NULL_CHECK(vlSelfRef.__PVT__cg_rv64_width_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/core_config_cov.sv", 86)->__VnoInFunc_sample(vlSymsp, 
                                                                                (0x000001ffU 
                                                                                & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                                                >> 0x00000014U)), 
                                                                                ((0x0029U 
                                                                                <= 
                                                                                (0x000001ffU 
                                                                                & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                                                >> 0x00000014U))) 
                                                                                & (0x0031U 
                                                                                >= 
                                                                                (0x000001ffU 
                                                                                & (vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[13U] 
                                                                                >> 0x00000014U)))), 
                                                                                (((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[2U])) 
                                                                                << 0x00000033U) 
                                                                                | (((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[1U])) 
                                                                                << 0x00000013U) 
                                                                                | ((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__r[0U])) 
                                                                                >> 0x0000000dU))));
            }
            vlSelfRef.__PVT__unnamedblk1__DOT__i = 
                ((IData)(1U) + vlSelfRef.__PVT__unnamedblk1__DOT__i);
        }
        if ((((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[9U] 
               >> 5U) & (~ (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[8U] 
                            >> 3U))) & ((0x03b0U <= 
                                         (0x00000fffU 
                                          & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[8U] 
                                             >> 0x00000010U))) 
                                        & (0x03bfU 
                                           >= (0x00000fffU 
                                               & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[8U] 
                                                  >> 0x00000010U)))))) {
            vlSelfRef.__PVT__unnamedblk3__DOT__k = 
                ((0x00000fffU & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[8U] 
                                 >> 0x00000010U)) - (IData)(0x000003b0U));
            if ((0U != (3U & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[8U] 
                              >> 4U)))) {
                vlSelfRef.__PVT__unnamedblk3__DOT__unnamedblk4__DOT__w 
                    = (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[4U])) 
                        << 0x0000003dU) | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[3U])) 
                                            << 0x0000001dU) 
                                           | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[2U])) 
                                              >> 3U)));
                VL_NULL_CHECK(vlSelfRef.__PVT__cg_pa_width_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/core_config_cov.sv", 96)->__VnoInFunc_sample(vlSymsp, 
                                                                                (((0U 
                                                                                != 
                                                                                (0x000003ffU 
                                                                                & (IData)(
                                                                                (vlSelfRef.__PVT__unnamedblk3__DOT__unnamedblk4__DOT__w 
                                                                                >> 0x36U)))) 
                                                                                << 2U) 
                                                                                | ((2U 
                                                                                & ((IData)(
                                                                                (vlSelfRef.__PVT__unnamedblk3__DOT__unnamedblk4__DOT__w 
                                                                                >> 0x35U)) 
                                                                                << 1U)) 
                                                                                | (1U 
                                                                                & (IData)(vlSelfRef.__PVT__unnamedblk3__DOT__unnamedblk4__DOT__w)))), 1U, 0U, 0U);
                vlSelfRef.__PVT__pmpaddr_last_wr[(0x0000000fU 
                                                  & vlSelfRef.__PVT__unnamedblk3__DOT__k)] 
                    = vlSelfRef.__PVT__unnamedblk3__DOT__unnamedblk4__DOT__w;
                vlSelfRef.__PVT__pmpaddr_wr_vld[(0x0000000fU 
                                                 & vlSelfRef.__PVT__unnamedblk3__DOT__k)] = 1U;
            } else if (vlSelfRef.__PVT__pmpaddr_wr_vld
                       [(0x0000000fU & vlSelfRef.__PVT__unnamedblk3__DOT__k)]) {
                vlSelfRef.__PVT__unnamedblk3__DOT__unnamedblk5__DOT__rb 
                    = ((2U & (IData)(vlSelfRef.__PVT__unnamedblk3__DOT__unnamedblk5__DOT__rb)) 
                       | (1U & ((IData)((vlSelfRef.__PVT__pmpaddr_last_wr
                                         [(0x0000000fU 
                                           & vlSelfRef.__PVT__unnamedblk3__DOT__k)] 
                                         >> 0x35U)) 
                                & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[5U] 
                                   >> 0x00000018U))));
                vlSelfRef.__PVT__unnamedblk3__DOT__unnamedblk5__DOT__rb 
                    = ((1U & (IData)(vlSelfRef.__PVT__unnamedblk3__DOT__unnamedblk5__DOT__rb)) 
                       | (((0U != (0x000003ffU & (IData)(
                                                         (vlSelfRef.__PVT__pmpaddr_last_wr
                                                          [
                                                          (0x0000000fU 
                                                           & vlSelfRef.__PVT__unnamedblk3__DOT__k)] 
                                                          >> 0x36U)))) 
                           & (0U == (0x000003ffU & 
                                     ((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[6U] 
                                       << 7U) | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[5U] 
                                                 >> 0x00000019U))))) 
                          << 1U));
                VL_NULL_CHECK(vlSelfRef.__PVT__cg_pa_width_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/core_config_cov.sv", 103)->__VnoInFunc_sample(vlSymsp, 0U, 0U, (IData)(vlSelfRef.__PVT__unnamedblk3__DOT__unnamedblk5__DOT__rb), 1U);
            }
        }
    }
}
