// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_privilege_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_privilege_cov__0(Variane_testharness_privilege_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_privilege_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_privilege_cov__0\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    IData/*31:0*/ __Vtask_dev_note__1__d;
    __Vtask_dev_note__1__d = 0;
    std::string __Vtemp_1;
    std::string __Vtemp_3;
    // Body
    if ((8U & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_rstgen_main__DOT__i_rstgen_bypass__DOT__synch_regs_q))) {
        if (vlSelfRef.__PVT__pend_v) {
            vlSelfRef.__PVT__unnamedblk1__DOT__post 
                = (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[88U] 
                         >> 4U));
            vlSelfRef.__PVT__unnamedblk1__DOT__ts = 7U;
            vlSelfRef.__PVT__unnamedblk1__DOT__xr = 5U;
            if (vlSelfRef.__PVT__pend_is_xret) {
                if (vlSelfRef.__PVT__pend_is_mret) {
                    if ((3U == (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__post))) {
                        vlSelfRef.__PVT__unnamedblk1__DOT__xr = 0U;
                    } else if ((1U == (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__post))) {
                        vlSelfRef.__PVT__unnamedblk1__DOT__xr = 1U;
                        if ((3U == (IData)(vlSelfRef.__PVT__pend_pre))) {
                            vlSelfRef.__PVT__unnamedblk1__DOT__ts = 0U;
                        }
                    } else {
                        vlSelfRef.__PVT__unnamedblk1__DOT__xr = 2U;
                        if ((3U == (IData)(vlSelfRef.__PVT__pend_pre))) {
                            vlSelfRef.__PVT__unnamedblk1__DOT__ts = 1U;
                        }
                    }
                } else if ((1U == (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__post))) {
                    vlSelfRef.__PVT__unnamedblk1__DOT__xr = 3U;
                } else if ((0U == (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__post))) {
                    vlSelfRef.__PVT__unnamedblk1__DOT__xr = 4U;
                    if ((1U == (IData)(vlSelfRef.__PVT__pend_pre))) {
                        vlSelfRef.__PVT__unnamedblk1__DOT__ts = 2U;
                    }
                }
            } else if ((1U & (~ ((IData)(vlSelfRef.__PVT__pend_pre) 
                                 >> 1U)))) {
                if ((1U & (IData)(vlSelfRef.__PVT__pend_pre))) {
                    if ((2U & (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__post))) {
                        if ((1U & (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__post))) {
                            vlSelfRef.__PVT__unnamedblk1__DOT__ts = 5U;
                        }
                    } else if ((1U & (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__post))) {
                        vlSelfRef.__PVT__unnamedblk1__DOT__ts = 6U;
                    }
                } else if ((2U & (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__post))) {
                    if ((1U & (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__post))) {
                        vlSelfRef.__PVT__unnamedblk1__DOT__ts = 3U;
                    }
                } else if ((1U & (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__post))) {
                    vlSelfRef.__PVT__unnamedblk1__DOT__ts = 4U;
                }
            }
            vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__oblig 
                = (((IData)(vlSelfRef.__PVT__pend_is_xret) 
                    & (IData)(vlSelfRef.__PVT__pend_mprv)) 
                   & (3U != (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__post)));
            if (((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__oblig) 
                 & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                    >> 0x00000014U))) {
                __Vtemp_1 = Variane_testharness___024unit::__Venumtab_enum_name67
                    [vlSelfRef.__PVT__unnamedblk1__DOT__post];
                VL_SFORMAT_NX(vlSelfRef.__Vtask_dev_note__1__msg
                              ,"%s to %s with MPRV=1: MPRV still 1 afterwards",2
                              , '#',32,((IData)(vlSelfRef.__PVT__pend_is_mret)
                                         ? 0x4d524554U
                                         : 0x53524554U)
                              , 'S',&(__Vtemp_1));
                __Vtask_dev_note__1__d = 0U;
                vlSymsp->TOP__cva6_cov_pkg.dev_cnt[(0x0000000fU 
                                                    & __Vtask_dev_note__1__d)] 
                    = ((IData)(1U) + ((0x0aU >= (0x0000000fU 
                                                 & __Vtask_dev_note__1__d))
                                       ? vlSymsp->TOP__cva6_cov_pkg.dev_cnt
                                      [(0x0000000fU 
                                        & __Vtask_dev_note__1__d)]
                                       : 0U));
                if (VL_UNLIKELY(((3U >= ((0x0aU >= 
                                          (0x0000000fU 
                                           & __Vtask_dev_note__1__d))
                                          ? vlSymsp->TOP__cva6_cov_pkg.dev_cnt
                                         [(0x0000000fU 
                                           & __Vtask_dev_note__1__d)]
                                          : 0U))))) {
                    __Vtemp_3 = Variane_testharness___024unit::__Venumtab_enum_name905
                        [(0x0000000fU & __Vtask_dev_note__1__d)];
                    VL_WRITEF_NX("[CVA6_COV][DEVIATION] %s #%0d @%0t: %s\n",5, 'T',-12
                                 , 'S',&(__Vtemp_3)
                                 , '#',32,((0x0aU >= 
                                            (0x0000000fU 
                                             & __Vtask_dev_note__1__d))
                                            ? vlSymsp->TOP__cva6_cov_pkg.dev_cnt
                                           [(0x0000000fU 
                                             & __Vtask_dev_note__1__d)]
                                            : 0U), '#',64,VL_TIME_UNITED_Q(1)
                                 , 'S',&(vlSelfRef.__Vtask_dev_note__1__msg));
                }
            }
            VL_NULL_CHECK(vlSelfRef.__PVT__cg_privilege_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/privilege_cov.sv", 98)->__VnoInFunc_sample(vlSymsp, vlSelfRef.__PVT__unnamedblk1__DOT__ts, (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__xr), 1U, (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__unnamedblk2__DOT__oblig));
            vlSelfRef.__PVT__pend_v = 0U;
        }
        if ((((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[17U] 
               >> 3U) & (~ vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[0U])) 
             & ((0x17U == (0x000000ffU & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[13U] 
                                          >> 1U))) 
                | (0x18U == (0x000000ffU & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[13U] 
                                            >> 1U)))))) {
            vlSelfRef.__PVT__pend_v = 1U;
            vlSelfRef.__PVT__pend_is_xret = 1U;
            vlSelfRef.__PVT__pend_is_mret = (0x17U 
                                             == (0x000000ffU 
                                                 & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[13U] 
                                                    >> 1U)));
            vlSelfRef.__PVT__pend_pre = (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[88U] 
                                               >> 4U));
            vlSelfRef.__PVT__pend_mprv = (1U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                                >> 0x00000014U));
        } else if ((IData)(((0U == (0x00000030U & vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U])) 
                            & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U] 
                               >> 0x00000012U)))) {
            vlSelfRef.__PVT__pend_v = 1U;
            vlSelfRef.__PVT__pend_is_xret = 0U;
            vlSelfRef.__PVT__pend_is_mret = 0U;
            vlSelfRef.__PVT__pend_pre = (3U & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U] 
                                               >> 8U));
            vlSelfRef.__PVT__pend_mprv = (1U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                                >> 0x00000014U));
        }
    } else {
        vlSelfRef.__PVT__pend_v = 0U;
    }
}
