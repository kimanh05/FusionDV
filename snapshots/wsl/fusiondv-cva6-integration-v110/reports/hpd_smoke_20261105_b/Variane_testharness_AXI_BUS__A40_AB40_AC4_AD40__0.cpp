// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40___act_comb__TOP__ariane_testharness__DOT__slave__BRA__1__KET____0(Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+          Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40___act_comb__TOP__ariane_testharness__DOT__slave__BRA__1__KET____0\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.w_ready = (1U & ((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1346)
                                ? (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT____Vcellout__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_err_slv__slv_resp_o[6U] 
                                   >> 0x0000000fU) : 
                               ((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1345)
                                 ? ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__slv_w_readies) 
                                    >> 1U) : ((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1344)
                                               ? ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__8__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__slv_w_readies) 
                                                  >> 1U)
                                               : ((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1343)
                                                   ? 
                                                  ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__slv_w_readies) 
                                                   >> 1U)
                                                   : 
                                                  ((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1342)
                                                    ? 
                                                   ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__slv_w_readies) 
                                                    >> 1U)
                                                    : 
                                                   ((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1341)
                                                     ? 
                                                    ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__slv_w_readies) 
                                                     >> 1U)
                                                     : 
                                                    ((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1340)
                                                      ? 
                                                     ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__slv_w_readies) 
                                                      >> 1U)
                                                      : 
                                                     ((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1339)
                                                       ? 
                                                      ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__3__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__slv_w_readies) 
                                                       >> 1U)
                                                       : 
                                                      ((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1338)
                                                        ? 
                                                       ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__2__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__slv_w_readies) 
                                                        >> 1U)
                                                        : 
                                                       ((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1337)
                                                         ? 
                                                        ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__slv_w_readies) 
                                                         >> 1U)
                                                         : 
                                                        (((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__slv_w_readies) 
                                                          >> 1U) 
                                                         & (IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1347)))))))))))));
}

void Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40___act_comb__TOP__ariane_testharness__DOT__slave__BRA__1__KET____1(Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+          Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40___act_comb__TOP__ariane_testharness__DOT__slave__BRA__1__KET____1\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ar_ready = ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__lock_ar_valid_q)
                           ? (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__ar_ready)
                           : ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__ar_ready) 
                              & (IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1133)));
    vlSelfRef.aw_ready = ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__lock_aw_valid_q)
                           ? (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__aw_ready)
                           : ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__aw_ready) 
                              & (IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_419)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_53 = (((IData)(1U) 
                                                  << 
                                                  (0x0000000fU 
                                                   & (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellinp__i_xbar__slv_ports_req_i[19U] 
                                                      >> 0x00000015U))) 
                                                 & (- (IData)((IData)(vlSelfRef.ar_ready))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2062 = ((IData)(vlSelfRef.aw_ready)
                                                    ? 1U
                                                    : (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_dm_axi_master__DOT__state_q));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2618 = ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_dm_axi_master__DOT__amo_q) 
                                                   & (- (IData)(
                                                                (1U 
                                                                 & (~ (IData)(vlSelfRef.aw_ready))))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2620 = ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_dm_axi_master__DOT__id_q) 
                                                   & (- (IData)(
                                                                (1U 
                                                                 & (~ (IData)(vlSelfRef.aw_ready))))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_501 = (((IData)(vlSelfRef.aw_ready) 
                                                   << 1U) 
                                                  | (IData)(vlSelfRef.w_ready));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_936 = (7U 
                                                  & (0x00a45178U 
                                                     >> 
                                                     ((IData)(3U) 
                                                      * 
                                                      ((4U 
                                                        & (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_53 
                                                           << 2U)) 
                                                       | ((2U 
                                                           & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_63 
                                                              << 1U)) 
                                                          | (1U 
                                                             & vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_62))))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_937 = (7U 
                                                  & (0x00a45178U 
                                                     >> 
                                                     ((IData)(3U) 
                                                      * 
                                                      ((4U 
                                                        & (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_53 
                                                           << 1U)) 
                                                       | ((2U 
                                                           & vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_63) 
                                                          | (1U 
                                                             & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_62 
                                                                >> 1U)))))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_938 = (7U 
                                                  & (0x00a45178U 
                                                     >> 
                                                     ((IData)(3U) 
                                                      * 
                                                      ((4U 
                                                        & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_53) 
                                                       | ((2U 
                                                           & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_63 
                                                              >> 1U)) 
                                                          | (1U 
                                                             & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_62 
                                                                >> 2U)))))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_939 = (7U 
                                                  & (0x00a45178U 
                                                     >> 
                                                     ((IData)(3U) 
                                                      * 
                                                      ((4U 
                                                        & (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_53 
                                                           >> 1U)) 
                                                       | ((2U 
                                                           & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_63 
                                                              >> 2U)) 
                                                          | (1U 
                                                             & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_62 
                                                                >> 3U)))))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_940 = (7U 
                                                  & (0x00a45178U 
                                                     >> 
                                                     ((IData)(3U) 
                                                      * 
                                                      ((4U 
                                                        & (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_53 
                                                           >> 2U)) 
                                                       | ((2U 
                                                           & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_63 
                                                              >> 3U)) 
                                                          | (1U 
                                                             & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_62 
                                                                >> 4U)))))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_941 = (7U 
                                                  & (0x00a45178U 
                                                     >> 
                                                     ((IData)(3U) 
                                                      * 
                                                      ((4U 
                                                        & (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_53 
                                                           >> 3U)) 
                                                       | ((2U 
                                                           & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_63 
                                                              >> 4U)) 
                                                          | (1U 
                                                             & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_62 
                                                                >> 5U)))))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_942 = (7U 
                                                  & (0x00a45178U 
                                                     >> 
                                                     ((IData)(3U) 
                                                      * 
                                                      ((4U 
                                                        & (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_53 
                                                           >> 4U)) 
                                                       | ((2U 
                                                           & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_63 
                                                              >> 5U)) 
                                                          | (1U 
                                                             & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_62 
                                                                >> 6U)))))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_943 = (7U 
                                                  & (0x00a45178U 
                                                     >> 
                                                     ((IData)(3U) 
                                                      * 
                                                      ((4U 
                                                        & (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_53 
                                                           >> 5U)) 
                                                       | ((2U 
                                                           & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_63 
                                                              >> 6U)) 
                                                          | (1U 
                                                             & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_62 
                                                                >> 7U)))))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_944 = (7U 
                                                  & (0x00a45178U 
                                                     >> 
                                                     ((IData)(3U) 
                                                      * 
                                                      ((4U 
                                                        & (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_53 
                                                           >> 6U)) 
                                                       | ((2U 
                                                           & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_63 
                                                              >> 7U)) 
                                                          | (1U 
                                                             & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_62 
                                                                >> 8U)))))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_945 = (7U 
                                                  & (0x00a45178U 
                                                     >> 
                                                     ((IData)(3U) 
                                                      * 
                                                      ((4U 
                                                        & (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_53 
                                                           >> 7U)) 
                                                       | ((2U 
                                                           & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_63 
                                                              >> 8U)) 
                                                          | (1U 
                                                             & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_62 
                                                                >> 9U)))))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_946 = (7U 
                                                  & (0x00a45178U 
                                                     >> 
                                                     ((IData)(3U) 
                                                      * 
                                                      ((4U 
                                                        & (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_53 
                                                           >> 8U)) 
                                                       | ((2U 
                                                           & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_63 
                                                              >> 9U)) 
                                                          | (1U 
                                                             & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_62 
                                                                >> 0x0000000aU)))))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_947 = (7U 
                                                  & (0x00a45178U 
                                                     >> 
                                                     ((IData)(3U) 
                                                      * 
                                                      ((4U 
                                                        & (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_53 
                                                           >> 9U)) 
                                                       | ((2U 
                                                           & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_63 
                                                              >> 0x0000000aU)) 
                                                          | (1U 
                                                             & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_62 
                                                                >> 0x0000000bU)))))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_948 = (7U 
                                                  & (0x00a45178U 
                                                     >> 
                                                     ((IData)(3U) 
                                                      * 
                                                      ((4U 
                                                        & (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_53 
                                                           >> 0x0000000aU)) 
                                                       | ((2U 
                                                           & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_63 
                                                              >> 0x0000000bU)) 
                                                          | (1U 
                                                             & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_62 
                                                                >> 0x0000000cU)))))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_949 = (7U 
                                                  & (0x00a45178U 
                                                     >> 
                                                     ((IData)(3U) 
                                                      * 
                                                      ((4U 
                                                        & (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_53 
                                                           >> 0x0000000bU)) 
                                                       | ((2U 
                                                           & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_63 
                                                              >> 0x0000000cU)) 
                                                          | (1U 
                                                             & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_62 
                                                                >> 0x0000000dU)))))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_950 = (7U 
                                                  & (0x00a45178U 
                                                     >> 
                                                     ((IData)(3U) 
                                                      * 
                                                      ((4U 
                                                        & (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_53 
                                                           >> 0x0000000cU)) 
                                                       | ((2U 
                                                           & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_63 
                                                              >> 0x0000000dU)) 
                                                          | (1U 
                                                             & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_62 
                                                                >> 0x0000000eU)))))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_951 = (7U 
                                                  & (0x00a45178U 
                                                     >> 
                                                     ((IData)(3U) 
                                                      * 
                                                      ((4U 
                                                        & (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_53 
                                                           >> 0x0000000dU)) 
                                                       | ((2U 
                                                           & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_63 
                                                              >> 0x0000000eU)) 
                                                          | (1U 
                                                             & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_62 
                                                                >> 0x0000000fU)))))));
}

void Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40___act_comb__TOP__ariane_testharness__DOT__slave__BRA__0__KET____0(Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+          Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40___act_comb__TOP__ariane_testharness__DOT__slave__BRA__0__KET____0\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    VlWide<30>/*939:0*/ __VdfgRegularize_h6e95ff9d_0_3443;
    VL_ZERO_W(940, __VdfgRegularize_h6e95ff9d_0_3443);
    VlWide<30>/*959:0*/ __Vtemp_7;
    // Body
    __VdfgRegularize_h6e95ff9d_0_3443[0U] = vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2141[0U];
    __VdfgRegularize_h6e95ff9d_0_3443[1U] = vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2141[1U];
    __VdfgRegularize_h6e95ff9d_0_3443[2U] = vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2141[2U];
    __VdfgRegularize_h6e95ff9d_0_3443[3U] = vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2141[3U];
    __VdfgRegularize_h6e95ff9d_0_3443[4U] = vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2141[4U];
    __VdfgRegularize_h6e95ff9d_0_3443[5U] = ((0xfffffff0U 
                                              & __VdfgRegularize_h6e95ff9d_0_3443[5U]) 
                                             | ((((~ (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_levels__BRA__3__KET____DOT__gen_level__BRA__0__KET____DOT__sel)) 
                                                  & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gnt_nodes__BRA__7__KET__)) 
                                                 << 3U) 
                                                | vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2141[5U]));
    __VdfgRegularize_h6e95ff9d_0_3443[5U] = ((0x0000000fU 
                                              & __VdfgRegularize_h6e95ff9d_0_3443[5U]) 
                                             | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1026[0U] 
                                                << 4U));
    __VdfgRegularize_h6e95ff9d_0_3443[6U] = ((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1026[0U] 
                                              >> 0x0000001cU) 
                                             | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1026[1U] 
                                                << 4U));
    __VdfgRegularize_h6e95ff9d_0_3443[7U] = ((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1026[1U] 
                                              >> 0x0000001cU) 
                                             | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1026[2U] 
                                                << 4U));
    __VdfgRegularize_h6e95ff9d_0_3443[8U] = ((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1026[2U] 
                                              >> 0x0000001cU) 
                                             | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1026[3U] 
                                                << 4U));
    __VdfgRegularize_h6e95ff9d_0_3443[9U] = ((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1026[3U] 
                                              >> 0x0000001cU) 
                                             | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1026[4U] 
                                                << 4U));
    __VdfgRegularize_h6e95ff9d_0_3443[10U] = ((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1026[4U] 
                                               >> 0x0000001cU) 
                                              | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1026[5U] 
                                                 << 4U));
    __VdfgRegularize_h6e95ff9d_0_3443[11U] = ((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1026[5U] 
                                               >> 0x0000001cU) 
                                              | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1026[6U] 
                                                 << 4U));
    __VdfgRegularize_h6e95ff9d_0_3443[12U] = ((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1026[6U] 
                                               >> 0x0000001cU) 
                                              | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1026[7U] 
                                                 << 4U));
    __VdfgRegularize_h6e95ff9d_0_3443[13U] = ((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1026[7U] 
                                               >> 0x0000001cU) 
                                              | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1026[8U] 
                                                 << 4U));
    __VdfgRegularize_h6e95ff9d_0_3443[14U] = ((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1026[8U] 
                                               >> 0x0000001cU) 
                                              | ((vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1116[0U] 
                                                  << 0x00000017U) 
                                                 | ((((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_levels__BRA__3__KET____DOT__gen_level__BRA__0__KET____DOT__sel) 
                                                      & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gnt_nodes__BRA__7__KET__)) 
                                                     << 0x00000016U) 
                                                    | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1026[9U] 
                                                       << 4U))));
    __VdfgRegularize_h6e95ff9d_0_3443[15U] = (((0x0000000fU 
                                                & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1116[0U] 
                                                   >> 9U)) 
                                               | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1026[9U] 
                                                  >> 0x0000001cU)) 
                                              | ((0x007ffff0U 
                                                  & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1116[0U] 
                                                     >> 9U)) 
                                                 | (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1116[1U] 
                                                    << 0x00000017U)));
    __VdfgRegularize_h6e95ff9d_0_3443[16U] = ((0x0000000fU 
                                               & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1116[1U] 
                                                  >> 9U)) 
                                              | ((0x007ffff0U 
                                                  & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1116[1U] 
                                                     >> 9U)) 
                                                 | (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1116[2U] 
                                                    << 0x00000017U)));
    __VdfgRegularize_h6e95ff9d_0_3443[17U] = ((0x0000000fU 
                                               & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1116[2U] 
                                                  >> 9U)) 
                                              | ((0x007ffff0U 
                                                  & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1116[2U] 
                                                     >> 9U)) 
                                                 | (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1116[3U] 
                                                    << 0x00000017U)));
    __VdfgRegularize_h6e95ff9d_0_3443[18U] = ((0x0000000fU 
                                               & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1116[3U] 
                                                  >> 9U)) 
                                              | ((0x007ffff0U 
                                                  & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1116[3U] 
                                                     >> 9U)) 
                                                 | (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1116[4U] 
                                                    << 0x00000017U)));
    __VdfgRegularize_h6e95ff9d_0_3443[19U] = ((0xfe000000U 
                                               & __VdfgRegularize_h6e95ff9d_0_3443[19U]) 
                                              | ((0x0000000fU 
                                                  & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1116[4U] 
                                                     >> 9U)) 
                                                 | ((0x007ffff0U 
                                                     & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1116[4U] 
                                                        >> 9U)) 
                                                    | (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1116[5U] 
                                                       << 0x00000017U))));
    __VdfgRegularize_h6e95ff9d_0_3443[19U] = ((0x01ffffffU 
                                               & __VdfgRegularize_h6e95ff9d_0_3443[19U]) 
                                              | ((vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3442[0U] 
                                                  << 0x0000001aU) 
                                                 | (((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_levels__BRA__3__KET____DOT__gen_level__BRA__0__KET____DOT__sel) 
                                                     & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gnt_nodes__BRA__7__KET__)) 
                                                    << 0x00000019U)));
    __VdfgRegularize_h6e95ff9d_0_3443[20U] = (((0x01ffffffU 
                                                & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3442[0U] 
                                                   >> 6U)) 
                                               | (((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_levels__BRA__3__KET____DOT__gen_level__BRA__0__KET____DOT__sel) 
                                                   & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gnt_nodes__BRA__7__KET__)) 
                                                  >> 7U)) 
                                              | ((0x02000000U 
                                                  & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3442[0U] 
                                                     >> 6U)) 
                                                 | (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3442[1U] 
                                                    << 0x0000001aU)));
    __VdfgRegularize_h6e95ff9d_0_3443[21U] = ((0x01ffffffU 
                                               & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3442[1U] 
                                                  >> 6U)) 
                                              | ((0x02000000U 
                                                  & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3442[1U] 
                                                     >> 6U)) 
                                                 | (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3442[2U] 
                                                    << 0x0000001aU)));
    __VdfgRegularize_h6e95ff9d_0_3443[22U] = ((0x01ffffffU 
                                               & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3442[2U] 
                                                  >> 6U)) 
                                              | ((0x02000000U 
                                                  & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3442[2U] 
                                                     >> 6U)) 
                                                 | (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3442[3U] 
                                                    << 0x0000001aU)));
    __VdfgRegularize_h6e95ff9d_0_3443[23U] = ((0x01ffffffU 
                                               & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3442[3U] 
                                                  >> 6U)) 
                                              | ((0x02000000U 
                                                  & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3442[3U] 
                                                     >> 6U)) 
                                                 | (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3442[4U] 
                                                    << 0x0000001aU)));
    __VdfgRegularize_h6e95ff9d_0_3443[24U] = ((0x01ffffffU 
                                               & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3442[4U] 
                                                  >> 6U)) 
                                              | ((0x02000000U 
                                                  & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3442[4U] 
                                                     >> 6U)) 
                                                 | (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3442[5U] 
                                                    << 0x0000001aU)));
    __VdfgRegularize_h6e95ff9d_0_3443[25U] = ((0x01ffffffU 
                                               & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3442[5U] 
                                                  >> 6U)) 
                                              | ((0x02000000U 
                                                  & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3442[5U] 
                                                     >> 6U)) 
                                                 | (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3442[6U] 
                                                    << 0x0000001aU)));
    __VdfgRegularize_h6e95ff9d_0_3443[26U] = ((0x01ffffffU 
                                               & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3442[6U] 
                                                  >> 6U)) 
                                              | ((0x02000000U 
                                                  & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3442[6U] 
                                                     >> 6U)) 
                                                 | (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3442[7U] 
                                                    << 0x0000001aU)));
    __VdfgRegularize_h6e95ff9d_0_3443[27U] = ((0x01ffffffU 
                                               & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3442[7U] 
                                                  >> 6U)) 
                                              | ((0x02000000U 
                                                  & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3442[7U] 
                                                     >> 6U)) 
                                                 | (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3442[8U] 
                                                    << 0x0000001aU)));
    __VdfgRegularize_h6e95ff9d_0_3443[28U] = ((0x01ffffffU 
                                               & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3442[8U] 
                                                  >> 6U)) 
                                              | ((0x02000000U 
                                                  & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3442[8U] 
                                                     >> 6U)) 
                                                 | (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3442[9U] 
                                                    << 0x0000001aU)));
    __VdfgRegularize_h6e95ff9d_0_3443[29U] = (0x00000fffU 
                                              & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_3442[9U] 
                                                 >> 6U));
    if (vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__2__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_ar_valids_i) {
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[0U] 
            = ((__VdfgRegularize_h6e95ff9d_0_3443[1U] 
                << 0x0000001fU) | (__VdfgRegularize_h6e95ff9d_0_3443[0U] 
                                   >> 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[1U] 
            = ((__VdfgRegularize_h6e95ff9d_0_3443[2U] 
                << 0x0000001fU) | (__VdfgRegularize_h6e95ff9d_0_3443[1U] 
                                   >> 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[2U] 
            = ((__VdfgRegularize_h6e95ff9d_0_3443[3U] 
                << 0x0000001fU) | (__VdfgRegularize_h6e95ff9d_0_3443[2U] 
                                   >> 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[3U] 
            = ((__VdfgRegularize_h6e95ff9d_0_3443[4U] 
                << 0x0000001fU) | (__VdfgRegularize_h6e95ff9d_0_3443[3U] 
                                   >> 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[4U] 
            = ((__VdfgRegularize_h6e95ff9d_0_3443[5U] 
                << 0x0000001fU) | (__VdfgRegularize_h6e95ff9d_0_3443[4U] 
                                   >> 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[5U] 
            = ((__VdfgRegularize_h6e95ff9d_0_3443[6U] 
                << 0x0000001fU) | (__VdfgRegularize_h6e95ff9d_0_3443[5U] 
                                   >> 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[6U] 
            = ((__VdfgRegularize_h6e95ff9d_0_3443[7U] 
                << 0x0000001fU) | (__VdfgRegularize_h6e95ff9d_0_3443[6U] 
                                   >> 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[7U] 
            = ((__VdfgRegularize_h6e95ff9d_0_3443[8U] 
                << 0x0000001fU) | (__VdfgRegularize_h6e95ff9d_0_3443[7U] 
                                   >> 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[8U] 
            = ((__VdfgRegularize_h6e95ff9d_0_3443[9U] 
                << 0x0000001fU) | (__VdfgRegularize_h6e95ff9d_0_3443[8U] 
                                   >> 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[9U] 
            = ((__VdfgRegularize_h6e95ff9d_0_3443[10U] 
                << 0x0000001fU) | (__VdfgRegularize_h6e95ff9d_0_3443[9U] 
                                   >> 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[10U] 
            = ((__VdfgRegularize_h6e95ff9d_0_3443[11U] 
                << 0x0000001fU) | (__VdfgRegularize_h6e95ff9d_0_3443[10U] 
                                   >> 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[11U] 
            = ((__VdfgRegularize_h6e95ff9d_0_3443[12U] 
                << 0x0000001fU) | (__VdfgRegularize_h6e95ff9d_0_3443[11U] 
                                   >> 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[12U] 
            = ((__VdfgRegularize_h6e95ff9d_0_3443[13U] 
                << 0x0000001fU) | (__VdfgRegularize_h6e95ff9d_0_3443[12U] 
                                   >> 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[13U] 
            = ((__VdfgRegularize_h6e95ff9d_0_3443[14U] 
                << 0x0000001fU) | (__VdfgRegularize_h6e95ff9d_0_3443[13U] 
                                   >> 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[14U] 
            = ((__VdfgRegularize_h6e95ff9d_0_3443[15U] 
                << 0x0000001fU) | (__VdfgRegularize_h6e95ff9d_0_3443[14U] 
                                   >> 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[15U] 
            = ((__VdfgRegularize_h6e95ff9d_0_3443[16U] 
                << 0x0000001fU) | (__VdfgRegularize_h6e95ff9d_0_3443[15U] 
                                   >> 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[16U] 
            = ((__VdfgRegularize_h6e95ff9d_0_3443[17U] 
                << 0x0000001fU) | (__VdfgRegularize_h6e95ff9d_0_3443[16U] 
                                   >> 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[17U] 
            = ((__VdfgRegularize_h6e95ff9d_0_3443[18U] 
                << 0x0000001fU) | (__VdfgRegularize_h6e95ff9d_0_3443[17U] 
                                   >> 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[18U] 
            = ((__VdfgRegularize_h6e95ff9d_0_3443[19U] 
                << 0x0000001fU) | (__VdfgRegularize_h6e95ff9d_0_3443[18U] 
                                   >> 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[19U] 
            = ((__VdfgRegularize_h6e95ff9d_0_3443[20U] 
                << 0x0000001fU) | (__VdfgRegularize_h6e95ff9d_0_3443[19U] 
                                   >> 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[20U] 
            = ((__VdfgRegularize_h6e95ff9d_0_3443[21U] 
                << 0x0000001fU) | (__VdfgRegularize_h6e95ff9d_0_3443[20U] 
                                   >> 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[21U] 
            = ((__VdfgRegularize_h6e95ff9d_0_3443[22U] 
                << 0x0000001fU) | (__VdfgRegularize_h6e95ff9d_0_3443[21U] 
                                   >> 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[22U] 
            = ((__VdfgRegularize_h6e95ff9d_0_3443[23U] 
                << 0x0000001fU) | (__VdfgRegularize_h6e95ff9d_0_3443[22U] 
                                   >> 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[23U] 
            = ((__VdfgRegularize_h6e95ff9d_0_3443[24U] 
                << 0x0000001fU) | (__VdfgRegularize_h6e95ff9d_0_3443[23U] 
                                   >> 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[24U] 
            = ((__VdfgRegularize_h6e95ff9d_0_3443[25U] 
                << 0x0000001fU) | (__VdfgRegularize_h6e95ff9d_0_3443[24U] 
                                   >> 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[25U] 
            = ((__VdfgRegularize_h6e95ff9d_0_3443[26U] 
                << 0x0000001fU) | (__VdfgRegularize_h6e95ff9d_0_3443[25U] 
                                   >> 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[26U] 
            = ((__VdfgRegularize_h6e95ff9d_0_3443[27U] 
                << 0x0000001fU) | (__VdfgRegularize_h6e95ff9d_0_3443[26U] 
                                   >> 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[27U] 
            = ((__VdfgRegularize_h6e95ff9d_0_3443[28U] 
                << 0x0000001fU) | (__VdfgRegularize_h6e95ff9d_0_3443[27U] 
                                   >> 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[28U] 
            = ((__VdfgRegularize_h6e95ff9d_0_3443[29U] 
                << 0x0000001fU) | (__VdfgRegularize_h6e95ff9d_0_3443[28U] 
                                   >> 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[29U] 
            = (0x00001000U | (0x000007ffU & (__VdfgRegularize_h6e95ff9d_0_3443[29U] 
                                             >> 1U)));
    } else {
        VL_SHIFTR_WWI(940,940,32, __Vtemp_7, __VdfgRegularize_h6e95ff9d_0_3443, 1U);
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[0U] 
            = __Vtemp_7[0U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[1U] 
            = __Vtemp_7[1U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[2U] 
            = __Vtemp_7[2U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[3U] 
            = __Vtemp_7[3U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[4U] 
            = __Vtemp_7[4U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[5U] 
            = __Vtemp_7[5U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[6U] 
            = __Vtemp_7[6U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[7U] 
            = __Vtemp_7[7U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[8U] 
            = __Vtemp_7[8U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[9U] 
            = __Vtemp_7[9U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[10U] 
            = __Vtemp_7[10U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[11U] 
            = __Vtemp_7[11U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[12U] 
            = __Vtemp_7[12U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[13U] 
            = __Vtemp_7[13U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[14U] 
            = __Vtemp_7[14U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[15U] 
            = __Vtemp_7[15U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[16U] 
            = __Vtemp_7[16U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[17U] 
            = __Vtemp_7[17U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[18U] 
            = __Vtemp_7[18U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[19U] 
            = __Vtemp_7[19U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[20U] 
            = __Vtemp_7[20U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[21U] 
            = __Vtemp_7[21U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[22U] 
            = __Vtemp_7[22U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[23U] 
            = __Vtemp_7[23U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[24U] 
            = __Vtemp_7[24U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[25U] 
            = __Vtemp_7[25U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[26U] 
            = __Vtemp_7[26U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[27U] 
            = __Vtemp_7[27U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[28U] 
            = __Vtemp_7[28U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1365[29U] 
            = __Vtemp_7[29U];
    }
}

void Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40___nba_comb__TOP__ariane_testharness__DOT__slave__BRA__0__KET____0(Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+          Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40___nba_comb__TOP__ariane_testharness__DOT__slave__BRA__0__KET____0\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2574 = (
                                                   (0x0000000040001000ULL 
                                                    > 
                                                    (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[2U])) 
                                                      << 0x0000002aU) 
                                                     | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[1U])) 
                                                         << 0x0000000aU) 
                                                        | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[0U])) 
                                                           >> 0x00000016U)))) 
                                                   & (0x0000000040000000ULL 
                                                      <= 
                                                      (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[2U])) 
                                                        << 0x0000002aU) 
                                                       | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[1U])) 
                                                           << 0x0000000aU) 
                                                          | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[0U])) 
                                                             >> 0x00000016U)))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2575 = (
                                                   (0x0000000040001000ULL 
                                                    > 
                                                    (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[2U])) 
                                                      << 0x0000002aU) 
                                                     | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[1U])) 
                                                         << 0x0000000aU) 
                                                        | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[0U])) 
                                                           >> 0x00000016U)))) 
                                                   & (0x0000000040000000ULL 
                                                      <= 
                                                      (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[2U])) 
                                                        << 0x0000002aU) 
                                                       | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[1U])) 
                                                           << 0x0000000aU) 
                                                          | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[0U])) 
                                                             >> 0x00000016U)))));
}

void Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40___nba_comb__TOP__ariane_testharness__DOT__slave__BRA__0__KET____1(Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+          Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40___nba_comb__TOP__ariane_testharness__DOT__slave__BRA__0__KET____1\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2611[0U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_write__axi_aw_o[0U] 
            << 1U) | (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_aw_valids_i));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2611[1U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_write__axi_aw_o[0U] 
            >> 0x0000001fU) | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_write__axi_aw_o[1U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2611[2U] 
        = ((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_write__axi_aw_o[1U] 
            >> 0x0000001fU) | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_write__axi_aw_o[2U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2611[3U] 
        = (((IData)((((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[2U])) 
                      << 0x0000002aU) | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[1U])) 
                                          << 0x0000000aU) 
                                         | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[0U])) 
                                            >> 0x00000016U)))) 
            << 4U) | ((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_write__axi_aw_o[2U] 
                       >> 0x0000001fU) | (0x0000000eU 
                                          & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_write__axi_aw_o[3U] 
                                             << 1U))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2611[4U] 
        = (((IData)((((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[2U])) 
                      << 0x0000002aU) | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[1U])) 
                                          << 0x0000000aU) 
                                         | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[0U])) 
                                            >> 0x00000016U)))) 
            >> 0x0000001cU) | ((IData)(((((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[2U])) 
                                          << 0x0000002aU) 
                                         | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[1U])) 
                                             << 0x0000000aU) 
                                            | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[0U])) 
                                               >> 0x00000016U))) 
                                        >> 0x00000020U)) 
                               << 4U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2611[5U] 
        = ((0x000000f0U & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2611[5U]) 
           | (0x000000ffU & ((IData)(((((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[2U])) 
                                        << 0x0000002aU) 
                                       | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[1U])) 
                                           << 0x0000000aU) 
                                          | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[0U])) 
                                             >> 0x00000016U))) 
                                      >> 0x00000020U)) 
                             >> 0x0000001cU)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2611[5U] 
        = ((0x0000000fU & vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2611[5U]) 
           | (0x000000f0U & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[0U] 
                             >> 3U)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1026[0U] 
        = vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2610[0U];
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1026[1U] 
        = vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2610[1U];
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1026[2U] 
        = (((IData)((((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_data_arb[2U])) 
                      << 0x00000037U) | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_data_arb[1U])) 
                                          << 0x00000017U) 
                                         | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_data_arb[0U])) 
                                            >> 9U)))) 
            << 0x0000000aU) | vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_2610[2U]);
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1026[3U] 
        = (((IData)((((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_data_arb[2U])) 
                      << 0x00000037U) | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_data_arb[1U])) 
                                          << 0x00000017U) 
                                         | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_data_arb[0U])) 
                                            >> 9U)))) 
            >> 0x00000016U) | ((IData)(((((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_data_arb[2U])) 
                                          << 0x00000037U) 
                                         | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_data_arb[1U])) 
                                             << 0x00000017U) 
                                            | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_data_arb[0U])) 
                                               >> 9U))) 
                                        >> 0x00000020U)) 
                               << 0x0000000aU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1026[4U] 
        = ((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2611[0U] 
            << 0x0000000aU) | ((IData)(((((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_data_arb[2U])) 
                                          << 0x00000037U) 
                                         | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_data_arb[1U])) 
                                             << 0x00000017U) 
                                            | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_data_arb[0U])) 
                                               >> 9U))) 
                                        >> 0x00000020U)) 
                               >> 0x00000016U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1026[5U] 
        = ((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2611[0U] 
            >> 0x00000016U) | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2611[1U] 
                               << 0x0000000aU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1026[6U] 
        = ((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2611[1U] 
            >> 0x00000016U) | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2611[2U] 
                               << 0x0000000aU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1026[7U] 
        = ((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2611[2U] 
            >> 0x00000016U) | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2611[3U] 
                               << 0x0000000aU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1026[8U] 
        = ((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2611[3U] 
            >> 0x00000016U) | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2611[4U] 
                               << 0x0000000aU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1026[9U] 
        = ((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2611[4U] 
            >> 0x00000016U) | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2611[5U] 
                               << 0x0000000aU));
}
