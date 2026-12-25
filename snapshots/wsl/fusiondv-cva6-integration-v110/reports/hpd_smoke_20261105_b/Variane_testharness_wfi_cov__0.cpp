// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_wfi_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_wfi_cov__0(Variane_testharness_wfi_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_wfi_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_wfi_cov__0\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if ((IData)((((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_rstgen_main__DOT__i_rstgen_bypass__DOT__synch_regs_q) 
                  >> 3U) & (~ (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[88U] 
                               >> 3U))))) {
        vlSelfRef.__PVT__unnamedblk1__DOT__ev = 0U;
        if ((((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[17U] 
               >> 3U) & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[13U] 
                         >> 0x0000001eU)) & ((0x0039U 
                                              == (0x000001ffU 
                                                  & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[13U] 
                                                     >> 0x00000014U))) 
                                             | (0x0037U 
                                                == 
                                                (0x000001ffU 
                                                 & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[13U] 
                                                    >> 0x00000014U)))))) {
            vlSelfRef.__PVT__unnamedblk1__DOT__r[0U] 
                = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[0U];
            vlSelfRef.__PVT__unnamedblk1__DOT__r[1U] 
                = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[1U];
            vlSelfRef.__PVT__unnamedblk1__DOT__r[2U] 
                = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[2U];
            vlSelfRef.__PVT__unnamedblk1__DOT__r[3U] 
                = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[3U];
            vlSelfRef.__PVT__unnamedblk1__DOT__r[4U] 
                = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[4U];
            vlSelfRef.__PVT__unnamedblk1__DOT__r[5U] 
                = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[5U];
            vlSelfRef.__PVT__unnamedblk1__DOT__r[6U] 
                = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[6U];
            vlSelfRef.__PVT__unnamedblk1__DOT__r[7U] 
                = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[7U];
            vlSelfRef.__PVT__unnamedblk1__DOT__r[8U] 
                = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[8U];
            vlSelfRef.__PVT__unnamedblk1__DOT__r[9U] 
                = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[9U];
            vlSelfRef.__PVT__unnamedblk1__DOT__r[10U] 
                = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[10U];
            vlSelfRef.__PVT__unnamedblk1__DOT__r[11U] 
                = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[11U];
            vlSelfRef.__PVT__unnamedblk1__DOT__r[12U] 
                = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[12U];
            vlSelfRef.__PVT__unnamedblk1__DOT__r[13U] 
                = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[13U];
            vlSelfRef.__PVT__unnamedblk1__DOT__r[14U] 
                = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[14U];
            vlSelfRef.__PVT__unnamedblk1__DOT__r[15U] 
                = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[15U];
            vlSelfRef.__PVT__unnamedblk1__DOT__r[16U] 
                = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[16U];
            vlSelfRef.__PVT__unnamedblk1__DOT__r[17U] 
                = (0x0000000fU & vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[17U]);
            vlSelfRef.__PVT__unnamedblk1__DOT__ev = 1U;
            vlSelfRef.__PVT__unnamedblk1__DOT__retired = 1U;
            vlSelfRef.__PVT__unnamedblk1__DOT__illegal = 0U;
        } else if (((((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U] 
                       >> 0x00000012U) & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[13U] 
                                          >> 0x0000001eU)) 
                     & ((0x0039U == (0x000001ffU & 
                                     (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[13U] 
                                      >> 0x00000014U))) 
                        | (0x0037U == (0x000001ffU 
                                       & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[13U] 
                                          >> 0x00000014U))))) 
                    & (2ULL == (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U])) 
                                 << 0x0000002fU) | 
                                (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[20U])) 
                                  << 0x0000000fU) | 
                                 ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[19U])) 
                                  >> 0x00000011U)))))) {
            vlSelfRef.__PVT__unnamedblk1__DOT__r[0U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[0U];
            vlSelfRef.__PVT__unnamedblk1__DOT__r[1U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[1U];
            vlSelfRef.__PVT__unnamedblk1__DOT__r[2U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[2U];
            vlSelfRef.__PVT__unnamedblk1__DOT__r[3U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[3U];
            vlSelfRef.__PVT__unnamedblk1__DOT__r[4U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[4U];
            vlSelfRef.__PVT__unnamedblk1__DOT__r[5U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[5U];
            vlSelfRef.__PVT__unnamedblk1__DOT__r[6U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[6U];
            vlSelfRef.__PVT__unnamedblk1__DOT__r[7U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[7U];
            vlSelfRef.__PVT__unnamedblk1__DOT__r[8U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[8U];
            vlSelfRef.__PVT__unnamedblk1__DOT__r[9U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[9U];
            vlSelfRef.__PVT__unnamedblk1__DOT__r[10U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[10U];
            vlSelfRef.__PVT__unnamedblk1__DOT__r[11U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[11U];
            vlSelfRef.__PVT__unnamedblk1__DOT__r[12U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[12U];
            vlSelfRef.__PVT__unnamedblk1__DOT__r[13U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[13U];
            vlSelfRef.__PVT__unnamedblk1__DOT__r[14U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[14U];
            vlSelfRef.__PVT__unnamedblk1__DOT__r[15U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[15U];
            vlSelfRef.__PVT__unnamedblk1__DOT__r[16U] 
                = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[16U];
            vlSelfRef.__PVT__unnamedblk1__DOT__r[17U] 
                = (0x0000000fU & vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U]);
            vlSelfRef.__PVT__unnamedblk1__DOT__ev = 1U;
            vlSelfRef.__PVT__unnamedblk1__DOT__retired = 0U;
            vlSelfRef.__PVT__unnamedblk1__DOT__illegal = 1U;
        }
        if (vlSelfRef.__PVT__unnamedblk1__DOT__ev) {
            vlSelfRef.__PVT__unnamedblk1__DOT__p = 
                (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[88U] 
                       >> 4U));
            vlSelfRef.__PVT__unnamedblk1__DOT__pend 
                = (0U != (((((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[76U])) 
                             << 0x0000003dU) | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[75U])) 
                                                 << 0x0000001dU) 
                                                | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[74U])) 
                                                   >> 3U))) 
                           | ((QData)((IData)((1U & 
                                               ((IData)(vlSymsp->TOP.ariane_testharness__DOT__irqs) 
                                                >> 1U)))) 
                              << 9U)) & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[74U])) 
                                          << 0x0000003dU) 
                                         | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[73U])) 
                                             << 0x0000001dU) 
                                            | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[72U])) 
                                               >> 3U)))));
            vlSelfRef.__PVT__unnamedblk1__DOT__ws = 5U;
            vlSelfRef.__PVT__unnamedblk1__DOT__ts = 2U;
            vlSelfRef.__PVT__unnamedblk1__DOT__tw = 4U;
            if ((0x0039U == (0x000001ffU & (vlSelfRef.__PVT__unnamedblk1__DOT__r[13U] 
                                            >> 0x00000014U)))) {
                if ((3U == (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__p))) {
                    vlSelfRef.__PVT__unnamedblk1__DOT__ws 
                        = ((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__pend)
                            ? 1U : 0U);
                    if (vlSelfRef.__PVT__unnamedblk1__DOT__retired) {
                        vlSelfRef.__PVT__unnamedblk1__DOT__tw 
                            = ((0x01000000U & vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U])
                                ? 1U : 0U);
                    }
                } else {
                    vlSelfRef.__PVT__unnamedblk1__DOT__ws 
                        = ((0x01000000U & vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U])
                            ? 4U : ((1U == (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__p))
                                     ? 2U : 3U));
                    if (((~ (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                             >> 0x00000018U)) & (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__retired))) {
                        vlSelfRef.__PVT__unnamedblk1__DOT__tw = 2U;
                    }
                    if (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                          >> 0x00000018U) & (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__illegal))) {
                        vlSelfRef.__PVT__unnamedblk1__DOT__tw = 3U;
                    }
                }
            } else if ((1U == (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__p))) {
                if (((~ (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                         >> 0x00000019U)) & (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__retired))) {
                    vlSelfRef.__PVT__unnamedblk1__DOT__ts = 0U;
                }
                if (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                      >> 0x00000019U) & (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__illegal))) {
                    vlSelfRef.__PVT__unnamedblk1__DOT__ts = 1U;
                }
            }
            VL_NULL_CHECK(vlSelfRef.__PVT__cg_wfi_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/wfi_cov.sv", 80)->__VnoInFunc_sample(vlSymsp, vlSelfRef.__PVT__unnamedblk1__DOT__ws, (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__ts), vlSelfRef.__PVT__unnamedblk1__DOT__tw);
        }
    }
}
