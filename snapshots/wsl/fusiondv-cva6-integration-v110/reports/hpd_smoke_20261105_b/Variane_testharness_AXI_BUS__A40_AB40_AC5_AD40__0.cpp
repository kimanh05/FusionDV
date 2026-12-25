// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

extern const VlUnpacked<CData/*0:0*/, 16> Variane_testharness__ConstPool__TABLE_hc04e44a2_0;

void Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__master__BRA__9__KET____0(Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+          Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__master__BRA__9__KET____0\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[0U] 
        = vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[0U];
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[1U] 
        = vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[1U];
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[2U] 
        = vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[2U];
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[3U] 
        = vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[3U];
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[4U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
            << 8U) | ((0x00000080U & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2601 
                                      << 7U)) | (0x0000007fU 
                                                 & vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[4U])));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[5U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
            >> 0x00000018U) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                               << 8U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[6U] 
        = ((0xffffc000U & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[6U]) 
           | ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
               >> 0x00000018U) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[2U] 
                                  << 8U)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[6U] 
        = ((0xffff3fffU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[6U]) 
           | (((2U & ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__slv_w_readies) 
                      << 1U)) | (1U & vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2602)) 
              << 0x0000000eU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[6U] 
        = ((0xfffcffffU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[6U]) 
           | ((((~ (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
                & Variane_testharness__ConstPool__TABLE_hc04e44a2_0
                [vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_350]) 
               << 0x00000011U) | (0x00010000U & (((~ (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
                                                  << 0x00000010U) 
                                                 & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[6U] 
                                                    >> 2U)))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[6U] 
        = ((0x0003ffffU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[6U]) 
           | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[0U] 
              << 0x00000012U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[7U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[0U] 
            >> 0x0000000eU) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[1U] 
                               << 0x00000012U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[8U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[1U] 
            >> 0x0000000eU) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[2U] 
                               << 0x00000012U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[9U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[2U] 
            >> 0x0000000eU) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[3U] 
                               << 0x00000012U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[10U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[3U] 
            >> 0x0000000eU) | ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
                                << 0x0000001aU) | (
                                                   ((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1117) 
                                                    << 0x00000019U) 
                                                   | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[4U] 
                                                      << 0x00000012U))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[11U] 
        = (((0x0003ffffU & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
                            >> 6U)) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[4U] 
                                       >> 0x0000000eU)) 
           | ((0x03fc0000U & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
                              >> 6U)) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                                         << 0x0000001aU)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[12U] 
        = ((0x0003ffffU & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                           >> 6U)) | ((0x03fc0000U 
                                       & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                                          >> 6U)) | 
                                      (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[2U] 
                                       << 0x0000001aU)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[13U] 
        = ((0xfffffff0U & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[13U]) 
           | (((((~ (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
                 & Variane_testharness__ConstPool__TABLE_hc04e44a2_0
                 [vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_349]) 
                << 3U) | (4U & ((~ ((1U == (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_gpio_err_slv__DOT__i_r_fifo__DOT__status_cnt_q)) 
                                    | (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel))) 
                                << 2U))) | ((2U & ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__slv_w_readies) 
                                                   << 1U)) 
                                            | (1U & vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2603))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[13U] 
        = ((0x0000000fU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[13U]) 
           | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__2__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[0U] 
              << 4U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[14U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__2__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[0U] 
            >> 0x0000001cU) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__2__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[1U] 
                               << 4U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[15U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__2__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[1U] 
            >> 0x0000001cU) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__2__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[2U] 
                               << 4U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[16U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__2__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[2U] 
            >> 0x0000001cU) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__2__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[3U] 
                               << 4U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[17U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__2__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[3U] 
            >> 0x0000001cU) | (((0x00000080U & (vlSymsp->TOP__ariane_testharness__DOT__master__BRA__2__KET__.__VdfgRegularize_h6e95ff9d_0_2604 
                                                << 7U)) 
                                | vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__2__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[4U]) 
                               << 4U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[18U] 
        = (((0x00000080U & (vlSymsp->TOP__ariane_testharness__DOT__master__BRA__2__KET__.__VdfgRegularize_h6e95ff9d_0_2604 
                            << 7U)) | vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__2__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[4U]) 
           >> 0x0000001cU);
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[19U] 
        = (0x00002000U | (0xffffc000U & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[19U]));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[19U] 
        = ((0xfffc3fffU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[19U]) 
           | (0x0003c000U & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[19U] 
                             >> 5U)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[19U] 
        = ((0xffc3ffffU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[19U]) 
           | ((((((~ (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__2__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
                  & Variane_testharness__ConstPool__TABLE_hc04e44a2_0
                  [vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_343]) 
                 << 3U) | (4U & ((~ (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__2__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
                                 << 2U))) | ((2U & 
                                              ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__2__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__slv_w_readies) 
                                               << 1U)) 
                                             | (1U 
                                                & vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2605))) 
              << 0x00000012U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[19U] 
        = ((0x003fffffU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[19U]) 
           | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__3__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[0U] 
              << 0x00000016U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[20U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__3__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[0U] 
            >> 0x0000000aU) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__3__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[1U] 
                               << 0x00000016U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[21U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__3__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[1U] 
            >> 0x0000000aU) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__3__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[2U] 
                               << 0x00000016U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[22U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__3__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[2U] 
            >> 0x0000000aU) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__3__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[3U] 
                               << 0x00000016U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[23U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__3__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[3U] 
            >> 0x0000000aU) | (((0x00000080U & (vlSymsp->TOP__ariane_testharness__DOT__master__BRA__3__KET__.__VdfgRegularize_h6e95ff9d_0_2606 
                                                << 7U)) 
                                | vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__3__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[4U]) 
                               << 0x00000016U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[24U] 
        = (((0x00000080U & (vlSymsp->TOP__ariane_testharness__DOT__master__BRA__3__KET__.__VdfgRegularize_h6e95ff9d_0_2606 
                            << 7U)) | vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__3__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[4U]) 
           >> 0x0000000aU);
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[25U] = 0x80000000U;
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[26U] 
        = ((0xffffff00U & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[26U]) 
           | (((((~ (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__3__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
                 & Variane_testharness__ConstPool__TABLE_hc04e44a2_0
                 [vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_342]) 
                << 7U) | (0x00000040U & ((~ (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__3__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
                                         << 6U))) | 
              ((0x00000020U & ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__3__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__slv_w_readies) 
                               << 5U)) | ((0x00000010U 
                                           & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2607 
                                              << 4U)) 
                                          | (0x0000000fU 
                                             & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[26U] 
                                                >> 7U))))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[26U] 
        = ((0x000000ffU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[26U]) 
           | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[0U] 
              << 8U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[27U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[0U] 
            >> 0x00000018U) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[1U] 
                               << 8U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[28U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[1U] 
            >> 0x00000018U) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[2U] 
                               << 8U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[29U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[2U] 
            >> 0x00000018U) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[3U] 
                               << 8U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[30U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[3U] 
            >> 0x00000018U) | ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
                                << 0x00000010U) | (
                                                   ((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3425) 
                                                    << 0x0000000fU) 
                                                   | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[4U] 
                                                      << 8U))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[31U] 
        = (((0x000000ffU & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
                            >> 0x00000010U)) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[4U] 
                                                >> 0x00000018U)) 
           | ((0x0000ff00U & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
                              >> 0x00000010U)) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                                                  << 0x00000010U)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[32U] 
        = ((0xffc00000U & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[32U]) 
           | ((0x000000ffU & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                              >> 0x00000010U)) | ((0x0000ff00U 
                                                   & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                                                      >> 0x00000010U)) 
                                                  | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[2U] 
                                                     << 0x00000010U))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[32U] 
        = ((0xfc3fffffU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[32U]) 
           | ((((((~ (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
                  & Variane_testharness__ConstPool__TABLE_hc04e44a2_0
                  [vlSymsp->TOP__ariane_testharness__DOT__master__BRA__4__KET__.__VdfgRegularize_h6e95ff9d_0_341]) 
                 << 3U) | (4U & ((~ ((2U == (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane_peripherals__DOT__gen_timer__DOT__i_axi2apb_64_32_timer__DOT__slave_ar_buffer_i__DOT__i_axi_single_slice__DOT__i_fifo__DOT__impl__DOT__i_fifo_v3__DOT__status_cnt_q)) 
                                     | (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel))) 
                                 << 2U))) | ((2U & 
                                              ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__slv_w_readies) 
                                               << 1U)) 
                                             | (IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3427))) 
              << 0x00000016U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[32U] 
        = ((0x03ffffffU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[32U]) 
           | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[0U] 
              << 0x0000001aU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[33U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[0U] 
            >> 6U) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[1U] 
                      << 0x0000001aU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[34U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[1U] 
            >> 6U) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[2U] 
                      << 0x0000001aU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[35U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[2U] 
            >> 6U) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[3U] 
                      << 0x0000001aU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[36U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[3U] 
            >> 6U) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[4U] 
                      << 0x0000001aU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[37U] 
        = (((0x03fffffcU & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
                            << 2U)) | ((0x03fffffeU 
                                        & ((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3429) 
                                           << 1U)) 
                                       | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[4U] 
                                          >> 6U))) 
           | (0xfc000000U & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
                             << 2U)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[38U] 
        = (((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
             >> 0x0000001eU) | (0x03fffffcU & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                                               << 2U))) 
           | (0xfc000000U & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                             << 2U)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[39U] 
        = ((0xffffff00U & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[39U]) 
           | ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
               >> 0x0000001eU) | (0x03fffffcU & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[2U] 
                                                 << 2U))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[39U] 
        = ((0xfffff0ffU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[39U]) 
           | ((((((~ (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
                  & Variane_testharness__ConstPool__TABLE_hc04e44a2_0
                  [vlSymsp->TOP__ariane_testharness__DOT__master__BRA__5__KET__.__VdfgRegularize_h6e95ff9d_0_340]) 
                 << 3U) | (4U & ((~ ((2U == (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_uart__DOT__slave_ar_buffer_i__DOT__i_axi_single_slice__DOT__i_fifo__DOT__impl__DOT__i_fifo_v3__DOT__status_cnt_q)) 
                                     | (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel))) 
                                 << 2U))) | ((2U & 
                                              ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__slv_w_readies) 
                                               << 1U)) 
                                             | (IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3431))) 
              << 8U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[39U] 
        = ((0x00000fffU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[39U]) 
           | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[0U] 
              << 0x0000000cU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[40U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[0U] 
            >> 0x00000014U) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[1U] 
                               << 0x0000000cU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[41U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[1U] 
            >> 0x00000014U) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[2U] 
                               << 0x0000000cU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[42U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[2U] 
            >> 0x00000014U) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[3U] 
                               << 0x0000000cU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[43U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[3U] 
            >> 0x00000014U) | ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
                                << 0x00000014U) | (
                                                   ((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3433) 
                                                    << 0x00000013U) 
                                                   | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[4U] 
                                                      << 0x0000000cU))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[44U] 
        = (((0x00000fffU & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
                            >> 0x0000000cU)) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[4U] 
                                                >> 0x00000014U)) 
           | ((0x000ff000U & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
                              >> 0x0000000cU)) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                                                  << 0x00000014U)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[45U] 
        = ((0xfc000000U & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[45U]) 
           | ((0x00000fffU & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                              >> 0x0000000cU)) | ((0x000ff000U 
                                                   & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                                                      >> 0x0000000cU)) 
                                                  | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[2U] 
                                                     << 0x00000014U))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[45U] 
        = ((0xc3ffffffU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[45U]) 
           | ((((((~ (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
                  & Variane_testharness__ConstPool__TABLE_hc04e44a2_0
                  [vlSymsp->TOP__ariane_testharness__DOT__master__BRA__6__KET__.__VdfgRegularize_h6e95ff9d_0_339]) 
                 << 3U) | (4U & ((~ ((2U == (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_ar_buffer_i__DOT__i_axi_single_slice__DOT__i_fifo__DOT__impl__DOT__i_fifo_v3__DOT__status_cnt_q)) 
                                     | (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel))) 
                                 << 2U))) | ((2U & 
                                              ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__slv_w_readies) 
                                               << 1U)) 
                                             | (IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3435))) 
              << 0x0000001aU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[45U] 
        = ((0x3fffffffU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[45U]) 
           | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[0U] 
              << 0x0000001eU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[46U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[0U] 
            >> 2U) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[1U] 
                      << 0x0000001eU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[47U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[1U] 
            >> 2U) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[2U] 
                      << 0x0000001eU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[48U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[2U] 
            >> 2U) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[3U] 
                      << 0x0000001eU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[49U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[3U] 
            >> 2U) | (((0x00000080U & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2608 
                                       << 7U)) | vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[4U]) 
                      << 0x0000001eU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[50U] 
        = (((0x3fffffc0U & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
                            << 6U)) | (((0x00000080U 
                                         & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2608 
                                            << 7U)) 
                                        | vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[4U]) 
                                       >> 2U)) | (0xc0000000U 
                                                  & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
                                                     << 6U)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[51U] 
        = (((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
             >> 0x0000001aU) | (0x3fffffc0U & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                                               << 6U))) 
           | (0xc0000000U & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                             << 6U)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[52U] 
        = ((0xfffff000U & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[52U]) 
           | ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
               >> 0x0000001aU) | (0x3fffffc0U & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[2U] 
                                                 << 6U))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[52U] 
        = ((0xffff0fffU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[52U]) 
           | ((((((~ (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
                  & Variane_testharness__ConstPool__TABLE_hc04e44a2_0
                  [vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_348]) 
                 << 3U) | (4U & (((~ (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
                                  << 2U) & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[52U] 
                                            >> 0x0000001cU)))) 
               | ((2U & ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__slv_w_readies) 
                         << 1U)) | (1U & vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2609))) 
              << 0x0000000cU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[52U] 
        = ((0x0000ffffU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[52U]) 
           | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[53U] 
              << 0x00000010U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[53U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[53U] 
            >> 0x00000010U) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[54U] 
                               << 0x00000010U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[54U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[54U] 
            >> 0x00000010U) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[55U] 
                               << 0x00000010U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[55U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[55U] 
            >> 0x00000010U) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[56U] 
                               << 0x00000010U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[56U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[56U] 
            >> 0x00000010U) | ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__8__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
                                << 0x00000018U) | (
                                                   ((IData)(vlSymsp->TOP__ariane_testharness__DOT__master__BRA__8__KET__.__VdfgRegularize_h6e95ff9d_0_2637) 
                                                    << 0x00000017U) 
                                                   | (0x007f0000U 
                                                      & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[57U] 
                                                         << 0x00000010U)))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[57U] 
        = ((0x0000ffffU & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__8__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
                           >> 8U)) | ((0x00ff0000U 
                                       & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__8__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
                                          >> 8U)) | 
                                      (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__8__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                                       << 0x00000018U)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[58U] 
        = ((0xc0000000U & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[58U]) 
           | ((0x0000ffffU & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__8__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                              >> 8U)) | ((0x00ff0000U 
                                          & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__8__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                                             >> 8U)) 
                                         | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__8__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[2U] 
                                            << 0x00000018U))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[58U] 
        = ((0x3fffffffU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[58U]) 
           | (((2U & ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__8__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__slv_w_readies) 
                      << 1U)) | (IData)(vlSymsp->TOP__ariane_testharness__DOT__master__BRA__8__KET__.__VdfgRegularize_h6e95ff9d_0_2639)) 
              << 0x0000001eU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[59U] 
        = ((0xfffffffcU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[59U]) 
           | ((((~ (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__8__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
                & Variane_testharness__ConstPool__TABLE_hc04e44a2_0
                [vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_347]) 
               << 1U) | (1U & ((~ (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__8__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
                               & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[59U] 
                                  >> 0x00000012U)))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[59U] 
        = ((3U & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[59U]) 
           | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[0U] 
              << 2U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[60U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[0U] 
            >> 0x0000001eU) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[1U] 
                               << 2U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[61U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[1U] 
            >> 0x0000001eU) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[2U] 
                               << 2U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[62U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[2U] 
            >> 0x0000001eU) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[3U] 
                               << 2U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[63U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[3U] 
            >> 0x0000001eU) | ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
                                << 0x0000000aU) | (
                                                   ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2627) 
                                                    << 9U) 
                                                   | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[4U] 
                                                      << 2U))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[64U] 
        = (((3U & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
                   >> 0x00000016U)) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[4U] 
                                       >> 0x0000001eU)) 
           | ((0x000003fcU & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
                              >> 0x00000016U)) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                                                  << 0x0000000aU)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[65U] 
        = ((0xffff0000U & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[65U]) 
           | ((3U & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                     >> 0x00000016U)) | ((0x000003fcU 
                                          & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                                             >> 0x00000016U)) 
                                         | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[2U] 
                                            << 0x0000000aU))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[65U] 
        = ((0xfff8ffffU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[65U]) 
           | (((4U & (((~ (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
                       << 2U) & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[66U] 
                                 >> 4U))) | ((2U & 
                                              ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__slv_w_readies) 
                                               << 1U)) 
                                             | (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2629))) 
              << 0x00000010U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[65U] 
        = ((0x0007ffffU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[65U]) 
           | (((~ (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
               & Variane_testharness__ConstPool__TABLE_hc04e44a2_0
               [vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_346]) 
              << 0x00000013U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[66U] 
        = (((~ (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
            & Variane_testharness__ConstPool__TABLE_hc04e44a2_0
            [vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_346]) 
           >> 0x0000000dU);
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[67U] 
        = (0xfff00000U & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[67U]);
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[67U] 
        = ((0x000fffffU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[67U]) 
           | (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1127[0U] 
              << 0x00000014U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[68U] 
        = ((vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1127[0U] 
            >> 0x0000000cU) | (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1127[1U] 
                               << 0x00000014U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[69U] 
        = ((vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1127[1U] 
            >> 0x0000000cU) | (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1127[2U] 
                               << 0x00000014U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[70U] 
        = (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1127[2U] 
           >> 0x0000000cU);
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[71U] 
        = ((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1361) 
           << 0x0000001cU);
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[72U] 
        = ((0x00000030U & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[72U]) 
           | (0x0000003fU & ((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1361) 
                             >> 4U)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[72U] 
        = ((0x0000000fU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1348[72U]) 
           | (0x0000003fU & (((IData)(((0U == (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__genblk1__DOT__i_atop_filter__DOT__w_state_q)) 
                                       & ((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_228) 
                                          | ((4U != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q)) 
                                             & (IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2726))))) 
                              << 5U) | ((4U != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q)) 
                                        << 4U))));
}

void Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__master__BRA__9__KET____1(Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+          Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__master__BRA__9__KET____1\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2051 = (
                                                   (0x20000000U 
                                                    & vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[137U])
                                                    ? 1U
                                                    : (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_dm_axi2mem__DOT__cnt_q));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2058 = (
                                                   (0x01000000U 
                                                    & vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[132U])
                                                    ? 
                                                   ((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2623)
                                                     ? vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_334
                                                     : 
                                                    ((2U 
                                                      == 
                                                      (3U 
                                                       & vlSymsp->TOP.ariane_testharness__DOT__i_dm_axi2mem__DOT__ax_req_q[0U]))
                                                      ? vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2056
                                                      : vlSymsp->TOP.ariane_testharness__DOT__i_dm_axi2mem__DOT__req_addr_q))
                                                    : vlSymsp->TOP.ariane_testharness__DOT__i_dm_axi2mem__DOT__req_addr_q);
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2630 = (1U 
                                                   & ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[137U] 
                                                       >> 0x0000001dU) 
                                                      & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[142U] 
                                                         >> 7U)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1138 = (
                                                   (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[137U] 
                                                    >> 0x0000001dU) 
                                                   & (2U 
                                                      == (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_dm_axi2mem__DOT__state_q)));
}

void Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__master__BRA__9__KET____2(Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+          Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__master__BRA__9__KET____2\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[0U] 
        = vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[0U];
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[1U] 
        = vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[1U];
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[2U] 
        = vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[2U];
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[3U] 
        = vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[3U];
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[4U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
            << 8U) | ((0x00000080U & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2601 
                                      << 6U)) | (0x0000007fU 
                                                 & vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[4U])));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[5U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
            >> 0x00000018U) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                               << 8U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[6U] 
        = ((0xffffc000U & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[6U]) 
           | ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
               >> 0x00000018U) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[2U] 
                                  << 8U)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[6U] 
        = ((0xffff3fffU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[6U]) 
           | (((2U & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__slv_w_readies)) 
               | (1U & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2602 
                        >> 1U))) << 0x0000000eU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[6U] 
        = ((0xfffcffffU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[6U]) 
           | (((Variane_testharness__ConstPool__TABLE_hc04e44a2_0
                [vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_350] 
                & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
               << 0x00000011U) | (0x3fff0000U & (((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel) 
                                                  << 0x00000010U) 
                                                 & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[6U] 
                                                    >> 2U)))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[6U] 
        = ((0x0003ffffU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[6U]) 
           | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[0U] 
              << 0x00000012U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[7U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[0U] 
            >> 0x0000000eU) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[1U] 
                               << 0x00000012U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[8U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[1U] 
            >> 0x0000000eU) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[2U] 
                               << 0x00000012U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[9U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[2U] 
            >> 0x0000000eU) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[3U] 
                               << 0x00000012U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[10U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[3U] 
            >> 0x0000000eU) | ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
                                << 0x0000001aU) | (
                                                   ((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1118) 
                                                    << 0x00000019U) 
                                                   | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[4U] 
                                                      << 0x00000012U))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[11U] 
        = (((0x0003ffffU & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
                            >> 6U)) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[4U] 
                                       >> 0x0000000eU)) 
           | ((0x03fc0000U & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
                              >> 6U)) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                                         << 0x0000001aU)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[12U] 
        = ((0x0003ffffU & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                           >> 6U)) | ((0x03fc0000U 
                                       & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                                          >> 6U)) | 
                                      (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[2U] 
                                       << 0x0000001aU)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[13U] 
        = ((0xfffffff0U & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[13U]) 
           | ((((Variane_testharness__ConstPool__TABLE_hc04e44a2_0
                 [vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_349] 
                 & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
                << 3U) | (((1U != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_gpio_err_slv__DOT__i_r_fifo__DOT__status_cnt_q)) 
                           & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
                          << 2U)) | ((2U & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__slv_w_readies)) 
                                     | (1U & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2603 
                                              >> 1U)))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[13U] 
        = ((0x0000000fU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[13U]) 
           | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__2__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[0U] 
              << 4U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[14U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__2__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[0U] 
            >> 0x0000001cU) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__2__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[1U] 
                               << 4U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[15U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__2__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[1U] 
            >> 0x0000001cU) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__2__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[2U] 
                               << 4U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[16U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__2__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[2U] 
            >> 0x0000001cU) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__2__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[3U] 
                               << 4U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[17U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__2__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[3U] 
            >> 0x0000001cU) | (((0x00000080U & (vlSymsp->TOP__ariane_testharness__DOT__master__BRA__2__KET__.__VdfgRegularize_h6e95ff9d_0_2604 
                                                << 6U)) 
                                | vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__2__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[4U]) 
                               << 4U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[18U] 
        = (((0x00000080U & (vlSymsp->TOP__ariane_testharness__DOT__master__BRA__2__KET__.__VdfgRegularize_h6e95ff9d_0_2604 
                            << 6U)) | vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__2__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[4U]) 
           >> 0x0000001cU);
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[19U] 
        = (0x00002000U | (0xffffc000U & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[19U]));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[19U] 
        = ((0xfffc3fffU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[19U]) 
           | (0x0003c000U & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[19U] 
                             >> 5U)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[19U] 
        = ((0xffc3ffffU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[19U]) 
           | (((((Variane_testharness__ConstPool__TABLE_hc04e44a2_0
                  [vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_343] 
                  & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__2__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
                 << 3U) | ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__2__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel) 
                           << 2U)) | ((2U & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__2__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__slv_w_readies)) 
                                      | (1U & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2605 
                                               >> 1U)))) 
              << 0x00000012U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[19U] 
        = ((0x003fffffU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[19U]) 
           | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__3__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[0U] 
              << 0x00000016U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[20U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__3__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[0U] 
            >> 0x0000000aU) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__3__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[1U] 
                               << 0x00000016U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[21U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__3__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[1U] 
            >> 0x0000000aU) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__3__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[2U] 
                               << 0x00000016U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[22U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__3__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[2U] 
            >> 0x0000000aU) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__3__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[3U] 
                               << 0x00000016U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[23U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__3__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[3U] 
            >> 0x0000000aU) | (((0x00000080U & (vlSymsp->TOP__ariane_testharness__DOT__master__BRA__3__KET__.__VdfgRegularize_h6e95ff9d_0_2606 
                                                << 6U)) 
                                | vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__3__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[4U]) 
                               << 0x00000016U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[24U] 
        = (((0x00000080U & (vlSymsp->TOP__ariane_testharness__DOT__master__BRA__3__KET__.__VdfgRegularize_h6e95ff9d_0_2606 
                            << 6U)) | vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__3__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[4U]) 
           >> 0x0000000aU);
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[25U] = 0x80000000U;
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[26U] 
        = ((0xffffff00U & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[26U]) 
           | ((((Variane_testharness__ConstPool__TABLE_hc04e44a2_0
                 [vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_342] 
                 & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__3__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
                << 7U) | ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__3__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel) 
                          << 6U)) | ((0x00000020U & 
                                      ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__3__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__slv_w_readies) 
                                       << 4U)) | ((0x00000010U 
                                                   & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2607 
                                                      << 3U)) 
                                                  | (0x0000000fU 
                                                     & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[26U] 
                                                        >> 7U))))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[26U] 
        = ((0x000000ffU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[26U]) 
           | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[0U] 
              << 8U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[27U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[0U] 
            >> 0x00000018U) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[1U] 
                               << 8U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[28U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[1U] 
            >> 0x00000018U) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[2U] 
                               << 8U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[29U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[2U] 
            >> 0x00000018U) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[3U] 
                               << 8U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[30U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[3U] 
            >> 0x00000018U) | ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
                                << 0x00000010U) | (
                                                   ((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3424) 
                                                    << 0x0000000fU) 
                                                   | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[4U] 
                                                      << 8U))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[31U] 
        = (((0x000000ffU & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
                            >> 0x00000010U)) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[4U] 
                                                >> 0x00000018U)) 
           | ((0x0000ff00U & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
                              >> 0x00000010U)) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                                                  << 0x00000010U)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[32U] 
        = ((0xffc00000U & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[32U]) 
           | ((0x000000ffU & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                              >> 0x00000010U)) | ((0x0000ff00U 
                                                   & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                                                      >> 0x00000010U)) 
                                                  | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[2U] 
                                                     << 0x00000010U))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[32U] 
        = ((0xfc3fffffU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[32U]) 
           | (((((Variane_testharness__ConstPool__TABLE_hc04e44a2_0
                  [vlSymsp->TOP__ariane_testharness__DOT__master__BRA__4__KET__.__VdfgRegularize_h6e95ff9d_0_341] 
                  & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
                 << 3U) | (((2U != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane_peripherals__DOT__gen_timer__DOT__i_axi2apb_64_32_timer__DOT__slave_ar_buffer_i__DOT__i_axi_single_slice__DOT__i_fifo__DOT__impl__DOT__i_fifo_v3__DOT__status_cnt_q)) 
                            & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
                           << 2U)) | ((2U & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__slv_w_readies)) 
                                      | (IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3426))) 
              << 0x00000016U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[32U] 
        = ((0x03ffffffU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[32U]) 
           | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[0U] 
              << 0x0000001aU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[33U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[0U] 
            >> 6U) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[1U] 
                      << 0x0000001aU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[34U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[1U] 
            >> 6U) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[2U] 
                      << 0x0000001aU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[35U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[2U] 
            >> 6U) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[3U] 
                      << 0x0000001aU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[36U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[3U] 
            >> 6U) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[4U] 
                      << 0x0000001aU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[37U] 
        = (((0x03fffffcU & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
                            << 2U)) | ((0x03fffffeU 
                                        & ((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3428) 
                                           << 1U)) 
                                       | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[4U] 
                                          >> 6U))) 
           | (0xfc000000U & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
                             << 2U)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[38U] 
        = (((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
             >> 0x0000001eU) | (0x03fffffcU & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                                               << 2U))) 
           | (0xfc000000U & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                             << 2U)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[39U] 
        = ((0xffffff00U & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[39U]) 
           | ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
               >> 0x0000001eU) | (0x03fffffcU & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[2U] 
                                                 << 2U))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[39U] 
        = ((0xfffff0ffU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[39U]) 
           | (((((Variane_testharness__ConstPool__TABLE_hc04e44a2_0
                  [vlSymsp->TOP__ariane_testharness__DOT__master__BRA__5__KET__.__VdfgRegularize_h6e95ff9d_0_340] 
                  & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
                 << 3U) | (((2U != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_uart__DOT__slave_ar_buffer_i__DOT__i_axi_single_slice__DOT__i_fifo__DOT__impl__DOT__i_fifo_v3__DOT__status_cnt_q)) 
                            & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
                           << 2U)) | ((2U & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__slv_w_readies)) 
                                      | (IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3430))) 
              << 8U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[39U] 
        = ((0x00000fffU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[39U]) 
           | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[0U] 
              << 0x0000000cU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[40U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[0U] 
            >> 0x00000014U) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[1U] 
                               << 0x0000000cU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[41U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[1U] 
            >> 0x00000014U) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[2U] 
                               << 0x0000000cU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[42U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[2U] 
            >> 0x00000014U) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[3U] 
                               << 0x0000000cU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[43U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[3U] 
            >> 0x00000014U) | ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
                                << 0x00000014U) | (
                                                   ((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3432) 
                                                    << 0x00000013U) 
                                                   | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[4U] 
                                                      << 0x0000000cU))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[44U] 
        = (((0x00000fffU & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
                            >> 0x0000000cU)) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[4U] 
                                                >> 0x00000014U)) 
           | ((0x000ff000U & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
                              >> 0x0000000cU)) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                                                  << 0x00000014U)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[45U] 
        = ((0xfc000000U & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[45U]) 
           | ((0x00000fffU & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                              >> 0x0000000cU)) | ((0x000ff000U 
                                                   & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                                                      >> 0x0000000cU)) 
                                                  | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[2U] 
                                                     << 0x00000014U))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[45U] 
        = ((0xc3ffffffU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[45U]) 
           | (((((Variane_testharness__ConstPool__TABLE_hc04e44a2_0
                  [vlSymsp->TOP__ariane_testharness__DOT__master__BRA__6__KET__.__VdfgRegularize_h6e95ff9d_0_339] 
                  & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
                 << 3U) | (((2U != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_ar_buffer_i__DOT__i_axi_single_slice__DOT__i_fifo__DOT__impl__DOT__i_fifo_v3__DOT__status_cnt_q)) 
                            & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
                           << 2U)) | ((2U & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__slv_w_readies)) 
                                      | (IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3434))) 
              << 0x0000001aU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[45U] 
        = ((0x3fffffffU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[45U]) 
           | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[0U] 
              << 0x0000001eU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[46U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[0U] 
            >> 2U) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[1U] 
                      << 0x0000001eU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[47U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[1U] 
            >> 2U) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[2U] 
                      << 0x0000001eU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[48U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[2U] 
            >> 2U) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[3U] 
                      << 0x0000001eU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[49U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[3U] 
            >> 2U) | (((0x00000080U & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2608 
                                       << 6U)) | vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[4U]) 
                      << 0x0000001eU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[50U] 
        = (((0x3fffffc0U & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
                            << 6U)) | (((0x00000080U 
                                         & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2608 
                                            << 6U)) 
                                        | vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[4U]) 
                                       >> 2U)) | (0xc0000000U 
                                                  & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
                                                     << 6U)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[51U] 
        = (((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
             >> 0x0000001aU) | (0x3fffffc0U & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                                               << 6U))) 
           | (0xc0000000U & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                             << 6U)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[52U] 
        = ((0xfffff000U & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[52U]) 
           | ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
               >> 0x0000001aU) | (0x3fffffc0U & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[2U] 
                                                 << 6U))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[52U] 
        = ((0xffff0fffU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[52U]) 
           | (((((Variane_testharness__ConstPool__TABLE_hc04e44a2_0
                  [vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_348] 
                  & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
                 << 3U) | (0x0000000cU & (((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel) 
                                           << 2U) & 
                                          (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[52U] 
                                           >> 0x0000001cU)))) 
               | ((2U & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__slv_w_readies)) 
                  | (1U & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2609 
                           >> 1U)))) << 0x0000000cU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[52U] 
        = ((0x0000ffffU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[52U]) 
           | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[53U] 
              << 0x00000010U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[53U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[53U] 
            >> 0x00000010U) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[54U] 
                               << 0x00000010U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[54U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[54U] 
            >> 0x00000010U) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[55U] 
                               << 0x00000010U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[55U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[55U] 
            >> 0x00000010U) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[56U] 
                               << 0x00000010U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[56U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[56U] 
            >> 0x00000010U) | ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__8__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
                                << 0x00000018U) | (
                                                   ((IData)(vlSymsp->TOP__ariane_testharness__DOT__master__BRA__8__KET__.__VdfgRegularize_h6e95ff9d_0_2636) 
                                                    << 0x00000017U) 
                                                   | (0x007f0000U 
                                                      & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[57U] 
                                                         << 0x00000010U)))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[57U] 
        = ((0x0000ffffU & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__8__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
                           >> 8U)) | ((0x00ff0000U 
                                       & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__8__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
                                          >> 8U)) | 
                                      (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__8__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                                       << 0x00000018U)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[58U] 
        = ((0xc0000000U & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[58U]) 
           | ((0x0000ffffU & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__8__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                              >> 8U)) | ((0x00ff0000U 
                                          & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__8__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                                             >> 8U)) 
                                         | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__8__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[2U] 
                                            << 0x00000018U))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[58U] 
        = ((0x3fffffffU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[58U]) 
           | (((2U & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__8__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__slv_w_readies)) 
               | (IData)(vlSymsp->TOP__ariane_testharness__DOT__master__BRA__8__KET__.__VdfgRegularize_h6e95ff9d_0_2638)) 
              << 0x0000001eU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[59U] 
        = ((0xfffffffcU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[59U]) 
           | (((Variane_testharness__ConstPool__TABLE_hc04e44a2_0
                [vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_347] 
                & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__8__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
               << 1U) | ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__8__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel) 
                         & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[59U] 
                            >> 0x00000012U))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[59U] 
        = ((3U & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[59U]) 
           | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[0U] 
              << 2U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[60U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[0U] 
            >> 0x0000001eU) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[1U] 
                               << 2U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[61U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[1U] 
            >> 0x0000001eU) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[2U] 
                               << 2U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[62U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[2U] 
            >> 0x0000001eU) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[3U] 
                               << 2U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[63U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[3U] 
            >> 0x0000001eU) | ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
                                << 0x0000000aU) | (
                                                   ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2626) 
                                                    << 9U) 
                                                   | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[4U] 
                                                      << 2U))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[64U] 
        = (((3U & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
                   >> 0x00000016U)) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_r_chans_o[4U] 
                                       >> 0x0000001eU)) 
           | ((0x000003fcU & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U] 
                              >> 0x00000016U)) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                                                  << 0x0000000aU)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[65U] 
        = ((0xffff0000U & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[65U]) 
           | ((3U & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                     >> 0x00000016U)) | ((0x000003fcU 
                                          & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U] 
                                             >> 0x00000016U)) 
                                         | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[2U] 
                                            << 0x0000000aU))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[65U] 
        = ((0xfff8ffffU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[65U]) 
           | (((0x0ffffffcU & (((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel) 
                                << 2U) & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[66U] 
                                          >> 4U))) 
               | ((2U & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__slv_w_readies)) 
                  | (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2628))) 
              << 0x00000010U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[65U] 
        = ((0x0007ffffU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[65U]) 
           | ((vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2600[0U] 
               << 0x00000014U) | ((Variane_testharness__ConstPool__TABLE_hc04e44a2_0
                                   [vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_346] 
                                   & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
                                  << 0x00000013U)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[66U] 
        = (((0x0007ffffU & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2600[0U] 
                            >> 0x0000000cU)) | ((Variane_testharness__ConstPool__TABLE_hc04e44a2_0
                                                 [vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_346] 
                                                 & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
                                                >> 0x0000000dU)) 
           | ((0x00080000U & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2600[0U] 
                              >> 0x0000000cU)) | (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2600[1U] 
                                                  << 0x00000014U)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[67U] 
        = ((0x0007ffffU & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2600[1U] 
                           >> 0x0000000cU)) | ((0x00080000U 
                                                & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2600[1U] 
                                                   >> 0x0000000cU)) 
                                               | (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2600[2U] 
                                                  << 0x00000014U)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[68U] 
        = ((0x0007ffffU & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2600[2U] 
                           >> 0x0000000cU)) | ((0x00080000U 
                                                & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2600[2U] 
                                                   >> 0x0000000cU)) 
                                               | (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2600[3U] 
                                                  << 0x00000014U)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[69U] 
        = ((0xf0000000U & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[69U]) 
           | ((0x0007ffffU & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2600[3U] 
                              >> 0x0000000cU)) | ((0x00080000U 
                                                   & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2600[3U] 
                                                      >> 0x0000000cU)) 
                                                  | (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2600[4U] 
                                                     << 0x00000014U))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[69U] 
        = ((0x0fffffffU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[69U]) 
           | (0xf0000000U & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT____Vcellout__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__slv_resp_o[4U] 
                             << 0x00000014U)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[70U] 
        = (((0x0ff00000U & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT____Vcellout__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__slv_resp_o[5U] 
                            << 0x00000014U)) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT____Vcellout__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__slv_resp_o[4U] 
                                                >> 0x0000000cU)) 
           | (0xf0000000U & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT____Vcellout__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__slv_resp_o[5U] 
                             << 0x00000014U)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[71U] 
        = (((0x0ff00000U & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT____Vcellout__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__slv_resp_o[6U] 
                            << 0x00000014U)) | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT____Vcellout__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__slv_resp_o[5U] 
                                                >> 0x0000000cU)) 
           | (((0x00000200U & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT____Vcellout__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__slv_resp_o[6U] 
                               >> 8U)) | (((4U != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q)) 
                                           << 8U) | 
                                          (0x000000ffU 
                                           & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT____Vcellout__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__slv_resp_o[6U] 
                                              >> 8U)))) 
              << 0x0000001cU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3436[72U] 
        = (0x0000003fU & (((0x00000200U & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT____Vcellout__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__slv_resp_o[6U] 
                                           >> 8U)) 
                           | (((4U != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q)) 
                               << 8U) | (0x000000ffU 
                                         & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT____Vcellout__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__slv_resp_o[6U] 
                                            >> 8U)))) 
                          >> 4U));
}

void Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___nba_sequent__TOP__ariane_testharness__DOT__master__BRA__9__KET____0(Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+          Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___nba_sequent__TOP__ariane_testharness__DOT__master__BRA__9__KET____0\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.b_valid = ((0U != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_dm_axi2mem__DOT__state_q)) 
                         & ((4U != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_dm_axi2mem__DOT__state_q)) 
                            & ((1U != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_dm_axi2mem__DOT__state_q)) 
                               & ((2U != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_dm_axi2mem__DOT__state_q)) 
                                  & (3U == (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_dm_axi2mem__DOT__state_q))))));
    vlSelfRef.r_valid = ((0U != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_dm_axi2mem__DOT__state_q)) 
                         & ((4U != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_dm_axi2mem__DOT__state_q)) 
                            & (1U == (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_dm_axi2mem__DOT__state_q))));
    vlSelfRef.b_id = (0x0000001fU & (((vlSymsp->TOP.ariane_testharness__DOT__i_dm_axi2mem__DOT__ax_req_q[2U] 
                                       << 0x00000013U) 
                                      | (vlSymsp->TOP.ariane_testharness__DOT__i_dm_axi2mem__DOT__ax_req_q[2U] 
                                         >> 0x0000000dU)) 
                                     & (- (IData)((IData)(vlSelfRef.b_valid)))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2626 = ((IData)(vlSelfRef.r_valid) 
                                                   & (((IData)(1U) 
                                                       << 
                                                       (1U 
                                                        & (vlSymsp->TOP.ariane_testharness__DOT__i_dm_axi2mem__DOT__ax_req_q[2U] 
                                                           >> 0x00000011U))) 
                                                      >> 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2627 = (
                                                   ((IData)(1U) 
                                                    << 
                                                    (1U 
                                                     & (vlSymsp->TOP.ariane_testharness__DOT__i_dm_axi2mem__DOT__ax_req_q[2U] 
                                                        >> 0x00000011U))) 
                                                   & (IData)(vlSelfRef.r_valid));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2628 = ((IData)(vlSelfRef.b_valid) 
                                                   & (((IData)(1U) 
                                                       << 
                                                       (1U 
                                                        & ((IData)(vlSelfRef.b_id) 
                                                           >> 4U))) 
                                                      >> 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2629 = (
                                                   ((IData)(1U) 
                                                    << 
                                                    (1U 
                                                     & ((IData)(vlSelfRef.b_id) 
                                                        >> 4U))) 
                                                   & (IData)(vlSelfRef.b_valid));
}

void Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___nba_comb__TOP__ariane_testharness__DOT__master__BRA__9__KET____0(Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+          Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___nba_comb__TOP__ariane_testharness__DOT__master__BRA__9__KET____0\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2110 = (
                                                   (4U 
                                                    & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1131[2U] 
                                                       >> 5U)) 
                                                   | (((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2626) 
                                                       << 1U) 
                                                      | (IData)(vlSymsp->TOP__ariane_testharness__DOT__master__BRA__8__KET__.__VdfgRegularize_h6e95ff9d_0_2636)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2114 = (
                                                   (4U 
                                                    & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1127[2U] 
                                                       >> 5U)) 
                                                   | (((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2627) 
                                                       << 1U) 
                                                      | (IData)(vlSymsp->TOP__ariane_testharness__DOT__master__BRA__8__KET__.__VdfgRegularize_h6e95ff9d_0_2637)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2112 = (
                                                   ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2628) 
                                                    << 1U) 
                                                   | (IData)(vlSymsp->TOP__ariane_testharness__DOT__master__BRA__8__KET__.__VdfgRegularize_h6e95ff9d_0_2638));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2116 = (
                                                   ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2629) 
                                                    << 1U) 
                                                   | (IData)(vlSymsp->TOP__ariane_testharness__DOT__master__BRA__8__KET__.__VdfgRegularize_h6e95ff9d_0_2639));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_344 = (7U 
                                                  & ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__lock_q)
                                                      ? 
                                                     ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__req_q) 
                                                      >> 8U)
                                                      : (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2110)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_345 = (7U 
                                                  & ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__lock_q)
                                                      ? 
                                                     ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__req_q) 
                                                      >> 8U)
                                                      : (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2114)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1024 = (3U 
                                                   & ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__lock_q)
                                                       ? 
                                                      ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__req_q) 
                                                       >> 8U)
                                                       : (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2112)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1025 = (3U 
                                                   & ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__lock_q)
                                                       ? 
                                                      ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__req_q) 
                                                       >> 8U)
                                                       : (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2116)));
}

void Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__master__BRA__8__KET____0(Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+          Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__master__BRA__8__KET____0\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2043 = (
                                                   (0x00000020U 
                                                    & vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[123U])
                                                    ? 1U
                                                    : (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi2rom__DOT__cnt_q));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2631 = (
                                                   (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[123U] 
                                                    >> 5U) 
                                                   & (2U 
                                                      == (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi2rom__DOT__state_q)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2050 = (
                                                   (1U 
                                                    & vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[118U])
                                                    ? 
                                                   ((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2632)
                                                     ? vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_333
                                                     : 
                                                    ((2U 
                                                      == 
                                                      (3U 
                                                       & vlSymsp->TOP.ariane_testharness__DOT__i_axi2rom__DOT__ax_req_q[0U]))
                                                      ? vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2048
                                                      : vlSymsp->TOP.ariane_testharness__DOT__i_axi2rom__DOT__req_addr_q))
                                                    : vlSymsp->TOP.ariane_testharness__DOT__i_axi2rom__DOT__req_addr_q);
}

void Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___nba_sequent__TOP__ariane_testharness__DOT__master__BRA__8__KET____0(Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+          Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___nba_sequent__TOP__ariane_testharness__DOT__master__BRA__8__KET____0\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.b_valid = ((0U != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi2rom__DOT__state_q)) 
                         & ((4U != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi2rom__DOT__state_q)) 
                            & ((1U != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi2rom__DOT__state_q)) 
                               & ((2U != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi2rom__DOT__state_q)) 
                                  & (3U == (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi2rom__DOT__state_q))))));
    vlSelfRef.r_valid = ((0U != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi2rom__DOT__state_q)) 
                         & ((4U != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi2rom__DOT__state_q)) 
                            & (1U == (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi2rom__DOT__state_q))));
    vlSelfRef.b_id = (0x0000001fU & (((vlSymsp->TOP.ariane_testharness__DOT__i_axi2rom__DOT__ax_req_q[2U] 
                                       << 0x00000013U) 
                                      | (vlSymsp->TOP.ariane_testharness__DOT__i_axi2rom__DOT__ax_req_q[2U] 
                                         >> 0x0000000dU)) 
                                     & (- (IData)((IData)(vlSelfRef.b_valid)))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2636 = ((IData)(vlSelfRef.r_valid) 
                                                   & (((IData)(1U) 
                                                       << 
                                                       (1U 
                                                        & (vlSymsp->TOP.ariane_testharness__DOT__i_axi2rom__DOT__ax_req_q[2U] 
                                                           >> 0x00000011U))) 
                                                      >> 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2637 = (
                                                   ((IData)(1U) 
                                                    << 
                                                    (1U 
                                                     & (vlSymsp->TOP.ariane_testharness__DOT__i_axi2rom__DOT__ax_req_q[2U] 
                                                        >> 0x00000011U))) 
                                                   & (IData)(vlSelfRef.r_valid));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2638 = ((IData)(vlSelfRef.b_valid) 
                                                   & (((IData)(1U) 
                                                       << 
                                                       (1U 
                                                        & ((IData)(vlSelfRef.b_id) 
                                                           >> 4U))) 
                                                      >> 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2639 = (
                                                   ((IData)(1U) 
                                                    << 
                                                    (1U 
                                                     & ((IData)(vlSelfRef.b_id) 
                                                        >> 4U))) 
                                                   & (IData)(vlSelfRef.b_valid));
}

extern const VlUnpacked<CData/*0:0*/, 16> Variane_testharness__ConstPool__TABLE_hcb2f5a70_0;

void Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__master__BRA__6__KET____0(Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+          Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__master__BRA__6__KET____0\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_339 = ((
                                                   ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__req_nodes) 
                                                    << 3U) 
                                                   | ((1U 
                                                       == (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_w_fifo__DOT__status_cnt_q)) 
                                                      << 2U)) 
                                                  | (((2U 
                                                       != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_aw_buffer_i__DOT__i_axi_single_slice__DOT__i_fifo__DOT__impl__DOT__i_fifo_v3__DOT__status_cnt_q)) 
                                                      << 1U) 
                                                     | (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__lock_aw_valid_q)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_599 = ((1U 
                                                   != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_w_fifo__DOT__status_cnt_q)) 
                                                  & Variane_testharness__ConstPool__TABLE_hcb2f5a70_0
                                                  [vlSelfRef.__VdfgRegularize_h6e95ff9d_0_339]);
}

void Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__master__BRA__5__KET____0(Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+          Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__master__BRA__5__KET____0\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_340 = ((
                                                   ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__req_nodes) 
                                                    << 3U) 
                                                   | ((1U 
                                                       == (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_w_fifo__DOT__status_cnt_q)) 
                                                      << 2U)) 
                                                  | (((2U 
                                                       != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_uart__DOT__slave_aw_buffer_i__DOT__i_axi_single_slice__DOT__i_fifo__DOT__impl__DOT__i_fifo_v3__DOT__status_cnt_q)) 
                                                      << 1U) 
                                                     | (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__lock_aw_valid_q)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_598 = ((1U 
                                                   != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_w_fifo__DOT__status_cnt_q)) 
                                                  & Variane_testharness__ConstPool__TABLE_hcb2f5a70_0
                                                  [vlSelfRef.__VdfgRegularize_h6e95ff9d_0_340]);
}

void Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__master__BRA__4__KET____0(Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+          Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__master__BRA__4__KET____0\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_341 = ((
                                                   ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__req_nodes) 
                                                    << 3U) 
                                                   | ((1U 
                                                       == (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_w_fifo__DOT__status_cnt_q)) 
                                                      << 2U)) 
                                                  | (((2U 
                                                       != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane_peripherals__DOT__gen_timer__DOT__i_axi2apb_64_32_timer__DOT__slave_aw_buffer_i__DOT__i_axi_single_slice__DOT__i_fifo__DOT__impl__DOT__i_fifo_v3__DOT__status_cnt_q)) 
                                                      << 1U) 
                                                     | (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__lock_aw_valid_q)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_597 = ((1U 
                                                   != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_w_fifo__DOT__status_cnt_q)) 
                                                  & Variane_testharness__ConstPool__TABLE_hcb2f5a70_0
                                                  [vlSelfRef.__VdfgRegularize_h6e95ff9d_0_341]);
}

void Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_sequent__TOP__ariane_testharness__DOT__master__BRA__3__KET____0(Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+          Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_sequent__TOP__ariane_testharness__DOT__master__BRA__3__KET____0\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2606 = (
                                                   ((IData)(1U) 
                                                    << 
                                                    (1U 
                                                     & ((IData)(vlSelfRef.r_id) 
                                                        >> 4U))) 
                                                   & (- (IData)(
                                                                (1U 
                                                                 & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[24U] 
                                                                    >> 4U)))));
}

void Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_sequent__TOP__ariane_testharness__DOT__master__BRA__2__KET____0(Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+          Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_sequent__TOP__ariane_testharness__DOT__master__BRA__2__KET____0\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2604 = (
                                                   ((IData)(1U) 
                                                    << 
                                                    (1U 
                                                     & ((IData)(vlSelfRef.r_id) 
                                                        >> 4U))) 
                                                   & (- (IData)(
                                                                (1U 
                                                                 & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[17U] 
                                                                    >> 0x00000010U)))));
}

void Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__master__BRA__0__KET____0(Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+          Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__master__BRA__0__KET____0\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2102 = ((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_304)
                                                    ? vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_amos__DOT__result_q
                                                    : 
                                                   (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[9U])) 
                                                     << 0x00000031U) 
                                                    | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[8U])) 
                                                        << 0x00000011U) 
                                                       | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[7U])) 
                                                          >> 0x0000000fU))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2593 = (1U 
                                                   & (~ 
                                                      ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[9U] 
                                                        >> 0x0000000fU) 
                                                       & ((~ (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_amos__DOT__adapter_ready)) 
                                                          & (((((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[14U])) 
                                                                << 0x0000002dU) 
                                                               | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[13U])) 
                                                                   << 0x0000000dU) 
                                                                  | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[12U])) 
                                                                     >> 0x00000013U))) 
                                                              < 
                                                              (vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_amos__DOT__addr_q 
                                                               + 
                                                               (1ULL 
                                                                << (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_amos__DOT__size_q)))) 
                                                             & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_amos__DOT__addr_q 
                                                                < 
                                                                ((((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[14U])) 
                                                                   << 0x0000002dU) 
                                                                  | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[13U])) 
                                                                      << 0x0000000dU) 
                                                                     | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[12U])) 
                                                                        >> 0x00000013U))) 
                                                                 + 
                                                                 (1ULL 
                                                                  << 
                                                                  (7U 
                                                                   & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[12U] 
                                                                      >> 8U))))))))));
    vlSelfRef.b_valid = ((2U & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_amos__DOT__b_state_q))
                          ? ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__int_axi_b_valid) 
                             | (IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_409))
                          : ((1U & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_amos__DOT__b_state_q))
                              ? (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__int_axi_b_valid)
                              : ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_amos__DOT__adapter_ready)
                                  ? ((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_41)
                                      ? (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__int_axi_b_valid)
                                      : (((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_amos__DOT__b_free) 
                                          & (1U == (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_amos__DOT__atop_valid_d))) 
                                         | (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__int_axi_b_valid)))
                                  : (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__int_axi_b_valid))));
    vlSelfRef.r_valid = ((2U & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_amos__DOT__r_state_q))
                          ? ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__int_axi_r_valid) 
                             | (IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_180))
                          : ((1U & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_amos__DOT__r_state_q))
                              ? ((~ (IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_232)) 
                                 & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__int_axi_r_valid))
                              : ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_amos__DOT__adapter_ready)
                                  ? ((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_41)
                                      ? (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__int_axi_r_valid)
                                      : ((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2586) 
                                         | (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__int_axi_r_valid)))
                                  : (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__int_axi_r_valid))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2594 = (
                                                   (~ (IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1151)) 
                                                   & ((~ (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_amos__DOT__w_cnt_q)) 
                                                      & ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2593) 
                                                         & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[9U] 
                                                            >> 0x0000000fU))));
}

void Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__master__BRA__0__KET____1(Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+          Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__master__BRA__0__KET____1\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1121 = (
                                                   (~ (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_amos__DOT__w_cnt_q)) 
                                                   & ((~ (IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1151)) 
                                                      & ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2593) 
                                                         & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__int_axi_aw_ready))));
}

void Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__dram__0(Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+          Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__dram__0\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if ((0U == (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_amos__DOT__aw_state_q))) {
        vlSelfRef.aw_id = (0x0000001fU & ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[14U] 
                                           << 0x0000000dU) 
                                          | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[14U] 
                                             >> 0x00000013U)));
        vlSelfRef.aw_addr = (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[14U])) 
                              << 0x0000002dU) | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[13U])) 
                                                  << 0x0000000dU) 
                                                 | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[12U])) 
                                                    >> 0x00000013U)));
        vlSelfRef.aw_len = (0x000000ffU & ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[12U] 
                                            << 0x00000015U) 
                                           | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[12U] 
                                              >> 0x0000000bU)));
    } else if (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_150) {
        if (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_233) {
            vlSelfRef.aw_id = (0x0000001fU & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_amos__DOT__id_q));
            vlSelfRef.aw_addr = vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_amos__DOT__addr_q;
        } else {
            vlSelfRef.aw_id = (0x0000001fU & ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[14U] 
                                               << 0x0000000dU) 
                                              | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[14U] 
                                                 >> 0x00000013U)));
            vlSelfRef.aw_addr = (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[14U])) 
                                  << 0x0000002dU) | 
                                 (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[13U])) 
                                   << 0x0000000dU) 
                                  | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[12U])) 
                                     >> 0x00000013U)));
        }
        vlSelfRef.aw_len = (0x000000ffU & (((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[12U] 
                                             << 0x00000015U) 
                                            | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[12U] 
                                               >> 0x0000000bU)) 
                                           & (- (IData)(
                                                        (1U 
                                                         & (~ (IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_233)))))));
    } else {
        vlSelfRef.aw_id = (0x0000001fU & ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[14U] 
                                           << 0x0000000dU) 
                                          | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[14U] 
                                             >> 0x00000013U)));
        vlSelfRef.aw_addr = (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[14U])) 
                              << 0x0000002dU) | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[13U])) 
                                                  << 0x0000000dU) 
                                                 | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[12U])) 
                                                    >> 0x00000013U)));
        vlSelfRef.aw_len = (0x000000ffU & ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[12U] 
                                            << 0x00000015U) 
                                           | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[12U] 
                                              >> 0x0000000bU)));
    }
    if ((4U & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_amos__DOT__w_state_q))) {
        if ((2U & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_amos__DOT__w_state_q))) {
            vlSelfRef.w_strb = (0x000000ffU & ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[7U] 
                                                << 0x00000019U) 
                                               | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[7U] 
                                                  >> 7U)));
            vlSelfRef.w_last = (1U & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[7U] 
                                      >> 6U));
            vlSelfRef.w_data = (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[9U])) 
                                 << 0x00000031U) | 
                                (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[8U])) 
                                  << 0x00000011U) | 
                                 ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[7U])) 
                                  >> 0x0000000fU)));
        } else if ((1U & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_amos__DOT__w_state_q))) {
            vlSelfRef.w_strb = (0x000000ffU & ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[7U] 
                                                << 0x00000019U) 
                                               | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[7U] 
                                                  >> 7U)));
            vlSelfRef.w_last = (1U & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[7U] 
                                      >> 6U));
            vlSelfRef.w_data = (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[9U])) 
                                 << 0x00000031U) | 
                                (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[8U])) 
                                  << 0x00000011U) | 
                                 ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[7U])) 
                                  >> 0x0000000fU)));
        } else {
            vlSelfRef.w_strb = (0x000000ffU & (IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2103));
            vlSelfRef.w_last = (1U & (IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2588));
            vlSelfRef.w_data = vlSymsp->TOP__ariane_testharness__DOT__master__BRA__0__KET__.__VdfgRegularize_h6e95ff9d_0_2102;
        }
    } else if ((2U & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_amos__DOT__w_state_q))) {
        if ((1U & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_amos__DOT__w_state_q))) {
            vlSelfRef.w_strb = (0x000000ffU & (IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2103));
            vlSelfRef.w_last = (1U & (IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2588));
            vlSelfRef.w_data = vlSymsp->TOP__ariane_testharness__DOT__master__BRA__0__KET__.__VdfgRegularize_h6e95ff9d_0_2102;
        } else {
            if (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_234) {
                if (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_410) {
                    vlSelfRef.w_strb = (0x000000ffU 
                                        & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_amos__DOT__strb_q));
                    vlSelfRef.w_data = vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_amos__DOT__alu_result;
                } else {
                    vlSelfRef.w_strb = (0x000000ffU 
                                        & ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[7U] 
                                            << 0x00000019U) 
                                           | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[7U] 
                                              >> 7U)));
                    vlSelfRef.w_data = (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[9U])) 
                                         << 0x00000031U) 
                                        | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[8U])) 
                                            << 0x00000011U) 
                                           | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[7U])) 
                                              >> 0x0000000fU)));
                }
            } else {
                vlSelfRef.w_strb = (0x000000ffU & (
                                                   (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[7U] 
                                                    << 0x00000019U) 
                                                   | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[7U] 
                                                      >> 7U)));
                vlSelfRef.w_data = (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[9U])) 
                                     << 0x00000031U) 
                                    | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[8U])) 
                                        << 0x00000011U) 
                                       | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[7U])) 
                                          >> 0x0000000fU)));
            }
            vlSelfRef.w_last = (1U & ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[7U] 
                                       >> 6U) | (IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2589)));
        }
    } else {
        vlSelfRef.w_strb = (0x000000ffU & ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[7U] 
                                            << 0x00000019U) 
                                           | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[7U] 
                                              >> 7U)));
        vlSelfRef.w_last = (1U & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[7U] 
                                  >> 6U));
        vlSelfRef.w_data = (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[9U])) 
                             << 0x00000031U) | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[8U])) 
                                                 << 0x00000011U) 
                                                | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[7U])) 
                                                   >> 0x0000000fU)));
    }
    vlSelfRef.w_valid = ((~ ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_lrsc__DOT__w_state_q) 
                             >> 2U)) & ((2U & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_lrsc__DOT__w_state_q))
                                         ? ((~ (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_lrsc__DOT__w_state_q)) 
                                            & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__int_axi_w_valid))
                                         : ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_lrsc__DOT__w_state_q) 
                                            & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__int_axi_w_valid))));
    if ((0U == (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_amos__DOT__ar_state_q))) {
        if (vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_amos__DOT__adapter_ready) {
            if (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_41) {
                if (vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_amos__DOT__ar_free) {
                    vlSelfRef.ar_id = (0x0000001fU 
                                       & ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[14U] 
                                           << 0x0000000dU) 
                                          | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[14U] 
                                             >> 0x00000013U)));
                    vlSelfRef.ar_addr = (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[14U])) 
                                          << 0x0000002dU) 
                                         | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[13U])) 
                                             << 0x0000000dU) 
                                            | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[12U])) 
                                               >> 0x00000013U)));
                } else {
                    vlSelfRef.ar_id = (0x0000001fU 
                                       & ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[5U] 
                                           << 1U) | 
                                          (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[4U] 
                                           >> 0x0000001fU)));
                    vlSelfRef.ar_addr = (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[4U])) 
                                          << 0x00000021U) 
                                         | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[3U])) 
                                             << 1U) 
                                            | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[2U])) 
                                               >> 0x0000001fU)));
                }
                vlSelfRef.ar_len = (0x000000ffU & (
                                                   ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[2U] 
                                                     << 9U) 
                                                    | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[2U] 
                                                       >> 0x00000017U)) 
                                                   & (- (IData)(
                                                                (1U 
                                                                 & (~ (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_amos__DOT__ar_free)))))));
            } else {
                vlSelfRef.ar_id = (0x0000001fU & ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[5U] 
                                                   << 1U) 
                                                  | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[4U] 
                                                     >> 0x0000001fU)));
                vlSelfRef.ar_addr = (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[4U])) 
                                      << 0x00000021U) 
                                     | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[3U])) 
                                         << 1U) | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[2U])) 
                                                   >> 0x0000001fU)));
                vlSelfRef.ar_len = (0x000000ffU & (
                                                   (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[2U] 
                                                    << 9U) 
                                                   | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[2U] 
                                                      >> 0x00000017U)));
            }
        } else {
            vlSelfRef.ar_id = (0x0000001fU & ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[5U] 
                                               << 1U) 
                                              | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[4U] 
                                                 >> 0x0000001fU)));
            vlSelfRef.ar_addr = (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[4U])) 
                                  << 0x00000021U) | 
                                 (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[3U])) 
                                   << 1U) | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[2U])) 
                                             >> 0x0000001fU)));
            vlSelfRef.ar_len = (0x000000ffU & ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[2U] 
                                                << 9U) 
                                               | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[2U] 
                                                  >> 0x00000017U)));
        }
    } else if (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_167) {
        if (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_303) {
            vlSelfRef.ar_id = (0x0000001fU & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_amos__DOT__id_q));
            vlSelfRef.ar_addr = vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_amos__DOT__addr_q;
        } else {
            vlSelfRef.ar_id = (0x0000001fU & ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[5U] 
                                               << 1U) 
                                              | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[4U] 
                                                 >> 0x0000001fU)));
            vlSelfRef.ar_addr = (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[4U])) 
                                  << 0x00000021U) | 
                                 (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[3U])) 
                                   << 1U) | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[2U])) 
                                             >> 0x0000001fU)));
        }
        vlSelfRef.ar_len = (0x000000ffU & (((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[2U] 
                                             << 9U) 
                                            | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[2U] 
                                               >> 0x00000017U)) 
                                           & (- (IData)(
                                                        (1U 
                                                         & (~ (IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_303)))))));
    } else {
        vlSelfRef.ar_id = (0x0000001fU & ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[5U] 
                                           << 1U) | 
                                          (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[4U] 
                                           >> 0x0000001fU)));
        vlSelfRef.ar_addr = (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[4U])) 
                              << 0x00000021U) | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[3U])) 
                                                  << 1U) 
                                                 | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[2U])) 
                                                    >> 0x0000001fU)));
        vlSelfRef.ar_len = (0x000000ffU & ((vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[2U] 
                                            << 9U) 
                                           | (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[2U] 
                                              >> 0x00000017U)));
    }
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2667 = (1U 
                                                   & (~ 
                                                      ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__int_axi_b_ready) 
                                                       & (IData)(vlSelfRef.b_valid))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2668 = (1U 
                                                   & (~ 
                                                      ((IData)(vlSelfRef.r_valid) 
                                                       & ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__int_axi_r_ready) 
                                                          & (IData)(vlSelfRef.r_last)))));
    vlSelfRef.r_ready = ((0U != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_lrsc__DOT__r_state_q)) 
                         & ((1U != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_lrsc__DOT__r_state_q)) 
                            & ((2U == (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_lrsc__DOT__r_state_q)) 
                               & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__int_axi_r_ready))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_587 = ((0U 
                                                   == (IData)(vlSelfRef.aw_len)) 
                                                  & ((0U 
                                                      == (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_amos__DOT__aw_state_q))
                                                      ? 
                                                     (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[12U] 
                                                      >> 5U)
                                                      : 
                                                     ((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_150)
                                                       ? 
                                                      ((~ (IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_233)) 
                                                       & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[12U] 
                                                          >> 5U))
                                                       : 
                                                      (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[12U] 
                                                       >> 5U))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1152 = ((IData)(vlSelfRef.w_last) 
                                                   & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__int_axi_w_valid));
    if (vlSelfRef.w_valid) {
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2037 = 1U;
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1145 
            = (2U == (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi2mem__DOT__state_q));
    } else {
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2037 
            = vlSymsp->TOP.ariane_testharness__DOT__i_axi2mem__DOT__cnt_q;
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1145 = 0U;
    }
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_411 = ((0U 
                                                   == (IData)(vlSelfRef.ar_len)) 
                                                  & ((0U 
                                                      == (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_amos__DOT__ar_state_q))
                                                      ? 
                                                     ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_amos__DOT__adapter_ready)
                                                       ? 
                                                      ((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_41)
                                                        ? 
                                                       ((~ (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_amos__DOT__ar_free)) 
                                                        & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[2U] 
                                                           >> 0x00000011U))
                                                        : 
                                                       (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[2U] 
                                                        >> 0x00000011U))
                                                       : 
                                                      (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[2U] 
                                                       >> 0x00000011U))
                                                      : 
                                                     ((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_167)
                                                       ? 
                                                      ((~ (IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_303)) 
                                                       & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[2U] 
                                                          >> 0x00000011U))
                                                       : 
                                                      (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[2U] 
                                                       >> 0x00000011U))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2042 = ((IData)(vlSelfRef.r_ready)
                                                    ? 
                                                   ((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2640)
                                                     ? vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_332
                                                     : 
                                                    ((2U 
                                                      == 
                                                      (3U 
                                                       & vlSymsp->TOP.ariane_testharness__DOT__i_axi2mem__DOT__ax_req_q[0U]))
                                                      ? vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2040
                                                      : vlSymsp->TOP.ariane_testharness__DOT__i_axi2mem__DOT__req_addr_q))
                                                    : vlSymsp->TOP.ariane_testharness__DOT__i_axi2mem__DOT__req_addr_q);
}

void Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__dram__1(Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+          Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__dram__1\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2596 = ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__int_axi_aw_valid) 
                                                   & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_587));
}

void Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__dram__2(Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+          Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__dram__2\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ar_ready = ((0U == (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi2mem__DOT__state_q)) 
                          & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT____Vcellout__i_atomics__mst_ar_valid_o));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2656 = ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT____Vcellout__i_atomics__mst_aw_valid_o) 
                                                   & (IData)(vlSelfRef.w_valid));
    if ((0U == (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi2mem__DOT__state_q))) {
        vlSelfRef.aw_ready = vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2581;
        vlSelfRef.w_ready = vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2581;
    } else {
        vlSelfRef.aw_ready = 0U;
        vlSelfRef.w_ready = ((4U == (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi2mem__DOT__state_q)) 
                             | ((1U != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi2mem__DOT__state_q)) 
                                & (2U == (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi2mem__DOT__state_q))));
    }
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1982 = ((IData)(vlSelfRef.aw_ready)
                                                    ? 1U
                                                    : (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_lrsc__DOT__w_state_q));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1153 = ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__int_axi_w_valid) 
                                                   & ((IData)(vlSelfRef.w_last) 
                                                      & (IData)(vlSelfRef.w_ready)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2597 = ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_lrsc__DOT__w_state_q) 
                                                   & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1153));
}

void Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__dram__3(Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+          Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__dram__3\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2663 = ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__int_axi_w_ready) 
                                                   & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1152));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_496 = (1U 
                                                  & (((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_amos__DOT__w_cnt_inj_q) 
                                                      & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2663))
                                                      ? 
                                                     (~ (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_amos__DOT__w_cnt_inj_q))
                                                      : (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_amos__DOT__w_cnt_inj_q)));
}

void Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___nba_sequent__TOP__ariane_testharness__DOT__dram__0(Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+          Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___nba_sequent__TOP__ariane_testharness__DOT__dram__0\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.b_valid = ((0U != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi2mem__DOT__state_q)) 
                         & ((4U != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi2mem__DOT__state_q)) 
                            & ((1U != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi2mem__DOT__state_q)) 
                               & ((2U != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi2mem__DOT__state_q)) 
                                  & (3U == (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi2mem__DOT__state_q))))));
    vlSelfRef.r_valid = ((0U != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi2mem__DOT__state_q)) 
                         & ((4U != (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi2mem__DOT__state_q)) 
                            & (1U == (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi2mem__DOT__state_q))));
    vlSelfRef.r_last = ((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1143) 
                        & (IData)(vlSelfRef.r_valid));
}
