// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness___024root___nba_comb__TOP__18(Variane_testharness___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Variane_testharness___024root___nba_comb__TOP__18\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*6:0*/ ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_resp_write;
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_resp_write = 0;
    VlWide<3>/*95:0*/ __Vtemp_2;
    // Body
    if (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_levels__BRA__0__KET____DOT__gen_level__BRA__0__KET____DOT__sel) {
        if (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__req_nodes__BRA__2__KET__) {
            if (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_levels__BRA__2__KET____DOT__gen_level__BRA__2__KET____DOT__sel) {
                __Vtemp_2[0U] = ((vlSymsp->TOP__ariane_testharness__DOT__master__BRA__9__KET__.__VdfgRegularize_h6e95ff9d_0_1348[70U] 
                                  << 4U) | (vlSymsp->TOP__ariane_testharness__DOT__master__BRA__9__KET__.__VdfgRegularize_h6e95ff9d_0_1348[69U] 
                                            >> 0x0000001cU));
                __Vtemp_2[1U] = ((vlSymsp->TOP__ariane_testharness__DOT__master__BRA__9__KET__.__VdfgRegularize_h6e95ff9d_0_1348[71U] 
                                  << 4U) | (vlSymsp->TOP__ariane_testharness__DOT__master__BRA__9__KET__.__VdfgRegularize_h6e95ff9d_0_1348[70U] 
                                            >> 0x0000001cU));
                __Vtemp_2[2U] = ((vlSymsp->TOP__ariane_testharness__DOT__master__BRA__9__KET__.__VdfgRegularize_h6e95ff9d_0_1348[72U] 
                                  << 4U) | (vlSymsp->TOP__ariane_testharness__DOT__master__BRA__9__KET__.__VdfgRegularize_h6e95ff9d_0_1348[71U] 
                                            >> 0x0000001cU));
            } else if (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_levels__BRA__3__KET____DOT__gen_level__BRA__4__KET____DOT__sel) {
                __Vtemp_2[0U] = vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U];
                __Vtemp_2[1U] = vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U];
                __Vtemp_2[2U] = vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[2U];
            } else {
                __Vtemp_2[0U] = vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__8__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U];
                __Vtemp_2[1U] = vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__8__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U];
                __Vtemp_2[2U] = vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__8__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[2U];
            }
        } else {
            __Vtemp_2[0U] = 0U;
            __Vtemp_2[1U] = 0U;
            __Vtemp_2[2U] = 0U;
        }
    } else if (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_levels__BRA__1__KET____DOT__gen_level__BRA__0__KET____DOT__sel) {
        if (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_levels__BRA__2__KET____DOT__gen_level__BRA__1__KET____DOT__sel) {
            if (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_levels__BRA__3__KET____DOT__gen_level__BRA__3__KET____DOT__sel) {
                __Vtemp_2[0U] = vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U];
                __Vtemp_2[1U] = vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U];
                __Vtemp_2[2U] = vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[2U];
            } else {
                __Vtemp_2[0U] = vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U];
                __Vtemp_2[1U] = vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U];
                __Vtemp_2[2U] = vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[2U];
            }
        } else if (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_levels__BRA__3__KET____DOT__gen_level__BRA__2__KET____DOT__sel) {
            __Vtemp_2[0U] = vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U];
            __Vtemp_2[1U] = vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U];
            __Vtemp_2[2U] = vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[2U];
        } else {
            __Vtemp_2[0U] = vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U];
            __Vtemp_2[1U] = vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U];
            __Vtemp_2[2U] = vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[2U];
        }
    } else if (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_levels__BRA__2__KET____DOT__gen_level__BRA__0__KET____DOT__sel) {
        __Vtemp_2[0U] = 0U;
        __Vtemp_2[1U] = 0U;
        __Vtemp_2[2U] = (2U | (0x0000003cU & (((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_levels__BRA__3__KET____DOT__gen_level__BRA__1__KET____DOT__sel)
                                                ? (
                                                   (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[26U] 
                                                    << 0x00000019U) 
                                                   | (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[26U] 
                                                      >> 7U))
                                                : (
                                                   (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[19U] 
                                                    << 0x0000000dU) 
                                                   | (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__mst_ports_resp_i[19U] 
                                                      >> 0x00000013U))) 
                                              << 2U)));
    } else if (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_levels__BRA__3__KET____DOT__gen_level__BRA__0__KET____DOT__sel) {
        __Vtemp_2[0U] = vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U];
        __Vtemp_2[1U] = vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U];
        __Vtemp_2[2U] = vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[2U];
    } else {
        __Vtemp_2[0U] = vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[0U];
        __Vtemp_2[1U] = vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[1U];
        __Vtemp_2[2U] = vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__DOT____Vcellout__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_b_chans_o[2U];
    }
    vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__data_nodes__BRA__69__03a0__KET__[0U] 
        = __Vtemp_2[0U];
    vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__data_nodes__BRA__69__03a0__KET__[1U] 
        = __Vtemp_2[1U];
    vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__data_nodes__BRA__69__03a0__KET__[2U] 
        = (0x0000003fU & __Vtemp_2[2U]);
    vlSelfRef.ariane_testharness__DOT__axi_ariane_resp[0U] 
        = vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__data_nodes__BRA__134__03a0__KET__[0U];
    vlSelfRef.ariane_testharness__DOT__axi_ariane_resp[1U] 
        = vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__data_nodes__BRA__134__03a0__KET__[1U];
    vlSelfRef.ariane_testharness__DOT__axi_ariane_resp[2U] 
        = vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__data_nodes__BRA__134__03a0__KET__[2U];
    vlSelfRef.ariane_testharness__DOT__axi_ariane_resp[3U] 
        = vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__data_nodes__BRA__134__03a0__KET__[3U];
    vlSelfRef.ariane_testharness__DOT__axi_ariane_resp[4U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__data_nodes__BRA__69__03a0__KET__[0U] 
            << 8U) | (((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__req_nodes__BRA__0__KET__) 
                       << 7U) | vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__data_nodes__BRA__134__03a0__KET__[4U]));
    vlSelfRef.ariane_testharness__DOT__axi_ariane_resp[5U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__data_nodes__BRA__69__03a0__KET__[0U] 
            >> 0x00000018U) | (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__data_nodes__BRA__69__03a0__KET__[1U] 
                               << 8U));
    vlSelfRef.ariane_testharness__DOT__axi_ariane_resp[6U] 
        = ((((((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_ready_arb) 
               << 3U) | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_ready_arb) 
                         << 2U)) | (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_data_ready_arb) 
                                     << 1U) | (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__req_nodes__BRA__0__KET__))) 
            << 0x0000000eU) | ((vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__data_nodes__BRA__69__03a0__KET__[1U] 
                                >> 0x00000018U) | (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__data_nodes__BRA__69__03a0__KET__[2U] 
                                                   << 8U)));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_resp_write_demux__mem_resp_valid_o[0U] 
        = ((~ (IData)((0x1000000000000000ULL >> (0x0000003cU 
                                                 & vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__data_nodes__BRA__69__03a0__KET__[2U])))) 
           & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__req_nodes__BRA__0__KET__));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_resp_write_demux__mem_resp_valid_o[1U] 
        = ((IData)((0x1000000000000000ULL >> (0x0000003cU 
                                              & vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__data_nodes__BRA__69__03a0__KET__[2U]))) 
           & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__req_nodes__BRA__0__KET__));
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_resp_write 
        = (((1U == (3U & vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__data_nodes__BRA__69__03a0__KET__[2U])) 
            << 6U) | ((0x00000030U & ((0x50U >> (6U 
                                                 & (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__data_nodes__BRA__69__03a0__KET__[2U] 
                                                    << 1U))) 
                                      << 4U)) | (0x0000000fU 
                                                 & (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__data_nodes__BRA__69__03a0__KET__[2U] 
                                                    >> 2U))));
    vlSelfRef.ariane_testharness__DOT__axi_ariane_req[0U] 
        = ((0xfffffffeU & vlSelfRef.ariane_testharness__DOT__axi_ariane_req[0U]) 
           | ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellinp__i_mem_resp_read_demux__mem_resp_ready_i[0U] 
               & (0U == (3U & (IData)((0x2111111011111111ULL 
                                       >> (0x0000003cU 
                                           & (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__data_nodes__BRA__134__03a0__KET__[4U] 
                                              >> 1U))))))) 
              | ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellinp__i_mem_resp_read_demux__mem_resp_ready_i[2U] 
                  & (2U == (3U & (IData)((0x2111111011111111ULL 
                                          >> (0x0000003cU 
                                              & (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__data_nodes__BRA__134__03a0__KET__[4U] 
                                                 >> 1U))))))) 
                 | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellinp__i_mem_resp_read_demux__mem_resp_ready_i[1U] 
                    & (1U == (3U & (IData)((0x2111111011111111ULL 
                                            >> (0x0000003cU 
                                                & (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__data_nodes__BRA__134__03a0__KET__[4U] 
                                                   >> 1U))))))))));
    vlSelfRef.ariane_testharness__DOT__axi_ariane_req[0U] 
        = ((1U & vlSelfRef.ariane_testharness__DOT__axi_ariane_req[0U]) 
           | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2998[0U] 
              << 1U));
    vlSelfRef.ariane_testharness__DOT__axi_ariane_req[1U] 
        = ((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2998[0U] 
            >> 0x0000001fU) | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2998[1U] 
                               << 1U));
    vlSelfRef.ariane_testharness__DOT__axi_ariane_req[2U] 
        = ((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2998[1U] 
            >> 0x0000001fU) | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2998[2U] 
                               << 1U));
    vlSelfRef.ariane_testharness__DOT__axi_ariane_req[3U] 
        = ((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2998[2U] 
            >> 0x0000001fU) | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2998[3U] 
                               << 1U));
    vlSelfRef.ariane_testharness__DOT__axi_ariane_req[4U] 
        = ((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2998[3U] 
            >> 0x0000001fU) | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2998[4U] 
                               << 1U));
    vlSelfRef.ariane_testharness__DOT__axi_ariane_req[5U] 
        = ((0xfffffff8U & vlSelfRef.ariane_testharness__DOT__axi_ariane_req[5U]) 
           | ((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2998[4U] 
               >> 0x0000001fU) | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2998[5U] 
                                  << 1U)));
    vlSelfRef.ariane_testharness__DOT__axi_ariane_req[5U] 
        = ((0xfffffff7U & vlSelfRef.ariane_testharness__DOT__axi_ariane_req[5U]) 
           | ((((~ (IData)((0x1000000000000000ULL >> 
                            (0x0000003cU & vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__data_nodes__BRA__69__03a0__KET__[2U])))) 
                & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellinp__i_hpdcache_mem_resp_write_demux__mem_resp_ready_i[0U]) 
               | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellinp__i_hpdcache_mem_resp_write_demux__mem_resp_ready_i[1U] 
                  & (IData)((0x1000000000000000ULL 
                             >> (0x0000003cU & vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__data_nodes__BRA__69__03a0__KET__[2U]))))) 
              << 3U));
    vlSelfRef.ariane_testharness__DOT__axi_ariane_req[5U] 
        = ((0x0000000fU & vlSelfRef.ariane_testharness__DOT__axi_ariane_req[5U]) 
           | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1023[0U] 
              << 4U));
    vlSelfRef.ariane_testharness__DOT__axi_ariane_req[6U] 
        = ((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1023[0U] 
            >> 0x0000001cU) | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1023[1U] 
                               << 4U));
    vlSelfRef.ariane_testharness__DOT__axi_ariane_req[7U] 
        = ((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1023[1U] 
            >> 0x0000001cU) | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1023[2U] 
                               << 4U));
    vlSelfRef.ariane_testharness__DOT__axi_ariane_req[8U] 
        = ((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1023[2U] 
            >> 0x0000001cU) | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1023[3U] 
                               << 4U));
    vlSelfRef.ariane_testharness__DOT__axi_ariane_req[9U] 
        = ((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1023[3U] 
            >> 0x0000001cU) | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1023[4U] 
                               << 4U));
    vlSelfRef.ariane_testharness__DOT__axi_ariane_req[10U] 
        = ((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1023[4U] 
            >> 0x0000001cU) | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1023[5U] 
                               << 4U));
    vlSelfRef.ariane_testharness__DOT__axi_ariane_req[11U] 
        = ((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1023[5U] 
            >> 0x0000001cU) | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1023[6U] 
                               << 4U));
    vlSelfRef.ariane_testharness__DOT__axi_ariane_req[12U] 
        = ((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1023[6U] 
            >> 0x0000001cU) | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1023[7U] 
                               << 4U));
    vlSelfRef.ariane_testharness__DOT__axi_ariane_req[13U] 
        = ((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1023[7U] 
            >> 0x0000001cU) | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1023[8U] 
                               << 4U));
    vlSelfRef.ariane_testharness__DOT__axi_ariane_req[14U] 
        = (0x003fffffU & ((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1023[8U] 
                           >> 0x0000001cU) | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1023[9U] 
                                              << 4U)));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_resp_write_valid_arb[1U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_resp_write_demux__mem_resp_valid_o[1U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_resp_write_valid_arb[0U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_resp_write_demux__mem_resp_valid_o[0U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_resp_write_demux__mem_resp_o[0U] 
        = ((IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_resp_write) 
           & (- (IData)((1U & (~ (IData)((0x1000000000000000ULL 
                                          >> (0x0000003cU 
                                              & vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__data_nodes__BRA__69__03a0__KET__[2U]))))))));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_resp_write_demux__mem_resp_o[1U] 
        = ((IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_resp_write) 
           & (- (IData)((1U & (IData)((0x1000000000000000ULL 
                                       >> (0x0000003cU 
                                           & vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__data_nodes__BRA__69__03a0__KET__[2U])))))));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_resp_write_arb[1U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_resp_write_demux__mem_resp_o[1U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_resp_write_arb[0U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_resp_write_demux__mem_resp_o[0U];
}

void Variane_testharness___024root___nba_comb__TOP__19(Variane_testharness___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Variane_testharness___024root___nba_comb__TOP__19\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*0:0*/ ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp_valid;
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp_valid = 0;
    VlWide<3>/*71:0*/ ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp;
    VL_ZERO_W(72, ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp);
    IData/*31:0*/ ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_hpdcache_store_if_adapter__DOT__store_amo_gen__DOT__amo_resp_word;
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_hpdcache_store_if_adapter__DOT__store_amo_gen__DOT__amo_resp_word = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_624;
    __VdfgRegularize_h6e95ff9d_0_624 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_1220;
    __VdfgRegularize_h6e95ff9d_0_1220 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_1221;
    __VdfgRegularize_h6e95ff9d_0_1221 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_1222;
    __VdfgRegularize_h6e95ff9d_0_1222 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_1224;
    __VdfgRegularize_h6e95ff9d_0_1224 = 0;
    QData/*63:0*/ __VdfgRegularize_h6e95ff9d_0_1836;
    __VdfgRegularize_h6e95ff9d_0_1836 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2890;
    __VdfgRegularize_h6e95ff9d_0_2890 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2891;
    __VdfgRegularize_h6e95ff9d_0_2891 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2897;
    __VdfgRegularize_h6e95ff9d_0_2897 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2899;
    __VdfgRegularize_h6e95ff9d_0_2899 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2900;
    __VdfgRegularize_h6e95ff9d_0_2900 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2902;
    __VdfgRegularize_h6e95ff9d_0_2902 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2903;
    __VdfgRegularize_h6e95ff9d_0_2903 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2905;
    __VdfgRegularize_h6e95ff9d_0_2905 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2907;
    __VdfgRegularize_h6e95ff9d_0_2907 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2913;
    __VdfgRegularize_h6e95ff9d_0_2913 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2921;
    __VdfgRegularize_h6e95ff9d_0_2921 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2923;
    __VdfgRegularize_h6e95ff9d_0_2923 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2925;
    __VdfgRegularize_h6e95ff9d_0_2925 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2927;
    __VdfgRegularize_h6e95ff9d_0_2927 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2930;
    __VdfgRegularize_h6e95ff9d_0_2930 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2931;
    __VdfgRegularize_h6e95ff9d_0_2931 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2932;
    __VdfgRegularize_h6e95ff9d_0_2932 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2937;
    __VdfgRegularize_h6e95ff9d_0_2937 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2939;
    __VdfgRegularize_h6e95ff9d_0_2939 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2940;
    __VdfgRegularize_h6e95ff9d_0_2940 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2941;
    __VdfgRegularize_h6e95ff9d_0_2941 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2942;
    __VdfgRegularize_h6e95ff9d_0_2942 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2943;
    __VdfgRegularize_h6e95ff9d_0_2943 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2944;
    __VdfgRegularize_h6e95ff9d_0_2944 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2945;
    __VdfgRegularize_h6e95ff9d_0_2945 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2946;
    __VdfgRegularize_h6e95ff9d_0_2946 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2947;
    __VdfgRegularize_h6e95ff9d_0_2947 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2948;
    __VdfgRegularize_h6e95ff9d_0_2948 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2949;
    __VdfgRegularize_h6e95ff9d_0_2949 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2950;
    __VdfgRegularize_h6e95ff9d_0_2950 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2951;
    __VdfgRegularize_h6e95ff9d_0_2951 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2955;
    __VdfgRegularize_h6e95ff9d_0_2955 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2956;
    __VdfgRegularize_h6e95ff9d_0_2956 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_3172;
    __VdfgRegularize_h6e95ff9d_0_3172 = 0;
    CData/*31:0*/ __VExpandSel_Lsb_1;
    IData/*31:0*/ __Vilp1;
    // Body
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1226 = (
                                                   (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__itab
                                                    [
                                                    (7U 
                                                     & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_scoreboard__DOT__commit_pointer_q))][3U] 
                                                    >> 1U) 
                                                   & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__itab
                                                      [
                                                      (7U 
                                                       & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_scoreboard__DOT__commit_pointer_q))][0U] 
                                                      & ((((QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[14U])) 
                                                           << 0x0000002eU) 
                                                          | (((QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[13U])) 
                                                              << 0x0000000eU) 
                                                             | ((QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[12U])) 
                                                                >> 0x00000012U))) 
                                                         == 
                                                         (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__itab
                                                                           [
                                                                           (7U 
                                                                            & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_scoreboard__DOT__commit_pointer_q))][3U])) 
                                                           << 0x0000003fU) 
                                                          | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__itab
                                                                              [
                                                                              (7U 
                                                                               & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_scoreboard__DOT__commit_pointer_q))][2U])) 
                                                              << 0x0000001fU) 
                                                             | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__itab
                                                                                [
                                                                                (7U 
                                                                                & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_scoreboard__DOT__commit_pointer_q))][1U])) 
                                                                >> 1U))))));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__data_write_be 
        = (0x000000ffU & (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__st1_req_cachedata_write)
                            ? ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__st1_req_q[2U] 
                                << 7U) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__st1_req_q[1U] 
                                          >> 0x00000019U))
                            : ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__req_be_q) 
                               & (- (IData)((8U == vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__uc_fsm_q))))) 
                          | (- (IData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__refill_write_data)))));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__data_write_enable 
        = ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__refill_write_data) 
           | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__st1_req_cachedata_write)
               ? ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__init_q) 
                  & ((0U == vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_miss_handler_i__DOT__refill_fsm_q) 
                     & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__st1_req_valid_q) 
                        & ((~ (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1251)) 
                           & ((~ (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1250)) 
                              & ((~ (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_644)) 
                                 & ((~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__uc_req_uncacheable)) 
                                    & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3019))))))))
               : ((8U == vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__uc_fsm_q) 
                  & ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3054) 
                     | ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3053) 
                        | ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3052) 
                           | ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3051) 
                              | ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3050) 
                                 | ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3049) 
                                    | ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3047) 
                                       | (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3048)))))))))));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__data_write 
        = ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__refill_write_data) 
           | ((8U == vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__uc_fsm_q) 
              | (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__st1_req_cachedata_write)));
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp_valid 
        = ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__refill_core_rsp_valid) 
           | (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__init_q) 
               & ((0U == vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_miss_handler_i__DOT__refill_fsm_q) 
                  & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__st1_req_valid_q) 
                     & ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1251)
                         ? (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__st1_req_q[1U] 
                            >> 0x0000000fU) : ((~ (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1250)) 
                                               & ((~ (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_644)) 
                                                  & ((~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__uc_req_uncacheable)) 
                                                     & ((1U 
                                                         == 
                                                         (0x0000000fU 
                                                          & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__st1_req_q[2U] 
                                                             >> 1U)))
                                                         ? 
                                                        ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__cachedir_hit_o)
                                                          ? (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1774)
                                                          : 
                                                         ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__miss_mshr_hit)
                                                           ? (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1248)
                                                           : (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1774)))
                                                         : (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1248))))))))) 
              | ((~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__refill_core_rsp_valid)) 
                 & (6U == vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__uc_fsm_q))));
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp[0U] 
        = ((0xffffff00U & ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp[0U]) 
           | ((0x000000e0U & (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__refill_core_rsp_valid)
                                ? ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__refill_core_rsp[0U] 
                                    << 0x0000001bU) 
                                   | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__refill_core_rsp[0U] 
                                      >> 5U)) : ((6U 
                                                  == vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__uc_fsm_q)
                                                  ? (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__req_sid_q)
                                                  : 
                                                 ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__st1_req_q[1U] 
                                                   << 0x0000000dU) 
                                                  | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__st1_req_q[1U] 
                                                     >> 0x00000013U)))) 
                              << 5U)) | ((0x0000001cU 
                                          & (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__refill_core_rsp_valid)
                                               ? ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__refill_core_rsp[0U] 
                                                   << 0x0000001eU) 
                                                  | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__refill_core_rsp[0U] 
                                                     >> 2U))
                                               : ((6U 
                                                   == vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__uc_fsm_q)
                                                   ? (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__req_tid_q)
                                                   : 
                                                  ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__st1_req_q[1U] 
                                                    << 0x00000010U) 
                                                   | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__st1_req_q[1U] 
                                                      >> 0x00000010U)))) 
                                             << 2U)) 
                                         | ((2U & (
                                                   ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__refill_core_rsp_valid)
                                                     ? 
                                                    (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__refill_core_rsp[0U] 
                                                     >> 1U)
                                                     : 
                                                    ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__rsp_error_q) 
                                                     & (6U 
                                                        == vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__uc_fsm_q))) 
                                                   << 1U)) 
                                            | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__init_q) 
                                               & ((0U 
                                                   == vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_miss_handler_i__DOT__refill_fsm_q) 
                                                  & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__st1_req_valid_q) 
                                                     & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1251))))))));
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp[0U] 
        = ((0x000000ffU & ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp[0U]) 
           | ((IData)(((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__refill_core_rsp_valid)
                        ? (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__refill_core_rsp[2U])) 
                            << 0x00000038U) | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__refill_core_rsp[1U])) 
                                                << 0x00000018U) 
                                               | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__refill_core_rsp[0U])) 
                                                  >> 8U)))
                        : ((6U == vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__uc_fsm_q)
                            ? ((0x00000200U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__req_op_q))
                                ? ((3U == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__req_size_q))
                                    ? (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__uc_sc_retcode_q))
                                    : (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__uc_sc_retcode_q)) 
                                        << 0x00000020U) 
                                       | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__uc_sc_retcode_q))))
                                : vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__rsp_rdata_q)
                            : (((- (QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1260))) 
                                & (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__0__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[1U])) 
                                    << 0x00000020U) 
                                   | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__0__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[0U])))) 
                               | (((- (QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1259))) 
                                   & (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__0__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[3U])) 
                                       << 0x00000020U) 
                                      | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__0__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[2U])))) 
                                  | (((- (QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1258))) 
                                      & (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__1__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[1U])) 
                                          << 0x00000020U) 
                                         | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__1__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[0U])))) 
                                     | (((- (QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1257))) 
                                         & (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__1__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[3U])) 
                                             << 0x00000020U) 
                                            | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__1__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[2U])))) 
                                        | (((- (QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1256))) 
                                            & (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__2__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[1U])) 
                                                << 0x00000020U) 
                                               | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__2__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[0U])))) 
                                           | (((- (QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1255))) 
                                               & (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__2__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[3U])) 
                                                   << 0x00000020U) 
                                                  | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__2__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[2U])))) 
                                              | (((- (QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1253))) 
                                                  & (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__3__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[3U])) 
                                                      << 0x00000020U) 
                                                     | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__3__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[2U])))) 
                                                 | ((- (QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1254))) 
                                                    & (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__3__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[1U])) 
                                                        << 0x00000020U) 
                                                       | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__3__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[0U])))))))))))))) 
              << 8U));
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp[1U] 
        = (((IData)(((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__refill_core_rsp_valid)
                      ? (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__refill_core_rsp[2U])) 
                          << 0x00000038U) | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__refill_core_rsp[1U])) 
                                              << 0x00000018U) 
                                             | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__refill_core_rsp[0U])) 
                                                >> 8U)))
                      : ((6U == vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__uc_fsm_q)
                          ? ((0x00000200U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__req_op_q))
                              ? ((3U == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__req_size_q))
                                  ? (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__uc_sc_retcode_q))
                                  : (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__uc_sc_retcode_q)) 
                                      << 0x00000020U) 
                                     | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__uc_sc_retcode_q))))
                              : vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__rsp_rdata_q)
                          : (((- (QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1260))) 
                              & (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__0__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[1U])) 
                                  << 0x00000020U) | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__0__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[0U])))) 
                             | (((- (QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1259))) 
                                 & (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__0__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[3U])) 
                                     << 0x00000020U) 
                                    | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__0__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[2U])))) 
                                | (((- (QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1258))) 
                                    & (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__1__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[1U])) 
                                        << 0x00000020U) 
                                       | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__1__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[0U])))) 
                                   | (((- (QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1257))) 
                                       & (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__1__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[3U])) 
                                           << 0x00000020U) 
                                          | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__1__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[2U])))) 
                                      | (((- (QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1256))) 
                                          & (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__2__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[1U])) 
                                              << 0x00000020U) 
                                             | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__2__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[0U])))) 
                                         | (((- (QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1255))) 
                                             & (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__2__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[3U])) 
                                                 << 0x00000020U) 
                                                | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__2__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[2U])))) 
                                            | (((- (QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1253))) 
                                                & (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__3__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[3U])) 
                                                    << 0x00000020U) 
                                                   | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__3__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[2U])))) 
                                               | ((- (QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1254))) 
                                                  & (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__3__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[1U])) 
                                                      << 0x00000020U) 
                                                     | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__3__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[0U])))))))))))))) 
            >> 0x00000018U) | ((IData)((((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__refill_core_rsp_valid)
                                          ? (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__refill_core_rsp[2U])) 
                                              << 0x00000038U) 
                                             | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__refill_core_rsp[1U])) 
                                                 << 0x00000018U) 
                                                | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__refill_core_rsp[0U])) 
                                                   >> 8U)))
                                          : ((6U == vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__uc_fsm_q)
                                              ? ((0x00000200U 
                                                  & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__req_op_q))
                                                  ? 
                                                 ((3U 
                                                   == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__req_size_q))
                                                   ? (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__uc_sc_retcode_q))
                                                   : 
                                                  (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__uc_sc_retcode_q)) 
                                                    << 0x00000020U) 
                                                   | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__uc_sc_retcode_q))))
                                                  : vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__rsp_rdata_q)
                                              : (((- (QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1260))) 
                                                  & (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__0__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[1U])) 
                                                      << 0x00000020U) 
                                                     | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__0__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[0U])))) 
                                                 | (((- (QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1259))) 
                                                     & (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__0__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[3U])) 
                                                         << 0x00000020U) 
                                                        | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__0__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[2U])))) 
                                                    | (((- (QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1258))) 
                                                        & (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__1__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[1U])) 
                                                            << 0x00000020U) 
                                                           | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__1__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[0U])))) 
                                                       | (((- (QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1257))) 
                                                           & (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__1__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[3U])) 
                                                               << 0x00000020U) 
                                                              | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__1__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[2U])))) 
                                                          | (((- (QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1256))) 
                                                              & (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__2__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[1U])) 
                                                                  << 0x00000020U) 
                                                                 | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__2__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[0U])))) 
                                                             | (((- (QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1255))) 
                                                                 & (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__2__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[3U])) 
                                                                     << 0x00000020U) 
                                                                    | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__2__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[2U])))) 
                                                                | (((- (QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1253))) 
                                                                    & (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__3__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[3U])) 
                                                                        << 0x00000020U) 
                                                                       | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__3__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[2U])))) 
                                                                   | ((- (QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1254))) 
                                                                      & (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__3__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[1U])) 
                                                                          << 0x00000020U) 
                                                                         | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__3__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[0U]))))))))))))) 
                                        >> 0x00000020U)) 
                               << 8U));
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp[2U] 
        = ((IData)((((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__refill_core_rsp_valid)
                      ? (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__refill_core_rsp[2U])) 
                          << 0x00000038U) | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__refill_core_rsp[1U])) 
                                              << 0x00000018U) 
                                             | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__refill_core_rsp[0U])) 
                                                >> 8U)))
                      : ((6U == vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__uc_fsm_q)
                          ? ((0x00000200U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__req_op_q))
                              ? ((3U == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__req_size_q))
                                  ? (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__uc_sc_retcode_q))
                                  : (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__uc_sc_retcode_q)) 
                                      << 0x00000020U) 
                                     | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__uc_sc_retcode_q))))
                              : vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__rsp_rdata_q)
                          : (((- (QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1260))) 
                              & (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__0__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[1U])) 
                                  << 0x00000020U) | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__0__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[0U])))) 
                             | (((- (QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1259))) 
                                 & (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__0__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[3U])) 
                                     << 0x00000020U) 
                                    | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__0__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[2U])))) 
                                | (((- (QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1258))) 
                                    & (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__1__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[1U])) 
                                        << 0x00000020U) 
                                       | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__1__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[0U])))) 
                                   | (((- (QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1257))) 
                                       & (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__1__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[3U])) 
                                           << 0x00000020U) 
                                          | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__1__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[2U])))) 
                                      | (((- (QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1256))) 
                                          & (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__2__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[1U])) 
                                              << 0x00000020U) 
                                             | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__2__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[0U])))) 
                                         | (((- (QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1255))) 
                                             & (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__2__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[3U])) 
                                                 << 0x00000020U) 
                                                | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__2__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[2U])))) 
                                            | (((- (QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1253))) 
                                                & (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__3__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[3U])) 
                                                    << 0x00000020U) 
                                                   | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__3__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[2U])))) 
                                               | ((- (QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1254))) 
                                                  & (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__3__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[1U])) 
                                                      << 0x00000020U) 
                                                     | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__hpdcache_memarray_i__DOT____Vcellout__data_sram_row_gen__BRA__3__KET____DOT__data_sram_col_gen__BRA__0__KET____DOT__data_sram_wbyteenable_gen__DOT__data_sram__rdata[0U]))))))))))))) 
                    >> 0x00000020U)) >> 0x00000018U);
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__data_way 
        = ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__refill_write_data)
            ? ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_miss_handler_i__DOT__refill_way_bypass)
                ? (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__refill_read_victim_way)
                : (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_miss_handler_i__DOT__refill_way_q))
            : ((8U == vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_uc_i__DOT__uc_fsm_q)
                ? (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__uc_dir_amo_hit_way)
                : (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__st1_dir_hit)));
    __Vilp1 = 0U;
    while ((__Vilp1 <= 0x0000003fU)) {
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__plru_i__DOT__plru_d[__Vilp1] 
            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__plru_i__DOT__plru_q
            [__Vilp1];
        __Vilp1 = ((IData)(1U) + __Vilp1);
    }
    if (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__refill_write_dir) {
        if (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__refill_updt_plru) {
            VL_ASSIGNSEL_WI(2048, 8, (0x000007ffU & 
                                      ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__refill_set) 
                                       << 3U)), vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__plru_i__DOT__plru_d, 
                            ((0x000000ffU == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__plru_i__DOT__repl_plru))
                              ? (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__refill_read_victim_way)
                              : (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__plru_i__DOT__repl_plru)));
        }
    } else if (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__plru_updt) {
        VL_ASSIGNSEL_WI(2048, 8, (0x000007ffU & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__dir_req_set_q) 
                                                 << 3U)), vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__plru_i__DOT__plru_d, 
                        ((0x000000ffU == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__plru_i__DOT__updt_plru))
                          ? (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__plru_updt_way)
                          : (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_ctrl_i__DOT__hpdcache_memctrl_i__DOT__plru_i__DOT__updt_plru)));
    }
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1225 = (1U 
                                                   & (((~ (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1226)) 
                                                       & (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[2U] 
                                                          >> 5U)) 
                                                      | ((~ 
                                                          (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[2U] 
                                                           >> 5U)) 
                                                         | ((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[2U] 
                                                             >> 5U) 
                                                            & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1226)))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 = ((0x00000020U 
                                                  & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[2U])
                                                  ? 
                                                 ((- (QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1226))) 
                                                  & (1ULL 
                                                     | ((QData)((IData)(
                                                                        ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__itab
                                                                          [
                                                                          (7U 
                                                                           & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_scoreboard__DOT__commit_pointer_q))][1U] 
                                                                          << 0x0000001fU) 
                                                                         | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__itab
                                                                            [
                                                                            (7U 
                                                                             & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_scoreboard__DOT__commit_pointer_q))][0U] 
                                                                            >> 1U)))) 
                                                        << 1U)))
                                                  : 
                                                 (1ULL 
                                                  | ((QData)((IData)(
                                                                     ((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[6U] 
                                                                       << 0x00000010U) 
                                                                      | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[5U] 
                                                                         >> 0x00000010U)))) 
                                                     << 1U)));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[0U][0U] 
        = ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp[0U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[0U][1U] 
        = ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp[1U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[0U][2U] 
        = ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp[2U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[1U][0U] 
        = ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp[0U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[1U][1U] 
        = ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp[1U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[1U][2U] 
        = ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp[2U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[2U][0U] 
        = ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp[0U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[2U][1U] 
        = ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp[1U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[2U][2U] 
        = ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp[2U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[3U][0U] 
        = ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp[0U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[3U][1U] 
        = ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp[1U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[3U][2U] 
        = ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp[2U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[4U][0U] 
        = ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp[0U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[4U][1U] 
        = ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp[1U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[4U][2U] 
        = ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp[2U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[5U][0U] 
        = ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp[0U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[5U][1U] 
        = ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp[1U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[5U][2U] 
        = ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp[2U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp_valid[0U] 
        = ((IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp_valid) 
           & (0U == (0x000000e0U & ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp[0U])));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp_valid[1U] 
        = ((IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp_valid) 
           & (0x00000020U == (0x000000e0U & ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp[0U])));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp_valid[2U] 
        = ((IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp_valid) 
           & (0x00000040U == (0x000000e0U & ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp[0U])));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp_valid[3U] 
        = ((IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp_valid) 
           & (0x00000060U == (0x000000e0U & ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp[0U])));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp_valid[4U] 
        = ((IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp_valid) 
           & (0x00000080U == (0x000000e0U & ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp[0U])));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp_valid[5U] 
        = ((IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp_valid) 
           & (0x000000a0U == (0x000000e0U & ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_rsp[0U])));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2889 = (0x000001ffU 
                                                   & (- (IData)((IData)(
                                                                        (6ULL 
                                                                         == 
                                                                         (0x000000000000001eULL 
                                                                          & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16))))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2914 = (0x000001ffU 
                                                   & (- (IData)((IData)(
                                                                        (0x0000000000002000ULL 
                                                                         == 
                                                                         (0x000000000c00e000ULL 
                                                                          & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16))))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1873 = (IData)(
                                                          (0x0000000000008000ULL 
                                                           == 
                                                           (0x0000000003e0e000ULL 
                                                            & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_73 = ((0U 
                                                  == 
                                                  (3U 
                                                   & (IData)(
                                                             (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                              >> 1U))))
                                                  ? 
                                                 ((1U 
                                                   & (IData)(
                                                             (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                              >> 0x00000010U)))
                                                   ? 
                                                  ((1U 
                                                    & (IData)(
                                                              (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                               >> 0x0000000fU)))
                                                    ? 
                                                   ((1U 
                                                     & (IData)(
                                                               (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                >> 0x0000000eU)))
                                                     ? 8U
                                                     : 7U)
                                                    : 
                                                   ((1U 
                                                     & (IData)(
                                                               (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                >> 0x0000000eU)))
                                                     ? 6U
                                                     : 
                                                    ((1U 
                                                      & (IData)(
                                                                (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                 >> 0x0000000dU)))
                                                      ? 1U
                                                      : 
                                                     ((1U 
                                                       & (IData)(
                                                                 (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                  >> 0x0000000cU)))
                                                       ? 
                                                      ((1U 
                                                        & (IData)(
                                                                  (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                   >> 0x0000000bU)))
                                                        ? 
                                                       ((1U 
                                                         & (IData)(
                                                                   (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                    >> 7U)))
                                                         ? 1U
                                                         : 0x2bU)
                                                        : 0x2aU)
                                                       : 
                                                      ((1U 
                                                        & (IData)(
                                                                  (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                   >> 0x0000000bU)))
                                                        ? 
                                                       ((1U 
                                                         & (IData)(
                                                                   (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                    >> 7U)))
                                                         ? 0x29U
                                                         : 0x28U)
                                                        : 0x27U)))))
                                                   : 
                                                  ((1U 
                                                    & (IData)(
                                                              (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                               >> 0x0000000fU)))
                                                    ? 
                                                   ((1U 
                                                     & (IData)(
                                                               (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                >> 0x0000000eU)))
                                                     ? 5U
                                                     : 4U)
                                                    : 
                                                   ((1U 
                                                     & (IData)(
                                                               (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                >> 0x0000000eU)))
                                                     ? 3U
                                                     : 
                                                    ((0U 
                                                      == 
                                                      (0x000000ffU 
                                                       & (IData)(
                                                                 (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                  >> 6U))))
                                                      ? 1U
                                                      : 2U))))
                                                  : 
                                                 ((1U 
                                                   == 
                                                   (3U 
                                                    & (IData)(
                                                              (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                               >> 1U))))
                                                   ? 
                                                  ((1U 
                                                    & (IData)(
                                                              (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                               >> 0x00000010U)))
                                                    ? 
                                                   ((1U 
                                                     & (IData)(
                                                               (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                >> 0x0000000fU)))
                                                     ? 
                                                    ((1U 
                                                      & (IData)(
                                                                (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                 >> 0x0000000eU)))
                                                      ? 0x1aU
                                                      : 0x19U)
                                                     : 
                                                    ((1U 
                                                      & (IData)(
                                                                (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                 >> 0x0000000eU)))
                                                      ? 0x18U
                                                      : 
                                                     ((0U 
                                                       == 
                                                       (3U 
                                                        & (IData)(
                                                                  (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                   >> 0x0000000bU))))
                                                       ? 0x0fU
                                                       : 
                                                      ((1U 
                                                        == 
                                                        (3U 
                                                         & (IData)(
                                                                   (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                    >> 0x0000000bU))))
                                                        ? 0x10U
                                                        : 
                                                       ((2U 
                                                         == 
                                                         (3U 
                                                          & (IData)(
                                                                    (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                     >> 0x0000000bU))))
                                                         ? 0x11U
                                                         : 
                                                        ((1U 
                                                          & (IData)(
                                                                    (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                     >> 0x0000000dU)))
                                                          ? 
                                                         ((0U 
                                                           == 
                                                           (3U 
                                                            & (IData)(
                                                                      (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                       >> 6U))))
                                                           ? 0x16U
                                                           : 
                                                          ((1U 
                                                            == 
                                                            (3U 
                                                             & (IData)(
                                                                       (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                        >> 6U))))
                                                            ? 0x17U
                                                            : 
                                                           ((2U 
                                                             == 
                                                             (3U 
                                                              & (IData)(
                                                                        (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                         >> 6U))))
                                                             ? 0x32U
                                                             : 
                                                            ((1U 
                                                              & (IData)(
                                                                        (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                         >> 5U)))
                                                              ? 
                                                             ((1U 
                                                               & (IData)(
                                                                         (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                          >> 4U)))
                                                               ? 1U
                                                               : 
                                                              ((1U 
                                                                & (IData)(
                                                                          (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                           >> 3U)))
                                                                ? 0x31U
                                                                : 0x30U))
                                                              : 
                                                             ((1U 
                                                               & (IData)(
                                                                         (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                          >> 4U)))
                                                               ? 
                                                              ((1U 
                                                                & (IData)(
                                                                          (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                           >> 3U)))
                                                                ? 0x2fU
                                                                : 0x2eU)
                                                               : 
                                                              ((1U 
                                                                & (IData)(
                                                                          (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                           >> 3U)))
                                                                ? 0x2dU
                                                                : 0x2cU))))))
                                                          : 
                                                         ((0U 
                                                           == 
                                                           (3U 
                                                            & (IData)(
                                                                      (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                       >> 6U))))
                                                           ? 0x12U
                                                           : 
                                                          ((1U 
                                                            == 
                                                            (3U 
                                                             & (IData)(
                                                                       (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                        >> 6U))))
                                                            ? 0x13U
                                                            : 
                                                           ((2U 
                                                             == 
                                                             (3U 
                                                              & (IData)(
                                                                        (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                         >> 6U))))
                                                             ? 0x14U
                                                             : 0x15U)))))))))
                                                    : 
                                                   ((1U 
                                                     & (IData)(
                                                               (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                >> 0x0000000fU)))
                                                     ? 
                                                    ((1U 
                                                      & (IData)(
                                                                (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                 >> 0x0000000eU)))
                                                      ? 
                                                     ((2U 
                                                       == 
                                                       (0x0000001fU 
                                                        & (IData)(
                                                                  (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                   >> 8U))))
                                                       ? 0x0dU
                                                       : 0x0eU)
                                                      : 0x0cU)
                                                     : 
                                                    ((1U 
                                                      & (IData)(
                                                                (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                 >> 0x0000000eU)))
                                                      ? 0x0bU
                                                      : 
                                                     ((0U 
                                                       == 
                                                       (0x0000001fU 
                                                        & (IData)(
                                                                  (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                   >> 8U))))
                                                       ? 9U
                                                       : 0x0aU))))
                                                   : 
                                                  (((1U 
                                                     & (IData)(
                                                               (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                >> 0x00000010U)))
                                                     ? 
                                                    ((1U 
                                                      & (IData)(
                                                                (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                 >> 0x0000000fU)))
                                                      ? 
                                                     ((1U 
                                                       & (IData)(
                                                                 (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                  >> 0x0000000eU)))
                                                       ? 0x26U
                                                       : 0x25U)
                                                      : 
                                                     ((1U 
                                                       & (IData)(
                                                                 (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                  >> 0x0000000eU)))
                                                       ? 0x24U
                                                       : 
                                                      ((1U 
                                                        & (IData)(
                                                                  (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                   >> 0x0000000dU)))
                                                        ? 
                                                       ((0U 
                                                         == 
                                                         (0x0000001fU 
                                                          & (IData)(
                                                                    (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                     >> 3U))))
                                                         ? 
                                                        ((0U 
                                                          == 
                                                          (0x0000001fU 
                                                           & (IData)(
                                                                     (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                      >> 8U))))
                                                          ? 0x21U
                                                          : 0x22U)
                                                         : 0x23U)
                                                        : 
                                                       ((0U 
                                                         == 
                                                         (0x0000001fU 
                                                          & (IData)(
                                                                    (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                     >> 3U))))
                                                         ? 0x1fU
                                                         : 0x20U))))
                                                     : 
                                                    ((1U 
                                                      & (IData)(
                                                                (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                 >> 0x0000000fU)))
                                                      ? 
                                                     ((1U 
                                                       & (IData)(
                                                                 (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                  >> 0x0000000eU)))
                                                       ? 0x1eU
                                                       : 0x1dU)
                                                      : 
                                                     ((1U 
                                                       & (IData)(
                                                                 (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                  >> 0x0000000eU)))
                                                       ? 0x1cU
                                                       : 0x1bU))) 
                                                   & (- (IData)(
                                                                (2U 
                                                                 == 
                                                                 (3U 
                                                                  & (IData)(
                                                                            (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                             >> 1U)))))))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2960 = ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16) 
                                                   & ((~ 
                                                       (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[0U] 
                                                        >> 1U)) 
                                                      & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1225)));
    __VExpandSel_Lsb_1 = (0x0000007fU & ((IData)(0x0000000eU) 
                                         * (7U & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[1U][0U] 
                                                  >> 2U))));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_load_unit__DOT__ldbuf_rdata 
        = ((0x6fU >= (0x0000007fU & ((IData)(0x0000000eU) 
                                     * (7U & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[1U][0U] 
                                              >> 2U)))))
            ? (0x00003fffU & (((0U == (0x0000001fU 
                                       & __VExpandSel_Lsb_1))
                                ? 0U : (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_load_unit__DOT__ldbuf_q
                                        [(((IData)(0x0000000dU) 
                                           + __VExpandSel_Lsb_1) 
                                          >> 5U)] << 
                                        ((IData)(0x00000020U) 
                                         - (0x0000001fU 
                                            & __VExpandSel_Lsb_1)))) 
                              | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_load_unit__DOT__ldbuf_q
                                 [(__VExpandSel_Lsb_1 
                                   >> 5U)] >> (0x0000001fU 
                                               & __VExpandSel_Lsb_1))))
            : 0U);
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_hpdcache_store_if_adapter__DOT__store_amo_gen__DOT__amo_resp_word 
        = ((0x00000010U & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__genblk1__DOT__i_amo_buffer__DOT__amo_data_out[2U])
            ? ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[3U][2U] 
                << 0x00000018U) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[3U][1U] 
                                   >> 8U)) : ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[3U][1U] 
                                               << 0x00000018U) 
                                              | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[3U][0U] 
                                                 >> 8U)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3169 = (
                                                   (~ 
                                                    ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_load_unit__DOT__ldbuf_flushed_q) 
                                                     >> 
                                                     (7U 
                                                      & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[1U][0U] 
                                                         >> 2U)))) 
                                                   & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp_valid[1U]);
    __VdfgRegularize_h6e95ff9d_0_3172 = ((6U == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_load_unit__DOT__state_q)) 
                                         & ((~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp_valid[1U])) 
                                            & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__store_exception_ex_id[0U]));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__genblk1__DOT__i_amo_buffer__DOT____Vcellinp__i_amo_fifo__pop_i 
        = (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp_valid[3U] 
           & (7U == (7U & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[3U][0U] 
                           >> 2U))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_618 = ((8U 
                                                   | (7U 
                                                      & (IData)(
                                                                (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                 >> 3U)))) 
                                                  & (- (IData)(
                                                               (1U 
                                                                & ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_73) 
                                                                   >> 1U)))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1211 = (
                                                   (8U 
                                                    | (7U 
                                                       & (IData)(
                                                                 (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                  >> 3U)))) 
                                                   & (- (IData)(
                                                                (1U 
                                                                 & (~ 
                                                                    ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_73) 
                                                                     >> 1U))))));
    if ((1U & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_73))) {
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1880 
            = (8U | (7U & (IData)((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                   >> 8U))));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1881 
            = (0x0000001fU & (IData)((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                      >> 8U)));
    } else {
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1880 = 2U;
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1881 
            = (0x0000001fU & (8U | (7U & (IData)((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                  >> 8U)))));
    }
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2872 = (
                                                   (8U 
                                                    | (7U 
                                                       & (IData)(
                                                                 (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                  >> 8U)))) 
                                                   & (- (IData)(
                                                                (1U 
                                                                 & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_73)))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2961 = (0x0000001fU 
                                                   & ((- (IData)(
                                                                 (1U 
                                                                  & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_73)))) 
                                                      & (IData)(
                                                                (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                 >> 8U))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2962 = (0x0000001fU 
                                                   & ((- (IData)(
                                                                 (1U 
                                                                  & (~ (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_73))))) 
                                                      & (IData)(
                                                                (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                 >> 8U))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2963 = (0x0000001fU 
                                                   & ((- (IData)(
                                                                 (1U 
                                                                  & (~ (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_73))))) 
                                                      & (IData)(
                                                                (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                 >> 3U))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_199 = (IData)(
                                                         (2U 
                                                          == 
                                                          (3U 
                                                           & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_73))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2862 = (IData)(
                                                          (0U 
                                                           == 
                                                           (0x0cU 
                                                            & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_73))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_625 = (IData)(
                                                         ((6ULL 
                                                           == 
                                                           (6ULL 
                                                            & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                          & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2960)));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_load_unit__DOT__shifted_data 
        = ((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[1U][2U])) 
             << 0x00000038U) | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[1U][1U])) 
                                 << 0x00000018U) | 
                                ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[1U][0U])) 
                                 >> 8U))) >> (0x00000038U 
                                              & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_load_unit__DOT__ldbuf_rdata) 
                                                 >> 5U)));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_load_unit__DOT__rdata_sign_bit 
        = ((0x62U == (0x000000ffU & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_load_unit__DOT__ldbuf_rdata))) 
           | ((0x63U == (0x000000ffU & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_load_unit__DOT__ldbuf_rdata))) 
              | ((0x64U == (0x000000ffU & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_load_unit__DOT__ldbuf_rdata))) 
                 | (((((((2U & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[1U][2U] 
                                >> 6U)) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[1U][1U] 
                                           >> 0x0000001fU)) 
                        << 6U) | (((2U & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[1U][1U] 
                                          >> 0x00000016U)) 
                                   | (1U & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[1U][1U] 
                                            >> 0x0000000fU))) 
                                  << 4U)) | ((((2U 
                                                & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[1U][1U] 
                                                   >> 6U)) 
                                               | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[1U][0U] 
                                                  >> 0x0000001fU)) 
                                              << 2U) 
                                             | ((2U 
                                                 & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[1U][0U] 
                                                    >> 0x00000016U)) 
                                                | (1U 
                                                   & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[1U][0U] 
                                                      >> 0x0000000fU))))) 
                     >> (7U & (((0x28U == (0x000000ffU 
                                           & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_load_unit__DOT__ldbuf_rdata))) 
                                | ((0x36U == (0x000000ffU 
                                              & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_load_unit__DOT__ldbuf_rdata))) 
                                   | (0x62U == (0x000000ffU 
                                                & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_load_unit__DOT__ldbuf_rdata)))))
                                ? ((IData)(3U) + ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_load_unit__DOT__ldbuf_rdata) 
                                                  >> 8U))
                                : (((0x2bU == (0x000000ffU 
                                               & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_load_unit__DOT__ldbuf_rdata))) 
                                    | ((0x33U == (0x000000ffU 
                                                  & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_load_unit__DOT__ldbuf_rdata))) 
                                       | (0x63U == 
                                          (0x000000ffU 
                                           & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_load_unit__DOT__ldbuf_rdata)))))
                                    ? ((IData)(1U) 
                                       + ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_load_unit__DOT__ldbuf_rdata) 
                                          >> 8U)) : 
                                   ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_load_unit__DOT__ldbuf_rdata) 
                                    >> 8U))))) & ((0x28U 
                                                   == 
                                                   (0x000000ffU 
                                                    & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_load_unit__DOT__ldbuf_rdata))) 
                                                  | ((0x2bU 
                                                      == 
                                                      (0x000000ffU 
                                                       & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_load_unit__DOT__ldbuf_rdata))) 
                                                     | ((0x36U 
                                                         == 
                                                         (0x000000ffU 
                                                          & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_load_unit__DOT__ldbuf_rdata))) 
                                                        | ((0x33U 
                                                            == 
                                                            (0x000000ffU 
                                                             & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_load_unit__DOT__ldbuf_rdata))) 
                                                           | ((0x2eU 
                                                               == 
                                                               (0x000000ffU 
                                                                & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_load_unit__DOT__ldbuf_rdata))) 
                                                              | (0x31U 
                                                                 == 
                                                                 (0x000000ffU 
                                                                  & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_load_unit__DOT__ldbuf_rdata))))))))))));
    __VdfgRegularize_h6e95ff9d_0_1836 = ((2U == (3U 
                                                 & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__genblk1__DOT__i_amo_buffer__DOT__amo_data_out[0U]))
                                          ? (((QData)((IData)(
                                                              (- (IData)(
                                                                         (ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_hpdcache_store_if_adapter__DOT__store_amo_gen__DOT__amo_resp_word 
                                                                          >> 0x0000001fU))))) 
                                              << 0x00000020U) 
                                             | (QData)((IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_hpdcache_store_if_adapter__DOT__store_amo_gen__DOT__amo_resp_word)))
                                          : (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[3U][2U])) 
                                              << 0x00000038U) 
                                             | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[3U][1U])) 
                                                 << 0x00000018U) 
                                                | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_rsp[3U][0U])) 
                                                   >> 8U))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1330 = ((IData)(__VdfgRegularize_h6e95ff9d_0_3172) 
                                                   & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__ld_valid_i));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1285 = (
                                                   (4U 
                                                    != (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_load_unit__DOT__state_q)) 
                                                   & (IData)(__VdfgRegularize_h6e95ff9d_0_3172));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1288 = (
                                                   (0U 
                                                    != (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__genblk1__DOT__i_amo_buffer__DOT__i_amo_fifo__DOT__status_cnt_q)) 
                                                   & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__genblk1__DOT__i_amo_buffer__DOT____Vcellinp__i_amo_fifo__pop_i));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2863 = (
                                                   ((2U 
                                                     & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_73))
                                                     ? 
                                                    ((8U 
                                                      | (7U 
                                                         & (IData)(
                                                                   (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                    >> 8U)))) 
                                                     & (- (IData)(
                                                                  (1U 
                                                                   & (~ (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_73))))))
                                                     : 
                                                    (8U 
                                                     | (7U 
                                                        & (IData)(
                                                                  (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                   >> 8U))))) 
                                                   & (- (IData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2862))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2958 = ((IData)(
                                                           (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                            >> 7U)) 
                                                   & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_625));
    __VdfgRegularize_h6e95ff9d_0_624 = ((~ (IData)(
                                                   (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                    >> 7U))) 
                                        & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_625));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_657 = ((0x00ffffffffffff00ULL 
                                                   & ((- (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_load_unit__DOT__rdata_sign_bit))) 
                                                      << 8U)) 
                                                  | (QData)((IData)(
                                                                    (0x000000ffU 
                                                                     & (IData)(
                                                                               (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_load_unit__DOT__shifted_data 
                                                                                >> 8U))))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_658 = (((QData)((IData)(
                                                                   (- (IData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_load_unit__DOT__rdata_sign_bit))))) 
                                                   << 0x00000018U) 
                                                  | (QData)((IData)(
                                                                    (0x00ffffffU 
                                                                     & (IData)(
                                                                               (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_load_unit__DOT__shifted_data 
                                                                                >> 8U))))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_935 = ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__genblk1__DOT__i_amo_buffer__DOT____Vcellinp__i_amo_fifo__pop_i)
                                                   ? __VdfgRegularize_h6e95ff9d_0_1836
                                                   : 
                                                  (((QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                    << 0x0000002cU) 
                                                   | (((QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[10U])) 
                                                       << 0x0000000cU) 
                                                      | ((QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[9U])) 
                                                         >> 0x00000014U))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2894 = (IData)(
                                                          ((0x0000000000000060ULL 
                                                            == 
                                                            (0x0000000000000070ULL 
                                                             & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                           & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2958)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2915 = (IData)(
                                                          ((0x0000000000000060ULL 
                                                            == 
                                                            (0x0000000000000070ULL 
                                                             & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                           & (IData)(__VdfgRegularize_h6e95ff9d_0_624)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2957 = (IData)(
                                                          ((0x0000000000000078ULL 
                                                            == 
                                                            (0x0000000000000078ULL 
                                                             & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                           & (IData)(__VdfgRegularize_h6e95ff9d_0_624)));
    __VdfgRegularize_h6e95ff9d_0_2956 = ((IData)((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                  >> 6U)) 
                                         & (IData)(__VdfgRegularize_h6e95ff9d_0_624));
    __VdfgRegularize_h6e95ff9d_0_1224 = ((~ (IData)(
                                                    (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                     >> 6U))) 
                                         & (IData)(__VdfgRegularize_h6e95ff9d_0_624));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_156 = (0x00ffffffffffffffULL 
                                                  & ((0x62U 
                                                      == 
                                                      (0x000000ffU 
                                                       & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_load_unit__DOT__ldbuf_rdata)))
                                                      ? vlSelfRef.__VdfgRegularize_h6e95ff9d_0_658
                                                      : 
                                                     ((0x63U 
                                                       == 
                                                       (0x000000ffU 
                                                        & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_load_unit__DOT__ldbuf_rdata)))
                                                       ? vlSelfRef.__VdfgRegularize_h6e95ff9d_0_657
                                                       : 
                                                      ((0x64U 
                                                        == 
                                                        (0x000000ffU 
                                                         & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_load_unit__DOT__ldbuf_rdata)))
                                                        ? 
                                                       (- (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_load_unit__DOT__rdata_sign_bit)))
                                                        : 
                                                       (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_load_unit__DOT__shifted_data 
                                                        >> 8U)))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1219 = (
                                                   (~ (IData)(
                                                              (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                               >> 3U))) 
                                                   & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2894));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_623 = ((~ (IData)(
                                                             (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                              >> 5U))) 
                                                  & (IData)(__VdfgRegularize_h6e95ff9d_0_2956));
    __VdfgRegularize_h6e95ff9d_0_1220 = (IData)(((0x0000000000000030ULL 
                                                  == 
                                                  (0x0000000000000038ULL 
                                                   & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                 & (IData)(__VdfgRegularize_h6e95ff9d_0_2956)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2954 = (
                                                   (~ (IData)(
                                                              (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                               >> 5U))) 
                                                   & (IData)(__VdfgRegularize_h6e95ff9d_0_1224));
    __VdfgRegularize_h6e95ff9d_0_1221 = (IData)(((0x0000000000000030ULL 
                                                  == 
                                                  (0x0000000000000038ULL 
                                                   & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                 & (IData)(__VdfgRegularize_h6e95ff9d_0_1224)));
    __VdfgRegularize_h6e95ff9d_0_2955 = ((IData)((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                  >> 5U)) 
                                         & (IData)(__VdfgRegularize_h6e95ff9d_0_1224));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2893 = (IData)(
                                                          ((6ULL 
                                                            == 
                                                            (6ULL 
                                                             & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                           & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1219)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2919 = (
                                                   (~ (IData)(
                                                              (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                               >> 4U))) 
                                                   & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_623));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2920 = ((IData)(
                                                           (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                            >> 4U)) 
                                                   & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_623));
    __VdfgRegularize_h6e95ff9d_0_2921 = (IData)(((0x000000000000001eULL 
                                                  == 
                                                  (0x000000000000001eULL 
                                                   & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                 & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_623)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2911 = (IData)(
                                                          ((4ULL 
                                                            == 
                                                            (6ULL 
                                                             & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                           & (IData)(__VdfgRegularize_h6e95ff9d_0_1220)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2912 = (
                                                   (~ (IData)(
                                                              (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                               >> 2U))) 
                                                   & (IData)(__VdfgRegularize_h6e95ff9d_0_1220));
    __VdfgRegularize_h6e95ff9d_0_2913 = (IData)(((6ULL 
                                                  == 
                                                  (6ULL 
                                                   & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                 & (IData)(__VdfgRegularize_h6e95ff9d_0_1220)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2935 = (IData)(
                                                          ((4ULL 
                                                            == 
                                                            (6ULL 
                                                             & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                           & (IData)(__VdfgRegularize_h6e95ff9d_0_1221)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2936 = (
                                                   (~ (IData)(
                                                              (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                               >> 2U))) 
                                                   & (IData)(__VdfgRegularize_h6e95ff9d_0_1221));
    __VdfgRegularize_h6e95ff9d_0_2937 = (IData)(((6ULL 
                                                  == 
                                                  (6ULL 
                                                   & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                 & (IData)(__VdfgRegularize_h6e95ff9d_0_1221)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2953 = (IData)(
                                                          ((0x0000000000000018ULL 
                                                            == 
                                                            (0x0000000000000018ULL 
                                                             & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                           & (IData)(__VdfgRegularize_h6e95ff9d_0_2955)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2952 = (
                                                   (~ (IData)(
                                                              (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                               >> 4U))) 
                                                   & (IData)(__VdfgRegularize_h6e95ff9d_0_2955));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2892 = (
                                                   (~ (IData)(
                                                              (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                               >> 0x0000000fU))) 
                                                   & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2893));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2918 = (IData)(
                                                          ((0x0000000000004000ULL 
                                                            == 
                                                            (0x000000000000e000ULL 
                                                             & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                           & (IData)(__VdfgRegularize_h6e95ff9d_0_2921)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2917 = (
                                                   (2U 
                                                    != 
                                                    (7U 
                                                     & (IData)(
                                                               (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                >> 0x0000000dU)))) 
                                                   & (IData)(__VdfgRegularize_h6e95ff9d_0_2921));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2910 = ((IData)(
                                                           (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                            >> 0x00000020U)) 
                                                   & (IData)(__VdfgRegularize_h6e95ff9d_0_2913));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2909 = (
                                                   (~ (IData)(
                                                              (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                               >> 0x00000020U))) 
                                                   & (IData)(__VdfgRegularize_h6e95ff9d_0_2913));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2934 = (IData)(
                                                          ((0ULL 
                                                            == 
                                                            (0x000000000000e000ULL 
                                                             & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                           & (IData)(__VdfgRegularize_h6e95ff9d_0_2937)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2933 = (
                                                   (0U 
                                                    != 
                                                    (7U 
                                                     & (IData)(
                                                               (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                >> 0x0000000dU)))) 
                                                   & (IData)(__VdfgRegularize_h6e95ff9d_0_2937));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1223 = (
                                                   (~ (IData)(
                                                              (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                               >> 3U))) 
                                                   & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2952));
    __VdfgRegularize_h6e95ff9d_0_2891 = ((~ (IData)(
                                                    (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                     >> 0x0000000eU))) 
                                         & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2892));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2916 = (IData)(
                                                          ((0x0000000000006000ULL 
                                                            == 
                                                            (0x000000000000e000ULL 
                                                             & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                           & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2917)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1866 = (
                                                   ((3U 
                                                     != 
                                                     (7U 
                                                      & (IData)(
                                                                (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                 >> 0x0000000dU)))) 
                                                    & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2917)) 
                                                   | ((IData)(
                                                              ((0x000000000000000cULL 
                                                                == 
                                                                (0x000000000000000eULL 
                                                                 & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                               & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2920))) 
                                                      | ((IData)(
                                                                 ((0x0000000000000018ULL 
                                                                   == 
                                                                   (0x000000000000001cULL 
                                                                    & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                                  & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_623))) 
                                                         | ((~ (IData)(
                                                                       (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                        >> 3U))) 
                                                            & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2920)))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2908 = ((IData)(
                                                           (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                            >> 0x0000001fU)) 
                                                   & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2909));
    __VdfgRegularize_h6e95ff9d_0_2907 = ((~ (IData)(
                                                    (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                     >> 0x0000001fU))) 
                                         & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2909));
    __VdfgRegularize_h6e95ff9d_0_2932 = (IData)(((0x0000000000002000ULL 
                                                  == 
                                                  (0x000000000000e000ULL 
                                                   & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                 & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2933)));
    __VdfgRegularize_h6e95ff9d_0_2931 = ((1U != (7U 
                                                 & (IData)(
                                                           (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                            >> 0x0000000dU)))) 
                                         & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2933));
    __VdfgRegularize_h6e95ff9d_0_1222 = (IData)(((6ULL 
                                                  == 
                                                  (6ULL 
                                                   & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                 & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1223)));
    __VdfgRegularize_h6e95ff9d_0_2890 = ((~ (IData)(
                                                    (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                     >> 0x0000000dU))) 
                                         & (IData)(__VdfgRegularize_h6e95ff9d_0_2891));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2906 = ((IData)(
                                                           (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                            >> 0x0000001eU)) 
                                                   & (IData)(__VdfgRegularize_h6e95ff9d_0_2907));
    __VdfgRegularize_h6e95ff9d_0_2905 = ((~ (IData)(
                                                    (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                     >> 0x0000001eU))) 
                                         & (IData)(__VdfgRegularize_h6e95ff9d_0_2907));
    __VdfgRegularize_h6e95ff9d_0_2923 = ((0U != (0x0000007fU 
                                                 & (IData)(
                                                           (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                            >> 0x0000001aU)))) 
                                         & (IData)(__VdfgRegularize_h6e95ff9d_0_2932));
    __VdfgRegularize_h6e95ff9d_0_2930 = (IData)(((0x000000000000a000ULL 
                                                  == 
                                                  (0x000000000000e000ULL 
                                                   & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                 & (IData)(__VdfgRegularize_h6e95ff9d_0_2931)));
    __VdfgRegularize_h6e95ff9d_0_2951 = ((~ (IData)(
                                                    (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                     >> 0x0000000fU))) 
                                         & (IData)(__VdfgRegularize_h6e95ff9d_0_1222));
    __VdfgRegularize_h6e95ff9d_0_2945 = (IData)(((0x0000000000008000ULL 
                                                  == 
                                                  (0x000000000000c000ULL 
                                                   & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                 & (IData)(__VdfgRegularize_h6e95ff9d_0_1222)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1876 = (
                                                   ((~ (IData)(
                                                               (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                >> 6U))) 
                                                    & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2958)) 
                                                   | ((IData)(
                                                              ((0x00000000000000c0ULL 
                                                                == 
                                                                (0x00000000000000e0ULL 
                                                                 & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                               & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_625))) 
                                                      | (((~ (IData)(
                                                                     (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                      >> 2U))) 
                                                          & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1219)) 
                                                         | ((IData)(
                                                                    ((4ULL 
                                                                      == 
                                                                      (6ULL 
                                                                       & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                                     & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1219))) 
                                                            | (((9U 
                                                                 != 
                                                                 (0x0000007fU 
                                                                  & (IData)(
                                                                            (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                             >> 0x0000001aU)))) 
                                                                & (IData)(__VdfgRegularize_h6e95ff9d_0_2890)) 
                                                               | ((IData)(
                                                                          ((0x0000000024000000ULL 
                                                                            == 
                                                                            (0x00000001fc000000ULL 
                                                                             & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                                           & (IData)(__VdfgRegularize_h6e95ff9d_0_2890))) 
                                                                  | (((IData)(
                                                                              (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                               >> 0x0000000dU)) 
                                                                      & (IData)(__VdfgRegularize_h6e95ff9d_0_2891)) 
                                                                     | (((IData)(
                                                                                (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                                >> 0x0000000eU)) 
                                                                         & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2892)) 
                                                                        | (((IData)(
                                                                                (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                                >> 0x0000000fU)) 
                                                                            & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2893)) 
                                                                           | (((IData)(
                                                                                (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                                >> 3U)) 
                                                                               & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2894)) 
                                                                              | (IData)(
                                                                                ((0x00000000000000f0ULL 
                                                                                == 
                                                                                (0x00000000000000f0ULL 
                                                                                & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                                                & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_625)))))))))))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2904 = ((IData)(
                                                           (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                            >> 0x0000001dU)) 
                                                   & (IData)(__VdfgRegularize_h6e95ff9d_0_2905));
    __VdfgRegularize_h6e95ff9d_0_2903 = ((~ (IData)(
                                                    (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                     >> 0x0000001dU))) 
                                         & (IData)(__VdfgRegularize_h6e95ff9d_0_2905));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2922 = (
                                                   ((2U 
                                                     != 
                                                     (0x0000003fU 
                                                      & (IData)(
                                                                (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                 >> 0x0000001bU)))) 
                                                    & (IData)(__VdfgRegularize_h6e95ff9d_0_2923)) 
                                                   | ((IData)(
                                                              ((0x0000000010000000ULL 
                                                                == 
                                                                (0x00000001f8000000ULL 
                                                                 & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                               & (IData)(__VdfgRegularize_h6e95ff9d_0_2923))) 
                                                      | (IData)(
                                                                ((0ULL 
                                                                  == 
                                                                  (0x00000001fc000000ULL 
                                                                   & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                                 & (IData)(__VdfgRegularize_h6e95ff9d_0_2932)))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2928 = (IData)(
                                                          ((0ULL 
                                                            == 
                                                            (0x00000001fc000000ULL 
                                                             & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                           & (IData)(__VdfgRegularize_h6e95ff9d_0_2930)));
    __VdfgRegularize_h6e95ff9d_0_2927 = ((0U != (0x0000007fU 
                                                 & (IData)(
                                                           (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                            >> 0x0000001aU)))) 
                                         & (IData)(__VdfgRegularize_h6e95ff9d_0_2930));
    __VdfgRegularize_h6e95ff9d_0_2950 = ((~ (IData)(
                                                    (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                     >> 0x0000000eU))) 
                                         & (IData)(__VdfgRegularize_h6e95ff9d_0_2951));
    __VdfgRegularize_h6e95ff9d_0_2944 = ((IData)((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                  >> 0x0000000dU)) 
                                         & (IData)(__VdfgRegularize_h6e95ff9d_0_2945));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2901 = (
                                                   (~ (IData)(
                                                              (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                               >> 0x0000001cU))) 
                                                   & (IData)(__VdfgRegularize_h6e95ff9d_0_2903));
    __VdfgRegularize_h6e95ff9d_0_2902 = ((IData)((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                  >> 0x0000001cU)) 
                                         & (IData)(__VdfgRegularize_h6e95ff9d_0_2903));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2926 = (IData)(
                                                          ((0x0000000080000000ULL 
                                                            == 
                                                            (0x00000001fc000000ULL 
                                                             & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                           & (IData)(__VdfgRegularize_h6e95ff9d_0_2927)));
    __VdfgRegularize_h6e95ff9d_0_2925 = ((0x20U != 
                                          (0x0000007fU 
                                           & (IData)(
                                                     (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                      >> 0x0000001aU)))) 
                                         & (IData)(__VdfgRegularize_h6e95ff9d_0_2927));
    __VdfgRegularize_h6e95ff9d_0_2949 = ((IData)((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                  >> 0x0000000dU)) 
                                         & (IData)(__VdfgRegularize_h6e95ff9d_0_2950));
    __VdfgRegularize_h6e95ff9d_0_2943 = ((0U != (0x0000003fU 
                                                 & (IData)(
                                                           (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                            >> 0x0000001bU)))) 
                                         & (IData)(__VdfgRegularize_h6e95ff9d_0_2944));
    __VdfgRegularize_h6e95ff9d_0_2900 = ((~ (IData)(
                                                    (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                     >> 0x0000001bU))) 
                                         & (IData)(__VdfgRegularize_h6e95ff9d_0_2902));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2924 = (IData)(
                                                          ((0x00000000c0000000ULL 
                                                            == 
                                                            (0x00000001fc000000ULL 
                                                             & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                           & (IData)(__VdfgRegularize_h6e95ff9d_0_2925)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2929 = (
                                                   ((0x30U 
                                                     != 
                                                     (0x0000007fU 
                                                      & (IData)(
                                                                (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                 >> 0x0000001aU)))) 
                                                    & (IData)(__VdfgRegularize_h6e95ff9d_0_2925)) 
                                                   | ((5U 
                                                       != 
                                                       (7U 
                                                        & (IData)(
                                                                  (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                   >> 0x0000000dU)))) 
                                                      & (IData)(__VdfgRegularize_h6e95ff9d_0_2931)));
    __VdfgRegularize_h6e95ff9d_0_2948 = ((0U != (0x0000003fU 
                                                 & (IData)(
                                                           (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                            >> 0x0000001bU)))) 
                                         & (IData)(__VdfgRegularize_h6e95ff9d_0_2949));
    __VdfgRegularize_h6e95ff9d_0_2942 = ((0x10U != 
                                          (0x0000003fU 
                                           & (IData)(
                                                     (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                      >> 0x0000001bU)))) 
                                         & (IData)(__VdfgRegularize_h6e95ff9d_0_2943));
    __VdfgRegularize_h6e95ff9d_0_2899 = ((~ (IData)(
                                                    (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                     >> 0x0000001aU))) 
                                         & (IData)(__VdfgRegularize_h6e95ff9d_0_2900));
    __VdfgRegularize_h6e95ff9d_0_2947 = ((0x0aU != 
                                          (0x0000003fU 
                                           & (IData)(
                                                     (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                      >> 0x0000001bU)))) 
                                         & (IData)(__VdfgRegularize_h6e95ff9d_0_2948));
    __VdfgRegularize_h6e95ff9d_0_2941 = ((0x18U != 
                                          (0x0000003fU 
                                           & (IData)(
                                                     (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                      >> 0x0000001bU)))) 
                                         & (IData)(__VdfgRegularize_h6e95ff9d_0_2942));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2898 = (IData)(
                                                          ((0ULL 
                                                            == 
                                                            (0x000000000000e000ULL 
                                                             & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                           & (IData)(__VdfgRegularize_h6e95ff9d_0_2899)));
    __VdfgRegularize_h6e95ff9d_0_2897 = ((0U != (7U 
                                                 & (IData)(
                                                           (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                            >> 0x0000000dU)))) 
                                         & (IData)(__VdfgRegularize_h6e95ff9d_0_2899));
    __VdfgRegularize_h6e95ff9d_0_2946 = ((0x12U != 
                                          (0x0000003fU 
                                           & (IData)(
                                                     (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                      >> 0x0000001bU)))) 
                                         & (IData)(__VdfgRegularize_h6e95ff9d_0_2947));
    __VdfgRegularize_h6e95ff9d_0_2940 = ((0x12U != 
                                          (0x0000003fU 
                                           & (IData)(
                                                     (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                      >> 0x0000001bU)))) 
                                         & (IData)(__VdfgRegularize_h6e95ff9d_0_2941));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1874 = ((IData)(__VdfgRegularize_h6e95ff9d_0_2897) 
                                                   & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1873));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1875 = (
                                                   ((~ (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1873)) 
                                                    & (IData)(__VdfgRegularize_h6e95ff9d_0_2897)) 
                                                   | (((IData)(
                                                               (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                >> 0x0000001aU)) 
                                                       & (IData)(__VdfgRegularize_h6e95ff9d_0_2900)) 
                                                      | ((IData)(
                                                                 (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                  >> 0x0000001bU)) 
                                                         & (IData)(__VdfgRegularize_h6e95ff9d_0_2902))));
    __VdfgRegularize_h6e95ff9d_0_2939 = ((0x0287U != 
                                          (0x00000fffU 
                                           & (IData)(
                                                     (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                      >> 0x00000015U)))) 
                                         & (IData)(__VdfgRegularize_h6e95ff9d_0_2940));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2938 = (
                                                   ((~ (IData)(
                                                               (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                >> 2U))) 
                                                    & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1223)) 
                                                   | ((IData)(
                                                              ((4ULL 
                                                                == 
                                                                (6ULL 
                                                                 & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                               & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1223))) 
                                                      | (((~ (IData)(
                                                                     (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                      >> 0x0000000dU))) 
                                                          & (IData)(__VdfgRegularize_h6e95ff9d_0_2950)) 
                                                         | (((0x1aU 
                                                              != 
                                                              (0x0000003fU 
                                                               & (IData)(
                                                                         (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                          >> 0x0000001bU)))) 
                                                             & (IData)(__VdfgRegularize_h6e95ff9d_0_2946)) 
                                                            | ((IData)(
                                                                       ((0x00000000d0000000ULL 
                                                                         == 
                                                                         (0x00000001f8000000ULL 
                                                                          & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                                        & (IData)(__VdfgRegularize_h6e95ff9d_0_2946))) 
                                                               | ((IData)(
                                                                          ((0x0000000090000000ULL 
                                                                            == 
                                                                            (0x00000001f8000000ULL 
                                                                             & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                                           & (IData)(__VdfgRegularize_h6e95ff9d_0_2947))) 
                                                                  | ((IData)(
                                                                             ((0x0000000050000000ULL 
                                                                               == 
                                                                               (0x00000001f8000000ULL 
                                                                                & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                                              & (IData)(__VdfgRegularize_h6e95ff9d_0_2948))) 
                                                                     | ((IData)(
                                                                                ((0ULL 
                                                                                == 
                                                                                (0x00000001f8000000ULL 
                                                                                & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                                                & (IData)(__VdfgRegularize_h6e95ff9d_0_2949))) 
                                                                        | (((IData)(
                                                                                (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                                >> 0x0000000eU)) 
                                                                            & (IData)(__VdfgRegularize_h6e95ff9d_0_2951)) 
                                                                           | (((~ (IData)(
                                                                                (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                                >> 0x0000000dU))) 
                                                                               & (IData)(__VdfgRegularize_h6e95ff9d_0_2945)) 
                                                                              | (((0x06b8U 
                                                                                != 
                                                                                (0x00000fffU 
                                                                                & (IData)(
                                                                                (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                                >> 0x00000015U)))) 
                                                                                & (IData)(__VdfgRegularize_h6e95ff9d_0_2939)) 
                                                                                | ((IData)(
                                                                                ((0x00000000d7000000ULL 
                                                                                == 
                                                                                (0x00000001ffe00000ULL 
                                                                                & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                                                & (IData)(__VdfgRegularize_h6e95ff9d_0_2939))) 
                                                                                | ((IData)(
                                                                                ((0x0000000050e00000ULL 
                                                                                == 
                                                                                (0x00000001ffe00000ULL 
                                                                                & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                                                & (IData)(__VdfgRegularize_h6e95ff9d_0_2940))) 
                                                                                | ((IData)(
                                                                                ((0x0000000090000000ULL 
                                                                                == 
                                                                                (0x00000001f8000000ULL 
                                                                                & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                                                & (IData)(__VdfgRegularize_h6e95ff9d_0_2941))) 
                                                                                | ((IData)(
                                                                                ((0x00000000c0000000ULL 
                                                                                == 
                                                                                (0x00000001f8000000ULL 
                                                                                & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                                                & (IData)(__VdfgRegularize_h6e95ff9d_0_2942))) 
                                                                                | ((IData)(
                                                                                ((0x0000000080000000ULL 
                                                                                == 
                                                                                (0x00000001f8000000ULL 
                                                                                & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                                                & (IData)(__VdfgRegularize_h6e95ff9d_0_2943))) 
                                                                                | ((IData)(
                                                                                ((0ULL 
                                                                                == 
                                                                                (0x00000001f8000000ULL 
                                                                                & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                                                & (IData)(__VdfgRegularize_h6e95ff9d_0_2944))) 
                                                                                | ((IData)(
                                                                                ((0x000000000000c000ULL 
                                                                                == 
                                                                                (0x000000000000c000ULL 
                                                                                & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16)) 
                                                                                & (IData)(__VdfgRegularize_h6e95ff9d_0_1222))) 
                                                                                | ((IData)(
                                                                                (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_16 
                                                                                >> 3U)) 
                                                                                & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2952))))))))))))))))))));
}

extern const VlWide<8>/*255:0*/ Variane_testharness__ConstPool__CONST_h78c62b7d_0;
extern const VlWide<8>/*255:0*/ Variane_testharness__ConstPool__CONST_he00643b2_0;

void Variane_testharness___024root___nba_comb__TOP__20(Variane_testharness___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Variane_testharness___024root___nba_comb__TOP__20\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*0:0*/ ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__privilege_violation;
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__privilege_violation = 0;
    CData/*0:0*/ ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_read;
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_read = 0;
    VlWide<8>/*234:0*/ __VdfgRegularize_h6e95ff9d_0_1917;
    VL_ZERO_W(235, __VdfgRegularize_h6e95ff9d_0_1917);
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2783;
    __VdfgRegularize_h6e95ff9d_0_2783 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_3408;
    __VdfgRegularize_h6e95ff9d_0_3408 = 0;
    IData/*31:0*/ __VExpandSel_Lsb_2;
    SData/*31:0*/ __VExpandSel_Lsb_3;
    SData/*31:0*/ __VExpandSel_Lsb_4;
    // Body
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__lsu_commit_commit_ex 
        = ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2775) 
           & ((4U > (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__commit_status_cnt_q)) 
              & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_154)));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__amo_valid_commit 
        = ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_stage_i__DOT__instr_0_is_amo) 
           & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_154));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__fence_t_commit_controller 
        = (IData)(((0x00000128U == (0x000007f8U & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[12U])) 
                   & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_607)));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__fence_commit_controller 
        = (IData)(((0x000000e0U == (0x000007f8U & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[12U])) 
                   & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_607)));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flush_tlb_ctrl_ex 
        = (IData)(((0x000000f0U == (0x000007f8U & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[12U])) 
                   & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_607)));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__fence_i_commit_controller 
        = (IData)(((0x000000e8U == (0x000007f8U & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[12U])) 
                   & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_607)));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_op_commit_csr 
        = (0x000000ffU & ((- (IData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_2779))) 
                          & ((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[12U] 
                              << 0x0000001dU) | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[12U] 
                                                 >> 3U))));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_hpdcache_store_if_adapter__DOT__forward_amo 
        = ((0U == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__commit_status_cnt_q)) 
           & ((1U == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__genblk1__DOT__i_amo_buffer__DOT__i_amo_fifo__DOT__status_cnt_q)) 
              & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__amo_valid_commit)));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flush_commit 
        = ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__genblk1__DOT__i_amo_buffer__DOT____Vcellinp__i_amo_fifo__pop_i) 
           & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__amo_valid_commit));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_157 = ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__fence_i_commit_controller) 
                                                  | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__flush_q) 
                                                     | (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__fence_t_commit_controller)));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dret 
        = ((0x21U != (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_op_commit_csr)) 
           & ((0x23U != (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_op_commit_csr)) 
              & ((0x24U != (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_op_commit_csr)) 
                 & ((0x22U != (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_op_commit_csr)) 
                    & ((0x17U != (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_op_commit_csr)) 
                       & ((0x18U != (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_op_commit_csr)) 
                          & (0x19U == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_op_commit_csr))))))));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__sret 
        = ((0x21U != (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_op_commit_csr)) 
           & ((0x23U != (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_op_commit_csr)) 
              & ((0x24U != (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_op_commit_csr)) 
                 & ((0x22U != (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_op_commit_csr)) 
                    & ((0x17U != (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_op_commit_csr)) 
                       & (0x18U == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_op_commit_csr)))))));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mret 
        = ((0x21U != (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_op_commit_csr)) 
           & ((0x23U != (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_op_commit_csr)) 
              & ((0x24U != (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_op_commit_csr)) 
                 & ((0x22U != (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_op_commit_csr)) 
                    & (0x17U == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_op_commit_csr))))));
    __VdfgRegularize_h6e95ff9d_0_2783 = ((0x21U == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_op_commit_csr)) 
                                         | ((0x23U 
                                             == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_op_commit_csr)) 
                                            | (0x24U 
                                               == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_op_commit_csr))));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__amo_req[0U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__genblk1__DOT__i_amo_buffer__DOT__amo_data_out[1U] 
            << 0x0000001eU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__genblk1__DOT__i_amo_buffer__DOT__amo_data_out[0U] 
                               >> 2U));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__amo_req[1U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__genblk1__DOT__i_amo_buffer__DOT__amo_data_out[2U] 
            << 0x0000001eU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__genblk1__DOT__i_amo_buffer__DOT__amo_data_out[1U] 
                               >> 2U));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__amo_req[2U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__genblk1__DOT__i_amo_buffer__DOT__amo_data_out[3U] 
            << 0x0000001eU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__genblk1__DOT__i_amo_buffer__DOT__amo_data_out[2U] 
                               >> 2U));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__amo_req[3U] 
        = (0x00ffffffU & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__genblk1__DOT__i_amo_buffer__DOT__amo_data_out[3U] 
                          >> 2U));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__amo_req[4U] 
        = (0x0000007fU & (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_hpdcache_store_if_adapter__DOT__forward_amo) 
                           << 6U) | ((0x0000003cU & 
                                      (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__genblk1__DOT__i_amo_buffer__DOT__amo_data_out[3U] 
                                       >> 0x00000018U)) 
                                     | (3U & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__genblk1__DOT__i_amo_buffer__DOT__amo_data_out[0U]))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_911 = (0x00000fffU 
                                                  & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_hpdcache_store_if_adapter__DOT__forward_amo)
                                                      ? 
                                                     ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__genblk1__DOT__i_amo_buffer__DOT__amo_data_out[2U] 
                                                       << 0x0000001eU) 
                                                      | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__genblk1__DOT__i_amo_buffer__DOT__amo_data_out[2U] 
                                                         >> 2U))
                                                      : 
                                                     ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT____Vcellinp__i_cva6_hpdcache_store_if_adapter__cva6_req_i[6U] 
                                                       << 3U) 
                                                      | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT____Vcellinp__i_cva6_hpdcache_store_if_adapter__cva6_req_i[5U] 
                                                         >> 0x0000001dU))));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT____Vcellout__i_cva6_hpdcache_store_if_adapter__hpdcache_req_valid_o 
        = (1U & (((~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_hpdcache_store_if_adapter__DOT__store_amo_gen__DOT__amo_pending_q)) 
                  & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_hpdcache_store_if_adapter__DOT__forward_amo)) 
                 | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT____Vcellinp__i_cva6_hpdcache_store_if_adapter__cva6_req_i[0U] 
                    >> 0x00000010U)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3005 = (1U 
                                                   & (~ 
                                                      (((~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__cache_en_q)) 
                                                        & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__icache_en_csr)) 
                                                       | (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_157))));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__eret 
        = ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__sret) 
           | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mret) 
              | (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dret)));
    __VdfgRegularize_h6e95ff9d_0_3408 = ((0x22U == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_op_commit_csr)) 
                                         | (IData)(__VdfgRegularize_h6e95ff9d_0_2783));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__snoop_addr_offset 
        = (QData)((IData)((((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_911) 
                            << 0x0000000cU) | (0x00000fffU 
                                               & ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__rvfi_lsu_ctrl[5U] 
                                                   << 5U) 
                                                  | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__rvfi_lsu_ctrl[4U] 
                                                     >> 0x0000001bU))))));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_req_arbiter_i__DOT__core_req_valid 
        = ((((0U != (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hwpf_stride_wrapper__DOT__hwpf_stride_arb_i__DOT__arb_req_gnt)) 
             << 5U) | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT____Vcellout__i_cva6_hpdcache_store_if_adapter__hpdcache_req_valid_o) 
                       << 3U)) | (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT____Vcellout__cva6_hpdcache_load_if_adapter_gen__BRA__1__KET____DOT__i_cva6_hpdcache_load_if_adapter__hpdcache_req_valid_o) 
                                   << 1U) | (1U & ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_313) 
                                                   >> 0x0000000bU))));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_req_arbiter_i__DOT__req_arbiter_i__DOT__gnt 
        = (((((~ ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT____Vcellout__i_cva6_hpdcache_store_if_adapter__hpdcache_req_valid_o) 
                  | (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3171))) 
              & (0U != (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hwpf_stride_wrapper__DOT__hwpf_stride_arb_i__DOT__arb_req_gnt))) 
             << 5U) | (((~ (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3171)) 
                        & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT____Vcellout__i_cva6_hpdcache_store_if_adapter__hpdcache_req_valid_o)) 
                       << 3U)) | ((((~ ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_313) 
                                        >> 0x0000000bU)) 
                                    & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT____Vcellout__cva6_hpdcache_load_if_adapter_gen__BRA__1__KET____DOT__i_cva6_hpdcache_load_if_adapter__hpdcache_req_valid_o)) 
                                   << 1U) | (1U & ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_313) 
                                                   >> 0x0000000bU))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3006 = ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__state_q) 
                                                   & ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3005) 
                                                      & (~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__genblk1__DOT__i_icache_refill_meta_fifo__DOT__gen_sync_buffer__DOT__i_sync_buffer__DOT__valid_q))));
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__privilege_violation 
        = ((((0x0c00U <= (0x00000fffU & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                         >> 1U))) & 
             (0x0c1fU >= (0x00000fffU & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                         >> 1U)))) ? 
            ((1U == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__priv_lvl))
              ? (~ (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1916))
              : ((0U == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__priv_lvl))
                  ? (~ ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1916) 
                        & (IData)((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__scounteren_q 
                                   >> (0x0000001fU 
                                       & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                          >> 1U))))))
                  : ((3U != (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__priv_lvl)) 
                     & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2781))))
             : (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2781)) 
           & (IData)(__VdfgRegularize_h6e95ff9d_0_3408));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_req_arbiter_i__DOT__arb_req_gnt_d 
        = ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_req_arbiter_i__DOT__req_arbiter_i__DOT__wait_q)
            ? (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_req_arbiter_i__DOT__req_arbiter_i__DOT__gnt_q)
            : (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__core_req_arbiter_i__DOT__req_arbiter_i__DOT__gnt));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__cache_rden 
        = ((~ ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__state_q) 
               >> 2U)) & ((2U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__state_q))
                           ? ((~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__state_q)) 
                              & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__cache_en_q))
                           : ((~ (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1231)) 
                              & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3006))));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_we 
        = ((~ (IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__privilege_violation)) 
           & (IData)(__VdfgRegularize_h6e95ff9d_0_2783));
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_read 
        = ((~ (IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__privilege_violation)) 
           & (IData)(__VdfgRegularize_h6e95ff9d_0_3408));
    if (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__flush_en) 
         | (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__cache_rden))) {
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT____VlemCond_3 = 0x0fU;
    } else {
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT____VlemCall_1__icache_way_bin2oh 
            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__repl_way_oh_q;
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT____VlemCond_2 
            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT____VlemCall_1__icache_way_bin2oh;
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT____VlemCond_3 
            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT____VlemCond_2;
    }
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__vld_req 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT____VlemCond_3;
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__we_csr_perf 
        = (((0x00001000U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
             ? (IData)(((0x0600U == (0x0e00U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) 
                        & ((0x00000100U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                            ? ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1186) 
                               & (0U == (0x00c0U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))))
                            : (IData)(((0U == (0x00c0U 
                                               & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) 
                                       & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1186))))))
             : (IData)((((0x0600U == (0x0f00U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) 
                         & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1193)) 
                        & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1186)))) 
           & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_we));
    __VExpandSel_Lsb_2 = ((IData)(4U) + (0x00000078U 
                                         & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                            << 2U)));
    __VExpandSel_Lsb_3 = (0x000003ffU & ((IData)(0x00000036U) 
                                         * (0x0000000fU 
                                            & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                               >> 1U))));
    __VExpandSel_Lsb_4 = (0x000003ffU & ((IData)(1U) 
                                         + ((IData)(0x00000036U) 
                                            * (0x0000000fU 
                                               & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                  >> 1U)))));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_rdata 
        = (((0x00001000U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
             ? ((0x00000800U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                 ? ((0x00000400U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                     ? ((- (QData)((IData)((1U & (~ 
                                                  ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                   >> 4U)))))) 
                        & ((- (QData)((IData)((1U & 
                                               (~ ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                   >> 3U)))))) 
                           & (((4U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                ? (3ULL & (- (QData)((IData)(
                                                             (1U 
                                                              & (~ 
                                                                 ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                                  >> 1U)))))))
                                : (0x0000000000000602ULL 
                                   & (- (QData)((IData)(
                                                        (1U 
                                                         & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                            >> 1U))))))) 
                              & (- (QData)((IData)(
                                                   (0x0220U 
                                                    == 
                                                    (0x03e0U 
                                                     & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q)))))))))
                     : ((- (QData)((IData)((1U & (~ 
                                                  ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                   >> 9U)))))) 
                        & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2800))
                 : ((0x00000400U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                     ? ((- (QData)((IData)((1U & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                  >> 9U))))) 
                        & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2800)
                     : ((- (QData)((IData)(((0U == 
                                             (0x03feU 
                                              & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) 
                                            & (0U != 
                                               (3U 
                                                & (IData)(
                                                          (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mstatus_q 
                                                           >> 0x0000000dU)))))))) 
                        & (QData)((IData)((0x0000007fU 
                                           & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fcsr_q 
                                              >> 8U)))))))
             : ((0x00000800U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                 ? (((0x00000080U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                      ? ((- (QData)((IData)((1U & (~ 
                                                   ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                    >> 4U)))))) 
                         & ((- (QData)((IData)((1U 
                                                & (~ 
                                                   ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                    >> 5U)))))) 
                            & (((8U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                 ? ((- (QData)((IData)(
                                                       (1U 
                                                        & (~ 
                                                           ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                            >> 1U)))))) 
                                    & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fence_t_ceil_q 
                                       & (- (QData)((IData)(
                                                            (1U 
                                                             & (~ 
                                                                ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                                 >> 2U))))))))
                                 : ((4U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                     ? (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fence_t_pad_q 
                                        & (- (QData)((IData)(
                                                             (1U 
                                                              & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                                 >> 1U))))))
                                     : ((2U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                         ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dcache_q
                                         : vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__icache_q))) 
                               & (- (QData)((IData)(
                                                    (1U 
                                                     & (~ 
                                                        ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                         >> 6U)))))))))
                      : ((- (QData)((IData)((1U & (~ 
                                                   ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                    >> 4U)))))) 
                         & ((- (QData)((IData)((1U 
                                                & (~ 
                                                   ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                    >> 3U)))))) 
                            & (((4U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                 ? ((2U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                     ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dscratch1_q
                                     : vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dscratch0_q)
                                 : ((2U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                     ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dpc_q
                                     : (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dcsr_q)))) 
                               & (- (QData)((IData)(
                                                    (3U 
                                                     == 
                                                     (3U 
                                                      & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                         >> 5U)))))))))) 
                    & (- (QData)((IData)((7U == (7U 
                                                 & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                    >> 8U)))))))
                 : ((0x00000400U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                     ? (((0x00000100U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                          ? (((0x00000020U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                               ? ((1U & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q
                                         [(__VExpandSel_Lsb_2 
                                           >> 5U)] 
                                         >> (0x0000001fU 
                                             & __VExpandSel_Lsb_2)))
                                   ? (0x003fffffffffffffULL 
                                      & ((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q
                                                           [
                                                           (((IData)(0x00000035U) 
                                                             + __VExpandSel_Lsb_3) 
                                                            >> 5U)])) 
                                           << ((0U 
                                                == 
                                                (0x0000001fU 
                                                 & __VExpandSel_Lsb_3))
                                                ? 0x00000020U
                                                : ((IData)(0x00000040U) 
                                                   - 
                                                   (0x0000001fU 
                                                    & __VExpandSel_Lsb_3)))) 
                                          | (((0U == 
                                               (0x0000001fU 
                                                & __VExpandSel_Lsb_3))
                                               ? 0ULL
                                               : ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q
                                                                  [
                                                                  (((IData)(0x0000001fU) 
                                                                    + __VExpandSel_Lsb_3) 
                                                                   >> 5U)])) 
                                                  << 
                                                  ((IData)(0x00000020U) 
                                                   - 
                                                   (0x0000001fU 
                                                    & __VExpandSel_Lsb_3)))) 
                                             | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q
                                                                [
                                                                (__VExpandSel_Lsb_3 
                                                                 >> 5U)])) 
                                                >> 
                                                (0x0000001fU 
                                                 & __VExpandSel_Lsb_3)))) 
                                         & (- (QData)((IData)(
                                                              (0x035fU 
                                                               >= 
                                                               (0x000003ffU 
                                                                & ((IData)(0x00000036U) 
                                                                   * 
                                                                   (0x0000000fU 
                                                                    & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                                       >> 1U))))))))))
                                   : (0x003ffffffffffffeULL 
                                      & (((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q
                                                            [
                                                            (((IData)(0x00000034U) 
                                                              + __VExpandSel_Lsb_4) 
                                                             >> 5U)])) 
                                            << ((0U 
                                                 == 
                                                 (0x0000001fU 
                                                  & __VExpandSel_Lsb_4))
                                                 ? 0x00000020U
                                                 : 
                                                ((IData)(0x00000040U) 
                                                 - 
                                                 (0x0000001fU 
                                                  & __VExpandSel_Lsb_4)))) 
                                           | (((0U 
                                                == 
                                                (0x0000001fU 
                                                 & __VExpandSel_Lsb_4))
                                                ? 0ULL
                                                : ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q
                                                                   [
                                                                   (((IData)(0x0000001fU) 
                                                                     + __VExpandSel_Lsb_4) 
                                                                    >> 5U)])) 
                                                   << 
                                                   ((IData)(0x00000020U) 
                                                    - 
                                                    (0x0000001fU 
                                                     & __VExpandSel_Lsb_4)))) 
                                              | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q
                                                                 [
                                                                 (__VExpandSel_Lsb_4 
                                                                  >> 5U)])) 
                                                 >> 
                                                 (0x0000001fU 
                                                  & __VExpandSel_Lsb_4)))) 
                                          << 1U) & 
                                         (- (QData)((IData)(
                                                            (0x035fU 
                                                             >= 
                                                             (0x000003ffU 
                                                              & ((IData)(1U) 
                                                                 + 
                                                                 ((IData)(0x00000036U) 
                                                                  * 
                                                                  (0x0000000fU 
                                                                   & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                                      >> 1U))))))))))))
                               : ((- (QData)((IData)(
                                                     (1U 
                                                      & (~ 
                                                         ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                          >> 3U)))))) 
                                  & (((4U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                       ? ((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U])) 
                                            << 0x00000020U) 
                                           | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U]))) 
                                          & (- (QData)((IData)(
                                                               (1U 
                                                                & (~ 
                                                                   ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                                    >> 1U)))))))
                                       : ((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U])) 
                                            << 0x00000020U) 
                                           | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U]))) 
                                          & (- (QData)((IData)(
                                                               (1U 
                                                                & (~ 
                                                                   ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                                    >> 1U)))))))) 
                                     & (- (QData)((IData)(
                                                          (1U 
                                                           & (~ 
                                                              ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                               >> 4U))))))))) 
                             & (- (QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1193))))
                          : ((0x00000080U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                              ? ((- (QData)((IData)(
                                                    (1U 
                                                     & (~ 
                                                        ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                         >> 5U)))))) 
                                 & ((- (QData)((IData)(
                                                       (1U 
                                                        & (~ 
                                                           ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                            >> 4U)))))) 
                                    & (((8U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                         ? vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2801
                                         : ((4U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                             ? ((2U 
                                                 & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                 ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mtval_q
                                                 : vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mcause_q)
                                             : ((2U 
                                                 & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                 ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mepc_q
                                                 : vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mscratch_q))) 
                                       & (- (QData)((IData)(
                                                            (1U 
                                                             & (~ 
                                                                ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                                 >> 6U)))))))))
                              : ((0x00000040U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                  ? ((0x00000020U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                      ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__data_perf_csr
                                      : ((0x00000010U 
                                          & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                          ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__data_perf_csr
                                          : ((8U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                              ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__data_perf_csr
                                              : ((4U 
                                                  & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                  ? 
                                                 (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__data_perf_csr 
                                                  & (- (QData)((IData)(
                                                                       (1U 
                                                                        & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                                           >> 1U))))))
                                                  : 
                                                 ((- (QData)((IData)(
                                                                     (1U 
                                                                      & (~ 
                                                                         ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                                          >> 1U)))))) 
                                                  & (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mcountinhibit_q)))))))
                                  : (((0x00000010U 
                                       & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                       ? vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2802
                                       : ((8U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                           ? ((4U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                               ? ((2U 
                                                   & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                   ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mtvt_q
                                                   : vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mcounteren_q)
                                               : ((2U 
                                                   & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                   ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mtvec_q
                                                   : vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mie_q))
                                           : ((4U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                               ? ((2U 
                                                   & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                   ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mideleg_q
                                                   : vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__medeleg_q)
                                               : ((2U 
                                                   & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                   ? 0x800000000014112fULL
                                                   : vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mstatus_q)))) 
                                     & (- (QData)((IData)(
                                                          (1U 
                                                           & (~ 
                                                              ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                               >> 5U)))))))))) 
                        & (- (QData)((IData)((1U & 
                                              ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                               >> 9U))))))
                     : ((0x00000200U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                         ? ((0x00000100U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                             ? ((- (QData)((IData)(
                                                   (1U 
                                                    & (~ 
                                                       ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                        >> 6U)))))) 
                                & ((- (QData)((IData)(
                                                      (1U 
                                                       & (~ 
                                                          ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                           >> 5U)))))) 
                                   & ((- (QData)((IData)(
                                                         (1U 
                                                          & (~ 
                                                             ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                              >> 4U)))))) 
                                      & ((- (QData)((IData)(
                                                            (1U 
                                                             & (~ 
                                                                ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                                 >> 3U)))))) 
                                         & ((- (QData)((IData)(
                                                               (1U 
                                                                & (~ 
                                                                   ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                                    >> 2U)))))) 
                                            & ((- (QData)((IData)(
                                                                  (1U 
                                                                   & (~ 
                                                                      ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                                       >> 1U)))))) 
                                               & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__satp_q 
                                                  & ((- (QData)((IData)(
                                                                        (1U 
                                                                         & (~ 
                                                                            ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                                             >> 7U)))))) 
                                                     & (- (QData)((IData)(
                                                                          (1U 
                                                                           & (~ (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_929))))))))))))))
                             : ((0x00000080U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                 ? ((- (QData)((IData)(
                                                       (1U 
                                                        & (~ 
                                                           ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                            >> 5U)))))) 
                                    & ((- (QData)((IData)(
                                                          (1U 
                                                           & (~ 
                                                              ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                               >> 4U)))))) 
                                       & (((8U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                            ? (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mideleg_q 
                                               & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2801)
                                            : ((4U 
                                                & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                ? (
                                                   (2U 
                                                    & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                    ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__stval_q
                                                    : vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__scause_q)
                                                : (
                                                   (2U 
                                                    & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                    ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__sepc_q
                                                    : vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__sscratch_q))) 
                                          & (- (QData)((IData)(
                                                               (1U 
                                                                & (~ 
                                                                   ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                                    >> 6U)))))))))
                                 : ((- (QData)((IData)(
                                                       (1U 
                                                        & (~ 
                                                           ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                            >> 5U)))))) 
                                    & (((0x00000010U 
                                         & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                         ? vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2802
                                         : ((8U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                             ? ((4U 
                                                 & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                 ? 
                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__scounteren_q 
                                                 & (- (QData)((IData)(
                                                                      (1U 
                                                                       & (~ 
                                                                          ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                                           >> 1U)))))))
                                                 : 
                                                ((2U 
                                                  & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                  ? 
                                                 ((0xffffffffffffffc0ULL 
                                                   & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__stvec_q) 
                                                  | (QData)((IData)(
                                                                    (1U 
                                                                     & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__stvec_q)))))
                                                  : 
                                                 (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mie_q 
                                                  & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mideleg_q)))
                                             : (0x80000003000de133ULL 
                                                & ((- (QData)((IData)(
                                                                      (1U 
                                                                       & (~ 
                                                                          ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                                           >> 1U)))))) 
                                                   & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mstatus_q 
                                                      & (- (QData)((IData)(
                                                                           (1U 
                                                                            & (~ 
                                                                               ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                                                >> 2U))))))))))) 
                                       & (- (QData)((IData)(
                                                            (1U 
                                                             & (~ 
                                                                ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                                 >> 6U))))))))))
                         : ((- (QData)((IData)((1U 
                                                & (~ 
                                                   ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                    >> 7U)))))) 
                            & ((- (QData)((IData)((1U 
                                                   & (~ 
                                                      ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                       >> 6U)))))) 
                               & ((- (QData)((IData)(
                                                     (1U 
                                                      & (~ 
                                                         ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                          >> 5U)))))) 
                                  & ((- (QData)((IData)(
                                                        (1U 
                                                         & (~ 
                                                            ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                             >> 4U)))))) 
                                     & ((- (QData)((IData)(
                                                           (1U 
                                                            & (~ 
                                                               ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                                >> 3U)))))) 
                                        & (((4U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                             ? ((2U 
                                                 & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                 ? 
                                                ((- (QData)((IData)(
                                                                    (0U 
                                                                     != 
                                                                     (3U 
                                                                      & (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mstatus_q 
                                                                                >> 0x0000000dU))))))) 
                                                 & (QData)((IData)(
                                                                   (0x000000ffU 
                                                                    & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fcsr_q))))
                                                 : 
                                                ((- (QData)((IData)(
                                                                    (0U 
                                                                     != 
                                                                     (3U 
                                                                      & (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mstatus_q 
                                                                                >> 0x0000000dU))))))) 
                                                 & (QData)((IData)(
                                                                   (7U 
                                                                    & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fcsr_q 
                                                                       >> 5U))))))
                                             : ((- (QData)((IData)(
                                                                   ((0U 
                                                                     != 
                                                                     (3U 
                                                                      & (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mstatus_q 
                                                                                >> 0x0000000dU)))) 
                                                                    & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                                       >> 1U))))) 
                                                & (QData)((IData)(
                                                                  (0x0000001fU 
                                                                   & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fcsr_q))))) 
                                           & (- (QData)((IData)(
                                                                (1U 
                                                                 & (~ 
                                                                    ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                                     >> 8U)))))))))))))))) 
           & (- (QData)((IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_read))));
    if (((((0x00001000U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
            ? (((0x00000400U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                 ? (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2795)
                 : (IData)(((0U != (0x03feU & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) 
                            | (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_177)))) 
               | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                  >> 0x0000000bU)) : ((0x00000800U 
                                       & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                       ? (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2797)
                                       : ((0x00000400U 
                                           & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                           ? ((~ ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                  >> 9U)) 
                                              | ((0x00000100U 
                                                  & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                  ? (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2798)
                                                  : 
                                                 ((0x00000080U 
                                                   & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                   ? (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1190)
                                                   : 
                                                  ((0x00000040U 
                                                    & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                    ? (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2799)
                                                    : 
                                                   (((0x00000010U 
                                                      & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                      ? (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1191)
                                                      : (IData)(
                                                                (0x000eU 
                                                                 == 
                                                                 (0x000eU 
                                                                  & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))))) 
                                                    | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                       >> 5U))))))
                                           : ((0x00000200U 
                                               & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                               ? (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1901)
                                               : (1U 
                                                  & ((0U 
                                                      != 
                                                      (0x01f8U 
                                                       & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) 
                                                     | ((4U 
                                                         & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                         ? (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_177)
                                                         : 
                                                        ((~ 
                                                          ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                           >> 1U)) 
                                                         | (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_177))))))))) 
          & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_we)) 
         | (((0x00001000U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
              ? ((0x00000800U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                  ? ((0x00000400U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                      ? (1U & ((0x0220U != (0x03f0U 
                                            & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) 
                               | ((8U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                   ? ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                      >> 2U) : (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2792))))
                      : ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2796) 
                         | (0U != (0x03c0U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q)))))
                  : ((0x00000400U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                      ? (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2795)
                      : (IData)(((0U != (0x03feU & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) 
                                 | (0U == (3U & (IData)(
                                                        (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mstatus_q 
                                                         >> 0x0000000dU))))))))
              : ((0x00000800U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                  ? (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2797)
                  : ((0x00000400U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                      ? ((~ ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                             >> 9U)) | ((0x00000100U 
                                         & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                         ? (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2798)
                                         : ((0x00000080U 
                                             & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                             ? (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1190)
                                             : ((0x00000040U 
                                                 & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                 ? (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2799)
                                                 : 
                                                (((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1191) 
                                                  & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                     >> 4U)) 
                                                 | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                    >> 5U))))))
                      : ((0x00000200U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                          ? (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1901)
                          : (1U & ((0U != (0x01f8U 
                                           & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) 
                                   | ((4U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                       ? (0U == (3U 
                                                 & (IData)(
                                                           (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mstatus_q 
                                                            >> 0x0000000dU))))
                                       : ((~ ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                              >> 1U)) 
                                          | (0U == 
                                             (3U & (IData)(
                                                           (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mstatus_q 
                                                            >> 0x0000000dU)))))))))))) 
            & (IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_read)))) {
        VL_ASSIGN_W(235, __VdfgRegularize_h6e95ff9d_0_1917, Variane_testharness__ConstPool__CONST_h78c62b7d_0);
    } else {
        VL_ASSIGN_W(235, __VdfgRegularize_h6e95ff9d_0_1917, Variane_testharness__ConstPool__CONST_he00643b2_0);
    }
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_rdata_csr_commit 
        = ((0x0344U == (0x00000fffU & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                       >> 1U))) ? ((QData)((IData)(
                                                                   ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__gen_target__BRA__1__KET____DOT__i_target__irq) 
                                                                    << 9U))) 
                                                   | vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_rdata)
            : (((- (QData)((IData)((0x0144U == (0x00000fffU 
                                                & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                   >> 1U)))))) 
                & (QData)((IData)((((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__gen_target__BRA__1__KET____DOT__i_target__irq) 
                                    & (IData)((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mideleg_q 
                                               >> 9U))) 
                                   << 9U)))) | vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_rdata));
    if (ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__privilege_violation) {
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_exception_csr_commit[0U] 
            = (1U | (0xfffffffeU & __VdfgRegularize_h6e95ff9d_0_1917[0U]));
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_exception_csr_commit[1U] 
            = ((1U & __VdfgRegularize_h6e95ff9d_0_1917[1U]) 
               | (0xfffffffeU & __VdfgRegularize_h6e95ff9d_0_1917[1U]));
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_exception_csr_commit[2U] 
            = ((1U & __VdfgRegularize_h6e95ff9d_0_1917[2U]) 
               | (0xfffffffeU & __VdfgRegularize_h6e95ff9d_0_1917[2U]));
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_exception_csr_commit[3U] 
            = ((1U & __VdfgRegularize_h6e95ff9d_0_1917[3U]) 
               | (0xfffffffeU & __VdfgRegularize_h6e95ff9d_0_1917[3U]));
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_exception_csr_commit[4U] 
            = ((1U & __VdfgRegularize_h6e95ff9d_0_1917[4U]) 
               | (0xfffffffeU & __VdfgRegularize_h6e95ff9d_0_1917[4U]));
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_exception_csr_commit[5U] 
            = (0x00001000U | ((1U & __VdfgRegularize_h6e95ff9d_0_1917[5U]) 
                              | (0x000007feU & __VdfgRegularize_h6e95ff9d_0_1917[5U])));
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_exception_csr_commit[6U] = 0U;
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_exception_csr_commit[7U] = 0U;
    } else {
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_exception_csr_commit[0U] 
            = __VdfgRegularize_h6e95ff9d_0_1917[0U];
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_exception_csr_commit[1U] 
            = __VdfgRegularize_h6e95ff9d_0_1917[1U];
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_exception_csr_commit[2U] 
            = __VdfgRegularize_h6e95ff9d_0_1917[2U];
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_exception_csr_commit[3U] 
            = __VdfgRegularize_h6e95ff9d_0_1917[3U];
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_exception_csr_commit[4U] 
            = __VdfgRegularize_h6e95ff9d_0_1917[4U];
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_exception_csr_commit[5U] 
            = __VdfgRegularize_h6e95ff9d_0_1917[5U];
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_exception_csr_commit[6U] 
            = __VdfgRegularize_h6e95ff9d_0_1917[6U];
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_exception_csr_commit[7U] 
            = __VdfgRegularize_h6e95ff9d_0_1917[7U];
    }
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_commit_commit_ex 
        = ((~ vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_exception_csr_commit[0U]) 
           & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_2779));
}

extern const VlWide<22>/*703:0*/ Variane_testharness__ConstPool__CONST_h19ecb3ed_0;
extern const VlWide<18>/*575:0*/ Variane_testharness__ConstPool__CONST_h523eb417_0;

void Variane_testharness___024root___nba_comb__TOP__21(Variane_testharness___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Variane_testharness___024root___nba_comb__TOP__21\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    VlWide<18>/*547:0*/ ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_1__build_rec;
    CData/*0:0*/ ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk3__DOT__deleg;
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk3__DOT__deleg = 0;
    VlWide<15>/*465:0*/ __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s;
    VL_ZERO_W(466, __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s);
    QData/*63:0*/ __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__wd;
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__wd = 0;
    VlWide<18>/*547:0*/ __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r;
    VL_ZERO_W(548, __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r);
    VlWide<4>/*97:0*/ __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__ie;
    VL_ZERO_W(98, __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__ie);
    VlWide<11>/*324:0*/ __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de;
    VL_ZERO_W(325, __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de);
    CData/*4:0*/ __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__rd;
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__rd = 0;
    CData/*4:0*/ __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__rs1;
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__rs1 = 0;
    CData/*4:0*/ __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__rs2;
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__rs2 = 0;
    VlWide<4>/*127:0*/ __VdfgRegularize_h6e95ff9d_0_160;
    VL_ZERO_W(128, __VdfgRegularize_h6e95ff9d_0_160);
    QData/*63:0*/ __VdfgRegularize_h6e95ff9d_0_1905;
    __VdfgRegularize_h6e95ff9d_0_1905 = 0;
    QData/*63:0*/ __VdfgRegularize_h6e95ff9d_0_1907;
    __VdfgRegularize_h6e95ff9d_0_1907 = 0;
    IData/*31:0*/ __VExpandSel_Lsb_4;
    IData/*31:0*/ __VExpandSel_Lsb_5;
    IData/*31:0*/ __VExpandSel_Lsb_6;
    // Body
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT____Vcellinp__controller_i__ex_valid_i 
        = (1U & ((~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__halt_ctrl)) 
                 & vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_258[0U]));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__wdata_commit_id[0U] 
        = (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_1918);
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__wdata_commit_id[1U] 
        = (IData)((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_1918 
                   >> 0x00000020U));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__wdata_commit_id[2U] 
        = (IData)((((QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                    << 0x0000002cU) | (((QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[10U])) 
                                        << 0x0000000cU) 
                                       | ((QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[9U])) 
                                          >> 0x00000014U))));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__wdata_commit_id[3U] 
        = (IData)(((((QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                     << 0x0000002cU) | (((QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[10U])) 
                                         << 0x0000000cU) 
                                        | ((QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[9U])) 
                                           >> 0x00000014U))) 
                   >> 0x00000020U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2785 = (1U 
                                                   & (~ 
                                                      (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mcountinhibit_q) 
                                                        >> 2U) 
                                                       | (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT____Vcellinp__controller_i__ex_valid_i))));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[0U] 
        = ((0xfffffffeU & vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_258[0U]) 
           | (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT____Vcellinp__controller_i__ex_valid_i));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[1U] 
        = ((1U & vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_258[1U]) 
           | (0xfffffffeU & vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_258[1U]));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[2U] 
        = ((1U & vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_258[2U]) 
           | (0xfffffffeU & vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_258[2U]));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[3U] 
        = ((1U & vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_258[3U]) 
           | (0xfffffffeU & vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_258[3U]));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[4U] 
        = ((1U & vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_258[4U]) 
           | (0xfffffffeU & vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_258[4U]));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[5U] 
        = ((1U & vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_258[5U]) 
           | (0xfffffffeU & vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_258[5U]));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[6U] 
        = ((1U & vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_258[6U]) 
           | (0xfffffffeU & vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_258[6U]));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[7U] 
        = ((1U & vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_258[7U]) 
           | (0x000007feU & vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_258[7U]));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2772 = (
                                                   (~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT____Vcellinp__controller_i__ex_valid_i)) 
                                                   & ((~ 
                                                       (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[2U] 
                                                        >> 5U)) 
                                                      & ((3U 
                                                          == 
                                                          (0x0000000fU 
                                                           & (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[12U] 
                                                              >> 0x0000000bU))) 
                                                         | ((1U 
                                                             == 
                                                             (0x0000000fU 
                                                              & (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[12U] 
                                                                 >> 0x0000000bU))) 
                                                            | ((4U 
                                                                == 
                                                                (0x0000000fU 
                                                                 & (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[12U] 
                                                                    >> 0x0000000bU))) 
                                                               | ((5U 
                                                                   == 
                                                                   (0x0000000fU 
                                                                    & (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[12U] 
                                                                       >> 0x0000000bU))) 
                                                                  | (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_331)))))));
    VL_ASSIGN_W(691, vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap, Variane_testharness__ConstPool__CONST_h19ecb3ed_0);
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__wd 
        = (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__wdata_commit_id[1U])) 
            << 0x00000020U) | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__wdata_commit_id[0U])));
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[0U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[0U];
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[1U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[1U];
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[2U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[2U];
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[3U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[3U];
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[4U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[4U];
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[5U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[5U];
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[6U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[6U];
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[7U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[7U];
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[8U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[8U];
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[9U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[9U];
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[10U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[10U];
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[11U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[11U];
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[12U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[12U];
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[13U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[13U];
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[14U] 
        = (0x0003ffffU & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[14U]);
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__rd = 0;
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__rs1 = 0;
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__rs2 = 0;
    VL_ASSIGN_W(548, __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r, Variane_testharness__ConstPool__CONST_h523eb417_0);
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__ie[0U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__itab
        [(7U & (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[12U] 
                >> 0x0000000fU))][0U];
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__ie[1U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__itab
        [(7U & (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[12U] 
                >> 0x0000000fU))][1U];
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__ie[2U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__itab
        [(7U & (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[12U] 
                >> 0x0000000fU))][2U];
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__ie[3U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__itab
        [(7U & (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[12U] 
                >> 0x0000000fU))][3U];
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[0U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__dtab
        [(7U & (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[12U] 
                >> 0x0000000fU))][0U];
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[1U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__dtab
        [(7U & (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[12U] 
                >> 0x0000000fU))][1U];
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[2U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__dtab
        [(7U & (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[12U] 
                >> 0x0000000fU))][2U];
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[3U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__dtab
        [(7U & (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[12U] 
                >> 0x0000000fU))][3U];
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[4U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__dtab
        [(7U & (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[12U] 
                >> 0x0000000fU))][4U];
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[5U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__dtab
        [(7U & (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[12U] 
                >> 0x0000000fU))][5U];
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[6U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__dtab
        [(7U & (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[12U] 
                >> 0x0000000fU))][6U];
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[7U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__dtab
        [(7U & (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[12U] 
                >> 0x0000000fU))][7U];
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[8U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__dtab
        [(7U & (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[12U] 
                >> 0x0000000fU))][8U];
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[9U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__dtab
        [(7U & (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[12U] 
                >> 0x0000000fU))][9U];
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[10U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__dtab
        [(7U & (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[12U] 
                >> 0x0000000fU))][10U];
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[14U] 
        = ((0x7fffffffU & __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[14U]) 
           | ((IData)((((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[14U])) 
                        << 0x0000002eU) | (((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[13U])) 
                                            << 0x0000000eU) 
                                           | ((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[12U])) 
                                              >> 0x00000012U)))) 
              << 0x0000001fU));
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[15U] 
        = (((IData)((((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[14U])) 
                      << 0x0000002eU) | (((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[13U])) 
                                          << 0x0000000eU) 
                                         | ((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[12U])) 
                                            >> 0x00000012U)))) 
            >> 1U) | ((IData)(((((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[14U])) 
                                 << 0x0000002eU) | 
                                (((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[13U])) 
                                  << 0x0000000eU) | 
                                 ((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[12U])) 
                                  >> 0x00000012U))) 
                               >> 0x00000020U)) << 0x0000001fU));
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[16U] 
        = (((IData)(((((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[14U])) 
                       << 0x0000002eU) | (((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[13U])) 
                                           << 0x0000000eU) 
                                          | ((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[12U])) 
                                             >> 0x00000012U))) 
                     >> 0x00000020U)) >> 1U) | (0x80000000U 
                                                & (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[12U] 
                                                   << 0x00000010U)));
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[17U] 
        = ((8U & __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[17U]) 
           | (3U & (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[12U] 
                    >> 0x00000010U)));
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[13U] 
        = ((0xdfffffffU & __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[13U]) 
           | (0x20000000U & (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[0U] 
                             << 0x0000001cU)));
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[13U] 
        = ((0xffffe001U & __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[13U]) 
           | (0x00001ffeU & (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[12U] 
                             >> 2U)));
    if ((0x00000020U & __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[2U])) {
        if ((((__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__ie[3U] 
               >> 1U) & ((((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__ie[3U])) 
                           << 0x0000003fU) | (((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__ie[2U])) 
                                               << 0x0000001fU) 
                                              | ((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__ie[1U])) 
                                                 >> 1U))) 
                         == (((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[14U])) 
                              << 0x0000002eU) | (((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[13U])) 
                                                  << 0x0000000eU) 
                                                 | ((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[12U])) 
                                                    >> 0x00000012U))))) 
             & __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__ie[0U])) {
            __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[13U] 
                = ((0x3fffffffU & __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[13U]) 
                   | ((IData)((1ULL | ((QData)((IData)(
                                                       ((__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__ie[1U] 
                                                         << 0x0000001fU) 
                                                        | (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__ie[0U] 
                                                           >> 1U)))) 
                                       << 1U))) << 0x0000001eU));
            __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[14U] 
                = ((0x80000000U & __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[14U]) 
                   | (((IData)((1ULL | ((QData)((IData)(
                                                        ((__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__ie[1U] 
                                                          << 0x0000001fU) 
                                                         | (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__ie[0U] 
                                                            >> 1U)))) 
                                        << 1U))) >> 2U) 
                      | ((IData)(((1ULL | ((QData)((IData)(
                                                           ((__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__ie[1U] 
                                                             << 0x0000001fU) 
                                                            | (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__ie[0U] 
                                                               >> 1U)))) 
                                           << 1U)) 
                                  >> 0x00000020U)) 
                         << 0x0000001eU)));
        }
    } else {
        __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[13U] 
            = ((0x3fffffffU & __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[13U]) 
               | ((IData)((1ULL | ((QData)((IData)(
                                                   ((__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[6U] 
                                                     << 0x00000010U) 
                                                    | (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[5U] 
                                                       >> 0x00000010U)))) 
                                   << 1U))) << 0x0000001eU));
        __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[14U] 
            = ((0x80000000U & __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[14U]) 
               | (((IData)((1ULL | ((QData)((IData)(
                                                    ((__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[6U] 
                                                      << 0x00000010U) 
                                                     | (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[5U] 
                                                        >> 0x00000010U)))) 
                                    << 1U))) >> 2U) 
                  | ((IData)(((1ULL | ((QData)((IData)(
                                                       ((__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[6U] 
                                                         << 0x00000010U) 
                                                        | (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[5U] 
                                                           >> 0x00000010U)))) 
                                       << 1U)) >> 0x00000020U)) 
                     << 0x0000001eU)));
    }
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[13U] 
        = (0xe0001fffU & __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[13U]);
    if ((0x40000000U & __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[13U])) {
        if ((0x20000000U & __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[13U])) {
            vlSelfRef.__Vfunc_decode_rvc__251__h = 
                (0x0000ffffU & ((__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[14U] 
                                 << 1U) | (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[13U] 
                                           >> 0x0000001fU)));
            {
                vlSelfRef.__Vfunc_decode_rvc__251__Vfuncout = 0;
                vlSelfRef.__Vfunc_decode_rvc__251__f3 = 0;
                vlSelfRef.__Vfunc_decode_rvc__251__rd = 0;
                vlSelfRef.__Vfunc_decode_rvc__251__rs2 = 0;
                vlSelfRef.__Vfunc_decode_rvc__251__f3 
                    = (7U & ((IData)(vlSelfRef.__Vfunc_decode_rvc__251__h) 
                             >> 0x0dU));
                vlSelfRef.__Vfunc_decode_rvc__251__rd 
                    = (0x0000001fU & ((IData)(vlSelfRef.__Vfunc_decode_rvc__251__h) 
                                      >> 7U));
                vlSelfRef.__Vfunc_decode_rvc__251__rs2 
                    = (0x0000001fU & ((IData)(vlSelfRef.__Vfunc_decode_rvc__251__h) 
                                      >> 2U));
                if ((0U == (3U & (IData)(vlSelfRef.__Vfunc_decode_rvc__251__h)))) {
                    vlSelfRef.__Vfunc_decode_rvc__251__Vfuncout 
                        = ((4U & (IData)(vlSelfRef.__Vfunc_decode_rvc__251__f3))
                            ? ((2U & (IData)(vlSelfRef.__Vfunc_decode_rvc__251__f3))
                                ? ((1U & (IData)(vlSelfRef.__Vfunc_decode_rvc__251__f3))
                                    ? 8U : 7U) : ((1U 
                                                   & (IData)(vlSelfRef.__Vfunc_decode_rvc__251__f3))
                                                   ? 6U
                                                   : 
                                                  ((0x00001000U 
                                                    & (IData)(vlSelfRef.__Vfunc_decode_rvc__251__h))
                                                    ? 1U
                                                    : 
                                                   ((0x00000800U 
                                                     & (IData)(vlSelfRef.__Vfunc_decode_rvc__251__h))
                                                     ? 
                                                    ((0x00000400U 
                                                      & (IData)(vlSelfRef.__Vfunc_decode_rvc__251__h))
                                                      ? 
                                                     ((0x00000040U 
                                                       & (IData)(vlSelfRef.__Vfunc_decode_rvc__251__h))
                                                       ? 1U
                                                       : 0x2bU)
                                                      : 0x2aU)
                                                     : 
                                                    ((0x00000400U 
                                                      & (IData)(vlSelfRef.__Vfunc_decode_rvc__251__h))
                                                      ? 
                                                     ((0x00000040U 
                                                       & (IData)(vlSelfRef.__Vfunc_decode_rvc__251__h))
                                                       ? 0x29U
                                                       : 0x28U)
                                                      : 0x27U)))))
                            : ((2U & (IData)(vlSelfRef.__Vfunc_decode_rvc__251__f3))
                                ? ((1U & (IData)(vlSelfRef.__Vfunc_decode_rvc__251__f3))
                                    ? 5U : 4U) : ((1U 
                                                   & (IData)(vlSelfRef.__Vfunc_decode_rvc__251__f3))
                                                   ? 3U
                                                   : 
                                                  ((0U 
                                                    == 
                                                    (0x000000ffU 
                                                     & ((IData)(vlSelfRef.__Vfunc_decode_rvc__251__h) 
                                                        >> 5U)))
                                                    ? 1U
                                                    : 2U))));
                } else if ((1U == (3U & (IData)(vlSelfRef.__Vfunc_decode_rvc__251__h)))) {
                    if ((4U & (IData)(vlSelfRef.__Vfunc_decode_rvc__251__f3))) {
                        if ((2U & (IData)(vlSelfRef.__Vfunc_decode_rvc__251__f3))) {
                            vlSelfRef.__Vfunc_decode_rvc__251__Vfuncout 
                                = ((1U & (IData)(vlSelfRef.__Vfunc_decode_rvc__251__f3))
                                    ? 0x1aU : 0x19U);
                        } else if ((1U & (IData)(vlSelfRef.__Vfunc_decode_rvc__251__f3))) {
                            vlSelfRef.__Vfunc_decode_rvc__251__Vfuncout = 0x18U;
                        } else if ((0U == (3U & ((IData)(vlSelfRef.__Vfunc_decode_rvc__251__h) 
                                                 >> 0x0aU)))) {
                            vlSelfRef.__Vfunc_decode_rvc__251__Vfuncout = 0x0fU;
                        } else if ((1U == (3U & ((IData)(vlSelfRef.__Vfunc_decode_rvc__251__h) 
                                                 >> 0x0aU)))) {
                            vlSelfRef.__Vfunc_decode_rvc__251__Vfuncout = 0x10U;
                        } else if ((2U == (3U & ((IData)(vlSelfRef.__Vfunc_decode_rvc__251__h) 
                                                 >> 0x0aU)))) {
                            vlSelfRef.__Vfunc_decode_rvc__251__Vfuncout = 0x11U;
                        } else {
                            if ((1U & (~ ((IData)(vlSelfRef.__Vfunc_decode_rvc__251__h) 
                                          >> 0x0cU)))) {
                                vlSelfRef.__Vfunc_decode_rvc__251__Vfuncout 
                                    = ((0U == (3U & 
                                               ((IData)(vlSelfRef.__Vfunc_decode_rvc__251__h) 
                                                >> 5U)))
                                        ? 0x12U : (
                                                   (1U 
                                                    == 
                                                    (3U 
                                                     & ((IData)(vlSelfRef.__Vfunc_decode_rvc__251__h) 
                                                        >> 5U)))
                                                    ? 0x13U
                                                    : 
                                                   ((2U 
                                                     == 
                                                     (3U 
                                                      & ((IData)(vlSelfRef.__Vfunc_decode_rvc__251__h) 
                                                         >> 5U)))
                                                     ? 0x14U
                                                     : 0x15U)));
                                goto __Vlabel0;
                            }
                            vlSelfRef.__Vfunc_decode_rvc__251__Vfuncout 
                                = ((0U == (3U & ((IData)(vlSelfRef.__Vfunc_decode_rvc__251__h) 
                                                 >> 5U)))
                                    ? 0x16U : ((1U 
                                                == 
                                                (3U 
                                                 & ((IData)(vlSelfRef.__Vfunc_decode_rvc__251__h) 
                                                    >> 5U)))
                                                ? 0x17U
                                                : (
                                                   (2U 
                                                    == 
                                                    (3U 
                                                     & ((IData)(vlSelfRef.__Vfunc_decode_rvc__251__h) 
                                                        >> 5U)))
                                                    ? 0x32U
                                                    : 
                                                   ((0x00000010U 
                                                     & (IData)(vlSelfRef.__Vfunc_decode_rvc__251__h))
                                                     ? 
                                                    ((8U 
                                                      & (IData)(vlSelfRef.__Vfunc_decode_rvc__251__h))
                                                      ? 1U
                                                      : 
                                                     ((4U 
                                                       & (IData)(vlSelfRef.__Vfunc_decode_rvc__251__h))
                                                       ? 0x31U
                                                       : 0x30U))
                                                     : 
                                                    ((8U 
                                                      & (IData)(vlSelfRef.__Vfunc_decode_rvc__251__h))
                                                      ? 
                                                     ((4U 
                                                       & (IData)(vlSelfRef.__Vfunc_decode_rvc__251__h))
                                                       ? 0x2fU
                                                       : 0x2eU)
                                                      : 
                                                     ((4U 
                                                       & (IData)(vlSelfRef.__Vfunc_decode_rvc__251__h))
                                                       ? 0x2dU
                                                       : 0x2cU))))));
                        }
                    } else {
                        vlSelfRef.__Vfunc_decode_rvc__251__Vfuncout 
                            = ((2U & (IData)(vlSelfRef.__Vfunc_decode_rvc__251__f3))
                                ? ((1U & (IData)(vlSelfRef.__Vfunc_decode_rvc__251__f3))
                                    ? ((2U == (IData)(vlSelfRef.__Vfunc_decode_rvc__251__rd))
                                        ? 0x0dU : 0x0eU)
                                    : 0x0cU) : ((1U 
                                                 & (IData)(vlSelfRef.__Vfunc_decode_rvc__251__f3))
                                                 ? 0x0bU
                                                 : 
                                                ((0U 
                                                  == (IData)(vlSelfRef.__Vfunc_decode_rvc__251__rd))
                                                  ? 9U
                                                  : 0x0aU)));
                    }
                } else if ((2U == (3U & (IData)(vlSelfRef.__Vfunc_decode_rvc__251__h)))) {
                    if ((4U & (IData)(vlSelfRef.__Vfunc_decode_rvc__251__f3))) {
                        if ((2U & (IData)(vlSelfRef.__Vfunc_decode_rvc__251__f3))) {
                            vlSelfRef.__Vfunc_decode_rvc__251__Vfuncout 
                                = ((1U & (IData)(vlSelfRef.__Vfunc_decode_rvc__251__f3))
                                    ? 0x26U : 0x25U);
                        } else if ((1U & (IData)(vlSelfRef.__Vfunc_decode_rvc__251__f3))) {
                            vlSelfRef.__Vfunc_decode_rvc__251__Vfuncout = 0x24U;
                        } else {
                            if ((1U & (~ ((IData)(vlSelfRef.__Vfunc_decode_rvc__251__h) 
                                          >> 0x0cU)))) {
                                vlSelfRef.__Vfunc_decode_rvc__251__Vfuncout 
                                    = ((0U == (IData)(vlSelfRef.__Vfunc_decode_rvc__251__rs2))
                                        ? 0x1fU : 0x20U);
                                goto __Vlabel0;
                            }
                            if ((0U == (IData)(vlSelfRef.__Vfunc_decode_rvc__251__rs2))) {
                                vlSelfRef.__Vfunc_decode_rvc__251__Vfuncout 
                                    = ((0U == (IData)(vlSelfRef.__Vfunc_decode_rvc__251__rd))
                                        ? 0x21U : 0x22U);
                                goto __Vlabel0;
                            }
                            vlSelfRef.__Vfunc_decode_rvc__251__Vfuncout = 0x23U;
                        }
                    } else {
                        vlSelfRef.__Vfunc_decode_rvc__251__Vfuncout 
                            = ((2U & (IData)(vlSelfRef.__Vfunc_decode_rvc__251__f3))
                                ? ((1U & (IData)(vlSelfRef.__Vfunc_decode_rvc__251__f3))
                                    ? 0x1eU : 0x1dU)
                                : ((1U & (IData)(vlSelfRef.__Vfunc_decode_rvc__251__f3))
                                    ? 0x1cU : 0x1bU));
                    }
                } else {
                    vlSelfRef.__Vfunc_decode_rvc__251__Vfuncout = 0U;
                }
                __Vlabel0: ;
            }
            vlSelfRef.__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250____VlefCall_0__decode_rvc 
                = vlSelfRef.__Vfunc_decode_rvc__251__Vfuncout;
            __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[13U] 
                = ((0xfff01fffU & __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[13U]) 
                   | ((IData)(vlSelfRef.__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250____VlefCall_0__decode_rvc) 
                      << 0x0000000dU));
            vlSelfRef.__Vfunc_c2base__252__c = (0x0000007fU 
                                                & (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[13U] 
                                                   >> 0x0000000dU));
            vlSelfRef.__Vfunc_c2base__252__Vfuncout 
                = ((0x00000040U & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                    ? 0U : ((0x00000020U & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                             ? ((0x00000010U & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                 ? ((8U & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                     ? 0U : ((4U & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                              ? 0U : 
                                             ((2U & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                               ? ((1U 
                                                   & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                                   ? 0U
                                                   : 0x0041U)
                                               : ((1U 
                                                   & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                                   ? 0x0019U
                                                   : 0x00a2U))))
                                 : ((8U & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                     ? ((4U & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                         ? ((2U & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                             ? ((1U 
                                                 & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                                 ? 0x00b8U
                                                 : 0x00b9U)
                                             : ((1U 
                                                 & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                                 ? 0x00b7U
                                                 : 0x001bU))
                                         : ((2U & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                             ? ((1U 
                                                 & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                                 ? 0x0013U
                                                 : 0x0012U)
                                             : ((1U 
                                                 & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                                 ? 0x000cU
                                                 : 0x0010U)))
                                     : ((4U & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                         ? ((2U & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                             ? ((1U 
                                                 & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                                 ? 0x000fU
                                                 : 0x0015U)
                                             : ((1U 
                                                 & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                                 ? 0x0014U
                                                 : 0x0083U))
                                         : ((2U & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                             ? ((1U 
                                                 & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                                 ? 0x001fU
                                                 : 4U)
                                             : ((1U 
                                                 & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                                 ? 0x0035U
                                                 : 0x001fU)))))
                             : ((0x00000010U & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                 ? ((8U & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                     ? ((4U & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                         ? ((2U & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                             ? ((1U 
                                                 & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                                 ? 4U
                                                 : 0x000eU)
                                             : ((1U 
                                                 & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                                 ? 0x000dU
                                                 : 0x0082U))
                                         : ((2U & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                             ? ((1U 
                                                 & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                                 ? 0x001cU
                                                 : 6U)
                                             : ((1U 
                                                 & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                                 ? 5U
                                                 : 3U)))
                                     : ((4U & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                         ? ((2U & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                             ? ((1U 
                                                 & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                                 ? 0x002dU
                                                 : 0x002eU)
                                             : ((1U 
                                                 & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                                 ? 0x0028U
                                                 : 0x0027U))
                                         : ((2U & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                             ? ((1U 
                                                 & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                                 ? 0x0024U
                                                 : 0x0020U)
                                             : ((1U 
                                                 & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                                 ? 0x001bU
                                                 : 0x001eU))))
                                 : ((8U & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                     ? ((4U & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                         ? ((2U & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                             ? ((1U 
                                                 & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                                 ? 0x001dU
                                                 : 1U)
                                             : 0x0016U)
                                         : ((2U & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                             ? ((1U 
                                                 & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                                 ? 0x0029U
                                                 : 0x0016U)
                                             : ((1U 
                                                 & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                                 ? 0x0016U
                                                 : 0x0015U)))
                                     : ((4U & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                         ? ((2U & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                             ? ((1U 
                                                 & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                                 ? 0x0014U
                                                 : 0x0083U)
                                             : ((1U 
                                                 & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                                 ? 0x000eU
                                                 : 0x000dU))
                                         : ((2U & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                             ? ((1U 
                                                 & (IData)(vlSelfRef.__Vfunc_c2base__252__c))
                                                 ? 0x0082U
                                                 : 0x0016U)
                                             : 0U))))));
            vlSelfRef.__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250____VlefCall_1__c2base 
                = vlSelfRef.__Vfunc_c2base__252__Vfuncout;
            __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[13U] 
                = ((0xe00fffffU & __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[13U]) 
                   | ((IData)(vlSelfRef.__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250____VlefCall_1__c2base) 
                      << 0x00000014U));
            vlSelfRef.__Vtask_c_regs__253__c = (0x0000007fU 
                                                & (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[13U] 
                                                   >> 0x0000000dU));
            vlSelfRef.__Vtask_c_regs__253__h = (0x0000ffffU 
                                                & ((__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[14U] 
                                                    << 1U) 
                                                   | (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[13U] 
                                                      >> 0x0000001fU)));
            vlSelfRef.__Vtask_c_regs__253__rd = 0U;
            vlSelfRef.__Vtask_c_regs__253__rs1 = 0U;
            vlSelfRef.__Vtask_c_regs__253__rs2 = 0U;
            if ((1U & (~ ((IData)(vlSelfRef.__Vtask_c_regs__253__c) 
                          >> 6U)))) {
                if ((0x00000020U & (IData)(vlSelfRef.__Vtask_c_regs__253__c))) {
                    if ((0x00000010U & (IData)(vlSelfRef.__Vtask_c_regs__253__c))) {
                        if ((1U & (~ ((IData)(vlSelfRef.__Vtask_c_regs__253__c) 
                                      >> 3U)))) {
                            if ((1U & (~ ((IData)(vlSelfRef.__Vtask_c_regs__253__c) 
                                          >> 2U)))) {
                                if ((2U & (IData)(vlSelfRef.__Vtask_c_regs__253__c))) {
                                    if ((1U & (~ (IData)(vlSelfRef.__Vtask_c_regs__253__c)))) {
                                        vlSelfRef.__Vfunc_cr__254__r 
                                            = (7U & 
                                               ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                                >> 7U));
                                        vlSelfRef.__Vfunc_cr__254__Vfuncout 
                                            = (8U | (IData)(vlSelfRef.__Vfunc_cr__254__r));
                                        vlSelfRef.__Vtask_c_regs__253__rd 
                                            = vlSelfRef.__Vfunc_cr__254__Vfuncout;
                                        vlSelfRef.__Vfunc_cr__255__r 
                                            = (7U & 
                                               ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                                >> 7U));
                                        vlSelfRef.__Vfunc_cr__255__Vfuncout 
                                            = (8U | (IData)(vlSelfRef.__Vfunc_cr__255__r));
                                        vlSelfRef.__Vtask_c_regs__253__rs1 
                                            = vlSelfRef.__Vfunc_cr__255__Vfuncout;
                                        vlSelfRef.__Vfunc_cr__256__r 
                                            = (7U & 
                                               ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                                >> 2U));
                                        vlSelfRef.__Vfunc_cr__256__Vfuncout 
                                            = (8U | (IData)(vlSelfRef.__Vfunc_cr__256__r));
                                        vlSelfRef.__Vtask_c_regs__253__rs2 
                                            = vlSelfRef.__Vfunc_cr__256__Vfuncout;
                                    }
                                } else {
                                    vlSelfRef.__Vfunc_cr__257__r 
                                        = (7U & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                                 >> 7U));
                                    vlSelfRef.__Vfunc_cr__257__Vfuncout 
                                        = (8U | (IData)(vlSelfRef.__Vfunc_cr__257__r));
                                    vlSelfRef.__Vtask_c_regs__253__rd 
                                        = vlSelfRef.__Vfunc_cr__257__Vfuncout;
                                    vlSelfRef.__Vfunc_cr__258__r 
                                        = (7U & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                                 >> 7U));
                                    vlSelfRef.__Vfunc_cr__258__Vfuncout 
                                        = (8U | (IData)(vlSelfRef.__Vfunc_cr__258__r));
                                    vlSelfRef.__Vtask_c_regs__253__rs1 
                                        = vlSelfRef.__Vfunc_cr__258__Vfuncout;
                                }
                            }
                        }
                    } else if ((8U & (IData)(vlSelfRef.__Vtask_c_regs__253__c))) {
                        if ((4U & (IData)(vlSelfRef.__Vtask_c_regs__253__c))) {
                            vlSelfRef.__Vfunc_cr__259__r 
                                = (7U & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                         >> 7U));
                            vlSelfRef.__Vfunc_cr__259__Vfuncout 
                                = (8U | (IData)(vlSelfRef.__Vfunc_cr__259__r));
                            vlSelfRef.__Vtask_c_regs__253__rd 
                                = vlSelfRef.__Vfunc_cr__259__Vfuncout;
                            vlSelfRef.__Vfunc_cr__260__r 
                                = (7U & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                         >> 7U));
                            vlSelfRef.__Vfunc_cr__260__Vfuncout 
                                = (8U | (IData)(vlSelfRef.__Vfunc_cr__260__r));
                            vlSelfRef.__Vtask_c_regs__253__rs1 
                                = vlSelfRef.__Vfunc_cr__260__Vfuncout;
                        } else if ((2U & (IData)(vlSelfRef.__Vtask_c_regs__253__c))) {
                            vlSelfRef.__Vfunc_cr__261__r 
                                = (7U & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                         >> 2U));
                            vlSelfRef.__Vfunc_cr__261__Vfuncout 
                                = (8U | (IData)(vlSelfRef.__Vfunc_cr__261__r));
                            vlSelfRef.__Vtask_c_regs__253__rs2 
                                = vlSelfRef.__Vfunc_cr__261__Vfuncout;
                            vlSelfRef.__Vfunc_cr__262__r 
                                = (7U & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                         >> 7U));
                            vlSelfRef.__Vfunc_cr__262__Vfuncout 
                                = (8U | (IData)(vlSelfRef.__Vfunc_cr__262__r));
                            vlSelfRef.__Vtask_c_regs__253__rs1 
                                = vlSelfRef.__Vfunc_cr__262__Vfuncout;
                        } else {
                            vlSelfRef.__Vfunc_cr__263__r 
                                = (7U & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                         >> 2U));
                            vlSelfRef.__Vfunc_cr__263__Vfuncout 
                                = (8U | (IData)(vlSelfRef.__Vfunc_cr__263__r));
                            vlSelfRef.__Vtask_c_regs__253__rd 
                                = vlSelfRef.__Vfunc_cr__263__Vfuncout;
                            vlSelfRef.__Vfunc_cr__264__r 
                                = (7U & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                         >> 7U));
                            vlSelfRef.__Vfunc_cr__264__Vfuncout 
                                = (8U | (IData)(vlSelfRef.__Vfunc_cr__264__r));
                            vlSelfRef.__Vtask_c_regs__253__rs1 
                                = vlSelfRef.__Vfunc_cr__264__Vfuncout;
                        }
                    } else if ((4U & (IData)(vlSelfRef.__Vtask_c_regs__253__c))) {
                        if ((2U & (IData)(vlSelfRef.__Vtask_c_regs__253__c))) {
                            if ((1U & (IData)(vlSelfRef.__Vtask_c_regs__253__c))) {
                                vlSelfRef.__Vfunc_cr__265__r 
                                    = (7U & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                             >> 2U));
                                vlSelfRef.__Vfunc_cr__265__Vfuncout 
                                    = (8U | (IData)(vlSelfRef.__Vfunc_cr__265__r));
                                vlSelfRef.__Vtask_c_regs__253__rd 
                                    = vlSelfRef.__Vfunc_cr__265__Vfuncout;
                                vlSelfRef.__Vfunc_cr__266__r 
                                    = (7U & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                             >> 7U));
                                vlSelfRef.__Vfunc_cr__266__Vfuncout 
                                    = (8U | (IData)(vlSelfRef.__Vfunc_cr__266__r));
                                vlSelfRef.__Vtask_c_regs__253__rs1 
                                    = vlSelfRef.__Vfunc_cr__266__Vfuncout;
                            } else {
                                vlSelfRef.__Vtask_c_regs__253__rs1 = 2U;
                                vlSelfRef.__Vtask_c_regs__253__rs2 
                                    = (0x0000001fU 
                                       & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                          >> 2U));
                            }
                        } else {
                            vlSelfRef.__Vtask_c_regs__253__rs1 = 2U;
                            vlSelfRef.__Vtask_c_regs__253__rs2 
                                = (0x0000001fU & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                                  >> 2U));
                        }
                    } else if ((2U & (IData)(vlSelfRef.__Vtask_c_regs__253__c))) {
                        if ((1U & (IData)(vlSelfRef.__Vtask_c_regs__253__c))) {
                            vlSelfRef.__Vtask_c_regs__253__rd 
                                = (0x0000001fU & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                                  >> 7U));
                            vlSelfRef.__Vtask_c_regs__253__rs1 
                                = (0x0000001fU & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                                  >> 7U));
                            vlSelfRef.__Vtask_c_regs__253__rs2 
                                = (0x0000001fU & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                                  >> 2U));
                        } else {
                            vlSelfRef.__Vtask_c_regs__253__rd = 1U;
                            vlSelfRef.__Vtask_c_regs__253__rs1 
                                = (0x0000001fU & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                                  >> 7U));
                        }
                    } else if ((1U & (~ (IData)(vlSelfRef.__Vtask_c_regs__253__c)))) {
                        vlSelfRef.__Vtask_c_regs__253__rd 
                            = (0x0000001fU & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                              >> 7U));
                        vlSelfRef.__Vtask_c_regs__253__rs2 
                            = (0x0000001fU & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                              >> 2U));
                    }
                } else if ((0x00000010U & (IData)(vlSelfRef.__Vtask_c_regs__253__c))) {
                    if ((8U & (IData)(vlSelfRef.__Vtask_c_regs__253__c))) {
                        if ((4U & (IData)(vlSelfRef.__Vtask_c_regs__253__c))) {
                            if ((2U & (IData)(vlSelfRef.__Vtask_c_regs__253__c))) {
                                if ((1U & (IData)(vlSelfRef.__Vtask_c_regs__253__c))) {
                                    vlSelfRef.__Vtask_c_regs__253__rd = 0U;
                                    vlSelfRef.__Vtask_c_regs__253__rs1 
                                        = (0x0000001fU 
                                           & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                              >> 7U));
                                } else {
                                    vlSelfRef.__Vtask_c_regs__253__rd 
                                        = (0x0000001fU 
                                           & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                              >> 7U));
                                    vlSelfRef.__Vtask_c_regs__253__rs1 = 2U;
                                }
                            } else {
                                vlSelfRef.__Vtask_c_regs__253__rd 
                                    = (0x0000001fU 
                                       & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                          >> 7U));
                                vlSelfRef.__Vtask_c_regs__253__rs1 = 2U;
                            }
                        } else if ((2U & (IData)(vlSelfRef.__Vtask_c_regs__253__c))) {
                            if ((1U & (IData)(vlSelfRef.__Vtask_c_regs__253__c))) {
                                vlSelfRef.__Vtask_c_regs__253__rd 
                                    = (0x0000001fU 
                                       & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                          >> 7U));
                                vlSelfRef.__Vtask_c_regs__253__rs1 
                                    = (0x0000001fU 
                                       & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                          >> 7U));
                            } else {
                                vlSelfRef.__Vfunc_cr__267__r 
                                    = (7U & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                             >> 7U));
                                vlSelfRef.__Vfunc_cr__267__Vfuncout 
                                    = (8U | (IData)(vlSelfRef.__Vfunc_cr__267__r));
                                vlSelfRef.__Vtask_c_regs__253__rs1 
                                    = vlSelfRef.__Vfunc_cr__267__Vfuncout;
                            }
                        } else if ((1U & (IData)(vlSelfRef.__Vtask_c_regs__253__c))) {
                            vlSelfRef.__Vfunc_cr__268__r 
                                = (7U & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                         >> 7U));
                            vlSelfRef.__Vfunc_cr__268__Vfuncout 
                                = (8U | (IData)(vlSelfRef.__Vfunc_cr__268__r));
                            vlSelfRef.__Vtask_c_regs__253__rs1 
                                = vlSelfRef.__Vfunc_cr__268__Vfuncout;
                        } else {
                            vlSelfRef.__Vtask_c_regs__253__rd = 0U;
                        }
                    } else if ((4U & (IData)(vlSelfRef.__Vtask_c_regs__253__c))) {
                        vlSelfRef.__Vfunc_cr__269__r 
                            = (7U & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                     >> 7U));
                        vlSelfRef.__Vfunc_cr__269__Vfuncout 
                            = (8U | (IData)(vlSelfRef.__Vfunc_cr__269__r));
                        vlSelfRef.__Vtask_c_regs__253__rd 
                            = vlSelfRef.__Vfunc_cr__269__Vfuncout;
                        vlSelfRef.__Vfunc_cr__270__r 
                            = (7U & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                     >> 7U));
                        vlSelfRef.__Vfunc_cr__270__Vfuncout 
                            = (8U | (IData)(vlSelfRef.__Vfunc_cr__270__r));
                        vlSelfRef.__Vtask_c_regs__253__rs1 
                            = vlSelfRef.__Vfunc_cr__270__Vfuncout;
                        vlSelfRef.__Vfunc_cr__271__r 
                            = (7U & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                     >> 2U));
                        vlSelfRef.__Vfunc_cr__271__Vfuncout 
                            = (8U | (IData)(vlSelfRef.__Vfunc_cr__271__r));
                        vlSelfRef.__Vtask_c_regs__253__rs2 
                            = vlSelfRef.__Vfunc_cr__271__Vfuncout;
                    } else if ((2U & (IData)(vlSelfRef.__Vtask_c_regs__253__c))) {
                        vlSelfRef.__Vfunc_cr__272__r 
                            = (7U & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                     >> 7U));
                        vlSelfRef.__Vfunc_cr__272__Vfuncout 
                            = (8U | (IData)(vlSelfRef.__Vfunc_cr__272__r));
                        vlSelfRef.__Vtask_c_regs__253__rd 
                            = vlSelfRef.__Vfunc_cr__272__Vfuncout;
                        vlSelfRef.__Vfunc_cr__273__r 
                            = (7U & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                     >> 7U));
                        vlSelfRef.__Vfunc_cr__273__Vfuncout 
                            = (8U | (IData)(vlSelfRef.__Vfunc_cr__273__r));
                        vlSelfRef.__Vtask_c_regs__253__rs1 
                            = vlSelfRef.__Vfunc_cr__273__Vfuncout;
                        vlSelfRef.__Vfunc_cr__274__r 
                            = (7U & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                     >> 2U));
                        vlSelfRef.__Vfunc_cr__274__Vfuncout 
                            = (8U | (IData)(vlSelfRef.__Vfunc_cr__274__r));
                        vlSelfRef.__Vtask_c_regs__253__rs2 
                            = vlSelfRef.__Vfunc_cr__274__Vfuncout;
                    } else {
                        vlSelfRef.__Vfunc_cr__275__r 
                            = (7U & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                     >> 7U));
                        vlSelfRef.__Vfunc_cr__275__Vfuncout 
                            = (8U | (IData)(vlSelfRef.__Vfunc_cr__275__r));
                        vlSelfRef.__Vtask_c_regs__253__rd 
                            = vlSelfRef.__Vfunc_cr__275__Vfuncout;
                        vlSelfRef.__Vfunc_cr__276__r 
                            = (7U & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                     >> 7U));
                        vlSelfRef.__Vfunc_cr__276__Vfuncout 
                            = (8U | (IData)(vlSelfRef.__Vfunc_cr__276__r));
                        vlSelfRef.__Vtask_c_regs__253__rs1 
                            = vlSelfRef.__Vfunc_cr__276__Vfuncout;
                    }
                } else if ((8U & (IData)(vlSelfRef.__Vtask_c_regs__253__c))) {
                    if ((4U & (IData)(vlSelfRef.__Vtask_c_regs__253__c))) {
                        if ((2U & (IData)(vlSelfRef.__Vtask_c_regs__253__c))) {
                            if ((1U & (IData)(vlSelfRef.__Vtask_c_regs__253__c))) {
                                vlSelfRef.__Vfunc_cr__277__r 
                                    = (7U & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                             >> 7U));
                                vlSelfRef.__Vfunc_cr__277__Vfuncout 
                                    = (8U | (IData)(vlSelfRef.__Vfunc_cr__277__r));
                                vlSelfRef.__Vtask_c_regs__253__rd 
                                    = vlSelfRef.__Vfunc_cr__277__Vfuncout;
                                vlSelfRef.__Vfunc_cr__278__r 
                                    = (7U & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                             >> 7U));
                                vlSelfRef.__Vfunc_cr__278__Vfuncout 
                                    = (8U | (IData)(vlSelfRef.__Vfunc_cr__278__r));
                                vlSelfRef.__Vtask_c_regs__253__rs1 
                                    = vlSelfRef.__Vfunc_cr__278__Vfuncout;
                            } else {
                                vlSelfRef.__Vtask_c_regs__253__rd 
                                    = (0x0000001fU 
                                       & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                          >> 7U));
                            }
                        } else if ((1U & (IData)(vlSelfRef.__Vtask_c_regs__253__c))) {
                            vlSelfRef.__Vtask_c_regs__253__rd = 2U;
                            vlSelfRef.__Vtask_c_regs__253__rs1 = 2U;
                        } else {
                            vlSelfRef.__Vtask_c_regs__253__rd 
                                = (0x0000001fU & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                                  >> 7U));
                        }
                    } else if ((2U & (IData)(vlSelfRef.__Vtask_c_regs__253__c))) {
                        vlSelfRef.__Vtask_c_regs__253__rd 
                            = (0x0000001fU & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                              >> 7U));
                        vlSelfRef.__Vtask_c_regs__253__rs1 
                            = (0x0000001fU & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                              >> 7U));
                    } else if ((1U & (IData)(vlSelfRef.__Vtask_c_regs__253__c))) {
                        vlSelfRef.__Vtask_c_regs__253__rd 
                            = (0x0000001fU & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                              >> 7U));
                        vlSelfRef.__Vtask_c_regs__253__rs1 
                            = (0x0000001fU & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                              >> 7U));
                    } else {
                        vlSelfRef.__Vfunc_cr__279__r 
                            = (7U & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                     >> 2U));
                        vlSelfRef.__Vfunc_cr__279__Vfuncout 
                            = (8U | (IData)(vlSelfRef.__Vfunc_cr__279__r));
                        vlSelfRef.__Vtask_c_regs__253__rs2 
                            = vlSelfRef.__Vfunc_cr__279__Vfuncout;
                        vlSelfRef.__Vfunc_cr__280__r 
                            = (7U & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                     >> 7U));
                        vlSelfRef.__Vfunc_cr__280__Vfuncout 
                            = (8U | (IData)(vlSelfRef.__Vfunc_cr__280__r));
                        vlSelfRef.__Vtask_c_regs__253__rs1 
                            = vlSelfRef.__Vfunc_cr__280__Vfuncout;
                    }
                } else if ((4U & (IData)(vlSelfRef.__Vtask_c_regs__253__c))) {
                    if ((2U & (IData)(vlSelfRef.__Vtask_c_regs__253__c))) {
                        vlSelfRef.__Vfunc_cr__281__r 
                            = (7U & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                     >> 2U));
                        vlSelfRef.__Vfunc_cr__281__Vfuncout 
                            = (8U | (IData)(vlSelfRef.__Vfunc_cr__281__r));
                        vlSelfRef.__Vtask_c_regs__253__rs2 
                            = vlSelfRef.__Vfunc_cr__281__Vfuncout;
                        vlSelfRef.__Vfunc_cr__282__r 
                            = (7U & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                     >> 7U));
                        vlSelfRef.__Vfunc_cr__282__Vfuncout 
                            = (8U | (IData)(vlSelfRef.__Vfunc_cr__282__r));
                        vlSelfRef.__Vtask_c_regs__253__rs1 
                            = vlSelfRef.__Vfunc_cr__282__Vfuncout;
                    } else {
                        vlSelfRef.__Vfunc_cr__283__r 
                            = (7U & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                     >> 2U));
                        vlSelfRef.__Vfunc_cr__283__Vfuncout 
                            = (8U | (IData)(vlSelfRef.__Vfunc_cr__283__r));
                        vlSelfRef.__Vtask_c_regs__253__rd 
                            = vlSelfRef.__Vfunc_cr__283__Vfuncout;
                        vlSelfRef.__Vfunc_cr__284__r 
                            = (7U & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                     >> 7U));
                        vlSelfRef.__Vfunc_cr__284__Vfuncout 
                            = (8U | (IData)(vlSelfRef.__Vfunc_cr__284__r));
                        vlSelfRef.__Vtask_c_regs__253__rs1 
                            = vlSelfRef.__Vfunc_cr__284__Vfuncout;
                    }
                } else if ((2U & (IData)(vlSelfRef.__Vtask_c_regs__253__c))) {
                    if ((1U & (IData)(vlSelfRef.__Vtask_c_regs__253__c))) {
                        vlSelfRef.__Vfunc_cr__285__r 
                            = (7U & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                     >> 2U));
                        vlSelfRef.__Vfunc_cr__285__Vfuncout 
                            = (8U | (IData)(vlSelfRef.__Vfunc_cr__285__r));
                        vlSelfRef.__Vtask_c_regs__253__rd 
                            = vlSelfRef.__Vfunc_cr__285__Vfuncout;
                        vlSelfRef.__Vfunc_cr__286__r 
                            = (7U & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                     >> 7U));
                        vlSelfRef.__Vfunc_cr__286__Vfuncout 
                            = (8U | (IData)(vlSelfRef.__Vfunc_cr__286__r));
                        vlSelfRef.__Vtask_c_regs__253__rs1 
                            = vlSelfRef.__Vfunc_cr__286__Vfuncout;
                    } else {
                        vlSelfRef.__Vfunc_cr__287__r 
                            = (7U & ((IData)(vlSelfRef.__Vtask_c_regs__253__h) 
                                     >> 2U));
                        vlSelfRef.__Vfunc_cr__287__Vfuncout 
                            = (8U | (IData)(vlSelfRef.__Vfunc_cr__287__r));
                        vlSelfRef.__Vtask_c_regs__253__rd 
                            = vlSelfRef.__Vfunc_cr__287__Vfuncout;
                        vlSelfRef.__Vtask_c_regs__253__rs1 = 2U;
                    }
                }
            }
            __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__rd 
                = vlSelfRef.__Vtask_c_regs__253__rd;
            __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__rs1 
                = vlSelfRef.__Vtask_c_regs__253__rs1;
            __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__rs2 
                = vlSelfRef.__Vtask_c_regs__253__rs2;
        } else {
            vlSelfRef.__Vfunc_decode_rv32__288__w = 
                ((__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[14U] 
                  << 1U) | (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[13U] 
                            >> 0x0000001fU));
            {
                vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0;
                vlSelfRef.__Vfunc_decode_rv32__288__opc = 0;
                vlSelfRef.__Vfunc_decode_rv32__288__f3 = 0;
                vlSelfRef.__Vfunc_decode_rv32__288__f7 = 0;
                vlSelfRef.__Vfunc_decode_rv32__288__rs2 = 0;
                vlSelfRef.__Vfunc_decode_rv32__288__f12 = 0;
                vlSelfRef.__Vfunc_decode_rv32__288__opc 
                    = (0x0000007fU & vlSelfRef.__Vfunc_decode_rv32__288__w);
                vlSelfRef.__Vfunc_decode_rv32__288__f3 
                    = (7U & (vlSelfRef.__Vfunc_decode_rv32__288__w 
                             >> 0x0cU));
                vlSelfRef.__Vfunc_decode_rv32__288__f7 
                    = (vlSelfRef.__Vfunc_decode_rv32__288__w 
                       >> 0x19U);
                vlSelfRef.__Vfunc_decode_rv32__288__rs2 
                    = (0x0000001fU & (vlSelfRef.__Vfunc_decode_rv32__288__w 
                                      >> 0x14U));
                vlSelfRef.__Vfunc_decode_rv32__288__f12 
                    = (vlSelfRef.__Vfunc_decode_rv32__288__w 
                       >> 0x14U);
                if ((3U != (3U & vlSelfRef.__Vfunc_decode_rv32__288__w))) {
                    vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0U;
                    goto __Vlabel1;
                }
                if ((0x00000040U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))) {
                    if ((0x00000020U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))) {
                        if ((0x00000010U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))) {
                            if ((8U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))) {
                                vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0U;
                            } else if ((4U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))) {
                                vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0U;
                            } else if ((2U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))) {
                                if ((1U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))) {
                                    if ((4U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))) {
                                        vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout 
                                            = ((2U 
                                                & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                ? (
                                                   (1U 
                                                    & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                    ? 0x0040U
                                                    : 0x003fU)
                                                : (
                                                   (1U 
                                                    & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                    ? 0x003eU
                                                    : 0U));
                                    } else if ((2U 
                                                & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))) {
                                        vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout 
                                            = ((1U 
                                                & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                ? 0x003dU
                                                : 0x003cU);
                                    } else if ((1U 
                                                & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))) {
                                        vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0x003bU;
                                    } else {
                                        if ((9U == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))) {
                                            vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0x003aU;
                                            goto __Vlabel1;
                                        }
                                        vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout 
                                            = ((0U 
                                                == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f12))
                                                ? 0x0034U
                                                : (
                                                   (1U 
                                                    == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f12))
                                                    ? 0x0035U
                                                    : 
                                                   ((0x0102U 
                                                     == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f12))
                                                     ? 0x0037U
                                                     : 
                                                    ((0x0302U 
                                                      == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f12))
                                                      ? 0x0036U
                                                      : 
                                                     ((0x07b2U 
                                                       == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f12))
                                                       ? 0x0038U
                                                       : 
                                                      ((0x0105U 
                                                        == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f12))
                                                        ? 0x0039U
                                                        : 0U))))));
                                    }
                                } else {
                                    vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0U;
                                }
                            } else {
                                vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0U;
                            }
                        } else {
                            vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout 
                                = ((8U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                    ? ((4U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                        ? ((2U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                            ? ((1U 
                                                & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                                ? 3U
                                                : 0U)
                                            : 0U) : 0U)
                                    : ((4U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                        ? ((2U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                            ? ((1U 
                                                & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                                ? (
                                                   (0U 
                                                    == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                    ? 4U
                                                    : 0U)
                                                : 0U)
                                            : 0U) : 
                                       ((2U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                         ? ((1U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                             ? ((4U 
                                                 & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                 ? 
                                                ((2U 
                                                  & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                  ? 
                                                 ((1U 
                                                   & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                   ? 0x000aU
                                                   : 9U)
                                                  : 
                                                 ((1U 
                                                   & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                   ? 8U
                                                   : 7U))
                                                 : 
                                                ((2U 
                                                  & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                  ? 0U
                                                  : 
                                                 ((1U 
                                                   & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                   ? 6U
                                                   : 5U)))
                                             : 0U) : 0U)));
                        }
                    } else {
                        vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout 
                            = ((0x00000010U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                ? ((8U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                    ? 0U : ((4U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                             ? 0U : 
                                            ((2U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                              ? ((1U 
                                                  & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                                  ? 
                                                 ((0x00000040U 
                                                   & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                   ? 
                                                  ((0x00000020U 
                                                    & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                    ? 
                                                   ((0x00000010U 
                                                     & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                     ? 
                                                    ((8U 
                                                      & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                      ? 
                                                     ((4U 
                                                       & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                       ? 0U
                                                       : 
                                                      ((2U 
                                                        & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                        ? 0U
                                                        : 
                                                       ((1U 
                                                         & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                         ? 
                                                        ((0U 
                                                          == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                          ? 0x00a1U
                                                          : 0U)
                                                         : 
                                                        ((0U 
                                                          == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                          ? 0x0081U
                                                          : 0U))))
                                                      : 
                                                     ((4U 
                                                       & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                       ? 0U
                                                       : 
                                                      ((2U 
                                                        & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                        ? 0U
                                                        : 
                                                       ((1U 
                                                         & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                         ? 
                                                        ((0U 
                                                          == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                          ? 0x00a0U
                                                          : 
                                                         ((1U 
                                                           == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                           ? 0x0097U
                                                           : 0U))
                                                         : 
                                                        ((0U 
                                                          == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                          ? 0x0078U
                                                          : 
                                                         ((1U 
                                                           == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                           ? 0x007cU
                                                           : 0U))))))
                                                     : 
                                                    ((8U 
                                                      & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                      ? 
                                                     ((4U 
                                                       & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                       ? 0U
                                                       : 
                                                      ((2U 
                                                        & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                        ? 0U
                                                        : 
                                                       ((1U 
                                                         & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                         ? 
                                                        ((0x00000010U 
                                                          & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__rs2))
                                                          ? 0U
                                                          : 
                                                         ((8U 
                                                           & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__rs2))
                                                           ? 0U
                                                           : 
                                                          ((4U 
                                                            & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__rs2))
                                                            ? 0U
                                                            : 
                                                           ((2U 
                                                             & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__rs2))
                                                             ? 
                                                            ((1U 
                                                              & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__rs2))
                                                              ? 0x009fU
                                                              : 0x009eU)
                                                             : 
                                                            ((1U 
                                                              & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__rs2))
                                                              ? 0x009dU
                                                              : 0x009cU)))))
                                                         : 
                                                        ((0x00000010U 
                                                          & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__rs2))
                                                          ? 0U
                                                          : 
                                                         ((8U 
                                                           & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__rs2))
                                                           ? 0U
                                                           : 
                                                          ((4U 
                                                            & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__rs2))
                                                            ? 0U
                                                            : 
                                                           ((2U 
                                                             & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__rs2))
                                                             ? 
                                                            ((1U 
                                                              & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__rs2))
                                                              ? 0x0080U
                                                              : 0x007fU)
                                                             : 
                                                            ((1U 
                                                              & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__rs2))
                                                              ? 0x007eU
                                                              : 0x007dU))))))))
                                                      : 
                                                     ((4U 
                                                       & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                       ? 0U
                                                       : 
                                                      ((2U 
                                                        & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                        ? 0U
                                                        : 
                                                       ((1U 
                                                         & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                         ? 
                                                        ((0x00000010U 
                                                          & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__rs2))
                                                          ? 0U
                                                          : 
                                                         ((8U 
                                                           & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__rs2))
                                                           ? 0U
                                                           : 
                                                          ((4U 
                                                            & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__rs2))
                                                            ? 0U
                                                            : 
                                                           ((2U 
                                                             & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__rs2))
                                                             ? 
                                                            ((1U 
                                                              & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__rs2))
                                                              ? 0x009bU
                                                              : 0x009aU)
                                                             : 
                                                            ((1U 
                                                              & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__rs2))
                                                              ? 0x0099U
                                                              : 0x0098U)))))
                                                         : 
                                                        ((0x00000010U 
                                                          & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__rs2))
                                                          ? 0U
                                                          : 
                                                         ((8U 
                                                           & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__rs2))
                                                           ? 0U
                                                           : 
                                                          ((4U 
                                                            & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__rs2))
                                                            ? 0U
                                                            : 
                                                           ((2U 
                                                             & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__rs2))
                                                             ? 
                                                            ((1U 
                                                              & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__rs2))
                                                              ? 0x0077U
                                                              : 0x0076U)
                                                             : 
                                                            ((1U 
                                                              & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__rs2))
                                                              ? 0x0075U
                                                              : 0x0074U))))))))))
                                                    : 
                                                   ((0x00000010U 
                                                     & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                     ? 
                                                    ((8U 
                                                      & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                      ? 0U
                                                      : 
                                                     ((4U 
                                                       & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                       ? 0U
                                                       : 
                                                      ((2U 
                                                        & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                        ? 0U
                                                        : 
                                                       ((1U 
                                                         & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                         ? 
                                                        ((2U 
                                                          == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                          ? 0x0094U
                                                          : 
                                                         ((1U 
                                                           == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                           ? 0x0095U
                                                           : 
                                                          ((0U 
                                                            == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                            ? 0x0096U
                                                            : 0U)))
                                                         : 
                                                        ((2U 
                                                          == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                          ? 0x0079U
                                                          : 
                                                         ((1U 
                                                           == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                           ? 0x007aU
                                                           : 
                                                          ((0U 
                                                            == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                            ? 0x007bU
                                                            : 0U)))))))
                                                     : 0U))
                                                   : 
                                                  ((0x00000020U 
                                                    & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                    ? 
                                                   ((0x00000010U 
                                                     & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                     ? 0U
                                                     : 
                                                    ((8U 
                                                      & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                      ? 
                                                     ((4U 
                                                       & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                       ? 
                                                      ((2U 
                                                        & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                        ? 0U
                                                        : 
                                                       ((1U 
                                                         & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                         ? 
                                                        ((0U 
                                                          == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__rs2))
                                                          ? 0x008cU
                                                          : 0U)
                                                         : 
                                                        ((0U 
                                                          == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__rs2))
                                                          ? 0x006eU
                                                          : 0U)))
                                                       : 0U)
                                                      : 
                                                     ((4U 
                                                       & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                       ? 0U
                                                       : 
                                                      ((2U 
                                                        & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                        ? 0U
                                                        : 
                                                       ((1U 
                                                         & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                         ? 
                                                        ((0U 
                                                          == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__rs2))
                                                          ? 0x0093U
                                                          : 0U)
                                                         : 
                                                        ((1U 
                                                          == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__rs2))
                                                          ? 0x0092U
                                                          : 0U))))))
                                                    : 
                                                   ((0x00000010U 
                                                     & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                     ? 
                                                    ((8U 
                                                      & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                      ? 0U
                                                      : 
                                                     ((4U 
                                                       & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                       ? 
                                                      ((2U 
                                                        & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                        ? 0U
                                                        : 
                                                       ((1U 
                                                         & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                         ? 
                                                        ((0U 
                                                          == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                          ? 0x0090U
                                                          : 
                                                         ((1U 
                                                           == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                           ? 0x0091U
                                                           : 0U))
                                                         : 
                                                        ((0U 
                                                          == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                          ? 0x0072U
                                                          : 
                                                         ((1U 
                                                           == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                           ? 0x0073U
                                                           : 0U))))
                                                       : 
                                                      ((2U 
                                                        & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                        ? 0U
                                                        : 
                                                       ((1U 
                                                         & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                         ? 
                                                        ((0U 
                                                          == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                          ? 0x008dU
                                                          : 
                                                         ((1U 
                                                           == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                           ? 0x008eU
                                                           : 
                                                          ((2U 
                                                            == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                            ? 0x008fU
                                                            : 0U)))
                                                         : 
                                                        ((0U 
                                                          == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                          ? 0x006fU
                                                          : 
                                                         ((1U 
                                                           == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                           ? 0x0070U
                                                           : 
                                                          ((2U 
                                                            == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                            ? 0x0071U
                                                            : 0U)))))))
                                                     : 
                                                    ((8U 
                                                      & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                      ? 
                                                     ((4U 
                                                       & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                       ? 
                                                      ((2U 
                                                        & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                        ? 0U
                                                        : 
                                                       ((1U 
                                                         & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                         ? 0x008bU
                                                         : 0x006dU))
                                                       : 
                                                      ((2U 
                                                        & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                        ? 0U
                                                        : 
                                                       ((1U 
                                                         & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                         ? 0x008aU
                                                         : 0x006cU)))
                                                      : 
                                                     ((4U 
                                                       & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                       ? 
                                                      ((2U 
                                                        & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                        ? 0U
                                                        : 
                                                       ((1U 
                                                         & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                         ? 0x0089U
                                                         : 0x006bU))
                                                       : 
                                                      ((2U 
                                                        & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                        ? 0U
                                                        : 
                                                       ((1U 
                                                         & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                         ? 0x0088U
                                                         : 0x006aU)))))))
                                                  : 0U)
                                              : 0U)))
                                : ((8U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                    ? ((4U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                        ? ((2U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                            ? ((1U 
                                                & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                                ? (
                                                   (0U 
                                                    == 
                                                    (3U 
                                                     & (vlSelfRef.__Vfunc_decode_rv32__288__w 
                                                        >> 0x19U)))
                                                    ? 0x0069U
                                                    : 
                                                   ((1U 
                                                     == 
                                                     (3U 
                                                      & (vlSelfRef.__Vfunc_decode_rv32__288__w 
                                                         >> 0x19U)))
                                                     ? 0x0087U
                                                     : 0U))
                                                : 0U)
                                            : 0U) : 
                                       ((2U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                         ? ((1U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                             ? ((0U 
                                                 == 
                                                 (3U 
                                                  & (vlSelfRef.__Vfunc_decode_rv32__288__w 
                                                     >> 0x19U)))
                                                 ? 0x0068U
                                                 : 
                                                ((1U 
                                                  == 
                                                  (3U 
                                                   & (vlSelfRef.__Vfunc_decode_rv32__288__w 
                                                      >> 0x19U)))
                                                  ? 0x0086U
                                                  : 0U))
                                             : 0U) : 0U))
                                    : ((4U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                        ? ((2U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                            ? ((1U 
                                                & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                                ? (
                                                   (0U 
                                                    == 
                                                    (3U 
                                                     & (vlSelfRef.__Vfunc_decode_rv32__288__w 
                                                        >> 0x19U)))
                                                    ? 0x0067U
                                                    : 
                                                   ((1U 
                                                     == 
                                                     (3U 
                                                      & (vlSelfRef.__Vfunc_decode_rv32__288__w 
                                                         >> 0x19U)))
                                                     ? 0x0085U
                                                     : 0U))
                                                : 0U)
                                            : 0U) : 
                                       ((2U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                         ? ((1U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                             ? ((0U 
                                                 == 
                                                 (3U 
                                                  & (vlSelfRef.__Vfunc_decode_rv32__288__w 
                                                     >> 0x19U)))
                                                 ? 0x0066U
                                                 : 
                                                ((1U 
                                                  == 
                                                  (3U 
                                                   & (vlSelfRef.__Vfunc_decode_rv32__288__w 
                                                      >> 0x19U)))
                                                  ? 0x0084U
                                                  : 0U))
                                             : 0U) : 0U))));
                    }
                } else if ((0x00000020U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))) {
                    if ((0x00000010U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))) {
                        if ((8U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))) {
                            if ((4U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))) {
                                vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0U;
                            } else if ((2U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))) {
                                if ((1U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))) {
                                    if ((0x00000040U 
                                         & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))) {
                                        vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0U;
                                    } else if ((0x00000020U 
                                                & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))) {
                                        vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout 
                                            = ((0x00000010U 
                                                & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                ? (
                                                   (8U 
                                                    & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                    ? 0U
                                                    : 
                                                   ((4U 
                                                     & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                     ? 0U
                                                     : 
                                                    ((2U 
                                                      & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                      ? 0U
                                                      : 
                                                     ((1U 
                                                       & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                       ? 0U
                                                       : 
                                                      ((1U 
                                                        == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                        ? 0x00bbU
                                                        : 
                                                       ((5U 
                                                         == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                         ? 0x00bfU
                                                         : 0U))))))
                                                : (
                                                   (8U 
                                                    & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                    ? 0U
                                                    : 
                                                   ((4U 
                                                     & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                     ? 0U
                                                     : 
                                                    ((2U 
                                                      & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                      ? 0U
                                                      : 
                                                     ((1U 
                                                       & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                       ? 0U
                                                       : 
                                                      ((0U 
                                                        == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                        ? 0x002eU
                                                        : 
                                                       ((5U 
                                                         == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                         ? 0x0031U
                                                         : 0U)))))));
                                    } else if ((0x00000010U 
                                                & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))) {
                                        vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout 
                                            = ((8U 
                                                & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                ? 0U
                                                : (
                                                   (4U 
                                                    & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                    ? 0U
                                                    : 
                                                   ((2U 
                                                     & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                     ? 0U
                                                     : 
                                                    ((1U 
                                                      & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                      ? 0U
                                                      : 
                                                     ((2U 
                                                       == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                       ? 0x00a6U
                                                       : 
                                                      ((4U 
                                                        == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                        ? 0x00a7U
                                                        : 
                                                       ((6U 
                                                         == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                         ? 0x00a8U
                                                         : 0U)))))));
                                    } else if ((8U 
                                                & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))) {
                                        vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0U;
                                    } else if ((4U 
                                                & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))) {
                                        if ((1U & (~ 
                                                   ((IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7) 
                                                    >> 1U)))) {
                                            if ((1U 
                                                 & (~ (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7)))) {
                                                if (
                                                    (0U 
                                                     == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))) {
                                                    vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0x00a2U;
                                                    goto __Vlabel1;
                                                }
                                                if (
                                                    ((4U 
                                                      == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3)) 
                                                     & (0U 
                                                        == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__rs2)))) {
                                                    vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0x00b9U;
                                                    goto __Vlabel1;
                                                }
                                            }
                                        }
                                        vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0U;
                                    } else {
                                        vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout 
                                            = ((2U 
                                                & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                ? 0U
                                                : (
                                                   (1U 
                                                    & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                    ? 
                                                   ((4U 
                                                     & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                     ? 
                                                    ((2U 
                                                      & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                      ? 
                                                     ((1U 
                                                       & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                       ? 0x004dU
                                                       : 0x004cU)
                                                      : 
                                                     ((1U 
                                                       & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                       ? 0x004bU
                                                       : 0x004aU))
                                                     : 
                                                    ((2U 
                                                      & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                      ? 0U
                                                      : 
                                                     ((1U 
                                                       & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                       ? 0U
                                                       : 0x0049U)))
                                                    : 
                                                   ((0U 
                                                     == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                     ? 0x002dU
                                                     : 
                                                    ((1U 
                                                      == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                      ? 0x002fU
                                                      : 
                                                     ((5U 
                                                       == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                       ? 0x0030U
                                                       : 0U)))));
                                    }
                                } else {
                                    vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0U;
                                }
                            } else {
                                vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0U;
                            }
                        } else {
                            vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout 
                                = ((4U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                    ? ((2U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                        ? ((1U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                            ? 1U : 0U)
                                        : 0U) : ((2U 
                                                  & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                                  ? 
                                                 ((1U 
                                                   & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                                   ? 
                                                  ((0x00000040U 
                                                    & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                    ? 0U
                                                    : 
                                                   ((0x00000020U 
                                                     & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                     ? 
                                                    ((0x00000010U 
                                                      & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                      ? 
                                                     ((8U 
                                                       & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                       ? 0U
                                                       : 
                                                      ((4U 
                                                        & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                        ? 
                                                       ((2U 
                                                         & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                         ? 0U
                                                         : 
                                                        ((1U 
                                                          & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                          ? 0U
                                                          : 
                                                         ((1U 
                                                           == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                           ? 0x00c6U
                                                           : 0U)))
                                                        : 
                                                       ((2U 
                                                         & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                         ? 0U
                                                         : 
                                                        ((1U 
                                                          & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                          ? 0U
                                                          : 
                                                         ((1U 
                                                           == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                           ? 0x00baU
                                                           : 
                                                          ((5U 
                                                            == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                            ? 0x00bcU
                                                            : 0U))))))
                                                      : 
                                                     ((8U 
                                                       & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                       ? 0U
                                                       : 
                                                      ((4U 
                                                        & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                        ? 
                                                       ((2U 
                                                         & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                         ? 0U
                                                         : 
                                                        ((1U 
                                                          & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                          ? 0U
                                                          : 
                                                         ((1U 
                                                           == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                           ? 0x00c2U
                                                           : 
                                                          ((5U 
                                                            == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                            ? 0x00c4U
                                                            : 0U))))
                                                        : 
                                                       ((2U 
                                                         & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                         ? 0U
                                                         : 
                                                        ((1U 
                                                          & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                          ? 0U
                                                          : 
                                                         ((4U 
                                                           & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                           ? 
                                                          ((2U 
                                                            & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                            ? 
                                                           ((1U 
                                                             & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                             ? 0x00aaU
                                                             : 0x00abU)
                                                            : 
                                                           ((1U 
                                                             & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                             ? 0x0026U
                                                             : 0x00acU))
                                                           : 
                                                          ((2U 
                                                            & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                            ? 0U
                                                            : 
                                                           ((1U 
                                                             & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                             ? 0U
                                                             : 0x0020U))))))))
                                                     : 
                                                    ((0x00000010U 
                                                      & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                      ? 
                                                     ((8U 
                                                       & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                       ? 0U
                                                       : 
                                                      ((4U 
                                                        & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                        ? 
                                                       ((2U 
                                                         & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                         ? 0U
                                                         : 
                                                        ((1U 
                                                          & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                          ? 0U
                                                          : 
                                                         ((1U 
                                                           == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                           ? 0x00c8U
                                                           : 0U)))
                                                        : 
                                                       ((2U 
                                                         & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                         ? 0U
                                                         : 
                                                        ((1U 
                                                          & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                          ? 0U
                                                          : 
                                                         ((2U 
                                                           == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                           ? 0x00a3U
                                                           : 
                                                          ((4U 
                                                            == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                            ? 0x00a4U
                                                            : 
                                                           ((6U 
                                                             == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                             ? 0x00a5U
                                                             : 0U)))))))
                                                      : 
                                                     ((8U 
                                                       & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                       ? 0U
                                                       : 
                                                      ((4U 
                                                        & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                        ? 
                                                       ((2U 
                                                         & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                         ? 
                                                        ((1U 
                                                          & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                          ? 
                                                         ((5U 
                                                           == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                           ? 0x00cdU
                                                           : 
                                                          ((7U 
                                                            == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                            ? 0x00ceU
                                                            : 0U))
                                                          : 0U)
                                                         : 
                                                        ((1U 
                                                          & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                          ? 
                                                         ((4U 
                                                           & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                           ? 
                                                          ((2U 
                                                            & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                            ? 
                                                           ((1U 
                                                             & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                             ? 0x00b4U
                                                             : 0x00b3U)
                                                            : 
                                                           ((1U 
                                                             & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                             ? 0x00b6U
                                                             : 0x00b5U))
                                                           : 
                                                          ((2U 
                                                            & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                            ? 
                                                           ((1U 
                                                             & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                             ? 0x00cbU
                                                             : 0x00ccU)
                                                            : 
                                                           ((1U 
                                                             & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                             ? 0x00caU
                                                             : 0U)))
                                                          : 0U))
                                                        : 
                                                       ((2U 
                                                         & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                         ? 0U
                                                         : 
                                                        ((1U 
                                                          & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))
                                                          ? 
                                                         ((4U 
                                                           & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                           ? 
                                                          ((2U 
                                                            & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                            ? 
                                                           ((1U 
                                                             & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                             ? 0x0048U
                                                             : 0x0047U)
                                                            : 
                                                           ((1U 
                                                             & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                             ? 0x0046U
                                                             : 0x0045U))
                                                           : 
                                                          ((2U 
                                                            & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                            ? 
                                                           ((1U 
                                                             & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                             ? 0x0044U
                                                             : 0x0043U)
                                                            : 
                                                           ((1U 
                                                             & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                             ? 0x0042U
                                                             : 0x0041U)))
                                                          : 
                                                         ((4U 
                                                           & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                           ? 
                                                          ((2U 
                                                            & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                            ? 
                                                           ((1U 
                                                             & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                             ? 0x0028U
                                                             : 0x0027U)
                                                            : 
                                                           ((1U 
                                                             & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                             ? 0x0025U
                                                             : 0x0024U))
                                                           : 
                                                          ((2U 
                                                            & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                            ? 
                                                           ((1U 
                                                             & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                             ? 0x0023U
                                                             : 0x0022U)
                                                            : 
                                                           ((1U 
                                                             & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                             ? 0x0021U
                                                             : 0x001fU))))))))))
                                                   : 0U)
                                                  : 0U));
                        }
                    } else if ((8U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))) {
                        if ((4U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))) {
                            if ((2U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))) {
                                if ((1U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))) {
                                    if ((2U == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))) {
                                        vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout 
                                            = ((vlSelfRef.__Vfunc_decode_rv32__288__w 
                                                >> 0x0000001fU)
                                                ? (
                                                   (0x40000000U 
                                                    & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                    ? 
                                                   ((0x20000000U 
                                                     & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                     ? 
                                                    ((0x10000000U 
                                                      & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                      ? 0U
                                                      : 
                                                     ((0x08000000U 
                                                       & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                       ? 0U
                                                       : 0x0058U))
                                                     : 
                                                    ((0x10000000U 
                                                      & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                      ? 0U
                                                      : 
                                                     ((0x08000000U 
                                                       & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                       ? 0U
                                                       : 0x0057U)))
                                                    : 
                                                   ((0x20000000U 
                                                     & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                     ? 
                                                    ((0x10000000U 
                                                      & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                      ? 0U
                                                      : 
                                                     ((0x08000000U 
                                                       & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                       ? 0U
                                                       : 0x0056U))
                                                     : 
                                                    ((0x10000000U 
                                                      & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                      ? 0U
                                                      : 
                                                     ((0x08000000U 
                                                       & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                       ? 0U
                                                       : 0x0055U))))
                                                : (
                                                   (0x40000000U 
                                                    & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                    ? 
                                                   ((0x20000000U 
                                                     & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                     ? 
                                                    ((0x10000000U 
                                                      & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                      ? 0U
                                                      : 
                                                     ((0x08000000U 
                                                       & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                       ? 0U
                                                       : 0x0053U))
                                                     : 
                                                    ((0x10000000U 
                                                      & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                      ? 0U
                                                      : 
                                                     ((0x08000000U 
                                                       & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                       ? 0U
                                                       : 0x0054U)))
                                                    : 
                                                   ((0x20000000U 
                                                     & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                     ? 
                                                    ((0x10000000U 
                                                      & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                      ? 0U
                                                      : 
                                                     ((0x08000000U 
                                                       & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                       ? 0U
                                                       : 0x0052U))
                                                     : 
                                                    ((0x10000000U 
                                                      & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                      ? 
                                                     ((0x08000000U 
                                                       & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                       ? 0x004fU
                                                       : 0x004eU)
                                                      : 
                                                     ((0x08000000U 
                                                       & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                       ? 0x0050U
                                                       : 0x0051U)))));
                                        goto __Vlabel1;
                                    }
                                    if ((3U == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))) {
                                        vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout 
                                            = ((vlSelfRef.__Vfunc_decode_rv32__288__w 
                                                >> 0x0000001fU)
                                                ? (
                                                   (0x40000000U 
                                                    & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                    ? 
                                                   ((0x20000000U 
                                                     & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                     ? 
                                                    ((0x10000000U 
                                                      & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                      ? 0U
                                                      : 
                                                     ((0x08000000U 
                                                       & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                       ? 0U
                                                       : 0x0063U))
                                                     : 
                                                    ((0x10000000U 
                                                      & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                      ? 0U
                                                      : 
                                                     ((0x08000000U 
                                                       & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                       ? 0U
                                                       : 0x0062U)))
                                                    : 
                                                   ((0x20000000U 
                                                     & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                     ? 
                                                    ((0x10000000U 
                                                      & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                      ? 0U
                                                      : 
                                                     ((0x08000000U 
                                                       & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                       ? 0U
                                                       : 0x0061U))
                                                     : 
                                                    ((0x10000000U 
                                                      & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                      ? 0U
                                                      : 
                                                     ((0x08000000U 
                                                       & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                       ? 0U
                                                       : 0x0060U))))
                                                : (
                                                   (0x40000000U 
                                                    & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                    ? 
                                                   ((0x20000000U 
                                                     & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                     ? 
                                                    ((0x10000000U 
                                                      & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                      ? 0U
                                                      : 
                                                     ((0x08000000U 
                                                       & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                       ? 0U
                                                       : 0x005eU))
                                                     : 
                                                    ((0x10000000U 
                                                      & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                      ? 0U
                                                      : 
                                                     ((0x08000000U 
                                                       & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                       ? 0U
                                                       : 0x005fU)))
                                                    : 
                                                   ((0x20000000U 
                                                     & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                     ? 
                                                    ((0x10000000U 
                                                      & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                      ? 0U
                                                      : 
                                                     ((0x08000000U 
                                                       & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                       ? 0U
                                                       : 0x005dU))
                                                     : 
                                                    ((0x10000000U 
                                                      & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                      ? 
                                                     ((0x08000000U 
                                                       & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                       ? 0x005aU
                                                       : 0x0059U)
                                                      : 
                                                     ((0x08000000U 
                                                       & vlSelfRef.__Vfunc_decode_rv32__288__w)
                                                       ? 0x005bU
                                                       : 0x005cU)))));
                                        goto __Vlabel1;
                                    }
                                }
                            }
                        }
                        vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0U;
                    } else {
                        vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout 
                            = ((4U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                ? ((2U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                    ? ((1U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                        ? ((2U == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                            ? 0x0065U
                                            : ((3U 
                                                == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                ? 0x0083U
                                                : 0U))
                                        : 0U) : 0U)
                                : ((2U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                    ? ((1U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                        ? ((4U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                            ? 0U : 
                                           ((2U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                             ? ((1U 
                                                 & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                 ? 0x0015U
                                                 : 0x0014U)
                                             : ((1U 
                                                 & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                 ? 0x0013U
                                                 : 0x0012U)))
                                        : 0U) : 0U));
                    }
                } else if ((0x00000010U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))) {
                    if ((8U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))) {
                        if ((4U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))) {
                            vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0U;
                        } else if ((2U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))) {
                            if ((1U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))) {
                                if ((0U == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))) {
                                    vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0x0029U;
                                } else if ((1U == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))) {
                                    if ((0U == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))) {
                                        vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0x002aU;
                                        goto __Vlabel1;
                                    }
                                    if ((2U == (vlSelfRef.__Vfunc_decode_rv32__288__w 
                                                >> 0x1aU))) {
                                        vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0x00a9U;
                                        goto __Vlabel1;
                                    }
                                    vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout 
                                        = ((0x0600U 
                                            == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f12))
                                            ? 0x00aeU
                                            : ((0x0601U 
                                                == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f12))
                                                ? 0x00b0U
                                                : (
                                                   (0x0602U 
                                                    == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f12))
                                                    ? 0x00b2U
                                                    : 0U)));
                                } else {
                                    if ((5U == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))) {
                                        if ((0U == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))) {
                                            vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0x002bU;
                                            goto __Vlabel1;
                                        }
                                        if ((0x20U 
                                             == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))) {
                                            vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0x002cU;
                                            goto __Vlabel1;
                                        }
                                        if ((0x30U 
                                             == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f7))) {
                                            vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0x00beU;
                                            goto __Vlabel1;
                                        }
                                    }
                                    vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0U;
                                }
                            } else {
                                vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0U;
                            }
                        } else {
                            vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0U;
                        }
                    } else if ((4U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))) {
                        vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout 
                            = ((2U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                ? ((1U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                    ? 2U : 0U) : 0U);
                    } else if ((2U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))) {
                        if ((1U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))) {
                            if ((4U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))) {
                                if ((2U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))) {
                                    vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout 
                                        = ((1U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                            ? 0x001bU
                                            : 0x001aU);
                                } else if ((1U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))) {
                                    if ((0U == (vlSelfRef.__Vfunc_decode_rv32__288__w 
                                                >> 0x1aU))) {
                                        vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0x001dU;
                                        goto __Vlabel1;
                                    }
                                    if ((0x10U == (vlSelfRef.__Vfunc_decode_rv32__288__w 
                                                   >> 0x1aU))) {
                                        vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0x001eU;
                                        goto __Vlabel1;
                                    }
                                    if ((0x18U == (vlSelfRef.__Vfunc_decode_rv32__288__w 
                                                   >> 0x1aU))) {
                                        vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0x00bdU;
                                        goto __Vlabel1;
                                    }
                                    if ((0x12U == (vlSelfRef.__Vfunc_decode_rv32__288__w 
                                                   >> 0x1aU))) {
                                        vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0x00c5U;
                                        goto __Vlabel1;
                                    }
                                    if ((0x0287U == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f12))) {
                                        vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0x00c0U;
                                        goto __Vlabel1;
                                    }
                                    if ((0x06b8U == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f12))) {
                                        vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0x00c1U;
                                        goto __Vlabel1;
                                    }
                                    vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0U;
                                } else {
                                    vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0x0019U;
                                }
                            } else if ((2U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))) {
                                vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout 
                                    = ((1U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                        ? 0x0018U : 0x0017U);
                            } else if ((1U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))) {
                                if ((0U == (vlSelfRef.__Vfunc_decode_rv32__288__w 
                                            >> 0x1aU))) {
                                    vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0x001cU;
                                    goto __Vlabel1;
                                }
                                if ((0x0aU == (vlSelfRef.__Vfunc_decode_rv32__288__w 
                                               >> 0x1aU))) {
                                    vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0x00c9U;
                                    goto __Vlabel1;
                                }
                                if ((0x12U == (vlSelfRef.__Vfunc_decode_rv32__288__w 
                                               >> 0x1aU))) {
                                    vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0x00c3U;
                                    goto __Vlabel1;
                                }
                                if ((0x1aU == (vlSelfRef.__Vfunc_decode_rv32__288__w 
                                               >> 0x1aU))) {
                                    vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0x00c7U;
                                    goto __Vlabel1;
                                }
                                vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout 
                                    = ((0x0600U == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f12))
                                        ? 0x00adU : 
                                       ((0x0601U == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f12))
                                         ? 0x00afU : 
                                        ((0x0602U == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f12))
                                          ? 0x00b1U
                                          : ((0x0604U 
                                              == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f12))
                                              ? 0x00b7U
                                              : ((0x0605U 
                                                  == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f12))
                                                  ? 0x00b8U
                                                  : 0U)))));
                            } else {
                                vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0x0016U;
                            }
                        } else {
                            vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0U;
                        }
                    } else {
                        vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout = 0U;
                    }
                } else {
                    vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout 
                        = ((8U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                            ? ((4U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                ? ((2U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                    ? ((1U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                        ? ((0U == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                            ? 0x0032U
                                            : ((1U 
                                                == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                ? 0x0033U
                                                : 0U))
                                        : 0U) : 0U)
                                : ((2U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                    ? ((1U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                        ? 0x00cfU : 0U)
                                    : 0U)) : ((4U & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                               ? ((2U 
                                                   & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                                   ? 
                                                  ((1U 
                                                    & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                                    ? 
                                                   ((2U 
                                                     == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                     ? 0x0064U
                                                     : 
                                                    ((3U 
                                                      == (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                      ? 0x0082U
                                                      : 0U))
                                                    : 0U)
                                                   : 0U)
                                               : ((2U 
                                                   & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                                   ? 
                                                  ((1U 
                                                    & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__opc))
                                                    ? 
                                                   ((4U 
                                                     & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                     ? 
                                                    ((2U 
                                                      & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                      ? 
                                                     ((1U 
                                                       & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                       ? 0U
                                                       : 0x0011U)
                                                      : 
                                                     ((1U 
                                                       & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                       ? 0x0010U
                                                       : 0x000fU))
                                                     : 
                                                    ((2U 
                                                      & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                      ? 
                                                     ((1U 
                                                       & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                       ? 0x000eU
                                                       : 0x000dU)
                                                      : 
                                                     ((1U 
                                                       & (IData)(vlSelfRef.__Vfunc_decode_rv32__288__f3))
                                                       ? 0x000cU
                                                       : 0x000bU)))
                                                    : 0U)
                                                   : 0U)));
                }
                __Vlabel1: ;
            }
            vlSelfRef.__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250____VlefCall_2__decode_rv32 
                = vlSelfRef.__Vfunc_decode_rv32__288__Vfuncout;
            __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[13U] 
                = ((0xe00fffffU & __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[13U]) 
                   | ((IData)(vlSelfRef.__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250____VlefCall_2__decode_rv32) 
                      << 0x00000014U));
            vlSelfRef.__Vtask_rv_regs__289__w = ((__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[14U] 
                                                  << 1U) 
                                                 | (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[13U] 
                                                    >> 0x0000001fU));
            vlSelfRef.__Vtask_rv_regs__289__rd = (0x0000001fU 
                                                  & (vlSelfRef.__Vtask_rv_regs__289__w 
                                                     >> 7U));
            vlSelfRef.__Vtask_rv_regs__289__rs1 = (0x0000001fU 
                                                   & (vlSelfRef.__Vtask_rv_regs__289__w 
                                                      >> 0x0fU));
            vlSelfRef.__Vtask_rv_regs__289__rs2 = (0x0000001fU 
                                                   & (vlSelfRef.__Vtask_rv_regs__289__w 
                                                      >> 0x14U));
            __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__rd 
                = vlSelfRef.__Vtask_rv_regs__289__rd;
            __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__rs1 
                = vlSelfRef.__Vtask_rv_regs__289__rs1;
            __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__rs2 
                = vlSelfRef.__Vtask_rv_regs__289__rs2;
        }
        __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[12U] 
            = ((0x0003ffffU & __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[12U]) 
               | (((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__rd) 
                   << 0x0000001cU) | (((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__rs1) 
                                       << 0x00000017U) 
                                      | ((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__rs2) 
                                         << 0x00000012U))));
        __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[13U] 
            = ((0xfffffffeU & __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[13U]) 
               | ((0x0003ffffU & ((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__rd) 
                                  >> 4U)) | ((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__rs2) 
                                             >> 0x0000000eU)));
    }
    if (((__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[10U] 
          >> 4U) & ((((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[10U])) 
                      << 0x0000003cU) | (((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[9U])) 
                                          << 0x0000001cU) 
                                         | ((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[8U])) 
                                            >> 4U))) 
                    == (((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[14U])) 
                         << 0x0000002eU) | (((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[13U])) 
                                             << 0x0000000eU) 
                                            | ((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[12U])) 
                                               >> 0x00000012U)))))) {
        __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[8U] 
            = ((0x0001ffffU & __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[8U]) 
               | (0xfffe0000U & (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[4U] 
                                 << 0x0000000dU)));
        __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[9U] 
            = (((0x0001e000U & (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[5U] 
                                << 0x0000000dU)) | 
                (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[4U] 
                 >> 0x00000013U)) | (0xfffe0000U & 
                                     (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[5U] 
                                      << 0x0000000dU)));
        __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[10U] 
            = (((0x0001e000U & (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[6U] 
                                << 0x0000000dU)) | 
                (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[5U] 
                 >> 0x00000013U)) | (0xfffe0000U & 
                                     (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[6U] 
                                      << 0x0000000dU)));
        __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[11U] 
            = (((0x0001e000U & (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[7U] 
                                << 0x0000000dU)) | 
                (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[6U] 
                 >> 0x00000013U)) | (0xfffe0000U & 
                                     (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[7U] 
                                      << 0x0000000dU)));
        __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[12U] 
            = (0x00020000U | ((0xfffc0000U & __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[12U]) 
                              | ((0x0001e000U & (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[8U] 
                                                 << 0x0000000dU)) 
                                 | (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[7U] 
                                    >> 0x00000013U))));
        __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[4U] 
            = ((0x0001ffffU & __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[4U]) 
               | ((IData)(((((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[8U])) 
                             << 0x0000003cU) | (((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[7U])) 
                                                 << 0x0000001cU) 
                                                | ((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[6U])) 
                                                   >> 4U))) 
                           + (((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[4U])) 
                               << 0x0000003cU) | (((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[3U])) 
                                                   << 0x0000001cU) 
                                                  | ((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[2U])) 
                                                     >> 4U))))) 
                  << 0x00000011U));
        __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[5U] 
            = (((IData)(((((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[8U])) 
                           << 0x0000003cU) | (((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[7U])) 
                                               << 0x0000001cU) 
                                              | ((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[6U])) 
                                                 >> 4U))) 
                         + (((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[4U])) 
                             << 0x0000003cU) | (((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[3U])) 
                                                 << 0x0000001cU) 
                                                | ((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[2U])) 
                                                   >> 4U))))) 
                >> 0x0000000fU) | ((IData)((((((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[8U])) 
                                               << 0x0000003cU) 
                                              | (((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[7U])) 
                                                  << 0x0000001cU) 
                                                 | ((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[6U])) 
                                                    >> 4U))) 
                                             + (((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[4U])) 
                                                 << 0x0000003cU) 
                                                | (((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[3U])) 
                                                    << 0x0000001cU) 
                                                   | ((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[2U])) 
                                                      >> 4U)))) 
                                            >> 0x00000020U)) 
                                   << 0x00000011U));
        __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[6U] 
            = (((IData)((((((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[8U])) 
                            << 0x0000003cU) | (((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[7U])) 
                                                << 0x0000001cU) 
                                               | ((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[6U])) 
                                                  >> 4U))) 
                          + (((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[4U])) 
                              << 0x0000003cU) | (((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[3U])) 
                                                  << 0x0000001cU) 
                                                 | ((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[2U])) 
                                                    >> 4U)))) 
                         >> 0x00000020U)) >> 0x0000000fU) 
               | ((IData)((((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[4U])) 
                            << 0x0000003cU) | (((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[3U])) 
                                                << 0x0000001cU) 
                                               | ((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[2U])) 
                                                  >> 4U)))) 
                  << 0x00000011U));
        __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[7U] 
            = (((IData)((((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[4U])) 
                          << 0x0000003cU) | (((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[3U])) 
                                              << 0x0000001cU) 
                                             | ((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[2U])) 
                                                >> 4U)))) 
                >> 0x0000000fU) | ((IData)(((((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[4U])) 
                                              << 0x0000003cU) 
                                             | (((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[3U])) 
                                                 << 0x0000001cU) 
                                                | ((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[2U])) 
                                                   >> 4U))) 
                                            >> 0x00000020U)) 
                                   << 0x00000011U));
        __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[8U] 
            = ((0xfffe0000U & __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[8U]) 
               | ((IData)(((((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[4U])) 
                             << 0x0000003cU) | (((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[3U])) 
                                                 << 0x0000001cU) 
                                                | ((QData)((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[2U])) 
                                                   >> 4U))) 
                           >> 0x00000020U)) >> 0x0000000fU));
        __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[2U] 
            = ((0x00001fffU & __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[2U]) 
               | (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[0U] 
                  << 0x0000000dU));
        __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[3U] 
            = ((__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[0U] 
                >> 0x00000013U) | (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[1U] 
                                   << 0x0000000dU));
        __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[4U] 
            = ((0xfffe0000U & __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[4U]) 
               | ((__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[1U] 
                   >> 0x00000013U) | (0x0001e000U & 
                                      (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__de[2U] 
                                       << 0x0000000dU))));
    }
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[0U] 
        = ((0x000007ffU & __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[0U]) 
           | ((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__wd) 
              << 0x0000000dU));
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[1U] 
        = ((0x000007ffU & ((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__wd) 
                           >> 0x00000013U)) | ((0x00001800U 
                                                & ((IData)(__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__wd) 
                                                   >> 0x00000013U)) 
                                               | ((IData)(
                                                          (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__wd 
                                                           >> 0x00000020U)) 
                                                  << 0x0000000dU)));
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[2U] 
        = ((0xffffe000U & __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[2U]) 
           | ((0x000007ffU & ((IData)((__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__wd 
                                       >> 0x00000020U)) 
                              >> 0x00000013U)) | (0x00001800U 
                                                  & ((IData)(
                                                             (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__wd 
                                                              >> 0x00000020U)) 
                                                     >> 0x00000013U))));
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[0U] 
        = ((0xfffff83fU & __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[0U]) 
           | ((((7U == (0x0000000fU & (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[12U] 
                                       >> 0x0000000bU))) 
                | (8U == (0x0000000fU & (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[12U] 
                                         >> 0x0000000bU))))
                ? (0x0000001fU & (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__s[7U] 
                                  >> 0x00000010U)) : 0U) 
              << 6U));
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[0U] 
        = ((0xffffffc7U & __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[0U]) 
           | (0x00000038U & (((7U == (7U & (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[14U] 
                                            >> 0x0000000bU)))
                               ? (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fcsr_q 
                                  >> 5U) : ((__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[14U] 
                                             << 0x00000015U) 
                                            | (__Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[14U] 
                                               >> 0x0000000bU))) 
                             << 3U)));
    __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[0U] 
        = ((0xfffffff8U & __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[0U]) 
           | (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__priv_lvl) 
               << 1U) | (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__debug_mode_q)));
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_1__build_rec[0U] 
        = __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[0U];
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_1__build_rec[1U] 
        = __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[1U];
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_1__build_rec[2U] 
        = __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[2U];
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_1__build_rec[3U] 
        = __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[3U];
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_1__build_rec[4U] 
        = __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[4U];
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_1__build_rec[5U] 
        = __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[5U];
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_1__build_rec[6U] 
        = __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[6U];
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_1__build_rec[7U] 
        = __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[7U];
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_1__build_rec[8U] 
        = __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[8U];
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_1__build_rec[9U] 
        = __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[9U];
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_1__build_rec[10U] 
        = __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[10U];
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_1__build_rec[11U] 
        = __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[11U];
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_1__build_rec[12U] 
        = __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[12U];
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_1__build_rec[13U] 
        = __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[13U];
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_1__build_rec[14U] 
        = __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[14U];
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_1__build_rec[15U] 
        = __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[15U];
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_1__build_rec[16U] 
        = __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[16U];
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_1__build_rec[17U] 
        = __Vfunc_ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__build_rec__250__r[17U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[0U] 
        = ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_1__build_rec[0U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[1U] 
        = ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_1__build_rec[1U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[2U] 
        = ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_1__build_rec[2U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[3U] 
        = ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_1__build_rec[3U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[4U] 
        = ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_1__build_rec[4U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[5U] 
        = ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_1__build_rec[5U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[6U] 
        = ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_1__build_rec[6U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[7U] 
        = ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_1__build_rec[7U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[8U] 
        = ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_1__build_rec[8U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[9U] 
        = ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_1__build_rec[9U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[10U] 
        = ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_1__build_rec[10U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[11U] 
        = ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_1__build_rec[11U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[12U] 
        = ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_1__build_rec[12U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[13U] 
        = ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_1__build_rec[13U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[14U] 
        = ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_1__build_rec[14U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[15U] 
        = ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_1__build_rec[15U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[16U] 
        = ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_1__build_rec[16U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U] 
        = ((0xfffffff0U & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U]) 
           | ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_1__build_rec[17U]);
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U] 
        = ((0x0005ffffU & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U]) 
           | (0x0007ffffU & ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[0U] 
                              & (0x0000000000000018ULL 
                                 == (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[7U])) 
                                      << 0x00000035U) 
                                     | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[6U])) 
                                         << 0x00000015U) 
                                        | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[5U])) 
                                           >> 0x0000000bU))))) 
                             << 0x00000011U)));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U] 
        = ((0x0003ffffU & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U]) 
           | (0x00040000U & ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[0U] 
                              & (~ (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U] 
                                    >> 0x00000011U))) 
                             << 0x00000012U)));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U] 
        = ((0xfffffff7U & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U]) 
           | (8U & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U] 
                    >> 0x0000000fU)));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U] 
        = ((0x000003ffU & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U]) 
           | ((((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[4U] 
                 << 0x0000001cU) | (0x0fffff80U & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[3U] 
                                                   >> 4U))) 
               | ((0x00000040U & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[7U] 
                                  >> 4U)) | (0x0000003fU 
                                             & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[5U] 
                                                >> 0x0000000bU)))) 
              << 0x0000000aU));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[18U] 
        = (((((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[4U] 
               << 0x0000001cU) | (0x0fffff80U & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[3U] 
                                                 >> 4U))) 
             | ((0x00000040U & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[7U] 
                                >> 4U)) | (0x0000003fU 
                                           & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[5U] 
                                              >> 0x0000000bU)))) 
            >> 0x00000016U) | (((0x0000007fU & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[4U] 
                                                >> 4U)) 
                                | ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[5U] 
                                    << 0x0000001cU) 
                                   | (0x0fffff80U & 
                                      (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[4U] 
                                       >> 4U)))) << 0x0000000aU));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[19U] 
        = ((((0x0000007fU & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[4U] 
                             >> 4U)) | ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[5U] 
                                         << 0x0000001cU) 
                                        | (0x0fffff80U 
                                           & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[4U] 
                                              >> 4U)))) 
            >> 0x00000016U) | (((0x0000007fU & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[5U] 
                                                >> 4U)) 
                                | ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[6U] 
                                    << 0x0000001cU) 
                                   | (0x0fffff80U & 
                                      (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[5U] 
                                       >> 4U)))) << 0x0000000aU));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[20U] 
        = ((((0x0000007fU & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[5U] 
                             >> 4U)) | ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[6U] 
                                         << 0x0000001cU) 
                                        | (0x0fffff80U 
                                           & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[5U] 
                                              >> 4U)))) 
            >> 0x00000016U) | (((0x0000007fU & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[6U] 
                                                >> 4U)) 
                                | ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[7U] 
                                    << 0x0000001cU) 
                                   | (0x0fffff80U & 
                                      (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[6U] 
                                       >> 4U)))) << 0x0000000aU));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U] 
        = ((0x00060000U & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U]) 
           | (0x0007ffffU & ((((0x0000007fU & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[6U] 
                                               >> 4U)) 
                               | ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[7U] 
                                   << 0x0000001cU) 
                                  | (0x0fffff80U & 
                                     (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[6U] 
                                      >> 4U)))) >> 0x00000016U) 
                             | (0x0001fc00U & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[7U] 
                                               << 6U)))));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U] 
        = ((0xfffffcffU & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U]) 
           | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__priv_lvl) 
              << 8U));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U] 
        = ((0xffffffdfU & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U]) 
           | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__debug_mode_q) 
              << 5U));
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk3__DOT__deleg 
        = (1U & ((0x00010000U & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U])
                  ? (IData)((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mideleg_q 
                             >> (0x0000003fU & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U] 
                                                >> 0x0000000aU))))
                  : (IData)((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__medeleg_q 
                             >> (0x0000003fU & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U] 
                                                >> 0x0000000aU))))));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U] 
        = ((0xffffff3fU & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U]) 
           | ((((IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk3__DOT__deleg) 
                & (3U != (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__priv_lvl)))
                ? 1U : 3U) << 6U));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U] 
        = ((0xffffffefU & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U]) 
           | (((((~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__debug_mode_q)) 
                 & (~ (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U] 
                       >> 0x00000010U))) & (3ULL == 
                                            (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[7U])) 
                                              << 0x00000035U) 
                                             | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[6U])) 
                                                 << 0x00000015U) 
                                                | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[5U])) 
                                                   >> 0x0000000bU))))) 
               & ((((3U == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__priv_lvl)) 
                    & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dcsr_q 
                       >> 0x0000000fU)) | ((1U == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__priv_lvl)) 
                                           & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dcsr_q 
                                              >> 0x0000000dU))) 
                  | ((0U == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__priv_lvl)) 
                     & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dcsr_q 
                        >> 0x0000000cU)))) << 4U));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_wdata_commit_csr 
        = ((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_2558)
            ? ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2772)
                ? ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_331)
                    ? (QData)((IData)((0x0000001fU 
                                       & (((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[7U] 
                                            << 0x00000010U) 
                                           | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[7U] 
                                              >> 0x00000010U)) 
                                          | (((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[7U] 
                                               << 0x00000010U) 
                                              | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[7U] 
                                                 >> 0x00000010U)) 
                                             & (- (IData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_2774))))))))
                    : vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_1179)
                : vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_1179)
            : vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_1179);
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
        = ((0x21U == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_op_commit_csr))
            ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_wdata_commit_csr
            : ((0x23U == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_op_commit_csr))
                ? (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_wdata_commit_csr 
                   | vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_rdata)
                : ((0x24U == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_op_commit_csr))
                    ? ((~ vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_wdata_commit_csr) 
                       & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_rdata)
                    : vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_wdata_commit_csr)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1904 = (
                                                   (0xfffffffffffffffcULL 
                                                    & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata) 
                                                   | (QData)((IData)(
                                                                     (1U 
                                                                      & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata)))));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_d[0U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[0U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_d[1U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[1U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_d[2U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[2U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_d[3U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[3U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_d[4U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[4U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_d[5U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[5U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_d[6U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[6U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_d[7U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[7U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_d[8U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[8U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_d[9U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[9U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_d[10U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[10U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_d[11U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[11U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_d[12U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[12U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_d[13U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[13U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_d[14U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[14U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_d[15U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[15U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_d[16U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[16U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_d[17U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[17U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_d[18U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[18U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_d[19U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[19U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_d[20U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[20U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_d[21U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[21U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_d[22U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[22U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_d[23U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[23U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_d[24U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[24U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_d[25U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[25U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_d[26U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[26U];
    __VdfgRegularize_h6e95ff9d_0_1905 = ((0x00000020U 
                                          & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                          ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata
                                          : ((0x00000010U 
                                              & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                              ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata
                                              : ((8U 
                                                  & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                  ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata
                                                  : 
                                                 (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
                                                  & (- (QData)((IData)(
                                                                       (3U 
                                                                        == 
                                                                        (3U 
                                                                         & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                                            >> 1U))))))))));
    __VdfgRegularize_h6e95ff9d_0_1907 = ((0xfffffffffff39eddULL 
                                          & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mstatus_q) 
                                         | (0x00000000000c6122ULL 
                                            & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata));
    if (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_we) {
        if ((0x00001000U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
            vlSelfRef.__VdfgRegularize_h6e95ff9d_0_492 
                = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dcsr_q;
            vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1906 
                = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dpc_q;
            vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1909 
                = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mcause_q;
            vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1910 
                = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mepc_q;
            vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1911 
                = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mtval_q;
            vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1912 
                = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__scause_q;
            vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1913 
                = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__sepc_q;
            vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1914 
                = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__stval_q;
            vlSelfRef.__VdfgRegularize_h6e95ff9d_0_491 
                = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mip_q;
            vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2789 
                = (0x00007fffU & ((0x00007f00U & ((
                                                   (0x00000800U 
                                                    & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                    ? 
                                                   (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fcsr_q 
                                                    >> 8U)
                                                    : 
                                                   ((0x00000400U 
                                                     & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                     ? 
                                                    (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fcsr_q 
                                                     >> 8U)
                                                     : 
                                                    ((0x00000200U 
                                                      & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                      ? 
                                                     (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fcsr_q 
                                                      >> 8U)
                                                      : 
                                                     ((0x00000100U 
                                                       & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                       ? 
                                                      (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fcsr_q 
                                                       >> 8U)
                                                       : 
                                                      ((0x00000080U 
                                                        & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                        ? 
                                                       (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fcsr_q 
                                                        >> 8U)
                                                        : 
                                                       ((0x00000040U 
                                                         & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                         ? 
                                                        (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fcsr_q 
                                                         >> 8U)
                                                         : 
                                                        ((0x00000020U 
                                                          & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                          ? 
                                                         (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fcsr_q 
                                                          >> 8U)
                                                          : 
                                                         ((0x00000010U 
                                                           & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                           ? 
                                                          (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fcsr_q 
                                                           >> 8U)
                                                           : 
                                                          ((8U 
                                                            & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                            ? 
                                                           (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fcsr_q 
                                                            >> 8U)
                                                            : 
                                                           ((4U 
                                                             & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                             ? 
                                                            (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fcsr_q 
                                                             >> 8U)
                                                             : 
                                                            ((2U 
                                                              & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                              ? 
                                                             (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fcsr_q 
                                                              >> 8U)
                                                              : 
                                                             ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_177)
                                                               ? 
                                                              (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fcsr_q 
                                                               >> 8U)
                                                               : (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata))))))))))))) 
                                                  << 8U)) 
                                  | (0x000000ffU & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fcsr_q)));
            __VdfgRegularize_h6e95ff9d_0_160[0U] = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U];
            __VdfgRegularize_h6e95ff9d_0_160[1U] = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U];
            __VdfgRegularize_h6e95ff9d_0_160[2U] = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U];
            __VdfgRegularize_h6e95ff9d_0_160[3U] = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U];
            vlSelfRef.__VdfgRegularize_h6e95ff9d_0_95 
                = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mstatus_q;
        } else {
            if ((0x00000800U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                if ((0x00000400U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                    if ((0x00000200U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                        if ((0x00000100U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                            if ((0x00000080U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                                vlSelfRef.__VdfgRegularize_h6e95ff9d_0_492 
                                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dcsr_q;
                                vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1906 
                                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dpc_q;
                            } else if ((0x00000040U 
                                        & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                                if ((0x00000020U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                                    if ((0x00000010U 
                                         & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                                        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_492 
                                            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dcsr_q;
                                        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1906 
                                            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dpc_q;
                                    } else if ((8U 
                                                & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                                        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_492 
                                            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dcsr_q;
                                        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1906 
                                            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dpc_q;
                                    } else if ((4U 
                                                & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                                        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_492 
                                            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dcsr_q;
                                        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1906 
                                            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dpc_q;
                                    } else if ((2U 
                                                & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                                        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_492 
                                            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dcsr_q;
                                        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1906 
                                            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata;
                                    } else {
                                        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_492 
                                            = (0x40000000U 
                                               | ((0x0ffff800U 
                                                   & ((IData)(
                                                              (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
                                                               >> 0x0000000bU)) 
                                                      << 0x0000000bU)) 
                                                  | ((0x000001f0U 
                                                      & ((IData)(
                                                                 (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
                                                                  >> 4U)) 
                                                         << 4U)) 
                                                     | (7U 
                                                        & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata)))));
                                        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1906 
                                            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dpc_q;
                                    }
                                } else {
                                    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_492 
                                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dcsr_q;
                                    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1906 
                                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dpc_q;
                                }
                            } else {
                                vlSelfRef.__VdfgRegularize_h6e95ff9d_0_492 
                                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dcsr_q;
                                vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1906 
                                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dpc_q;
                            }
                        } else {
                            vlSelfRef.__VdfgRegularize_h6e95ff9d_0_492 
                                = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dcsr_q;
                            vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1906 
                                = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dpc_q;
                        }
                    } else {
                        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_492 
                            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dcsr_q;
                        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1906 
                            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dpc_q;
                    }
                } else {
                    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_492 
                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dcsr_q;
                    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1906 
                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dpc_q;
                }
                vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1909 
                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mcause_q;
                vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1910 
                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mepc_q;
                vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1911 
                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mtval_q;
                vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1912 
                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__scause_q;
                vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1913 
                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__sepc_q;
                vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1914 
                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__stval_q;
                vlSelfRef.__VdfgRegularize_h6e95ff9d_0_491 
                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mip_q;
                __VdfgRegularize_h6e95ff9d_0_160[0U] 
                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U];
                __VdfgRegularize_h6e95ff9d_0_160[1U] 
                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U];
                __VdfgRegularize_h6e95ff9d_0_160[2U] 
                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U];
                __VdfgRegularize_h6e95ff9d_0_160[3U] 
                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U];
                vlSelfRef.__VdfgRegularize_h6e95ff9d_0_95 
                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mstatus_q;
            } else {
                vlSelfRef.__VdfgRegularize_h6e95ff9d_0_492 
                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dcsr_q;
                vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1906 
                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dpc_q;
                if ((0x00000400U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                    if ((0x00000200U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                        if ((0x00000100U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                            vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1909 
                                = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mcause_q;
                            vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1910 
                                = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mepc_q;
                            vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1911 
                                = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mtval_q;
                            vlSelfRef.__VdfgRegularize_h6e95ff9d_0_491 
                                = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mip_q;
                            if ((0x00000080U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                                __VdfgRegularize_h6e95ff9d_0_160[0U] 
                                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U];
                                __VdfgRegularize_h6e95ff9d_0_160[1U] 
                                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U];
                                __VdfgRegularize_h6e95ff9d_0_160[2U] 
                                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U];
                                __VdfgRegularize_h6e95ff9d_0_160[3U] 
                                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U];
                            } else if ((0x00000040U 
                                        & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                                if ((0x00000020U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                                    __VdfgRegularize_h6e95ff9d_0_160[0U] 
                                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U];
                                    __VdfgRegularize_h6e95ff9d_0_160[1U] 
                                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U];
                                    __VdfgRegularize_h6e95ff9d_0_160[2U] 
                                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U];
                                    __VdfgRegularize_h6e95ff9d_0_160[3U] 
                                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U];
                                } else if ((0x00000010U 
                                            & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                                    __VdfgRegularize_h6e95ff9d_0_160[0U] 
                                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U];
                                    __VdfgRegularize_h6e95ff9d_0_160[1U] 
                                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U];
                                    __VdfgRegularize_h6e95ff9d_0_160[2U] 
                                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U];
                                    __VdfgRegularize_h6e95ff9d_0_160[3U] 
                                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U];
                                } else if ((8U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                                    __VdfgRegularize_h6e95ff9d_0_160[0U] 
                                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U];
                                    __VdfgRegularize_h6e95ff9d_0_160[1U] 
                                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U];
                                    __VdfgRegularize_h6e95ff9d_0_160[2U] 
                                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U];
                                    __VdfgRegularize_h6e95ff9d_0_160[3U] 
                                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U];
                                } else if ((4U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                                    __VdfgRegularize_h6e95ff9d_0_160[0U] 
                                        = (IData)((
                                                   ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U])) 
                                                    << 0x00000020U) 
                                                   | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U]))));
                                    __VdfgRegularize_h6e95ff9d_0_160[1U] 
                                        = (IData)((
                                                   (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U])) 
                                                     << 0x00000020U) 
                                                    | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U]))) 
                                                   >> 0x00000020U));
                                    __VdfgRegularize_h6e95ff9d_0_160[2U] 
                                        = (IData)((
                                                   (2U 
                                                    & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                    ? 
                                                   (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U])) 
                                                     << 0x00000020U) 
                                                    | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U])))
                                                    : 
                                                   (((QData)((IData)(
                                                                     ((((0x0000ff00U 
                                                                         & (((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U] 
                                                                              >> 0x0000001fU)
                                                                              ? 
                                                                             ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U] 
                                                                               << 8U) 
                                                                              | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U] 
                                                                                >> 0x00000018U))
                                                                              : (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
                                                                                >> 0x00000038U))) 
                                                                            << 8U)) 
                                                                        | (0x000000ffU 
                                                                           & ((0x00800000U 
                                                                               & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U])
                                                                               ? 
                                                                              ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U] 
                                                                                << 0x00000010U) 
                                                                               | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U] 
                                                                                >> 0x00000010U))
                                                                               : (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
                                                                                >> 0x00000030U))))) 
                                                                       << 0x00000010U) 
                                                                      | ((0x0000ff00U 
                                                                          & (((0x00008000U 
                                                                               & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U])
                                                                               ? 
                                                                              ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U] 
                                                                                << 0x00000018U) 
                                                                               | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U] 
                                                                                >> 8U))
                                                                               : (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
                                                                                >> 0x00000028U))) 
                                                                             << 8U)) 
                                                                         | (0x000000ffU 
                                                                            & ((0x00000080U 
                                                                                & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U])
                                                                                ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U]
                                                                                : (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
                                                                                >> 0x00000020U)))))))) 
                                                     << 0x00000020U) 
                                                    | (QData)((IData)(
                                                                      ((((0x0000ff00U 
                                                                          & (((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U] 
                                                                               >> 0x0000001fU)
                                                                               ? 
                                                                              ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U] 
                                                                                << 8U) 
                                                                               | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U] 
                                                                                >> 0x00000018U))
                                                                               : (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
                                                                                >> 0x00000018U))) 
                                                                             << 8U)) 
                                                                         | (0x000000ffU 
                                                                            & ((0x00800000U 
                                                                                & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U])
                                                                                ? 
                                                                               ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U] 
                                                                                << 0x00000010U) 
                                                                                | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U] 
                                                                                >> 0x00000010U))
                                                                                : (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
                                                                                >> 0x00000010U))))) 
                                                                        << 0x00000010U) 
                                                                       | ((0x0000ff00U 
                                                                           & (((0x00008000U 
                                                                                & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U])
                                                                                ? 
                                                                               ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U] 
                                                                                << 0x00000018U) 
                                                                                | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U] 
                                                                                >> 8U))
                                                                                : (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
                                                                                >> 8U))) 
                                                                              << 8U)) 
                                                                          | (0x000000ffU 
                                                                             & ((0x00000080U 
                                                                                & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U])
                                                                                 ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U]
                                                                                 : (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata))))))))));
                                    __VdfgRegularize_h6e95ff9d_0_160[3U] 
                                        = (IData)((
                                                   ((2U 
                                                     & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                     ? 
                                                    (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U])) 
                                                      << 0x00000020U) 
                                                     | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U])))
                                                     : 
                                                    (((QData)((IData)(
                                                                      ((((0x0000ff00U 
                                                                          & (((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U] 
                                                                               >> 0x0000001fU)
                                                                               ? 
                                                                              ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U] 
                                                                                << 8U) 
                                                                               | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U] 
                                                                                >> 0x00000018U))
                                                                               : (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
                                                                                >> 0x00000038U))) 
                                                                             << 8U)) 
                                                                         | (0x000000ffU 
                                                                            & ((0x00800000U 
                                                                                & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U])
                                                                                ? 
                                                                               ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U] 
                                                                                << 0x00000010U) 
                                                                                | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U] 
                                                                                >> 0x00000010U))
                                                                                : (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
                                                                                >> 0x00000030U))))) 
                                                                        << 0x00000010U) 
                                                                       | ((0x0000ff00U 
                                                                           & (((0x00008000U 
                                                                                & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U])
                                                                                ? 
                                                                               ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U] 
                                                                                << 0x00000018U) 
                                                                                | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U] 
                                                                                >> 8U))
                                                                                : (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
                                                                                >> 0x00000028U))) 
                                                                              << 8U)) 
                                                                          | (0x000000ffU 
                                                                             & ((0x00000080U 
                                                                                & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U])
                                                                                 ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U]
                                                                                 : (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
                                                                                >> 0x00000020U)))))))) 
                                                      << 0x00000020U) 
                                                     | (QData)((IData)(
                                                                       ((((0x0000ff00U 
                                                                           & (((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U] 
                                                                                >> 0x0000001fU)
                                                                                ? 
                                                                               ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U] 
                                                                                << 8U) 
                                                                                | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U] 
                                                                                >> 0x00000018U))
                                                                                : (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
                                                                                >> 0x00000018U))) 
                                                                              << 8U)) 
                                                                          | (0x000000ffU 
                                                                             & ((0x00800000U 
                                                                                & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U])
                                                                                 ? 
                                                                                ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U] 
                                                                                << 0x00000010U) 
                                                                                | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U] 
                                                                                >> 0x00000010U))
                                                                                 : (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
                                                                                >> 0x00000010U))))) 
                                                                         << 0x00000010U) 
                                                                        | ((0x0000ff00U 
                                                                            & (((0x00008000U 
                                                                                & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U])
                                                                                 ? 
                                                                                ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U] 
                                                                                << 0x00000018U) 
                                                                                | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U] 
                                                                                >> 8U))
                                                                                 : (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
                                                                                >> 8U))) 
                                                                               << 8U)) 
                                                                           | (0x000000ffU 
                                                                              & ((0x00000080U 
                                                                                & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U])
                                                                                 ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U]
                                                                                 : (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata))))))))) 
                                                   >> 0x00000020U));
                                } else {
                                    __VdfgRegularize_h6e95ff9d_0_160[0U] 
                                        = (IData)((
                                                   (2U 
                                                    & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                    ? 
                                                   (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U])) 
                                                     << 0x00000020U) 
                                                    | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U])))
                                                    : 
                                                   (((QData)((IData)(
                                                                     ((((0x0000ff00U 
                                                                         & (((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U] 
                                                                              >> 0x0000001fU)
                                                                              ? 
                                                                             ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U] 
                                                                               << 8U) 
                                                                              | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U] 
                                                                                >> 0x00000018U))
                                                                              : (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
                                                                                >> 0x00000038U))) 
                                                                            << 8U)) 
                                                                        | (0x000000ffU 
                                                                           & ((0x00800000U 
                                                                               & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U])
                                                                               ? 
                                                                              ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U] 
                                                                                << 0x00000010U) 
                                                                               | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U] 
                                                                                >> 0x00000010U))
                                                                               : (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
                                                                                >> 0x00000030U))))) 
                                                                       << 0x00000010U) 
                                                                      | ((0x0000ff00U 
                                                                          & (((0x00008000U 
                                                                               & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U])
                                                                               ? 
                                                                              ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U] 
                                                                                << 0x00000018U) 
                                                                               | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U] 
                                                                                >> 8U))
                                                                               : (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
                                                                                >> 0x00000028U))) 
                                                                             << 8U)) 
                                                                         | (0x000000ffU 
                                                                            & ((0x00000080U 
                                                                                & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U])
                                                                                ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U]
                                                                                : (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
                                                                                >> 0x00000020U)))))))) 
                                                     << 0x00000020U) 
                                                    | (QData)((IData)(
                                                                      ((((0x0000ff00U 
                                                                          & (((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U] 
                                                                               >> 0x0000001fU)
                                                                               ? 
                                                                              ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U] 
                                                                                << 8U) 
                                                                               | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U] 
                                                                                >> 0x00000018U))
                                                                               : (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
                                                                                >> 0x00000018U))) 
                                                                             << 8U)) 
                                                                         | (0x000000ffU 
                                                                            & ((0x00800000U 
                                                                                & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U])
                                                                                ? 
                                                                               ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U] 
                                                                                << 0x00000010U) 
                                                                                | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U] 
                                                                                >> 0x00000010U))
                                                                                : (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
                                                                                >> 0x00000010U))))) 
                                                                        << 0x00000010U) 
                                                                       | ((0x0000ff00U 
                                                                           & (((0x00008000U 
                                                                                & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U])
                                                                                ? 
                                                                               ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U] 
                                                                                << 0x00000018U) 
                                                                                | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U] 
                                                                                >> 8U))
                                                                                : (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
                                                                                >> 8U))) 
                                                                              << 8U)) 
                                                                          | (0x000000ffU 
                                                                             & ((0x00000080U 
                                                                                & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U])
                                                                                 ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U]
                                                                                 : (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata))))))))));
                                    __VdfgRegularize_h6e95ff9d_0_160[1U] 
                                        = (IData)((
                                                   ((2U 
                                                     & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                     ? 
                                                    (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U])) 
                                                      << 0x00000020U) 
                                                     | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U])))
                                                     : 
                                                    (((QData)((IData)(
                                                                      ((((0x0000ff00U 
                                                                          & (((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U] 
                                                                               >> 0x0000001fU)
                                                                               ? 
                                                                              ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U] 
                                                                                << 8U) 
                                                                               | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U] 
                                                                                >> 0x00000018U))
                                                                               : (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
                                                                                >> 0x00000038U))) 
                                                                             << 8U)) 
                                                                         | (0x000000ffU 
                                                                            & ((0x00800000U 
                                                                                & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U])
                                                                                ? 
                                                                               ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U] 
                                                                                << 0x00000010U) 
                                                                                | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U] 
                                                                                >> 0x00000010U))
                                                                                : (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
                                                                                >> 0x00000030U))))) 
                                                                        << 0x00000010U) 
                                                                       | ((0x0000ff00U 
                                                                           & (((0x00008000U 
                                                                                & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U])
                                                                                ? 
                                                                               ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U] 
                                                                                << 0x00000018U) 
                                                                                | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U] 
                                                                                >> 8U))
                                                                                : (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
                                                                                >> 0x00000028U))) 
                                                                              << 8U)) 
                                                                          | (0x000000ffU 
                                                                             & ((0x00000080U 
                                                                                & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U])
                                                                                 ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U]
                                                                                 : (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
                                                                                >> 0x00000020U)))))))) 
                                                      << 0x00000020U) 
                                                     | (QData)((IData)(
                                                                       ((((0x0000ff00U 
                                                                           & (((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U] 
                                                                                >> 0x0000001fU)
                                                                                ? 
                                                                               ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U] 
                                                                                << 8U) 
                                                                                | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U] 
                                                                                >> 0x00000018U))
                                                                                : (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
                                                                                >> 0x00000018U))) 
                                                                              << 8U)) 
                                                                          | (0x000000ffU 
                                                                             & ((0x00800000U 
                                                                                & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U])
                                                                                 ? 
                                                                                ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U] 
                                                                                << 0x00000010U) 
                                                                                | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U] 
                                                                                >> 0x00000010U))
                                                                                 : (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
                                                                                >> 0x00000010U))))) 
                                                                         << 0x00000010U) 
                                                                        | ((0x0000ff00U 
                                                                            & (((0x00008000U 
                                                                                & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U])
                                                                                 ? 
                                                                                ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U] 
                                                                                << 0x00000018U) 
                                                                                | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U] 
                                                                                >> 8U))
                                                                                 : (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
                                                                                >> 8U))) 
                                                                               << 8U)) 
                                                                           | (0x000000ffU 
                                                                              & ((0x00000080U 
                                                                                & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U])
                                                                                 ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U]
                                                                                 : (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata))))))))) 
                                                   >> 0x00000020U));
                                    __VdfgRegularize_h6e95ff9d_0_160[2U] 
                                        = (IData)((
                                                   ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U])) 
                                                    << 0x00000020U) 
                                                   | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U]))));
                                    __VdfgRegularize_h6e95ff9d_0_160[3U] 
                                        = (IData)((
                                                   (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U])) 
                                                     << 0x00000020U) 
                                                    | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U]))) 
                                                   >> 0x00000020U));
                                }
                            } else {
                                __VdfgRegularize_h6e95ff9d_0_160[0U] 
                                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U];
                                __VdfgRegularize_h6e95ff9d_0_160[1U] 
                                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U];
                                __VdfgRegularize_h6e95ff9d_0_160[2U] 
                                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U];
                                __VdfgRegularize_h6e95ff9d_0_160[3U] 
                                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U];
                            }
                            vlSelfRef.__VdfgRegularize_h6e95ff9d_0_95 
                                = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mstatus_q;
                        } else {
                            if ((0x00000080U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                                if ((0x00000040U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                                    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1909 
                                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mcause_q;
                                    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1910 
                                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mepc_q;
                                    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1911 
                                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mtval_q;
                                    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_491 
                                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mip_q;
                                } else if ((0x00000020U 
                                            & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                                    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1909 
                                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mcause_q;
                                    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1910 
                                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mepc_q;
                                    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1911 
                                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mtval_q;
                                    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_491 
                                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mip_q;
                                } else if ((0x00000010U 
                                            & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                                    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1909 
                                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mcause_q;
                                    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1910 
                                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mepc_q;
                                    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1911 
                                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mtval_q;
                                    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_491 
                                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mip_q;
                                } else if ((8U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                                    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1909 
                                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mcause_q;
                                    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1910 
                                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mepc_q;
                                    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1911 
                                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mtval_q;
                                    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_491 
                                        = ((4U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                            ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mip_q
                                            : ((2U 
                                                & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mip_q
                                                : (
                                                   (0xfffffffffffffdddULL 
                                                    & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mip_q) 
                                                   | (0x0000000000000222ULL 
                                                      & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata))));
                                } else {
                                    if ((4U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                                        if ((2U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                                            vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1909 
                                                = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mcause_q;
                                            vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1911 
                                                = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata;
                                        } else {
                                            vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1909 
                                                = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata;
                                            vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1911 
                                                = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mtval_q;
                                        }
                                        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1910 
                                            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mepc_q;
                                    } else {
                                        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1909 
                                            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mcause_q;
                                        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1910 
                                            = ((2U 
                                                & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                ? (0xfffffffffffffffeULL 
                                                   & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata)
                                                : vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mepc_q);
                                        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1911 
                                            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mtval_q;
                                    }
                                    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_491 
                                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mip_q;
                                }
                                vlSelfRef.__VdfgRegularize_h6e95ff9d_0_95 
                                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mstatus_q;
                            } else {
                                vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1909 
                                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mcause_q;
                                vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1910 
                                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mepc_q;
                                vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1911 
                                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mtval_q;
                                vlSelfRef.__VdfgRegularize_h6e95ff9d_0_491 
                                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mip_q;
                                vlSelfRef.__VdfgRegularize_h6e95ff9d_0_95 
                                    = ((0x00000040U 
                                        & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                        ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mstatus_q
                                        : ((0x00000020U 
                                            & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                            ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mstatus_q
                                            : ((0x00000010U 
                                                & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mstatus_q
                                                : (
                                                   (8U 
                                                    & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                    ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mstatus_q
                                                    : 
                                                   ((4U 
                                                     & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                     ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mstatus_q
                                                     : 
                                                    ((2U 
                                                      & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                      ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mstatus_q
                                                      : 
                                                     (((QData)((IData)(
                                                                       (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
                                                                        >> 0x00000020U))) 
                                                       << 0x00000020U) 
                                                      | (QData)((IData)(
                                                                        ((0x007e0000U 
                                                                          & ((IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
                                                                                >> 0x00000011U)) 
                                                                             << 0x00000011U)) 
                                                                         | ((0x00007800U 
                                                                             & ((IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
                                                                                >> 0x0000000bU)) 
                                                                                << 0x0000000bU)) 
                                                                            | ((((0x00000018U 
                                                                                & ((IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
                                                                                >> 7U)) 
                                                                                << 3U)) 
                                                                                | (2U 
                                                                                & ((IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
                                                                                >> 5U)) 
                                                                                << 1U))) 
                                                                                << 4U) 
                                                                               | ((8U 
                                                                                & ((IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
                                                                                >> 3U)) 
                                                                                << 3U)) 
                                                                                | (2U 
                                                                                & ((IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
                                                                                >> 1U)) 
                                                                                << 1U)))))))))))))));
                            }
                            __VdfgRegularize_h6e95ff9d_0_160[0U] 
                                = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U];
                            __VdfgRegularize_h6e95ff9d_0_160[1U] 
                                = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U];
                            __VdfgRegularize_h6e95ff9d_0_160[2U] 
                                = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U];
                            __VdfgRegularize_h6e95ff9d_0_160[3U] 
                                = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U];
                        }
                    } else {
                        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1909 
                            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mcause_q;
                        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1910 
                            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mepc_q;
                        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1911 
                            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mtval_q;
                        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_491 
                            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mip_q;
                        __VdfgRegularize_h6e95ff9d_0_160[0U] 
                            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U];
                        __VdfgRegularize_h6e95ff9d_0_160[1U] 
                            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U];
                        __VdfgRegularize_h6e95ff9d_0_160[2U] 
                            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U];
                        __VdfgRegularize_h6e95ff9d_0_160[3U] 
                            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U];
                        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_95 
                            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mstatus_q;
                    }
                    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1912 
                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__scause_q;
                    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1913 
                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__sepc_q;
                    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1914 
                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__stval_q;
                } else {
                    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1909 
                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mcause_q;
                    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1910 
                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mepc_q;
                    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1911 
                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mtval_q;
                    if ((0x00000200U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                        if ((0x00000100U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                            vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1912 
                                = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__scause_q;
                            vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1913 
                                = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__sepc_q;
                            vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1914 
                                = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__stval_q;
                            vlSelfRef.__VdfgRegularize_h6e95ff9d_0_491 
                                = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mip_q;
                            vlSelfRef.__VdfgRegularize_h6e95ff9d_0_95 
                                = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mstatus_q;
                        } else if ((0x00000080U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                            if ((0x00000040U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                                vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1912 
                                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__scause_q;
                                vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1913 
                                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__sepc_q;
                                vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1914 
                                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__stval_q;
                                vlSelfRef.__VdfgRegularize_h6e95ff9d_0_491 
                                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mip_q;
                            } else if ((0x00000020U 
                                        & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                                vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1912 
                                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__scause_q;
                                vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1913 
                                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__sepc_q;
                                vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1914 
                                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__stval_q;
                                vlSelfRef.__VdfgRegularize_h6e95ff9d_0_491 
                                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mip_q;
                            } else if ((0x00000010U 
                                        & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                                vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1912 
                                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__scause_q;
                                vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1913 
                                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__sepc_q;
                                vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1914 
                                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__stval_q;
                                vlSelfRef.__VdfgRegularize_h6e95ff9d_0_491 
                                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mip_q;
                            } else if ((8U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                                vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1912 
                                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__scause_q;
                                vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1913 
                                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__sepc_q;
                                vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1914 
                                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__stval_q;
                                vlSelfRef.__VdfgRegularize_h6e95ff9d_0_491 
                                    = ((4U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                        ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mip_q
                                        : ((2U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                            ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mip_q
                                            : ((2ULL 
                                                & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata 
                                                   & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mideleg_q)) 
                                               | ((~ 
                                                   (2ULL 
                                                    & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mideleg_q)) 
                                                  & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mip_q))));
                            } else {
                                if ((4U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                                    if ((2U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                                        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1912 
                                            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__scause_q;
                                        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1914 
                                            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata;
                                    } else {
                                        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1912 
                                            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata;
                                        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1914 
                                            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__stval_q;
                                    }
                                    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1913 
                                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__sepc_q;
                                } else {
                                    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1912 
                                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__scause_q;
                                    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1913 
                                        = ((2U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                            ? (0xfffffffffffffffeULL 
                                               & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata)
                                            : vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__sepc_q);
                                    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1914 
                                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__stval_q;
                                }
                                vlSelfRef.__VdfgRegularize_h6e95ff9d_0_491 
                                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mip_q;
                            }
                            vlSelfRef.__VdfgRegularize_h6e95ff9d_0_95 
                                = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mstatus_q;
                        } else {
                            vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1912 
                                = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__scause_q;
                            vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1913 
                                = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__sepc_q;
                            vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1914 
                                = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__stval_q;
                            vlSelfRef.__VdfgRegularize_h6e95ff9d_0_491 
                                = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mip_q;
                            vlSelfRef.__VdfgRegularize_h6e95ff9d_0_95 
                                = ((0x00000040U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                    ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mstatus_q
                                    : ((0x00000020U 
                                        & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                        ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mstatus_q
                                        : ((0x00000010U 
                                            & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                            ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mstatus_q
                                            : ((8U 
                                                & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mstatus_q
                                                : (
                                                   (4U 
                                                    & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                    ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mstatus_q
                                                    : 
                                                   ((2U 
                                                     & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                     ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mstatus_q
                                                     : 
                                                    ((0xfffffffffffff800ULL 
                                                      & __VdfgRegularize_h6e95ff9d_0_1907) 
                                                     | (QData)((IData)(
                                                                       (0x000001ffU 
                                                                        & (IData)(__VdfgRegularize_h6e95ff9d_0_1907)))))))))));
                        }
                    } else {
                        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1912 
                            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__scause_q;
                        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1913 
                            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__sepc_q;
                        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1914 
                            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__stval_q;
                        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_491 
                            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mip_q;
                        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_95 
                            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mstatus_q;
                    }
                    __VdfgRegularize_h6e95ff9d_0_160[0U] 
                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U];
                    __VdfgRegularize_h6e95ff9d_0_160[1U] 
                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U];
                    __VdfgRegularize_h6e95ff9d_0_160[2U] 
                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U];
                    __VdfgRegularize_h6e95ff9d_0_160[3U] 
                        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U];
                }
            }
            vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2789 
                = (0x00007fffU & ((0x00007f00U & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fcsr_q) 
                                  | (0x000000ffU & 
                                     ((0x00000800U 
                                       & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                       ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fcsr_q
                                       : ((0x00000400U 
                                           & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                           ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fcsr_q
                                           : ((0x00000200U 
                                               & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                               ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fcsr_q
                                               : ((0x00000100U 
                                                   & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                   ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fcsr_q
                                                   : 
                                                  ((0x00000080U 
                                                    & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                    ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fcsr_q
                                                    : 
                                                   ((0x00000040U 
                                                     & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                     ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fcsr_q
                                                     : 
                                                    ((0x00000020U 
                                                      & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                      ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fcsr_q
                                                      : 
                                                     ((0x00000010U 
                                                       & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                       ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fcsr_q
                                                       : 
                                                      ((8U 
                                                        & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                        ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fcsr_q
                                                        : 
                                                       ((4U 
                                                         & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                         ? 
                                                        ((2U 
                                                          & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                          ? 
                                                         ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_177)
                                                           ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fcsr_q
                                                           : (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata))
                                                          : 
                                                         ((0x000000e0U 
                                                           & (((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_177)
                                                                ? 
                                                               (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fcsr_q 
                                                                >> 5U)
                                                                : (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata)) 
                                                              << 5U)) 
                                                          | (0x0000001fU 
                                                             & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fcsr_q)))
                                                         : 
                                                        ((0x000000e0U 
                                                          & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fcsr_q) 
                                                         | (0x0000001fU 
                                                            & ((2U 
                                                                & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                                ? 
                                                               ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_177)
                                                                 ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fcsr_q
                                                                 : (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata))
                                                                : vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fcsr_q))))))))))))))));
        }
        if ((1U & (~ ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                      >> 0x0000000cU)))) {
            if ((1U & (~ ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                          >> 0x0000000bU)))) {
                if ((0x00000400U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                    if ((0x00000200U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                        if ((0x00000100U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                            if ((1U & (~ ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                          >> 7U)))) {
                                if ((0x00000040U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                                    if ((0x00000020U 
                                         & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                                        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_update__DOT__unnamedblk6__DOT__index 
                                            = (0x0000000fU 
                                               & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                  >> 1U));
                                        __VExpandSel_Lsb_4 
                                            = ((IData)(7U) 
                                               + (0x0000007fU 
                                                  & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_update__DOT__unnamedblk6__DOT__index) 
                                                     << 3U)));
                                        __VExpandSel_Lsb_5 
                                            = ((IData)(7U) 
                                               + (0x0000007fU 
                                                  & (((IData)(1U) 
                                                      + (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_update__DOT__unnamedblk6__DOT__index)) 
                                                     << 3U)));
                                        __VExpandSel_Lsb_6 
                                            = ((IData)(3U) 
                                               + (0x0000007fU 
                                                  & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_update__DOT__unnamedblk6__DOT__index) 
                                                     << 3U)));
                                        if ((1U & (
                                                   (~ 
                                                    (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q
                                                     [
                                                     (__VExpandSel_Lsb_4 
                                                      >> 5U)] 
                                                     >> 
                                                     (0x0000001fU 
                                                      & __VExpandSel_Lsb_4))) 
                                                   & (~ 
                                                      ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q
                                                        [
                                                        (__VExpandSel_Lsb_5 
                                                         >> 5U)] 
                                                        >> 
                                                        (0x0000001fU 
                                                         & __VExpandSel_Lsb_5)) 
                                                       & (1U 
                                                          == 
                                                          (3U 
                                                           & (((0U 
                                                                == 
                                                                (0x0000001fU 
                                                                 & __VExpandSel_Lsb_6))
                                                                ? 0U
                                                                : 
                                                               (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q
                                                                [
                                                                (((IData)(1U) 
                                                                  + __VExpandSel_Lsb_6) 
                                                                 >> 5U)] 
                                                                << 
                                                                ((IData)(0x00000020U) 
                                                                 - 
                                                                 (0x0000001fU 
                                                                  & __VExpandSel_Lsb_6)))) 
                                                              | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q
                                                                 [
                                                                 (__VExpandSel_Lsb_6 
                                                                  >> 5U)] 
                                                                 >> 
                                                                 (0x0000001fU 
                                                                  & __VExpandSel_Lsb_6)))))))))) {
                                            if ((0x035fU 
                                                 >= 
                                                 (0x000003ffU 
                                                  & ((IData)(0x00000036U) 
                                                     * (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_update__DOT__unnamedblk6__DOT__index))))) {
                                                VL_ASSIGNSEL_WQ(864, 54, 
                                                                (0x000003ffU 
                                                                 & ((IData)(0x00000036U) 
                                                                    * (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_update__DOT__unnamedblk6__DOT__index))), vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_d, 
                                                                (0x003fffffffffffffULL 
                                                                 & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_wdata));
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    } else {
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_492 
            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dcsr_q;
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1906 
            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dpc_q;
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1909 
            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mcause_q;
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1910 
            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mepc_q;
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1911 
            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mtval_q;
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1912 
            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__scause_q;
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1913 
            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__sepc_q;
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1914 
            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__stval_q;
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_491 
            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mip_q;
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2789 
            = (0x00007fffU & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fcsr_q);
        __VdfgRegularize_h6e95ff9d_0_160[0U] = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U];
        __VdfgRegularize_h6e95ff9d_0_160[1U] = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U];
        __VdfgRegularize_h6e95ff9d_0_160[2U] = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U];
        __VdfgRegularize_h6e95ff9d_0_160[3U] = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_95 = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mstatus_q;
    }
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_d[0U] 
        = ((0x80000000U & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_d[0U]) 
           | ((((0x00003f00U & (__VdfgRegularize_h6e95ff9d_0_160[0U] 
                                >> 0x0000000fU)) | 
                (0x0000003fU & (__VdfgRegularize_h6e95ff9d_0_160[0U] 
                                >> 0x0000000fU))) << 0x0000000fU) 
              | ((0x00001f80U & __VdfgRegularize_h6e95ff9d_0_160[0U]) 
                 | (0x0000001fU & __VdfgRegularize_h6e95ff9d_0_160[0U]))));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_d[0U] 
        = ((0x7fffffffU & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_d[0U]) 
           | (((0x00003f00U & (__VdfgRegularize_h6e95ff9d_0_160[1U] 
                               << 1U)) | (0x0000003fU 
                                          & ((__VdfgRegularize_h6e95ff9d_0_160[1U] 
                                              << 1U) 
                                             | (__VdfgRegularize_h6e95ff9d_0_160[0U] 
                                                >> 0x0000001fU)))) 
              << 0x0000001fU));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_d[1U] 
        = ((0xffff8000U & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_d[1U]) 
           | (((0x00003f00U & (__VdfgRegularize_h6e95ff9d_0_160[1U] 
                               << 1U)) | (0x0000003fU 
                                          & ((__VdfgRegularize_h6e95ff9d_0_160[1U] 
                                              << 1U) 
                                             | (__VdfgRegularize_h6e95ff9d_0_160[0U] 
                                                >> 0x0000001fU)))) 
              >> 1U));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_d[1U] 
        = ((0x80007fffU & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_d[1U]) 
           | (((0x00003f00U & (__VdfgRegularize_h6e95ff9d_0_160[1U] 
                               >> 0x0000000fU)) | (0x0000003fU 
                                                   & (__VdfgRegularize_h6e95ff9d_0_160[1U] 
                                                      >> 0x0000000fU))) 
              << 0x0000000fU));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_d[1U] 
        = ((0x7fffffffU & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_d[1U]) 
           | (0x80000000U & __VdfgRegularize_h6e95ff9d_0_160[1U]));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_d[2U] 
        = ((0x7fffffffU & __VdfgRegularize_h6e95ff9d_0_160[2U]) 
           | (0x80000000U & __VdfgRegularize_h6e95ff9d_0_160[2U]));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_d[3U] 
        = ((0x7fffffffU & __VdfgRegularize_h6e95ff9d_0_160[3U]) 
           | (0x80000000U & __VdfgRegularize_h6e95ff9d_0_160[3U]));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__data_csr_perf 
        = (((0x00001000U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
             ? (__VdfgRegularize_h6e95ff9d_0_1905 & 
                ((- (QData)((IData)((1U & (~ ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                              >> 8U)))))) 
                 & ((- (QData)((IData)((1U & (~ ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                 >> 7U)))))) 
                    & ((- (QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2794))) 
                       & (- (QData)((IData)((1U & (~ 
                                                   ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                    >> 6U))))))))))
             : (__VdfgRegularize_h6e95ff9d_0_1905 & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2804)) 
           & (- (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_we))));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_perf_counter__DOT__perf_counters_i__DOT__mhpmevent_d 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_perf_counter__DOT__perf_counters_i__DOT__mhpmevent_q;
    if (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__we_csr_perf) {
        if ((1U & (~ ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                      >> 0x0000000cU)))) {
            if ((1U & (~ ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                          >> 0x0000000bU)))) {
                if ((0x00000400U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                    if ((0x00000200U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                        if ((1U & (~ ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                      >> 8U)))) {
                            if ((1U & (~ ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                          >> 7U)))) {
                                if ((0x00000040U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                                    if ((1U & (~ ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                  >> 5U)))) {
                                        if ((0x00000010U 
                                             & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                                            if ((1U 
                                                 & (~ 
                                                    ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                     >> 3U)))) {
                                                if (
                                                    (1U 
                                                     & (~ 
                                                        ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                         >> 2U)))) {
                                                    if (
                                                        (1U 
                                                         & (~ 
                                                            ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                             >> 1U)))) {
                                                        if (
                                                            (5U 
                                                             >= 
                                                             (7U 
                                                              & (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                                  >> 1U) 
                                                                 - (IData)(3U))))) {
                                                            vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_perf_counter__DOT__perf_counters_i__DOT__mhpmevent_d[(7U 
                                                                                & (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                                                >> 1U) 
                                                                                - (IData)(3U)))] 
                                                                = 
                                                                (0x0000001fU 
                                                                 & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__data_csr_perf));
                                                        }
                                                    }
                                                }
                                            }
                                        } else if (
                                                   (8U 
                                                    & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                                            if ((5U 
                                                 >= 
                                                 (7U 
                                                  & (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                      >> 1U) 
                                                     - (IData)(3U))))) {
                                                vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_perf_counter__DOT__perf_counters_i__DOT__mhpmevent_d[(7U 
                                                                                & (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                                                >> 1U) 
                                                                                - (IData)(3U)))] 
                                                    = 
                                                    (0x0000001fU 
                                                     & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__data_csr_perf));
                                            }
                                        } else if (
                                                   (4U 
                                                    & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                                            if ((2U 
                                                 & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) {
                                                if (
                                                    (5U 
                                                     >= 
                                                     (7U 
                                                      & (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                          >> 1U) 
                                                         - (IData)(3U))))) {
                                                    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_perf_counter__DOT__perf_counters_i__DOT__mhpmevent_d[(7U 
                                                                                & (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                                                                >> 1U) 
                                                                                - (IData)(3U)))] 
                                                        = 
                                                        (0x0000001fU 
                                                         & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__data_csr_perf));
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}

extern const VlWide<10>/*319:0*/ Variane_testharness__ConstPool__CONST_hd7b6eff2_0;

void Variane_testharness___024root___nba_comb__TOP__22(Variane_testharness___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Variane_testharness___024root___nba_comb__TOP__22\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*0:0*/ ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flush_csr_ctrl;
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flush_csr_ctrl = 0;
    CData/*0:0*/ ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__st_ready;
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__st_ready = 0;
    CData/*0:0*/ ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__st_valid;
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__st_valid = 0;
    CData/*0:0*/ ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__amo_buffer_valid;
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__amo_buffer_valid = 0;
    CData/*0:0*/ ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_2__is_csr_mn;
    VlWide<18>/*547:0*/ ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0;
    VL_ZERO_W(548, ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0);
    CData/*1:0*/ ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__trap_to_priv_lvl;
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__trap_to_priv_lvl = 0;
    SData/*8:0*/ __Vfunc_is_csr_mn__290__m;
    __Vfunc_is_csr_mn__290__m = 0;
    CData/*4:0*/ __VdfgRegularize_h6e95ff9d_0_732;
    __VdfgRegularize_h6e95ff9d_0_732 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_734;
    __VdfgRegularize_h6e95ff9d_0_734 = 0;
    QData/*63:0*/ __VdfgRegularize_h6e95ff9d_0_933;
    __VdfgRegularize_h6e95ff9d_0_933 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_1262;
    __VdfgRegularize_h6e95ff9d_0_1262 = 0;
    QData/*63:0*/ __Vtemp_4;
    VlWide<4>/*127:0*/ __Vtemp_8;
    IData/*31:0*/ __VExpandSel_Lsb_1;
    IData/*31:0*/ __VExpandSel_Lsb_2;
    // Body
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__set_debug_pc 
        = (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__debug_mode_q) 
            & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_430)) 
           | ((~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__debug_mode_q)) 
              & ((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_714) 
                 | ((((3U == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__priv_lvl))
                       ? (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dcsr_q 
                          >> 0x0000000fU) : ((1U == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__priv_lvl))
                                              ? (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dcsr_q 
                                                 >> 0x0000000dU)
                                              : ((0U 
                                                  == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__priv_lvl)) 
                                                 & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dcsr_q 
                                                    >> 0x0000000cU)))) 
                     & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_430)) 
                    | (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_715)))));
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__trap_to_priv_lvl 
        = (3U & ((- (IData)((1U & (~ (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_171))))) 
                 | (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_1188)));
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flush_csr_ctrl 
        = ((~ (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_171)) 
           & (((0x00001000U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                ? (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2790)
                : ((~ ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                       >> 0x0000000bU)) & ((0x00000400U 
                                            & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                            ? (IData)(
                                                      ((0x0200U 
                                                        == 
                                                        (0x0300U 
                                                         & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))) 
                                                       & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2791)))
                                            : ((0x00000200U 
                                                & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q))
                                                ? (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2791)
                                                : (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2793))))) 
              & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_we)));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_ack 
        = (((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_190) 
            << 1U) | (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_191));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_issue_read_operands__DOT__gen_asic_regfile__DOT__i_ariane_regfile__DOT__we_dec 
        = (((QData)((IData)((((((((((IData)(((0x01f00000U 
                                              == (0x01f00000U 
                                                  & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                             & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_21))) 
                                    << 3U) | ((IData)(
                                                      ((0x01e00000U 
                                                        == 
                                                        (0x01f00000U 
                                                         & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                       & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_21))) 
                                              << 2U)) 
                                  | (((IData)(((0x01d00000U 
                                                == 
                                                (0x01f00000U 
                                                 & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                               & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_21))) 
                                      << 1U) | (IData)(
                                                       ((0x01c00000U 
                                                         == 
                                                         (0x01f00000U 
                                                          & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                        & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_21))))) 
                                 << 0x0000000cU) | 
                                (((((IData)(((0x01b00000U 
                                              == (0x01f00000U 
                                                  & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                             & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_21))) 
                                    << 3U) | ((IData)(
                                                      ((0x01a00000U 
                                                        == 
                                                        (0x01f00000U 
                                                         & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                       & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_21))) 
                                              << 2U)) 
                                  | (((IData)(((0x01900000U 
                                                == 
                                                (0x01f00000U 
                                                 & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                               & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_21))) 
                                      << 1U) | (IData)(
                                                       ((0x01800000U 
                                                         == 
                                                         (0x01f00000U 
                                                          & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                        & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_21))))) 
                                 << 8U)) | ((((((IData)(
                                                        ((0x01700000U 
                                                          == 
                                                          (0x01f00000U 
                                                           & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                         & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_21))) 
                                                << 3U) 
                                               | ((IData)(
                                                          ((0x01600000U 
                                                            == 
                                                            (0x01f00000U 
                                                             & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                           & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_21))) 
                                                  << 2U)) 
                                              | (((IData)(
                                                          ((0x01500000U 
                                                            == 
                                                            (0x01f00000U 
                                                             & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                           & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_21))) 
                                                  << 1U) 
                                                 | (IData)(
                                                           ((0x01400000U 
                                                             == 
                                                             (0x01f00000U 
                                                              & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                            & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_21))))) 
                                             << 4U) 
                                            | ((((IData)(
                                                         ((0x01300000U 
                                                           == 
                                                           (0x01f00000U 
                                                            & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                          & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_21))) 
                                                 << 3U) 
                                                | ((IData)(
                                                           ((0x01200000U 
                                                             == 
                                                             (0x01f00000U 
                                                              & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                            & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_21))) 
                                                   << 2U)) 
                                               | (((IData)(
                                                           ((0x01100000U 
                                                             == 
                                                             (0x01f00000U 
                                                              & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                            & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_21))) 
                                                   << 1U) 
                                                  | (IData)(
                                                            ((0x01000000U 
                                                              == 
                                                              (0x01f00000U 
                                                               & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                             & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_21))))))) 
                              << 0x00000010U) | (((
                                                   ((((IData)(
                                                              ((0x00f00000U 
                                                                == 
                                                                (0x01f00000U 
                                                                 & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                               & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_21))) 
                                                      << 3U) 
                                                     | ((IData)(
                                                                ((0x00e00000U 
                                                                  == 
                                                                  (0x01f00000U 
                                                                   & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                                 & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_21))) 
                                                        << 2U)) 
                                                    | (((IData)(
                                                                ((0x00d00000U 
                                                                  == 
                                                                  (0x01f00000U 
                                                                   & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                                 & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_21))) 
                                                        << 1U) 
                                                       | (IData)(
                                                                 ((0x00c00000U 
                                                                   == 
                                                                   (0x01f00000U 
                                                                    & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                                  & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_21))))) 
                                                   << 0x0000000cU) 
                                                  | (((((IData)(
                                                                ((0x00b00000U 
                                                                  == 
                                                                  (0x01f00000U 
                                                                   & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                                 & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_21))) 
                                                        << 3U) 
                                                       | ((IData)(
                                                                  ((0x00a00000U 
                                                                    == 
                                                                    (0x01f00000U 
                                                                     & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                                   & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_21))) 
                                                          << 2U)) 
                                                      | (((IData)(
                                                                  ((0x00900000U 
                                                                    == 
                                                                    (0x01f00000U 
                                                                     & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                                   & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_21))) 
                                                          << 1U) 
                                                         | (IData)(
                                                                   ((0x00800000U 
                                                                     == 
                                                                     (0x01f00000U 
                                                                      & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                                    & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_21))))) 
                                                     << 8U)) 
                                                 | ((((((IData)(
                                                                ((0x00700000U 
                                                                  == 
                                                                  (0x01f00000U 
                                                                   & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                                 & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_21))) 
                                                        << 3U) 
                                                       | ((IData)(
                                                                  ((0x00600000U 
                                                                    == 
                                                                    (0x01f00000U 
                                                                     & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                                   & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_21))) 
                                                          << 2U)) 
                                                      | (((IData)(
                                                                  ((0x00500000U 
                                                                    == 
                                                                    (0x01f00000U 
                                                                     & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                                   & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_21))) 
                                                          << 1U) 
                                                         | (IData)(
                                                                   ((0x00400000U 
                                                                     == 
                                                                     (0x01f00000U 
                                                                      & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                                    & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_21))))) 
                                                     << 4U) 
                                                    | ((((IData)(
                                                                 ((0x00300000U 
                                                                   == 
                                                                   (0x01f00000U 
                                                                    & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                                  & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_21))) 
                                                         << 3U) 
                                                        | ((IData)(
                                                                   ((0x00200000U 
                                                                     == 
                                                                     (0x01f00000U 
                                                                      & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                                    & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_21))) 
                                                           << 2U)) 
                                                       | (((IData)(
                                                                   ((0x00100000U 
                                                                     == 
                                                                     (0x01f00000U 
                                                                      & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                                    & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_21))) 
                                                           << 1U) 
                                                          | (IData)(
                                                                    ((0U 
                                                                      == 
                                                                      (0x01f00000U 
                                                                       & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                                     & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_21)))))))))) 
            << 0x00000020U) | (QData)((IData)((((((
                                                   ((((IData)(
                                                              ((0x01f00000U 
                                                                == 
                                                                (0x01f00000U 
                                                                 & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                               & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_23))) 
                                                      << 3U) 
                                                     | ((IData)(
                                                                ((0x01e00000U 
                                                                  == 
                                                                  (0x01f00000U 
                                                                   & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                 & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_23))) 
                                                        << 2U)) 
                                                    | (((IData)(
                                                                ((0x01d00000U 
                                                                  == 
                                                                  (0x01f00000U 
                                                                   & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                 & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_23))) 
                                                        << 1U) 
                                                       | (IData)(
                                                                 ((0x01c00000U 
                                                                   == 
                                                                   (0x01f00000U 
                                                                    & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                  & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_23))))) 
                                                   << 0x0000000cU) 
                                                  | (((((IData)(
                                                                ((0x01b00000U 
                                                                  == 
                                                                  (0x01f00000U 
                                                                   & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                 & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_23))) 
                                                        << 3U) 
                                                       | ((IData)(
                                                                  ((0x01a00000U 
                                                                    == 
                                                                    (0x01f00000U 
                                                                     & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                   & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_23))) 
                                                          << 2U)) 
                                                      | (((IData)(
                                                                  ((0x01900000U 
                                                                    == 
                                                                    (0x01f00000U 
                                                                     & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                   & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_23))) 
                                                          << 1U) 
                                                         | (IData)(
                                                                   ((0x01800000U 
                                                                     == 
                                                                     (0x01f00000U 
                                                                      & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                    & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_23))))) 
                                                     << 8U)) 
                                                 | ((((((IData)(
                                                                ((0x01700000U 
                                                                  == 
                                                                  (0x01f00000U 
                                                                   & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                 & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_23))) 
                                                        << 3U) 
                                                       | ((IData)(
                                                                  ((0x01600000U 
                                                                    == 
                                                                    (0x01f00000U 
                                                                     & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                   & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_23))) 
                                                          << 2U)) 
                                                      | (((IData)(
                                                                  ((0x01500000U 
                                                                    == 
                                                                    (0x01f00000U 
                                                                     & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                   & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_23))) 
                                                          << 1U) 
                                                         | (IData)(
                                                                   ((0x01400000U 
                                                                     == 
                                                                     (0x01f00000U 
                                                                      & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                    & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_23))))) 
                                                     << 4U) 
                                                    | ((((IData)(
                                                                 ((0x01300000U 
                                                                   == 
                                                                   (0x01f00000U 
                                                                    & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                  & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_23))) 
                                                         << 3U) 
                                                        | ((IData)(
                                                                   ((0x01200000U 
                                                                     == 
                                                                     (0x01f00000U 
                                                                      & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                    & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_23))) 
                                                           << 2U)) 
                                                       | (((IData)(
                                                                   ((0x01100000U 
                                                                     == 
                                                                     (0x01f00000U 
                                                                      & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                    & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_23))) 
                                                           << 1U) 
                                                          | (IData)(
                                                                    ((0x01000000U 
                                                                      == 
                                                                      (0x01f00000U 
                                                                       & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                     & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_23))))))) 
                                                << 0x00000010U) 
                                               | (((((((IData)(
                                                               ((0x00f00000U 
                                                                 == 
                                                                 (0x01f00000U 
                                                                  & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_23))) 
                                                       << 3U) 
                                                      | ((IData)(
                                                                 ((0x00e00000U 
                                                                   == 
                                                                   (0x01f00000U 
                                                                    & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                  & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_23))) 
                                                         << 2U)) 
                                                     | (((IData)(
                                                                 ((0x00d00000U 
                                                                   == 
                                                                   (0x01f00000U 
                                                                    & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                  & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_23))) 
                                                         << 1U) 
                                                        | (IData)(
                                                                  ((0x00c00000U 
                                                                    == 
                                                                    (0x01f00000U 
                                                                     & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                   & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_23))))) 
                                                    << 0x0000000cU) 
                                                   | (((((IData)(
                                                                 ((0x00b00000U 
                                                                   == 
                                                                   (0x01f00000U 
                                                                    & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                  & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_23))) 
                                                         << 3U) 
                                                        | ((IData)(
                                                                   ((0x00a00000U 
                                                                     == 
                                                                     (0x01f00000U 
                                                                      & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                    & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_23))) 
                                                           << 2U)) 
                                                       | (((IData)(
                                                                   ((0x00900000U 
                                                                     == 
                                                                     (0x01f00000U 
                                                                      & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                    & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_23))) 
                                                           << 1U) 
                                                          | (IData)(
                                                                    ((0x00800000U 
                                                                      == 
                                                                      (0x01f00000U 
                                                                       & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                     & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_23))))) 
                                                      << 8U)) 
                                                  | ((((((IData)(
                                                                 ((0x00700000U 
                                                                   == 
                                                                   (0x01f00000U 
                                                                    & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                  & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_23))) 
                                                         << 3U) 
                                                        | ((IData)(
                                                                   ((0x00600000U 
                                                                     == 
                                                                     (0x01f00000U 
                                                                      & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                    & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_23))) 
                                                           << 2U)) 
                                                       | (((IData)(
                                                                   ((0x00500000U 
                                                                     == 
                                                                     (0x01f00000U 
                                                                      & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                    & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_23))) 
                                                           << 1U) 
                                                          | (IData)(
                                                                    ((0x00400000U 
                                                                      == 
                                                                      (0x01f00000U 
                                                                       & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                     & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_23))))) 
                                                      << 4U) 
                                                     | ((((IData)(
                                                                  ((0x00300000U 
                                                                    == 
                                                                    (0x01f00000U 
                                                                     & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                   & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_23))) 
                                                          << 3U) 
                                                         | ((IData)(
                                                                    ((0x00200000U 
                                                                      == 
                                                                      (0x01f00000U 
                                                                       & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                     & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_23))) 
                                                            << 2U)) 
                                                        | (((IData)(
                                                                    ((0x00100000U 
                                                                      == 
                                                                      (0x01f00000U 
                                                                       & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                     & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_23))) 
                                                            << 1U) 
                                                           | (IData)(
                                                                     ((0U 
                                                                       == 
                                                                       (0x01f00000U 
                                                                        & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                      & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_23)))))))))));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_issue_read_operands__DOT__float_regfile_gen__DOT__gen_asic_fp_regfile__DOT__i_ariane_fp_regfile__DOT__we_dec 
        = (((QData)((IData)((((((((((IData)(((0x01f00000U 
                                              == (0x01f00000U 
                                                  & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                             & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_22))) 
                                    << 3U) | ((IData)(
                                                      ((0x01e00000U 
                                                        == 
                                                        (0x01f00000U 
                                                         & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                       & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_22))) 
                                              << 2U)) 
                                  | (((IData)(((0x01d00000U 
                                                == 
                                                (0x01f00000U 
                                                 & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                               & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_22))) 
                                      << 1U) | (IData)(
                                                       ((0x01c00000U 
                                                         == 
                                                         (0x01f00000U 
                                                          & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                        & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_22))))) 
                                 << 0x0000000cU) | 
                                (((((IData)(((0x01b00000U 
                                              == (0x01f00000U 
                                                  & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                             & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_22))) 
                                    << 3U) | ((IData)(
                                                      ((0x01a00000U 
                                                        == 
                                                        (0x01f00000U 
                                                         & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                       & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_22))) 
                                              << 2U)) 
                                  | (((IData)(((0x01900000U 
                                                == 
                                                (0x01f00000U 
                                                 & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                               & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_22))) 
                                      << 1U) | (IData)(
                                                       ((0x01800000U 
                                                         == 
                                                         (0x01f00000U 
                                                          & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                        & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_22))))) 
                                 << 8U)) | ((((((IData)(
                                                        ((0x01700000U 
                                                          == 
                                                          (0x01f00000U 
                                                           & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                         & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_22))) 
                                                << 3U) 
                                               | ((IData)(
                                                          ((0x01600000U 
                                                            == 
                                                            (0x01f00000U 
                                                             & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                           & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_22))) 
                                                  << 2U)) 
                                              | (((IData)(
                                                          ((0x01500000U 
                                                            == 
                                                            (0x01f00000U 
                                                             & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                           & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_22))) 
                                                  << 1U) 
                                                 | (IData)(
                                                           ((0x01400000U 
                                                             == 
                                                             (0x01f00000U 
                                                              & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                            & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_22))))) 
                                             << 4U) 
                                            | ((((IData)(
                                                         ((0x01300000U 
                                                           == 
                                                           (0x01f00000U 
                                                            & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                          & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_22))) 
                                                 << 3U) 
                                                | ((IData)(
                                                           ((0x01200000U 
                                                             == 
                                                             (0x01f00000U 
                                                              & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                            & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_22))) 
                                                   << 2U)) 
                                               | (((IData)(
                                                           ((0x01100000U 
                                                             == 
                                                             (0x01f00000U 
                                                              & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                            & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_22))) 
                                                   << 1U) 
                                                  | (IData)(
                                                            ((0x01000000U 
                                                              == 
                                                              (0x01f00000U 
                                                               & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                             & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_22))))))) 
                              << 0x00000010U) | (((
                                                   ((((IData)(
                                                              ((0x00f00000U 
                                                                == 
                                                                (0x01f00000U 
                                                                 & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                               & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_22))) 
                                                      << 3U) 
                                                     | ((IData)(
                                                                ((0x00e00000U 
                                                                  == 
                                                                  (0x01f00000U 
                                                                   & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                                 & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_22))) 
                                                        << 2U)) 
                                                    | (((IData)(
                                                                ((0x00d00000U 
                                                                  == 
                                                                  (0x01f00000U 
                                                                   & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                                 & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_22))) 
                                                        << 1U) 
                                                       | (IData)(
                                                                 ((0x00c00000U 
                                                                   == 
                                                                   (0x01f00000U 
                                                                    & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                                  & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_22))))) 
                                                   << 0x0000000cU) 
                                                  | (((((IData)(
                                                                ((0x00b00000U 
                                                                  == 
                                                                  (0x01f00000U 
                                                                   & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                                 & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_22))) 
                                                        << 3U) 
                                                       | ((IData)(
                                                                  ((0x00a00000U 
                                                                    == 
                                                                    (0x01f00000U 
                                                                     & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                                   & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_22))) 
                                                          << 2U)) 
                                                      | (((IData)(
                                                                  ((0x00900000U 
                                                                    == 
                                                                    (0x01f00000U 
                                                                     & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                                   & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_22))) 
                                                          << 1U) 
                                                         | (IData)(
                                                                   ((0x00800000U 
                                                                     == 
                                                                     (0x01f00000U 
                                                                      & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                                    & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_22))))) 
                                                     << 8U)) 
                                                 | ((((((IData)(
                                                                ((0x00700000U 
                                                                  == 
                                                                  (0x01f00000U 
                                                                   & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                                 & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_22))) 
                                                        << 3U) 
                                                       | ((IData)(
                                                                  ((0x00600000U 
                                                                    == 
                                                                    (0x01f00000U 
                                                                     & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                                   & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_22))) 
                                                          << 2U)) 
                                                      | (((IData)(
                                                                  ((0x00500000U 
                                                                    == 
                                                                    (0x01f00000U 
                                                                     & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                                   & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_22))) 
                                                          << 1U) 
                                                         | (IData)(
                                                                   ((0x00400000U 
                                                                     == 
                                                                     (0x01f00000U 
                                                                      & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                                    & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_22))))) 
                                                     << 4U) 
                                                    | ((((IData)(
                                                                 ((0x00300000U 
                                                                   == 
                                                                   (0x01f00000U 
                                                                    & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                                  & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_22))) 
                                                         << 3U) 
                                                        | ((IData)(
                                                                   ((0x00200000U 
                                                                     == 
                                                                     (0x01f00000U 
                                                                      & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                                    & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_22))) 
                                                           << 2U)) 
                                                       | (((IData)(
                                                                   ((0x00100000U 
                                                                     == 
                                                                     (0x01f00000U 
                                                                      & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                                    & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_22))) 
                                                           << 1U) 
                                                          | (IData)(
                                                                    ((0U 
                                                                      == 
                                                                      (0x01f00000U 
                                                                       & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_75[11U])) 
                                                                     & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_22)))))))))) 
            << 0x00000020U) | (QData)((IData)((((((
                                                   ((((IData)(
                                                              ((0x01f00000U 
                                                                == 
                                                                (0x01f00000U 
                                                                 & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                               & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_2773))) 
                                                      << 3U) 
                                                     | ((IData)(
                                                                ((0x01e00000U 
                                                                  == 
                                                                  (0x01f00000U 
                                                                   & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                 & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_2773))) 
                                                        << 2U)) 
                                                    | (((IData)(
                                                                ((0x01d00000U 
                                                                  == 
                                                                  (0x01f00000U 
                                                                   & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                 & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_2773))) 
                                                        << 1U) 
                                                       | (IData)(
                                                                 ((0x01c00000U 
                                                                   == 
                                                                   (0x01f00000U 
                                                                    & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                  & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_2773))))) 
                                                   << 0x0000000cU) 
                                                  | (((((IData)(
                                                                ((0x01b00000U 
                                                                  == 
                                                                  (0x01f00000U 
                                                                   & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                 & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_2773))) 
                                                        << 3U) 
                                                       | ((IData)(
                                                                  ((0x01a00000U 
                                                                    == 
                                                                    (0x01f00000U 
                                                                     & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                   & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_2773))) 
                                                          << 2U)) 
                                                      | (((IData)(
                                                                  ((0x01900000U 
                                                                    == 
                                                                    (0x01f00000U 
                                                                     & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                   & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_2773))) 
                                                          << 1U) 
                                                         | (IData)(
                                                                   ((0x01800000U 
                                                                     == 
                                                                     (0x01f00000U 
                                                                      & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                    & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_2773))))) 
                                                     << 8U)) 
                                                 | ((((((IData)(
                                                                ((0x01700000U 
                                                                  == 
                                                                  (0x01f00000U 
                                                                   & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                 & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_2773))) 
                                                        << 3U) 
                                                       | ((IData)(
                                                                  ((0x01600000U 
                                                                    == 
                                                                    (0x01f00000U 
                                                                     & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                   & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_2773))) 
                                                          << 2U)) 
                                                      | (((IData)(
                                                                  ((0x01500000U 
                                                                    == 
                                                                    (0x01f00000U 
                                                                     & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                   & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_2773))) 
                                                          << 1U) 
                                                         | (IData)(
                                                                   ((0x01400000U 
                                                                     == 
                                                                     (0x01f00000U 
                                                                      & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                    & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_2773))))) 
                                                     << 4U) 
                                                    | ((((IData)(
                                                                 ((0x01300000U 
                                                                   == 
                                                                   (0x01f00000U 
                                                                    & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                  & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_2773))) 
                                                         << 3U) 
                                                        | ((IData)(
                                                                   ((0x01200000U 
                                                                     == 
                                                                     (0x01f00000U 
                                                                      & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                    & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_2773))) 
                                                           << 2U)) 
                                                       | (((IData)(
                                                                   ((0x01100000U 
                                                                     == 
                                                                     (0x01f00000U 
                                                                      & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                    & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_2773))) 
                                                           << 1U) 
                                                          | (IData)(
                                                                    ((0x01000000U 
                                                                      == 
                                                                      (0x01f00000U 
                                                                       & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                     & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_2773))))))) 
                                                << 0x00000010U) 
                                               | (((((((IData)(
                                                               ((0x00f00000U 
                                                                 == 
                                                                 (0x01f00000U 
                                                                  & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_2773))) 
                                                       << 3U) 
                                                      | ((IData)(
                                                                 ((0x00e00000U 
                                                                   == 
                                                                   (0x01f00000U 
                                                                    & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                  & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_2773))) 
                                                         << 2U)) 
                                                     | (((IData)(
                                                                 ((0x00d00000U 
                                                                   == 
                                                                   (0x01f00000U 
                                                                    & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                  & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_2773))) 
                                                         << 1U) 
                                                        | (IData)(
                                                                  ((0x00c00000U 
                                                                    == 
                                                                    (0x01f00000U 
                                                                     & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                   & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_2773))))) 
                                                    << 0x0000000cU) 
                                                   | (((((IData)(
                                                                 ((0x00b00000U 
                                                                   == 
                                                                   (0x01f00000U 
                                                                    & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                  & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_2773))) 
                                                         << 3U) 
                                                        | ((IData)(
                                                                   ((0x00a00000U 
                                                                     == 
                                                                     (0x01f00000U 
                                                                      & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                    & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_2773))) 
                                                           << 2U)) 
                                                       | (((IData)(
                                                                   ((0x00900000U 
                                                                     == 
                                                                     (0x01f00000U 
                                                                      & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                    & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_2773))) 
                                                           << 1U) 
                                                          | (IData)(
                                                                    ((0x00800000U 
                                                                      == 
                                                                      (0x01f00000U 
                                                                       & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                     & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_2773))))) 
                                                      << 8U)) 
                                                  | ((((((IData)(
                                                                 ((0x00700000U 
                                                                   == 
                                                                   (0x01f00000U 
                                                                    & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                  & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_2773))) 
                                                         << 3U) 
                                                        | ((IData)(
                                                                   ((0x00600000U 
                                                                     == 
                                                                     (0x01f00000U 
                                                                      & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                    & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_2773))) 
                                                           << 2U)) 
                                                       | (((IData)(
                                                                   ((0x00500000U 
                                                                     == 
                                                                     (0x01f00000U 
                                                                      & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                    & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_2773))) 
                                                           << 1U) 
                                                          | (IData)(
                                                                    ((0x00400000U 
                                                                      == 
                                                                      (0x01f00000U 
                                                                       & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                     & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_2773))))) 
                                                      << 4U) 
                                                     | ((((IData)(
                                                                  ((0x00300000U 
                                                                    == 
                                                                    (0x01f00000U 
                                                                     & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                   & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_2773))) 
                                                          << 3U) 
                                                         | ((IData)(
                                                                    ((0x00200000U 
                                                                      == 
                                                                      (0x01f00000U 
                                                                       & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                     & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_2773))) 
                                                            << 2U)) 
                                                        | (((IData)(
                                                                    ((0x00100000U 
                                                                      == 
                                                                      (0x01f00000U 
                                                                       & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                     & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_2773))) 
                                                            << 1U) 
                                                           | (IData)(
                                                                     ((0U 
                                                                       == 
                                                                       (0x01f00000U 
                                                                        & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                                      & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_2773)))))))))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1196 = ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT____Vcellinp__controller_i__ex_valid_i) 
                                                   | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__eret) 
                                                      | (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__set_debug_pc)));
    __VdfgRegularize_h6e95ff9d_0_933 = ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__debug_mode_q)
                                         ? 0x0000000000000808ULL
                                         : (((1U == (IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__trap_to_priv_lvl))
                                              ? (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__stvec_q 
                                                 >> 2U)
                                              : (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mtvec_q 
                                                 >> 2U)) 
                                            << 2U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2807 = ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flush_commit) 
                                                   | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flush_tlb_ctrl_ex) 
                                                      | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__fence_i_commit_controller) 
                                                         | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__fence_commit_controller) 
                                                            | (IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flush_csr_ctrl)))));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_scoreboard__DOT__num_commit 
        = (3U & ((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_191) 
                 + ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_ack) 
                    >> 1U)));
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[0U] 
        = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[0U];
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[1U] 
        = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[1U];
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[2U] 
        = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[2U];
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[3U] 
        = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[3U];
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[4U] 
        = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[4U];
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[5U] 
        = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[5U];
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[6U] 
        = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[6U];
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[7U] 
        = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[7U];
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[8U] 
        = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[8U];
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[9U] 
        = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[9U];
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[10U] 
        = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[10U];
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[11U] 
        = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[11U];
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[12U] 
        = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[12U];
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[13U] 
        = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[13U];
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[14U] 
        = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[14U];
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[15U] 
        = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[15U];
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[16U] 
        = vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[16U];
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[17U] 
        = (0x0000000fU & vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[17U]);
    VL_ASSIGN_W(294, vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr, Variane_testharness__ConstPool__CONST_hd7b6eff2_0);
    __Vfunc_is_csr_mn__290__m = (0x000001ffU & (ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[13U] 
                                                >> 0x00000014U));
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_2__is_csr_mn 
        = ((0x003bU <= (IData)(__Vfunc_is_csr_mn__290__m)) 
           & (0x0040U >= (IData)(__Vfunc_is_csr_mn__290__m)));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[9U] 
        = ((0x0000001fU & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[9U]) 
           | (0x0000003fU & ((((ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[13U] 
                                >> 0x0000001eU) & (IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT____VlemCall_2__is_csr_mn)) 
                              & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_ack) 
                                 | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[0U] 
                                    & (2ULL == (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[7U])) 
                                                 << 0x00000035U) 
                                                | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[6U])) 
                                                    << 0x00000015U) 
                                                   | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[5U])) 
                                                      >> 0x0000000bU))))))) 
                             << 5U)));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[8U] 
        = ((0x000007ffU & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[8U]) 
           | (((0x03fe0000U & (ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[13U] 
                               >> 3U)) | ((0x0001ffe0U 
                                           & (ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[14U] 
                                              >> 0x0000000eU)) 
                                          | (0x0000001fU 
                                             & (ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[14U] 
                                                >> 6U)))) 
              << 0x0000000bU));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[9U] 
        = ((0x00000020U & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[9U]) 
           | (0x0000003fU & (((0x03fe0000U & (ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[13U] 
                                              >> 3U)) 
                              | ((0x0001ffe0U & (ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[14U] 
                                                 >> 0x0000000eU)) 
                                 | (0x0000001fU & (ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[14U] 
                                                   >> 6U)))) 
                             >> 0x00000015U)));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[8U] 
        = ((0xfffff83fU & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[8U]) 
           | (0x000007c0U & (ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[14U] 
                             >> 8U)));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[8U] 
        = ((0xfffffff7U & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[8U]) 
           | (8U & ((~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_ack)) 
                    << 3U)));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[8U] 
        = ((0xffffffcfU & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[8U]) 
           | ((((0x003bU == (0x000001ffU & (ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[13U] 
                                            >> 0x00000014U))) 
                || (0x003eU == (0x000001ffU & (ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[13U] 
                                               >> 0x00000014U))))
                ? 1U : (((0x003cU == (0x000001ffU & 
                                      (ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[13U] 
                                       >> 0x00000014U))) 
                         || (0x003fU == (0x000001ffU 
                                         & (ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[13U] 
                                            >> 0x00000014U))))
                         ? ((0U == (0x0000001fU & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[8U] 
                                                   >> 6U)))
                             ? 0U : 2U) : ((0U == (0x0000001fU 
                                                   & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[8U] 
                                                      >> 6U)))
                                            ? 0U : 3U))) 
              << 4U));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[4U] 
        = ((7U & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[4U]) 
           | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_rdata_csr_commit) 
              << 3U));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[5U] 
        = (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_rdata_csr_commit) 
            >> 0x0000001dU) | ((IData)((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_rdata_csr_commit 
                                        >> 0x00000020U)) 
                               << 3U));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[6U] 
        = (((IData)((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_rdata_csr_commit 
                     >> 0x00000020U)) >> 0x0000001dU) 
           | ((IData)(((1U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_ack))
                        ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_wdata_commit_csr
                        : (((QData)((IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[12U])) 
                            << 0x0000002fU) | (((QData)((IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[11U])) 
                                                << 0x0000000fU) 
                                               | ((QData)((IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[10U])) 
                                                  >> 0x00000011U))))) 
              << 3U));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[7U] 
        = (((IData)(((1U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_ack))
                      ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_wdata_commit_csr
                      : (((QData)((IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[12U])) 
                          << 0x0000002fU) | (((QData)((IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[11U])) 
                                              << 0x0000000fU) 
                                             | ((QData)((IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[10U])) 
                                                >> 0x00000011U))))) 
            >> 0x0000001dU) | ((IData)((((1U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_ack))
                                          ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_wdata_commit_csr
                                          : (((QData)((IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[12U])) 
                                              << 0x0000002fU) 
                                             | (((QData)((IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[11U])) 
                                                 << 0x0000000fU) 
                                                | ((QData)((IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[10U])) 
                                                   >> 0x00000011U)))) 
                                        >> 0x00000020U)) 
                               << 3U));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[8U] 
        = ((0xfffffff8U & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[8U]) 
           | ((IData)((((1U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_ack))
                         ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_wdata_commit_csr
                         : (((QData)((IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[12U])) 
                             << 0x0000002fU) | (((QData)((IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[11U])) 
                                                 << 0x0000000fU) 
                                                | ((QData)((IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[10U])) 
                                                   >> 0x00000011U)))) 
                       >> 0x00000020U)) >> 0x0000001dU));
    __Vtemp_4 = ((1U == (3U & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[8U] 
                               >> 4U))) ? (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[8U])) 
                                            << 0x0000003dU) 
                                           | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[7U])) 
                                               << 0x0000001dU) 
                                              | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[6U])) 
                                                 >> 3U)))
                  : ((2U == (3U & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[8U] 
                                   >> 4U))) ? (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_rdata_csr_commit 
                                               | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[8U])) 
                                                   << 0x0000003dU) 
                                                  | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[7U])) 
                                                      << 0x0000001dU) 
                                                     | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[6U])) 
                                                        >> 3U))))
                      : ((3U == (3U & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[8U] 
                                       >> 4U))) ? (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_rdata_csr_commit 
                                                   & (~ 
                                                      (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[8U])) 
                                                        << 0x0000003dU) 
                                                       | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[7U])) 
                                                           << 0x0000001dU) 
                                                          | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[6U])) 
                                                             >> 3U)))))
                          : vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_rdata_csr_commit)));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[2U] 
        = ((7U & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[2U]) 
           | ((IData)(__Vtemp_4) << 3U));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[3U] 
        = (((IData)(__Vtemp_4) >> 0x0000001dU) | ((IData)(
                                                          (__Vtemp_4 
                                                           >> 0x00000020U)) 
                                                  << 3U));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[4U] 
        = ((0xfffffff8U & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[4U]) 
           | ((IData)((__Vtemp_4 >> 0x00000020U)) >> 0x0000001dU));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[0U] 
        = (IData)((((QData)((IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[16U])) 
                    << 0x00000021U) | (((QData)((IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[15U])) 
                                        << 1U) | ((QData)((IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[14U])) 
                                                  >> 0x0000001fU))));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[1U] 
        = (IData)(((((QData)((IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[16U])) 
                     << 0x00000021U) | (((QData)((IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[15U])) 
                                         << 1U) | ((QData)((IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__unnamedblk4__DOT__r0[14U])) 
                                                   >> 0x0000001fU))) 
                   >> 0x00000020U));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[2U] 
        = ((0xfffffff8U & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[2U]) 
           | (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__priv_lvl) 
               << 1U) | (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__debug_mode_q)));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flush_unissued_instr_ctrl_id 
        = (1U & ((IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flush_csr_ctrl) 
                 | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flush_commit) 
                    | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flush_tlb_ctrl_ex) 
                       | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__fence_i_commit_controller) 
                          | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__fence_commit_controller) 
                             | ((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_431[0U] 
                                 >> 4U) | (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1196))))))));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__trap_vector_base_commit_pcgen 
        = ((0xffffffffffffff00ULL & __VdfgRegularize_h6e95ff9d_0_933) 
           | (QData)((IData)(((0x000000fcU & ((((((3U 
                                                   == (IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__trap_to_priv_lvl)) 
                                                  & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mtvec_q)) 
                                                 | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__stvec_q) 
                                                    & (1U 
                                                       == (IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__trap_to_priv_lvl)))) 
                                                & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_258[7U] 
                                                   >> 0x0000000aU))
                                                ? (
                                                   (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_258[5U] 
                                                    << 0x00000015U) 
                                                   | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_258[5U] 
                                                      >> 0x0000000bU))
                                                : (IData)(
                                                          (__VdfgRegularize_h6e95ff9d_0_933 
                                                           >> 2U))) 
                                              << 2U)) 
                              | (3U & (IData)(__VdfgRegularize_h6e95ff9d_0_933))))));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flush_ctrl_id 
        = ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2807) 
           | (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1196));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__i_frontend__DOT__speculative_d 
        = (1U & ((~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flush_unissued_instr_ctrl_id)) 
                 & ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_69) 
                    | ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1232) 
                       | ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_78) 
                          | ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_319) 
                             | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__i_frontend__DOT__is_branch) 
                                | (((~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_issue_read_operands__DOT__branch_valid_q)) 
                                    & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__i_frontend__DOT__speculative_q)) 
                                   | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__i_frontend__DOT__is_branch) 
                                      >> 1U)))))))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_569 = ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__i_frontend__DOT__is_mispredict) 
                                                  | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flush_unissued_instr_ctrl_id) 
                                                     | ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1850) 
                                                        | (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__i_frontend__DOT__i_instr_queue__DOT__address_overflow))));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__genblk1__DOT__i_amo_buffer__DOT__flush_amo_buffer 
        = ((~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__amo_valid_commit)) 
           & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flush_ctrl_id));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2562 = (7U 
                                                   & (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_scoreboard__DOT__commit_pointer_q) 
                                                       + (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_scoreboard__DOT__num_commit)) 
                                                      & (- (IData)(
                                                                   (1U 
                                                                    & (~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flush_ctrl_id)))))));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__nrbd_nrsc_U0__DOT__control_U0__DOT__Fsm_enable_S 
        = ((~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flush_ctrl_id)) 
           & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__Special_case_dly_SB) 
              & ((0U != (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__nrbd_nrsc_U0__DOT__control_U0__DOT__Crtl_cnt_S)) 
                 | (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__nrbd_nrsc_U0__DOT__control_U0__DOT__Start_dly_S))));
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__st_valid 
        = ((~ (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_853)) 
           & ((~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flush_ctrl_id)) 
              & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__st_valid_without_flush)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1695 = (
                                                   (~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flush_ctrl_id)) 
                                                   & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_issue_read_operands__DOT__mult_valid_q));
    __VdfgRegularize_h6e95ff9d_0_1262 = ((~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flush_ctrl_id)) 
                                         & ((0U != (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__i_mult__DOT__i_div__DOT__state_q)) 
                                            & ((1U 
                                                == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__i_mult__DOT__i_div__DOT__state_q))
                                                ? (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1263)
                                                : (2U 
                                                   == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__i_mult__DOT__i_div__DOT__state_q)))));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__i_frontend__DOT____Vcellinp__i_instr_realign__flush_i 
        = ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_569) 
           | (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__i_frontend__DOT__bp_valid));
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__amo_buffer_valid 
        = ((0U != (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__amo_op_q)) 
           & (IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__st_valid));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_valid 
        = ((0U == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__amo_op_q)) 
           & (IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__st_valid));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__i_mult__DOT__div_valid_op 
        = ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3085) 
           & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1695));
    if (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_issue_read_operands__DOT__alu_valid_q) {
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flu_result_ex_id 
            = ((0xbbU == (0x000000ffU & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U] 
                                         >> 3U))) ? 
               ((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U])) 
                  << 0x0000003dU) | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[5U])) 
                                      << 0x0000001dU) 
                                     | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[4U])) 
                                        >> 3U))) & 
                (- (QData)((IData)((0U != (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[4U])) 
                                            << 0x0000003dU) 
                                           | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[3U])) 
                                               << 0x0000001dU) 
                                              | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[2U])) 
                                                 >> 3U))))))))
                : ((0xbcU == (0x000000ffU & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U] 
                                             >> 3U)))
                    ? ((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U])) 
                         << 0x0000003dU) | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[5U])) 
                                             << 0x0000001dU) 
                                            | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[4U])) 
                                               >> 3U))) 
                       & (- (QData)((IData)((1U & (~ 
                                                   (0U 
                                                    != 
                                                    (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[4U])) 
                                                      << 0x0000003dU) 
                                                     | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[3U])) 
                                                         << 0x0000001dU) 
                                                        | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[2U])) 
                                                           >> 3U))))))))))
                    : ((0x00000400U & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U])
                        ? ((0x00000200U & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U])
                            ? vlSelfRef.__VdfgRegularize_h6e95ff9d_0_72
                            : ((0x00000100U & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U])
                                ? ((0x00000080U & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U])
                                    ? vlSelfRef.__VdfgRegularize_h6e95ff9d_0_72
                                    : ((0x00000040U 
                                        & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U])
                                        ? ((0x00000020U 
                                            & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U])
                                            ? vlSelfRef.__VdfgRegularize_h6e95ff9d_0_72
                                            : ((0x00000010U 
                                                & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U])
                                                ? (
                                                   (8U 
                                                    & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U])
                                                    ? vlSelfRef.__VdfgRegularize_h6e95ff9d_0_72
                                                    : vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1641)
                                                : (
                                                   (8U 
                                                    & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U])
                                                    ? vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1641
                                                    : vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1638)))
                                        : ((0x00000020U 
                                            & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U])
                                            ? ((0x00000010U 
                                                & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U])
                                                ? (
                                                   (8U 
                                                    & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U])
                                                    ? vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1638
                                                    : vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1639)
                                                : (
                                                   (8U 
                                                    & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U])
                                                    ? vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1639
                                                    : vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1640))
                                            : ((0x00000010U 
                                                & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U])
                                                ? (
                                                   (8U 
                                                    & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U])
                                                    ? vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1640
                                                    : vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3164)
                                                : (
                                                   (8U 
                                                    & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U])
                                                    ? vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3164
                                                    : vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3165)))))
                                : ((0x00000080U & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U])
                                    ? ((0x00000040U 
                                        & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U])
                                        ? ((0x00000020U 
                                            & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U])
                                            ? ((0x00000010U 
                                                & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U])
                                                ? (
                                                   (8U 
                                                    & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U])
                                                    ? vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3165
                                                    : vlSelfRef.__VdfgRegularize_h6e95ff9d_0_72)
                                                : vlSelfRef.__VdfgRegularize_h6e95ff9d_0_72)
                                            : ((8U 
                                                & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U])
                                                ? vlSelfRef.__VdfgRegularize_h6e95ff9d_0_72
                                                : (
                                                   ((0U 
                                                     != 
                                                     (3U 
                                                      & ((IData)(
                                                                 (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_i__DOT__gen_bitmanip__DOT__i_cpop_count__DOT__padded_input 
                                                                  >> 2U)) 
                                                         | ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3161) 
                                                            | ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3376) 
                                                               | ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3372) 
                                                                  | (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3370))))))) 
                                                    | (0U 
                                                       != 
                                                       (3U 
                                                        & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_i__DOT__gen_bitmanip__DOT__i_cpop_count__DOT__padded_input))))
                                                    ? vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3166
                                                    : 
                                                   (1ULL 
                                                    + vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3166))))
                                        : ((0x00000020U 
                                            & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U])
                                            ? ((0x00000010U 
                                                & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U])
                                                ? (QData)((IData)(
                                                                  (0x0000007fU 
                                                                   & ((0x0000003fU 
                                                                       & ((0x0000001fU 
                                                                           & ((0x0000000fU 
                                                                               & ((7U 
                                                                                & ((3U 
                                                                                & VL_COUNTONES_I(
                                                                                (3U 
                                                                                & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_i__DOT__gen_bitmanip__DOT__i_cpop_count__DOT__padded_input)))) 
                                                                                + 
                                                                                (3U 
                                                                                & VL_COUNTONES_I(
                                                                                (3U 
                                                                                & (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_i__DOT__gen_bitmanip__DOT__i_cpop_count__DOT__padded_input 
                                                                                >> 2U))))))) 
                                                                                + 
                                                                                (7U 
                                                                                & ((3U 
                                                                                & VL_COUNTONES_I(
                                                                                (3U 
                                                                                & (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_i__DOT__gen_bitmanip__DOT__i_cpop_count__DOT__padded_input 
                                                                                >> 4U))))) 
                                                                                + 
                                                                                (3U 
                                                                                & VL_COUNTONES_I(
                                                                                (3U 
                                                                                & (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_i__DOT__gen_bitmanip__DOT__i_cpop_count__DOT__padded_input 
                                                                                >> 6U))))))))) 
                                                                              + 
                                                                              (0x0000000fU 
                                                                               & ((7U 
                                                                                & ((3U 
                                                                                & VL_COUNTONES_I(
                                                                                (3U 
                                                                                & (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_i__DOT__gen_bitmanip__DOT__i_cpop_count__DOT__padded_input 
                                                                                >> 8U))))) 
                                                                                + 
                                                                                (3U 
                                                                                & VL_COUNTONES_I(
                                                                                (3U 
                                                                                & (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_i__DOT__gen_bitmanip__DOT__i_cpop_count__DOT__padded_input 
                                                                                >> 0x0000000aU))))))) 
                                                                                + 
                                                                                (7U 
                                                                                & ((3U 
                                                                                & VL_COUNTONES_I(
                                                                                (3U 
                                                                                & (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_i__DOT__gen_bitmanip__DOT__i_cpop_count__DOT__padded_input 
                                                                                >> 0x0000000cU))))) 
                                                                                + 
                                                                                (3U 
                                                                                & VL_COUNTONES_I(
                                                                                (3U 
                                                                                & (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_i__DOT__gen_bitmanip__DOT__i_cpop_count__DOT__padded_input 
                                                                                >> 0x0000000eU))))))))))) 
                                                                          + 
                                                                          (0x0000001fU 
                                                                           & ((0x0000000fU 
                                                                               & ((7U 
                                                                                & ((3U 
                                                                                & VL_COUNTONES_I(
                                                                                (3U 
                                                                                & (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_i__DOT__gen_bitmanip__DOT__i_cpop_count__DOT__padded_input 
                                                                                >> 0x00000010U))))) 
                                                                                + 
                                                                                (3U 
                                                                                & VL_COUNTONES_I(
                                                                                (3U 
                                                                                & (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_i__DOT__gen_bitmanip__DOT__i_cpop_count__DOT__padded_input 
                                                                                >> 0x00000012U))))))) 
                                                                                + 
                                                                                (7U 
                                                                                & ((3U 
                                                                                & VL_COUNTONES_I(
                                                                                (3U 
                                                                                & (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_i__DOT__gen_bitmanip__DOT__i_cpop_count__DOT__padded_input 
                                                                                >> 0x00000014U))))) 
                                                                                + 
                                                                                (3U 
                                                                                & VL_COUNTONES_I(
                                                                                (3U 
                                                                                & (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_i__DOT__gen_bitmanip__DOT__i_cpop_count__DOT__padded_input 
                                                                                >> 0x00000016U))))))))) 
                                                                              + 
                                                                              (0x0000000fU 
                                                                               & ((7U 
                                                                                & ((3U 
                                                                                & VL_COUNTONES_I(
                                                                                (3U 
                                                                                & (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_i__DOT__gen_bitmanip__DOT__i_cpop_count__DOT__padded_input 
                                                                                >> 0x00000018U))))) 
                                                                                + 
                                                                                (3U 
                                                                                & VL_COUNTONES_I(
                                                                                (3U 
                                                                                & (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_i__DOT__gen_bitmanip__DOT__i_cpop_count__DOT__padded_input 
                                                                                >> 0x0000001aU))))))) 
                                                                                + 
                                                                                (7U 
                                                                                & ((3U 
                                                                                & VL_COUNTONES_I(
                                                                                (3U 
                                                                                & (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_i__DOT__gen_bitmanip__DOT__i_cpop_count__DOT__padded_input 
                                                                                >> 0x0000001cU))))) 
                                                                                + 
                                                                                (3U 
                                                                                & VL_COUNTONES_I(
                                                                                (3U 
                                                                                & (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_i__DOT__gen_bitmanip__DOT__i_cpop_count__DOT__padded_input 
                                                                                >> 0x0000001eU))))))))))))) 
                                                                      + 
                                                                      (0x0000003fU 
                                                                       & ((0x0000001fU 
                                                                           & ((0x0000000fU 
                                                                               & ((7U 
                                                                                & ((3U 
                                                                                & VL_COUNTONES_I(
                                                                                (3U 
                                                                                & (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_i__DOT__gen_bitmanip__DOT__i_cpop_count__DOT__padded_input 
                                                                                >> 0x00000020U))))) 
                                                                                + 
                                                                                (3U 
                                                                                & VL_COUNTONES_I(
                                                                                (3U 
                                                                                & (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_i__DOT__gen_bitmanip__DOT__i_cpop_count__DOT__padded_input 
                                                                                >> 0x00000022U))))))) 
                                                                                + 
                                                                                (7U 
                                                                                & ((3U 
                                                                                & VL_COUNTONES_I(
                                                                                (3U 
                                                                                & (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_i__DOT__gen_bitmanip__DOT__i_cpop_count__DOT__padded_input 
                                                                                >> 0x00000024U))))) 
                                                                                + 
                                                                                (3U 
                                                                                & VL_COUNTONES_I(
                                                                                (3U 
                                                                                & (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_i__DOT__gen_bitmanip__DOT__i_cpop_count__DOT__padded_input 
                                                                                >> 0x00000026U))))))))) 
                                                                              + 
                                                                              (0x0000000fU 
                                                                               & ((7U 
                                                                                & ((3U 
                                                                                & VL_COUNTONES_I(
                                                                                (3U 
                                                                                & (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_i__DOT__gen_bitmanip__DOT__i_cpop_count__DOT__padded_input 
                                                                                >> 0x00000028U))))) 
                                                                                + 
                                                                                (3U 
                                                                                & VL_COUNTONES_I(
                                                                                (3U 
                                                                                & (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_i__DOT__gen_bitmanip__DOT__i_cpop_count__DOT__padded_input 
                                                                                >> 0x0000002aU))))))) 
                                                                                + 
                                                                                (7U 
                                                                                & ((3U 
                                                                                & VL_COUNTONES_I(
                                                                                (3U 
                                                                                & (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_i__DOT__gen_bitmanip__DOT__i_cpop_count__DOT__padded_input 
                                                                                >> 0x0000002cU))))) 
                                                                                + 
                                                                                (3U 
                                                                                & VL_COUNTONES_I(
                                                                                (3U 
                                                                                & (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_i__DOT__gen_bitmanip__DOT__i_cpop_count__DOT__padded_input 
                                                                                >> 0x0000002eU))))))))))) 
                                                                          + 
                                                                          (0x0000001fU 
                                                                           & ((0x0000000fU 
                                                                               & ((7U 
                                                                                & ((3U 
                                                                                & VL_COUNTONES_I(
                                                                                (3U 
                                                                                & (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_i__DOT__gen_bitmanip__DOT__i_cpop_count__DOT__padded_input 
                                                                                >> 0x00000030U))))) 
                                                                                + 
                                                                                (3U 
                                                                                & VL_COUNTONES_I(
                                                                                (3U 
                                                                                & (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_i__DOT__gen_bitmanip__DOT__i_cpop_count__DOT__padded_input 
                                                                                >> 0x00000032U))))))) 
                                                                                + 
                                                                                (7U 
                                                                                & ((3U 
                                                                                & VL_COUNTONES_I(
                                                                                (3U 
                                                                                & (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_i__DOT__gen_bitmanip__DOT__i_cpop_count__DOT__padded_input 
                                                                                >> 0x00000034U))))) 
                                                                                + 
                                                                                (3U 
                                                                                & VL_COUNTONES_I(
                                                                                (3U 
                                                                                & (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_i__DOT__gen_bitmanip__DOT__i_cpop_count__DOT__padded_input 
                                                                                >> 0x00000036U))))))))) 
                                                                              + 
                                                                              (0x0000000fU 
                                                                               & ((7U 
                                                                                & ((3U 
                                                                                & VL_COUNTONES_I(
                                                                                (3U 
                                                                                & (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_i__DOT__gen_bitmanip__DOT__i_cpop_count__DOT__padded_input 
                                                                                >> 0x00000038U))))) 
                                                                                + 
                                                                                (3U 
                                                                                & VL_COUNTONES_I(
                                                                                (3U 
                                                                                & (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_i__DOT__gen_bitmanip__DOT__i_cpop_count__DOT__padded_input 
                                                                                >> 0x0000003aU))))))) 
                                                                                + 
                                                                                (7U 
                                                                                & ((3U 
                                                                                & VL_COUNTONES_I(
                                                                                (3U 
                                                                                & (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_i__DOT__gen_bitmanip__DOT__i_cpop_count__DOT__padded_input 
                                                                                >> 0x0000003cU))))) 
                                                                                + 
                                                                                (3U 
                                                                                & VL_COUNTONES_I(
                                                                                (3U 
                                                                                & (IData)(
                                                                                (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_i__DOT__gen_bitmanip__DOT__i_cpop_count__DOT__padded_input 
                                                                                >> 0x0000003eU)))))))))))))))))
                                                : (
                                                   (((- (QData)((IData)(
                                                                        (1U 
                                                                         & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[4U] 
                                                                            >> 0x00000012U))))) 
                                                     & (- (QData)((IData)(
                                                                          (1U 
                                                                           & (~ 
                                                                              (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U] 
                                                                               >> 3U))))))) 
                                                    << 0x00000010U) 
                                                   | (QData)((IData)(
                                                                     (0x0000ffffU 
                                                                      & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[4U] 
                                                                         >> 3U))))))
                                            : ((0x00000010U 
                                                & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U])
                                                ? (
                                                   (8U 
                                                    & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U])
                                                    ? 
                                                   (((- (QData)((IData)(
                                                                        (1U 
                                                                         & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[4U] 
                                                                            >> 0x0000000aU))))) 
                                                     << 8U) 
                                                    | (QData)((IData)(
                                                                      (0x000000ffU 
                                                                       & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[4U] 
                                                                          >> 3U)))))
                                                    : vlSelfRef.__VdfgRegularize_h6e95ff9d_0_72)
                                                : (
                                                   (8U 
                                                    & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U])
                                                    ? vlSelfRef.__VdfgRegularize_h6e95ff9d_0_72
                                                    : vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1637))))
                                    : ((0x00000040U 
                                        & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U])
                                        ? ((0x00000020U 
                                            & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U])
                                            ? ((0x00000010U 
                                                & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U])
                                                ? (
                                                   (8U 
                                                    & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U])
                                                    ? vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1637
                                                    : vlSelfRef.__VdfgRegularize_h6e95ff9d_0_72)
                                                : (
                                                   (8U 
                                                    & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U])
                                                    ? 
                                                   (((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U])) 
                                                       << 0x0000003dU) 
                                                      | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[5U])) 
                                                          << 0x0000001dU) 
                                                         | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[4U])) 
                                                            >> 3U))) 
                                                     << 
                                                     (0x0000003fU 
                                                      & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[2U] 
                                                         >> 3U))) 
                                                    | VL_SHIFTR_QQI(64,64,32, 
                                                                    (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U])) 
                                                                      << 0x0000003dU) 
                                                                     | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[5U])) 
                                                                         << 0x0000001dU) 
                                                                        | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[4U])) 
                                                                           >> 3U))), 
                                                                    ((IData)(0x00000040U) 
                                                                     - 
                                                                     (0x0000003fU 
                                                                      & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[2U] 
                                                                         >> 3U)))))
                                                    : 
                                                   (((QData)((IData)(
                                                                     ((((0x0000ff00U 
                                                                         & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[4U] 
                                                                            << 5U)) 
                                                                        | (0x000000ffU 
                                                                           & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[4U] 
                                                                              >> 0x0000000bU))) 
                                                                       << 0x00000010U) 
                                                                      | ((0x0000ff00U 
                                                                          & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[4U] 
                                                                             >> 0x0000000bU)) 
                                                                         | (0x000000ffU 
                                                                            & ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[5U] 
                                                                                << 5U) 
                                                                               | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[4U] 
                                                                                >> 0x0000001bU))))))) 
                                                     << 0x00000020U) 
                                                    | (QData)((IData)(
                                                                      ((((0x0000ff00U 
                                                                          & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[5U] 
                                                                             << 5U)) 
                                                                         | (0x000000ffU 
                                                                            & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[5U] 
                                                                               >> 0x0000000bU))) 
                                                                        << 0x00000010U) 
                                                                       | ((0x0000ff00U 
                                                                           & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[5U] 
                                                                              >> 0x0000000bU)) 
                                                                          | (0x000000ffU 
                                                                             & ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U] 
                                                                                << 5U) 
                                                                                | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[5U] 
                                                                                >> 0x0000001bU))))))))))
                                            : ((0x00000010U 
                                                & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U])
                                                ? (
                                                   (8U 
                                                    & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U])
                                                    ? 
                                                   (((QData)((IData)(
                                                                     ((((0x0000ff00U 
                                                                         & ((- (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0x000000ffU 
                                                                                & ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[6U] 
                                                                                << 5U) 
                                                                                | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[5U] 
                                                                                >> 0x0000001bU)))))) 
                                                                            << 8U)) 
                                                                        | (0x000000ffU 
                                                                           & (- (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0x000000ffU 
                                                                                & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[5U] 
                                                                                >> 0x00000013U))))))) 
                                                                       << 0x00000010U) 
                                                                      | ((0x0000ff00U 
                                                                          & ((- (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0x000000ffU 
                                                                                & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[5U] 
                                                                                >> 0x0000000bU))))) 
                                                                             << 8U)) 
                                                                         | (0x000000ffU 
                                                                            & (- (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0x000000ffU 
                                                                                & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[5U] 
                                                                                >> 3U)))))))))) 
                                                     << 0x00000020U) 
                                                    | (QData)((IData)(
                                                                      ((((0x0000ff00U 
                                                                          & ((- (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0x000000ffU 
                                                                                & ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[5U] 
                                                                                << 5U) 
                                                                                | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[4U] 
                                                                                >> 0x0000001bU)))))) 
                                                                             << 8U)) 
                                                                         | (0x000000ffU 
                                                                            & (- (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0x000000ffU 
                                                                                & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[4U] 
                                                                                >> 0x00000013U))))))) 
                                                                        << 0x00000010U) 
                                                                       | ((0x0000ff00U 
                                                                           & ((- (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0x000000ffU 
                                                                                & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[4U] 
                                                                                >> 0x0000000bU))))) 
                                                                              << 8U)) 
                                                                          | (0x000000ffU 
                                                                             & (- (IData)(
                                                                                (0U 
                                                                                != 
                                                                                (0x000000ffU 
                                                                                & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__alu_data[4U] 
                                                                                >> 3U)))))))))))
                                                    : vlSelfRef.__VdfgRegularize_h6e95ff9d_0_72)
                                                : vlSelfRef.__VdfgRegularize_h6e95ff9d_0_72))
                                        : vlSelfRef.__VdfgRegularize_h6e95ff9d_0_72))))
                        : vlSelfRef.__VdfgRegularize_h6e95ff9d_0_72)));
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flu_trans_id_ex_id 
            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_issue_read_operands__DOT__trans_id_q;
    } else if (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_issue_read_operands__DOT__csr_valid_q) {
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flu_result_ex_id 
            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_issue_read_operands__DOT__operand_a_q;
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flu_trans_id_ex_id 
            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_issue_read_operands__DOT__trans_id_q;
    } else if (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__i_mult__DOT__i_multiplier__DOT__mult_valid_q) {
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flu_result_ex_id 
            = (((0x55U == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__i_mult__DOT__i_multiplier__DOT__operator_q)) 
                | ((0x56U == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__i_mult__DOT__i_multiplier__DOT__operator_q)) 
                   | (0x57U == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__i_mult__DOT__i_multiplier__DOT__operator_q))))
                ? (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__i_mult__DOT__i_multiplier__DOT__mult_result_q[3U])) 
                    << 0x00000020U) | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__i_mult__DOT__i_multiplier__DOT__mult_result_q[2U])))
                : ((0x9cU == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__i_mult__DOT__i_multiplier__DOT__operator_q))
                    ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__i_mult__DOT__i_multiplier__DOT__clmul_q
                    : ((0x9dU == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__i_mult__DOT__i_multiplier__DOT__operator_q))
                        ? (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__i_mult__DOT__i_multiplier__DOT__clmulr_q 
                           >> 1U) : ((0x9eU == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__i_mult__DOT__i_multiplier__DOT__operator_q))
                                      ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__i_mult__DOT__i_multiplier__DOT__clmulr_q
                                      : (((QData)((IData)(
                                                          ((0x58U 
                                                            == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__i_mult__DOT__i_multiplier__DOT__operator_q))
                                                            ? 
                                                           (- (IData)(
                                                                      (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__i_mult__DOT__i_multiplier__DOT__mult_result_q[0U] 
                                                                       >> 0x0000001fU)))
                                                            : vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__i_mult__DOT__i_multiplier__DOT__mult_result_q[1U]))) 
                                          << 0x00000020U) 
                                         | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__i_mult__DOT__i_multiplier__DOT__mult_result_q[0U])))))));
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flu_trans_id_ex_id 
            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__i_mult__DOT__i_multiplier__DOT__trans_id_q;
    } else if (__VdfgRegularize_h6e95ff9d_0_1262) {
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flu_result_ex_id 
            = (((QData)((IData)(((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__i_mult__DOT__word_op_q)
                                  ? (- (IData)((1U 
                                                & (IData)(
                                                          (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__i_mult__DOT__result 
                                                           >> 0x0000001fU)))))
                                  : (IData)((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__i_mult__DOT__result 
                                             >> 0x00000020U))))) 
                << 0x00000020U) | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__i_mult__DOT__result)));
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flu_trans_id_ex_id 
            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__i_mult__DOT__i_div__DOT__id_q;
    } else {
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flu_result_ex_id 
            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__branch_result;
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flu_trans_id_ex_id 
            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_issue_read_operands__DOT__trans_id_q;
    }
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flu_valid_ex_id 
        = ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_747) 
           | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_issue_read_operands__DOT__csr_valid_q) 
              | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__i_mult__DOT__i_multiplier__DOT__mult_valid_q) 
                 | (IData)(__VdfgRegularize_h6e95ff9d_0_1262))));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__icache_dreq_if_cache[0U] 
        = (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_320);
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__icache_dreq_if_cache[1U] 
        = (IData)((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_320 
                   >> 0x00000020U));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__icache_dreq_if_cache[2U] 
        = (0x0000000fU & ((((2U & ((~ (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1231)) 
                                   << 1U)) | (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_569)) 
                           << 2U) | (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__i_frontend__DOT____Vcellinp__i_instr_realign__flush_i) 
                                      << 1U) | (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__i_frontend__DOT__speculative_d))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_478 = ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__i_frontend__DOT____Vcellinp__i_instr_realign__flush_i) 
                                                  | (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_157));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_660 = ((1U 
                                                   != (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__genblk1__DOT__i_amo_buffer__DOT__i_amo_fifo__DOT__status_cnt_q)) 
                                                  & (IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__amo_buffer_valid));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__genblk1__DOT__i_amo_buffer__DOT__i_amo_fifo__DOT__mem_n[0U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__genblk1__DOT__i_amo_buffer__DOT__i_amo_fifo__DOT__mem_q[0U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__genblk1__DOT__i_amo_buffer__DOT__i_amo_fifo__DOT__mem_n[1U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__genblk1__DOT__i_amo_buffer__DOT__i_amo_fifo__DOT__mem_q[1U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__genblk1__DOT__i_amo_buffer__DOT__i_amo_fifo__DOT__mem_n[2U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__genblk1__DOT__i_amo_buffer__DOT__i_amo_fifo__DOT__mem_q[2U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__genblk1__DOT__i_amo_buffer__DOT__i_amo_fifo__DOT__mem_n[3U] 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__genblk1__DOT__i_amo_buffer__DOT__i_amo_fifo__DOT__mem_q[3U];
    if (((IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__amo_buffer_valid) 
         & (1U != (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__genblk1__DOT__i_amo_buffer__DOT__i_amo_fifo__DOT__status_cnt_q)))) {
        if ((0x7dU >= (0x0000007fU & ((IData)(0x0000007eU) 
                                      * (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__genblk1__DOT__i_amo_buffer__DOT__i_amo_fifo__DOT__write_pointer_q))))) {
            __Vtemp_8[0U] = (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__st_data_q) 
                              << 2U) | (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__st_data_size_q));
            __Vtemp_8[1U] = (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__st_data_q) 
                              >> 0x0000001eU) | ((IData)(
                                                         (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__st_data_q 
                                                          >> 0x00000020U)) 
                                                 << 2U));
            __Vtemp_8[2U] = (((IData)((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__amo_op_q)) 
                                        << 0x00000038U) 
                                       | vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__mmu_paddr)) 
                              << 2U) | ((IData)((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__st_data_q 
                                                 >> 0x00000020U)) 
                                        >> 0x0000001eU));
            __Vtemp_8[3U] = (((IData)((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__amo_op_q)) 
                                        << 0x00000038U) 
                                       | vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__mmu_paddr)) 
                              >> 0x0000001eU) | ((IData)(
                                                         ((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__amo_op_q)) 
                                                            << 0x00000038U) 
                                                           | vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__mmu_paddr) 
                                                          >> 0x00000020U)) 
                                                 << 2U));
            VL_ASSIGNSEL_WW(126, 126, (0x0000007fU 
                                       & ((IData)(0x0000007eU) 
                                          * (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__genblk1__DOT__i_amo_buffer__DOT__i_amo_fifo__DOT__write_pointer_q))), vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__genblk1__DOT__i_amo_buffer__DOT__i_amo_fifo__DOT__mem_n, __Vtemp_8);
        }
    }
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_queue_n 
        = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_queue_q;
    if (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_valid) {
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_queue_n[vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_write_pointer_q][2U] 
            = ((0x000007ffU & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_queue_n
                [vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_write_pointer_q][2U]) 
               | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__mmu_paddr) 
                  << 0x0000000bU));
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_queue_n[vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_write_pointer_q][3U] 
            = (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__mmu_paddr) 
                >> 0x00000015U) | ((IData)((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__mmu_paddr 
                                            >> 0x00000020U)) 
                                   << 0x0000000bU));
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_queue_n[vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_write_pointer_q][4U] 
            = (7U & ((IData)((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__mmu_paddr 
                              >> 0x00000020U)) >> 0x00000015U));
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_queue_n[vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_write_pointer_q][0U] 
            = ((0x000007ffU & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_queue_n
                [vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_write_pointer_q][0U]) 
               | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__st_data_q) 
                  << 0x0000000bU));
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_queue_n[vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_write_pointer_q][1U] 
            = (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__st_data_q) 
                >> 0x00000015U) | ((IData)((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__st_data_q 
                                            >> 0x00000020U)) 
                                   << 0x0000000bU));
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_queue_n[vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_write_pointer_q][2U] 
            = ((0xfffff800U & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_queue_n
                [vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_write_pointer_q][2U]) 
               | ((IData)((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__st_data_q 
                           >> 0x00000020U)) >> 0x00000015U));
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_queue_n[vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_write_pointer_q][0U] 
            = ((0xfffff807U & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_queue_n
                [vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_write_pointer_q][0U]) 
               | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__st_be_q) 
                  << 3U));
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_queue_n[vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_write_pointer_q][0U] 
            = ((0xfffffff9U & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_queue_n
                [vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_write_pointer_q][0U]) 
               | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__st_data_size_q) 
                  << 1U));
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_queue_n[vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_write_pointer_q][0U] 
            = (1U | vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_queue_n
               [vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_write_pointer_q][0U]);
    }
    if (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__lsu_commit_commit_ex) {
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_queue_n[vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_read_pointer_q][0U] 
            = (0xfffffffeU & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_queue_n
               [vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_read_pointer_q][0U]);
    }
    if (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flush_ctrl_id) {
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_queue_n[0U][0U] 
            = (0xfffffffeU & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_queue_n[0U][0U]);
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_queue_n[1U][0U] 
            = (0xfffffffeU & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_queue_n[1U][0U]);
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_queue_n[2U][0U] 
            = (0xfffffffeU & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_queue_n[2U][0U]);
        vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_queue_n[3U][0U] 
            = (0xfffffffeU & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_queue_n[3U][0U]);
    }
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_status_cnt_n 
        = (7U & ((- (IData)((1U & (~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flush_ctrl_id))))) 
                 & (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_status_cnt_q) 
                     + (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_valid)) 
                    - (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__lsu_commit_commit_ex))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3078 = (
                                                   (0U 
                                                    == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__i_mult__DOT__i_div__DOT__state_q)) 
                                                   & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__i_mult__DOT__div_valid_op));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_746 = (1U 
                                                  & (~ 
                                                     ((~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flush_ctrl_id)) 
                                                      & ((~ 
                                                          ((~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_commit_commit_ex)) 
                                                           & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_issue_read_operands__DOT__csr_valid_q) 
                                                              | (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q)))) 
                                                         & ((~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__i_mult__DOT__div_valid_op)) 
                                                            & (0U 
                                                               == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__i_mult__DOT__i_div__DOT__state_q)))))));
    __VExpandSel_Lsb_1 = ((IData)(0x00000174U) + (0x00000fffU 
                                                  & ((IData)(0x000001d4U) 
                                                     * (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flu_trans_id_ex_id))));
    __VdfgRegularize_h6e95ff9d_0_732 = (0x0000001fU 
                                        & (((0U == 
                                             (0x0000001fU 
                                              & __VExpandSel_Lsb_1))
                                             ? 0U : 
                                            (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_scoreboard__DOT__mem_q
                                             [(((IData)(4U) 
                                                + __VExpandSel_Lsb_1) 
                                               >> 5U)] 
                                             << ((IData)(0x00000020U) 
                                                 - 
                                                 (0x0000001fU 
                                                  & __VExpandSel_Lsb_1)))) 
                                           | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_scoreboard__DOT__mem_q
                                              [(__VExpandSel_Lsb_1 
                                                >> 5U)] 
                                              >> (0x0000001fU 
                                                  & __VExpandSel_Lsb_1))));
    __VExpandSel_Lsb_2 = ((IData)(0x000001d2U) + (0x00000fffU 
                                                  & ((IData)(0x000001d4U) 
                                                     * (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flu_trans_id_ex_id))));
    __VdfgRegularize_h6e95ff9d_0_734 = (1U & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_scoreboard__DOT__mem_q
                                              [(__VExpandSel_Lsb_2 
                                                >> 5U)] 
                                              >> (0x0000001fU 
                                                  & __VExpandSel_Lsb_2)));
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__st_ready 
        = ((0U == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__genblk1__DOT__i_amo_buffer__DOT__i_amo_fifo__DOT__status_cnt_q)) 
           & ((4U > (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__speculative_status_cnt_n)) 
              | (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__lsu_commit_commit_ex)));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__i_mult__DOT__i_div__DOT__load_en 
        = ((~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flush_ctrl_id)) 
           & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3078));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3351 = ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flu_valid_ex_id) 
                                                   & ((~ (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3057)) 
                                                      & (((IData)(__VdfgRegularize_h6e95ff9d_0_732) 
                                                          == 
                                                          (0x0000001fU 
                                                           & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__issue_q[10U] 
                                                              >> 0x00000015U))) 
                                                         & ((IData)(__VdfgRegularize_h6e95ff9d_0_734) 
                                                            == (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_71)))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3352 = ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flu_valid_ex_id) 
                                                   & ((~ (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3057)) 
                                                      & (((IData)(__VdfgRegularize_h6e95ff9d_0_732) 
                                                          == 
                                                          (0x0000001fU 
                                                           & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__issue_q[12U] 
                                                              >> 0x0000001aU))) 
                                                         & ((IData)(__VdfgRegularize_h6e95ff9d_0_734) 
                                                            == (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_48)))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3353 = ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flu_valid_ex_id) 
                                                   & ((~ (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3057)) 
                                                      & (((IData)(__VdfgRegularize_h6e95ff9d_0_732) 
                                                          == 
                                                          (0x0000001fU 
                                                           & ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__issue_q[13U] 
                                                               << 1U) 
                                                              | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__issue_q[12U] 
                                                                 >> 0x0000001fU)))) 
                                                         & ((IData)(__VdfgRegularize_h6e95ff9d_0_734) 
                                                            == (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_56)))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3180 = (3U 
                                                   & ((- (IData)(
                                                                 (1U 
                                                                  & (~ (IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__st_ready))))) 
                                                      | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__dtlb_hit)
                                                          ? 1U
                                                          : 2U)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1290 = ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__dtlb_hit) 
                                                   & (IData)(ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__st_ready));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__i_mult__DOT__i_div__DOT__add_tmp 
        = (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__i_mult__DOT__i_div__DOT__op_a_q 
           & (- (QData)((IData)((1U & (~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__i_mult__DOT__i_div__DOT__load_en)))))));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__i_mult__DOT__i_div__DOT__add_mux 
        = ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__i_mult__DOT__i_div__DOT__load_en)
            ? vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__i_mult__DOT__operand_a
            : vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__i_mult__DOT__i_div__DOT__op_b_q);
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__pop_st 
        = ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_853) 
           | ((0U == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__state_q))
               ? ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__st_valid_i) 
                  & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1290))
               : ((1U == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__state_q)) 
                  & ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1290) 
                     & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1291)))));
}
