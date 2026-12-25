// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_REG_BUS__A20_D20___nba_sequent__TOP__ariane_testharness__DOT__i_ariane_peripherals__DOT__reg_bus__0(Variane_testharness_REG_BUS__A20_D20* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+            Variane_testharness_REG_BUS__A20_D20___nba_sequent__TOP__ariane_testharness__DOT__i_ariane_peripherals__DOT__reg_bus__0\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.write = (1U & ((8U & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS))
                              ? ((~ ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS) 
                                     >> 2U)) & ((2U 
                                                 & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS))
                                                 ? (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS)
                                                 : 
                                                ((0U 
                                                  != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_w_buffer_i__DOT__i_axi_single_slice__DOT__i_fifo__DOT__impl__DOT__i_fifo_v3__DOT__status_cnt_q)) 
                                                 & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS))))
                              : ((4U & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS))
                                  ? (((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS) 
                                      >> 1U) & ((1U 
                                                 & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS))
                                                 ? 
                                                ((0U 
                                                  != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_w_buffer_i__DOT__i_axi_single_slice__DOT__i_fifo__DOT__impl__DOT__i_fifo_v3__DOT__status_cnt_q)) 
                                                 & (0U 
                                                    != 
                                                    (0x0000000fU 
                                                     & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_w_buffer_i__DOT__s_data_out[2U] 
                                                        >> 5U))))
                                                 : (IData)(
                                                           ((0x0000001eU 
                                                             == 
                                                             (0x0000001eU 
                                                              & vlSymsp->TOP.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_w_buffer_i__DOT__s_data_out[2U])) 
                                                            & ((0U 
                                                                != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_w_buffer_i__DOT__i_axi_single_slice__DOT__i_fifo__DOT__impl__DOT__i_fifo_v3__DOT__status_cnt_q)) 
                                                               & (0U 
                                                                  != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__AWLEN_Q)))))))
                                  : (IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_719))));
}
