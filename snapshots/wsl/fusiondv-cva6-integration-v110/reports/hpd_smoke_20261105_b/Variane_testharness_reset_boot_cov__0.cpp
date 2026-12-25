// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_reset_boot_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_reset_boot_cov__0(Variane_testharness_reset_boot_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_reset_boot_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_reset_boot_cov__0\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if ((((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_rstgen_main__DOT__i_rstgen_bypass__DOT__synch_regs_q) 
          >> 3U) & ((~ (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__seen_retire_q)) 
                    & ((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_190) 
                       | (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_191))))) {
        vlSelfRef.__PVT__unnamedblk1__DOT__r[0U] = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[0U];
        vlSelfRef.__PVT__unnamedblk1__DOT__r[1U] = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[1U];
        vlSelfRef.__PVT__unnamedblk1__DOT__r[2U] = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[2U];
        vlSelfRef.__PVT__unnamedblk1__DOT__r[3U] = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[3U];
        vlSelfRef.__PVT__unnamedblk1__DOT__r[4U] = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[4U];
        vlSelfRef.__PVT__unnamedblk1__DOT__r[5U] = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[5U];
        vlSelfRef.__PVT__unnamedblk1__DOT__r[6U] = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[6U];
        vlSelfRef.__PVT__unnamedblk1__DOT__r[7U] = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[7U];
        vlSelfRef.__PVT__unnamedblk1__DOT__r[8U] = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[8U];
        vlSelfRef.__PVT__unnamedblk1__DOT__r[9U] = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[9U];
        vlSelfRef.__PVT__unnamedblk1__DOT__r[10U] = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[10U];
        vlSelfRef.__PVT__unnamedblk1__DOT__r[11U] = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[11U];
        vlSelfRef.__PVT__unnamedblk1__DOT__r[12U] = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[12U];
        vlSelfRef.__PVT__unnamedblk1__DOT__r[13U] = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[13U];
        vlSelfRef.__PVT__unnamedblk1__DOT__r[14U] = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[14U];
        vlSelfRef.__PVT__unnamedblk1__DOT__r[15U] = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[15U];
        vlSelfRef.__PVT__unnamedblk1__DOT__r[16U] = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[16U];
        vlSelfRef.__PVT__unnamedblk1__DOT__r[17U] = 
            (0x0000000fU & vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[17U]);
        VL_NULL_CHECK(vlSelfRef.__PVT__cg_reset_boot_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/reset_boot_cov.sv", 37)->__VnoInFunc_sample(vlSymsp, 
                                                                                (0x0000000000010000ULL 
                                                                                == 
                                                                                (((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__r[16U])) 
                                                                                << 0x00000021U) 
                                                                                | (((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__r[15U])) 
                                                                                << 1U) 
                                                                                | ((QData)((IData)(vlSelfRef.__PVT__unnamedblk1__DOT__r[14U])) 
                                                                                >> 0x0000001fU)))), 
                                                                                (3U 
                                                                                & (vlSelfRef.__PVT__unnamedblk1__DOT__r[0U] 
                                                                                >> 1U)), 
                                                                                (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U])) 
                                                                                << 0x0000003dU) 
                                                                                | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[85U])) 
                                                                                << 0x0000001dU) 
                                                                                | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[84U])) 
                                                                                >> 3U))), 
                                                                                (0x0000000000010040ULL 
                                                                                == 
                                                                                (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[84U])) 
                                                                                << 0x0000003dU) 
                                                                                | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[83U])) 
                                                                                << 0x0000001dU) 
                                                                                | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[82U])) 
                                                                                >> 3U)))));
    }
}
