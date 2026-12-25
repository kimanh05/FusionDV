// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness___024root___nba_comb__TOP__33(Variane_testharness___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Variane_testharness___024root___nba_comb__TOP__33\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*1:0*/ __VdfgRegularize_h6e95ff9d_0_3060;
    __VdfgRegularize_h6e95ff9d_0_3060 = 0;
    // Body
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__icache_miss_valid 
        = (IData)((((2U == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__state_q)) 
                    & (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_247[9U] 
                       >> 3U)) & (~ ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_157) 
                                     | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__i_frontend__DOT____Vcellinp__i_instr_realign__flush_i) 
                                        | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__inv_q) 
                                           | (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_634)))))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_633 = (1U 
                                                  & ((((3U 
                                                        != (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__state_q)) 
                                                       | (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__paddr_is_nc)) 
                                                      | (~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__genblk1__DOT__i_icache_refill_meta_fifo__DOT__gen_sync_buffer__DOT__i_sync_buffer__DOT__valid_q))) 
                                                     | (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_478)));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__cache_wren 
        = (IData)(((((3U == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__state_q)) 
                     & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__genblk1__DOT__i_icache_refill_meta_fifo__DOT__gen_sync_buffer__DOT__i_sync_buffer__DOT__valid_q)) 
                    & (~ (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_478))) 
                   & (~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__paddr_is_nc))));
    __VdfgRegularize_h6e95ff9d_0_3060 = (((2U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__state_q))
                                           ? ((1U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__state_q))
                                               ? ((~ (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_478)) 
                                                  & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__genblk1__DOT__i_icache_refill_meta_fifo__DOT__gen_sync_buffer__DOT__i_sync_buffer__DOT__valid_q))
                                               : ((- (IData)(
                                                             (1U 
                                                              & (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_247[9U] 
                                                                 >> 3U)))) 
                                                  & ((- (IData)(
                                                                (1U 
                                                                 & (~ (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_157))))) 
                                                     & (((2U 
                                                          & ((~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__genblk1__DOT__i_icache_refill_meta_fifo__DOT__gen_sync_buffer__DOT__i_sync_buffer__DOT__valid_q)) 
                                                             << 1U)) 
                                                         | (1U 
                                                            & (~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__i_frontend__DOT____Vcellinp__i_instr_realign__flush_i)))) 
                                                        & (- (IData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_634)))))))
                                           : ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3006) 
                                              << 1U)) 
                                         & (- (IData)(
                                                      (1U 
                                                       & (~ 
                                                          ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__state_q) 
                                                           >> 2U))))));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__i_icache_miss_req_fifo__DOT__gen_sync_buffer__DOT__i_sync_buffer__DOT__buf_we 
        = ((~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__i_icache_miss_req_fifo__DOT__gen_sync_buffer__DOT__i_sync_buffer__DOT__valid_q)) 
           & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__icache_miss_valid));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__icache_miss_cache_perf 
        = ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__icache_miss_valid) 
           & ((~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__i_icache_miss_req_fifo__DOT__gen_sync_buffer__DOT__i_sync_buffer__DOT__valid_q)) 
              & (~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__paddr_is_nc))));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__vld_we 
        = ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__cache_wren) 
           | (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__flush_en));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__gen_sram__BRA__0__KET____DOT__tag_sram__DOT____Vcellinp__i_tc_sram__wdata_i 
        = (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__cache_wren)) 
            << 0x0000002cU) | vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__cl_tag_q);
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__cl_req 
        = (0x0000000fU & ((- (IData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__cache_rden))) 
                          | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__repl_way_oh_q) 
                             & (- (IData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__cache_wren))))));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__icache_dreq_cache_if[0U] 
        = vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1326[0U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__icache_dreq_cache_if[1U] 
        = vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1326[1U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__icache_dreq_cache_if[2U] 
        = vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1326[2U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__icache_dreq_cache_if[3U] 
        = vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1326[3U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__icache_dreq_cache_if[4U] 
        = vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1326[4U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__icache_dreq_cache_if[5U] 
        = vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1326[5U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__icache_dreq_cache_if[6U] 
        = vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1326[6U];
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__icache_dreq_cache_if[7U] 
        = (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__vaddr_q) 
            << 0x0000000bU) | vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1326[7U]);
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__icache_dreq_cache_if[8U] 
        = (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__vaddr_q) 
            >> 0x00000015U) | ((IData)((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__vaddr_q 
                                        >> 0x00000020U)) 
                               << 0x0000000bU));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__icache_dreq_cache_if[9U] 
        = (((IData)((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__vaddr_q 
                     >> 0x00000020U)) >> 0x00000015U) 
           | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1824[0U] 
              << 0x0000000bU));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__icache_dreq_cache_if[10U] 
        = ((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1824[0U] 
            >> 0x00000015U) | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1824[1U] 
                               << 0x0000000bU));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__icache_dreq_cache_if[11U] 
        = ((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1824[1U] 
            >> 0x00000015U) | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1824[2U] 
                               << 0x0000000bU));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__icache_dreq_cache_if[12U] 
        = (((IData)(__VdfgRegularize_h6e95ff9d_0_3060) 
            << 0x0000000bU) | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1824[2U] 
                               >> 0x00000015U));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__i_frontend__DOT__if_ready 
        = ((~ (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1231)) 
           & ((IData)(__VdfgRegularize_h6e95ff9d_0_3060) 
              >> 1U));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__vaddr_d 
        = ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__i_frontend__DOT__if_ready)
            ? vlSelfRef.__VdfgRegularize_h6e95ff9d_0_320
            : vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__vaddr_q);
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__vld_addr 
        = (0x000000ffU & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__flush_en)
                           ? (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__flush_cnt_q)
                           : (IData)((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_cva6_icache__DOT__vaddr_d 
                                      >> 4U))));
}

extern const VlWide<9>/*287:0*/ Variane_testharness__ConstPool__CONST_hd68bf934_0;
extern const VlWide<9>/*287:0*/ Variane_testharness__ConstPool__CONST_h3a96697c_0;
extern const VlWide<16>/*511:0*/ Variane_testharness__ConstPool__CONST_he4d585af_0;

void Variane_testharness___024root___nba_comb__TOP__34(Variane_testharness___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Variane_testharness___024root___nba_comb__TOP__34\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    IData/*31:0*/ ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__resp_queue_data;
    ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__resp_queue_data = 0;
    IData/*31:0*/ ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmstatus;
    ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmstatus = 0;
    IData/*31:0*/ ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__abstractcs;
    ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__abstractcs = 0;
    IData/*31:0*/ ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs;
    ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs = 0;
    IData/*31:0*/ ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__a_abstractcs;
    ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__a_abstractcs = 0;
    QData/*63:0*/ ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__data_bits;
    ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__data_bits = 0;
    QData/*63:0*/ ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rdata;
    ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rdata = 0;
    VlWide<16>/*511:0*/ __Vtemp_1;
    VlWide<9>/*287:0*/ __Vtemp_3;
    VlWide<4>/*127:0*/ __Vtemp_4;
    VlWide<4>/*127:0*/ __Vtemp_10;
    CData/*31:0*/ __VExpandSel_Lsb_1;
    SData/*31:0*/ __VExpandSel_Lsb_2;
    // Body
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__halted_d_aligned 
        = vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__halted_q;
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__resuming_d_aligned 
        = vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__resuming_q;
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rdata_d 
        = vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rdata_q;
    ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__data_bits 
        = vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__data_q;
    ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rdata = 0ULL;
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__data_valid = 0U;
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__exception = 0U;
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__halted_aligned = 0U;
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__going = 0U;
    if (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__clear_resumeack) {
        vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__resuming_d_aligned 
            = ((~ ((IData)(1U) << (1U & (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmcontrol_q 
                                         >> 0x00000010U)))) 
               & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__resuming_d_aligned));
    }
    if (vlSelfRef.ariane_testharness__DOT__dm_slave_req) {
        if ((1U & ((0U == (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_axi2mem__DOT__state_q))
                    ? ((~ (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[132U] 
                           >> 0x00000019U)) & (IData)(vlSymsp->TOP__ariane_testharness__DOT__master__BRA__9__KET__.__VdfgRegularize_h6e95ff9d_0_2630))
                    : ((4U == (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_axi2mem__DOT__state_q))
                        ? (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[137U] 
                           >> 0x0000001dU) : ((1U != (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_axi2mem__DOT__state_q)) 
                                              & (IData)(vlSymsp->TOP__ariane_testharness__DOT__master__BRA__9__KET__.__VdfgRegularize_h6e95ff9d_0_1138)))))) {
            if ((0x0100U == (0x00000fffU & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr)))) {
                vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__halted_aligned 
                    = ((IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__halted_aligned) 
                       | (3U & ((IData)(1U) << (1U 
                                                & (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[140U] 
                                                   >> 7U)))));
                vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__halted_d_aligned 
                    = ((IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__halted_d_aligned) 
                       | (3U & ((IData)(1U) << (1U 
                                                & (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[140U] 
                                                   >> 7U)))));
            } else if ((0x0104U == (0x00000fffU & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr)))) {
                vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__going = 1U;
            } else if ((0x0108U == (0x00000fffU & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr)))) {
                vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__halted_d_aligned 
                    = ((~ ((IData)(1U) << (1U & (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[140U] 
                                                 >> 7U)))) 
                       & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__halted_d_aligned));
                vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__resuming_d_aligned 
                    = ((IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__resuming_d_aligned) 
                       | (3U & ((IData)(1U) << (1U 
                                                & (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[140U] 
                                                   >> 7U)))));
            } else if ((0x010cU == (0x00000fffU & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr)))) {
                vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__exception = 1U;
            } else if (((0x0380U <= (0x00000fffU & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr))) 
                        && (0x0387U >= (0x00000fffU 
                                        & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr))))) {
                vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__data_valid = 1U;
                if ((vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[139U] 
                     >> 0x0000001fU)) {
                    ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__data_bits 
                        = ((0xffffffffffffff00ULL & ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__data_bits) 
                           | (IData)((IData)((0x000000ffU 
                                              & (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[140U] 
                                                 >> 7U)))));
                }
                if ((1U & vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[140U])) {
                    ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__data_bits 
                        = ((0xffffffffffff00ffULL & ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__data_bits) 
                           | ((QData)((IData)((0x000000ffU 
                                               & (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[140U] 
                                                  >> 0x0000000fU)))) 
                              << 8U));
                }
                if ((2U & vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[140U])) {
                    ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__data_bits 
                        = ((0xffffffffff00ffffULL & ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__data_bits) 
                           | ((QData)((IData)((0x000000ffU 
                                               & (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[140U] 
                                                  >> 0x00000017U)))) 
                              << 0x00000010U));
                }
                if ((4U & vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[140U])) {
                    ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__data_bits 
                        = ((0xffffffff00ffffffULL & ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__data_bits) 
                           | ((QData)((IData)((0x000000ffU 
                                               & ((vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[141U] 
                                                   << 1U) 
                                                  | (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[140U] 
                                                     >> 0x0000001fU))))) 
                              << 0x00000018U));
                }
                if ((8U & vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[140U])) {
                    ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__data_bits 
                        = ((0xffffff00ffffffffULL & ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__data_bits) 
                           | ((QData)((IData)((0x000000ffU 
                                               & (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[141U] 
                                                  >> 7U)))) 
                              << 0x00000020U));
                }
                if ((0x00000010U & vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[140U])) {
                    ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__data_bits 
                        = ((0xffff00ffffffffffULL & ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__data_bits) 
                           | ((QData)((IData)((0x000000ffU 
                                               & (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[141U] 
                                                  >> 0x0000000fU)))) 
                              << 0x00000028U));
                }
                if ((0x00000020U & vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[140U])) {
                    ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__data_bits 
                        = ((0xff00ffffffffffffULL & ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__data_bits) 
                           | ((QData)((IData)((0x000000ffU 
                                               & (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[141U] 
                                                  >> 0x00000017U)))) 
                              << 0x00000030U));
                }
                if ((0x00000040U & vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[140U])) {
                    ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__data_bits 
                        = ((0x00ffffffffffffffULL & ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__data_bits) 
                           | ((QData)((IData)((0x000000ffU 
                                               & ((vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[142U] 
                                                   << 1U) 
                                                  | (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[141U] 
                                                     >> 0x0000001fU))))) 
                              << 0x00000038U));
                }
            }
            if ((1U & (~ VL_ONEHOT_I((((((0x0380U <= 
                                          (0x00000fffU 
                                           & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr))) 
                                         & (0x0387U 
                                            >= (0x00000fffU 
                                                & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr)))) 
                                        << 4U) | ((
                                                   (0x010cU 
                                                    == 
                                                    (0x00000fffU 
                                                     & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr))) 
                                                   << 3U) 
                                                  | ((0x0108U 
                                                      == 
                                                      (0x00000fffU 
                                                       & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr))) 
                                                     << 2U))) 
                                      | (((0x0104U 
                                           == (0x00000fffU 
                                               & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr))) 
                                          << 1U) | 
                                         (0x0100U == 
                                          (0x00000fffU 
                                           & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr))))))))) {
                if ((0U != (((((0x0380U <= (0x00000fffU 
                                            & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr))) 
                               & (0x0387U >= (0x00000fffU 
                                              & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr)))) 
                              << 4U) | (((0x010cU == 
                                          (0x00000fffU 
                                           & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr))) 
                                         << 3U) | (
                                                   (0x0108U 
                                                    == 
                                                    (0x00000fffU 
                                                     & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr))) 
                                                   << 2U))) 
                            | (((0x0104U == (0x00000fffU 
                                             & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr))) 
                                << 1U) | (0x0100U == 
                                          (0x00000fffU 
                                           & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr))))))) {
                    if (VL_UNLIKELY((vlSymsp->_vm_contextp__->assertOn()))) {
                        VL_WRITEF_NX("[%0t] %%Error: dm_mem.sv:242: Assertion failed in %m: unique case, but multiple matches found for '12'h%X'\n",4, 'M',vlSymsp->name(),"ariane_testharness.i_dm_top.i_dm_mem.p_rw_logic", 'T',-12
                                     , '#',64,VL_TIME_UNITED_Q(1)
                                     , '#',12,(0x00000fffU 
                                               & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr)));
                        VL_STOP_MT("/home/kiman/riscv-tools/cva6-pulp-v1.0.0/corev_apu/riscv-dbg/src/dm_mem.sv", 242, "");
                    }
                }
            }
        } else {
            if ((0x0300U == (0x00000fffU & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr)))) {
                if ((1U & ((IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__resumereq) 
                           >> (1U & (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT____Vcellout__i_xbar__mst_ports_req_o[140U] 
                                     >> 7U))))) {
                    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rdata_d = 0x000000005040006fULL;
                }
                if ((0U != (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__state_q))) {
                    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rdata_d 
                        = ((IData)((0x00040000U == 
                                    (0xff060000U & vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__command_q)))
                            ? 0x000000000600006fULL
                            : 0x000000000380006fULL);
                }
            } else if (((0x0380U <= (0x00000fffU & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr))) 
                        && (0x0387U >= (0x00000fffU 
                                        & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr))))) {
                vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rdata_d 
                    = (((QData)((IData)((vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__data_q 
                                         >> (0x00000020U 
                                             & (((IData)(1U) 
                                                 + (IData)(
                                                           (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr 
                                                            >> 3U))) 
                                                << 5U))))) 
                        << 0x00000020U) | (QData)((IData)(
                                                          (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__data_q 
                                                           >> 
                                                           (0x00000020U 
                                                            & ((IData)(
                                                                       (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr 
                                                                        >> 3U)) 
                                                               << 5U))))));
            } else if (((0x0360U <= (0x00000fffU & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr))) 
                        && (0x037fU >= (0x00000fffU 
                                        & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr))))) {
                __VExpandSel_Lsb_1 = (0x000000c0U & 
                                      (((IData)((vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr 
                                                 >> 3U)) 
                                        - (IData)(4U)) 
                                       << 6U));
                vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rdata_d 
                    = (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__progbuf_q
                                        [(((IData)(0x0000003fU) 
                                           + __VExpandSel_Lsb_1) 
                                          >> 5U)])) 
                        << 0x00000020U) | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__progbuf_q
                                                          [
                                                          (__VExpandSel_Lsb_1 
                                                           >> 5U)])));
            } else if (((0x0338U <= (0x00000fffU & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr))) 
                        && (0x035fU >= (0x00000fffU 
                                        & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr))))) {
                if ((0U == (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__command_q 
                            >> 0x00000018U))) {
                    if (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2650) {
                        if ((0U != (3U & (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__command_q 
                                          >> 0x0000000eU)))) {
                            VL_ASSIGN_W(288, __Vtemp_3, Variane_testharness__ConstPool__CONST_hd68bf934_0);
                        } else {
                            if (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2648) {
                                __Vtemp_4[0U] = (IData)(
                                                        (0x00000100dec9041cULL 
                                                         | ((QData)((IData)(
                                                                            (7U 
                                                                             & (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__command_q 
                                                                                >> 0x00000014U)))) 
                                                            << 0x0000002aU)));
                                __Vtemp_4[1U] = (0xce014000U 
                                                 | (IData)(
                                                           ((0x00000100dec9041cULL 
                                                             | ((QData)((IData)(
                                                                                (7U 
                                                                                & (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__command_q 
                                                                                >> 0x00000014U)))) 
                                                                << 0x0000002aU)) 
                                                            >> 0x00000020U)));
                                __Vtemp_4[2U] = 0xdecd041cU;
                                __Vtemp_4[3U] = 0x1ec8091cU;
                            } else if ((0x00001000U 
                                        & vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__command_q)) {
                                __Vtemp_4[0U] = (0xce014000U 
                                                 | ((0x00001c00U 
                                                     & (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__command_q 
                                                        >> 0x0000000aU)) 
                                                    | ((0x000003e0U 
                                                        & (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__command_q 
                                                           << 5U)) 
                                                       | (1U 
                                                          & (- (IData)(
                                                                       (1U 
                                                                        & (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__command_q 
                                                                           >> 5U))))))));
                                __Vtemp_4[1U] = 0xc0000004U;
                                __Vtemp_4[2U] = 0xc0000004U;
                                __Vtemp_4[3U] = 4U;
                            } else {
                                __Vtemp_4[0U] = (IData)(
                                                        (0x00000100dec9041cULL 
                                                         | ((QData)((IData)(
                                                                            (7U 
                                                                             & (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__command_q 
                                                                                >> 0x00000014U)))) 
                                                            << 0x0000002aU)));
                                __Vtemp_4[1U] = (0xce014000U 
                                                 | (IData)(
                                                           ((0x00000100dec9041cULL 
                                                             | ((QData)((IData)(
                                                                                (7U 
                                                                                & (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__command_q 
                                                                                >> 0x00000014U)))) 
                                                                << 0x0000002aU)) 
                                                            >> 0x00000020U)));
                                __Vtemp_4[2U] = (0x0001041cU 
                                                 | ((IData)(
                                                            (0x000007b202473000ULL 
                                                             | (QData)((IData)(
                                                                               (0x00000fffU 
                                                                                & vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__command_q))))) 
                                                    << 0x00000012U));
                                __Vtemp_4[3U] = (((IData)(
                                                          (0x000007b202473000ULL 
                                                           | (QData)((IData)(
                                                                             (0x00000fffU 
                                                                              & vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__command_q))))) 
                                                  >> 0x0000000eU) 
                                                 | ((IData)(
                                                            ((0x000007b202473000ULL 
                                                              | (QData)((IData)(
                                                                                (0x00000fffU 
                                                                                & vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__command_q)))) 
                                                             >> 0x00000020U)) 
                                                    << 0x00000012U));
                            }
                            __Vtemp_3[0U] = 0x7b351073U;
                            __Vtemp_3[1U] = 0x00000517U;
                            __Vtemp_3[2U] = 0x00c55513U;
                            __Vtemp_3[3U] = 0x00c51513U;
                            __Vtemp_3[4U] = (3U | (__Vtemp_4[0U] 
                                                   << 2U));
                            __Vtemp_3[5U] = ((__Vtemp_4[0U] 
                                              >> 0x0000001eU) 
                                             | (__Vtemp_4[1U] 
                                                << 2U));
                            __Vtemp_3[6U] = ((__Vtemp_4[1U] 
                                              >> 0x0000001eU) 
                                             | (__Vtemp_4[2U] 
                                                << 2U));
                            __Vtemp_3[7U] = ((__Vtemp_4[2U] 
                                              >> 0x0000001eU) 
                                             | (__Vtemp_4[3U] 
                                                << 2U));
                            __Vtemp_3[8U] = 0x7b302573U;
                        }
                    } else if (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2649) {
                        if ((0U != (3U & (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__command_q 
                                          >> 0x0000000eU)))) {
                            VL_ASSIGN_W(288, __Vtemp_3, Variane_testharness__ConstPool__CONST_hd68bf934_0);
                        } else {
                            if (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2648) {
                                __Vtemp_10[0U] = 0xdec9041cU;
                                __Vtemp_10[1U] = 0xdecc091cU;
                                __Vtemp_10[2U] = (0xce214008U 
                                                  | (0x00001c00U 
                                                     & (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__command_q 
                                                        >> 0x0000000aU)));
                                __Vtemp_10[3U] = 0x1ec8091cU;
                            } else if ((0x00001000U 
                                        & vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__command_q)) {
                                __Vtemp_10[0U] = (0xce014000U 
                                                  | ((0x007c0000U 
                                                      & (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__command_q 
                                                         << 0x00000012U)) 
                                                     | ((0x00001c00U 
                                                         & (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__command_q 
                                                            >> 0x0000000aU)) 
                                                        | ((0x00000020U 
                                                            & vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__command_q)
                                                            ? 9U
                                                            : 8U))));
                                __Vtemp_10[1U] = 0xc0000004U;
                                __Vtemp_10[2U] = 0xc0000004U;
                                __Vtemp_10[3U] = 4U;
                            } else {
                                __Vtemp_10[0U] = (IData)(
                                                         (0x0000091cdec9041cULL 
                                                          | ((QData)((IData)(
                                                                             (0x00000fffU 
                                                                              & vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__command_q))) 
                                                             << 0x00000032U)));
                                __Vtemp_10[1U] = (((IData)(
                                                           (0x7b20247300000000ULL 
                                                            | (QData)((IData)(
                                                                              (0x38850023U 
                                                                               | (0x00007000U 
                                                                                & (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__command_q 
                                                                                >> 8U))))))) 
                                                   << 0x0000001eU) 
                                                  | (IData)(
                                                            ((0x0000091cdec9041cULL 
                                                              | ((QData)((IData)(
                                                                                (0x00000fffU 
                                                                                & vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__command_q))) 
                                                                 << 0x00000032U)) 
                                                             >> 0x00000020U)));
                                __Vtemp_10[2U] = (((IData)(
                                                           (0x7b20247300000000ULL 
                                                            | (QData)((IData)(
                                                                              (0x38850023U 
                                                                               | (0x00007000U 
                                                                                & (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__command_q 
                                                                                >> 8U))))))) 
                                                   >> 2U) 
                                                  | ((IData)(
                                                             ((0x7b20247300000000ULL 
                                                               | (QData)((IData)(
                                                                                (0x38850023U 
                                                                                | (0x00007000U 
                                                                                & (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__command_q 
                                                                                >> 8U)))))) 
                                                              >> 0x00000020U)) 
                                                     << 0x0000001eU));
                                __Vtemp_10[3U] = ((IData)(
                                                          ((0x7b20247300000000ULL 
                                                            | (QData)((IData)(
                                                                              (0x38850023U 
                                                                               | (0x00007000U 
                                                                                & (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__command_q 
                                                                                >> 8U)))))) 
                                                           >> 0x00000020U)) 
                                                  >> 2U);
                            }
                            __Vtemp_3[0U] = 0x7b351073U;
                            __Vtemp_3[1U] = 0x00000517U;
                            __Vtemp_3[2U] = 0x00c55513U;
                            __Vtemp_3[3U] = 0x00c51513U;
                            __Vtemp_3[4U] = (3U | (__Vtemp_10[0U] 
                                                   << 2U));
                            __Vtemp_3[5U] = ((__Vtemp_10[0U] 
                                              >> 0x0000001eU) 
                                             | (__Vtemp_10[1U] 
                                                << 2U));
                            __Vtemp_3[6U] = ((__Vtemp_10[1U] 
                                              >> 0x0000001eU) 
                                             | (__Vtemp_10[2U] 
                                                << 2U));
                            __Vtemp_3[7U] = ((__Vtemp_10[2U] 
                                              >> 0x0000001eU) 
                                             | (__Vtemp_10[3U] 
                                                << 2U));
                            __Vtemp_3[8U] = 0x7b302573U;
                        }
                    } else if (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2033) {
                        VL_ASSIGN_W(288, __Vtemp_3, Variane_testharness__ConstPool__CONST_hd68bf934_0);
                    } else {
                        VL_ASSIGN_W(288, __Vtemp_3, Variane_testharness__ConstPool__CONST_h3a96697c_0);
                    }
                    __Vtemp_1[0U] = __Vtemp_3[0U];
                    __Vtemp_1[1U] = __Vtemp_3[1U];
                    __Vtemp_1[2U] = __Vtemp_3[2U];
                    __Vtemp_1[3U] = __Vtemp_3[3U];
                    __Vtemp_1[4U] = __Vtemp_3[4U];
                    __Vtemp_1[5U] = __Vtemp_3[5U];
                    __Vtemp_1[6U] = __Vtemp_3[6U];
                    __Vtemp_1[7U] = __Vtemp_3[7U];
                    __Vtemp_1[8U] = __Vtemp_3[8U];
                    __Vtemp_1[9U] = ((1U & ((~ (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2034)) 
                                            & (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__command_q 
                                               >> 0x00000012U)))
                                      ? 0x00000013U
                                      : 0x00100073U);
                    __Vtemp_1[10U] = 0U;
                    __Vtemp_1[11U] = 0U;
                    __Vtemp_1[12U] = 0U;
                    __Vtemp_1[13U] = 0U;
                    __Vtemp_1[14U] = 0U;
                    __Vtemp_1[15U] = 0U;
                } else {
                    VL_ASSIGN_W(512, __Vtemp_1, Variane_testharness__ConstPool__CONST_he4d585af_0);
                }
                __VExpandSel_Lsb_2 = (0x000001c0U & 
                                      (((IData)((vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr 
                                                 >> 3U)) 
                                        - (IData)(7U)) 
                                       << 6U));
                vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rdata_d 
                    = (((QData)((IData)(__Vtemp_1[(
                                                   ((IData)(0x0000003fU) 
                                                    + __VExpandSel_Lsb_2) 
                                                   >> 5U)])) 
                        << 0x00000020U) | (QData)((IData)(__Vtemp_1
                                                          [
                                                          (__VExpandSel_Lsb_2 
                                                           >> 5U)])));
            } else if (((0x0400U <= (0x00000fffU & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr))) 
                        && (0x07ffU >= (0x00000fffU 
                                        & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr))))) {
                if ((0U == (0x00000fffU & ((0x00000ff8U 
                                            & ((IData)(
                                                       (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr 
                                                        >> 3U)) 
                                               << 3U)) 
                                           - (IData)(0x0400U))))) {
                    ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rdata 
                        = (((~ (0x00000000000000ffULL 
                                << (8U & (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmcontrol_q 
                                          >> 0x0000000dU)))) 
                            & ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rdata) 
                           | ((QData)((IData)(((2U 
                                                & ((IData)(
                                                           (2U 
                                                            == (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__state_q))) 
                                                   << 1U)) 
                                               | (IData)(
                                                         (1U 
                                                          == (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__state_q)))))) 
                              << (8U & (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmcontrol_q 
                                        >> 0x0000000dU))));
                }
                vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rdata_d 
                    = ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rdata;
            }
            if ((1U & (~ VL_ONEHOT_I((((((0x0400U <= 
                                          (0x00000fffU 
                                           & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr))) 
                                         & (0x07ffU 
                                            >= (0x00000fffU 
                                                & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr)))) 
                                        << 4U) | ((
                                                   ((0x0338U 
                                                     <= 
                                                     (0x00000fffU 
                                                      & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr))) 
                                                    & (0x035fU 
                                                       >= 
                                                       (0x00000fffU 
                                                        & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr)))) 
                                                   << 3U) 
                                                  | (((0x0360U 
                                                       <= 
                                                       (0x00000fffU 
                                                        & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr))) 
                                                      & (0x037fU 
                                                         >= 
                                                         (0x00000fffU 
                                                          & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr)))) 
                                                     << 2U))) 
                                      | ((((0x0380U 
                                            <= (0x00000fffU 
                                                & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr))) 
                                           & (0x0387U 
                                              >= (0x00000fffU 
                                                  & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr)))) 
                                          << 1U) | 
                                         (0x0300U == 
                                          (0x00000fffU 
                                           & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr))))))))) {
                if ((0U != (((((0x0400U <= (0x00000fffU 
                                            & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr))) 
                               & (0x07ffU >= (0x00000fffU 
                                              & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr)))) 
                              << 4U) | ((((0x0338U 
                                           <= (0x00000fffU 
                                               & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr))) 
                                          & (0x035fU 
                                             >= (0x00000fffU 
                                                 & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr)))) 
                                         << 3U) | (
                                                   ((0x0360U 
                                                     <= 
                                                     (0x00000fffU 
                                                      & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr))) 
                                                    & (0x037fU 
                                                       >= 
                                                       (0x00000fffU 
                                                        & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr)))) 
                                                   << 2U))) 
                            | ((((0x0380U <= (0x00000fffU 
                                              & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr))) 
                                 & (0x0387U >= (0x00000fffU 
                                                & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr)))) 
                                << 1U) | (0x0300U == 
                                          (0x00000fffU 
                                           & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr))))))) {
                    if (VL_UNLIKELY((vlSymsp->_vm_contextp__->assertOn()))) {
                        VL_WRITEF_NX("[%0t] %%Error: dm_mem.sv:272: Assertion failed in %m: unique case, but multiple matches found for '12'h%X'\n",4, 'M',vlSymsp->name(),"ariane_testharness.i_dm_top.i_dm_mem.p_rw_logic", 'T',-12
                                     , '#',64,VL_TIME_UNITED_Q(1)
                                     , '#',12,(0x00000fffU 
                                               & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__rom_addr)));
                        VL_STOP_MT("/home/kiman/riscv-tools/cva6-pulp-v1.0.0/corev_apu/riscv-dbg/src/dm_mem.sv", 272, "");
                    }
                }
            }
        }
    }
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__data_mem_csrs 
        = ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__data_bits;
    ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmstatus = 0U;
    ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmstatus 
        = (2U | (0xfffffff0U & ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmstatus));
    ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmstatus 
        = (0x00000080U | ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmstatus);
    ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmstatus 
        = (0xffffffdfU & ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmstatus);
    ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmstatus 
        = ((0xfff1ffffU & ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmstatus) 
           | (((4U & (((IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__havereset_q) 
                       >> (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__selected_hart)) 
                      << 2U)) | ((2U & (((IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__havereset_q) 
                                         >> (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__selected_hart)) 
                                        << 1U)) | (1U 
                                                   & ((IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__resuming_q) 
                                                      >> (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__selected_hart))))) 
              << 0x00000011U));
    ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmstatus 
        = ((0xfffeffffU & ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmstatus) 
           | (0x00010000U & (((IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__resuming_q) 
                              >> (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__selected_hart)) 
                             << 0x00000010U)));
    ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmstatus 
        = ((0xffff0fffU & ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmstatus) 
           | (((0U < vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__hartsel) 
               << 0x0000000fU) | ((0U < vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__hartsel) 
                                  << 0x0000000eU)));
    ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmstatus 
        = ((0xfffffdffU & ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmstatus) 
           | (0x00000200U & (((IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__halted_q) 
                              >> (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__selected_hart)) 
                             << 9U)));
    ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmstatus 
        = ((0xfffffeffU & ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmstatus) 
           | (0x00000100U & (((IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__halted_q) 
                              >> (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__selected_hart)) 
                             << 8U)));
    ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmstatus 
        = ((0xfffff7ffU & ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmstatus) 
           | (0x00000800U & ((~ ((IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__halted_q) 
                                 >> (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__selected_hart))) 
                             << 0x0000000bU)));
    ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmstatus 
        = ((0xfffffbffU & ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmstatus) 
           | (0x00000400U & ((~ ((IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__halted_q) 
                                 >> (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__selected_hart))) 
                             << 0x0000000aU)));
    ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__abstractcs = 0U;
    ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__abstractcs 
        = (2U | (0xfffffff0U & ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__abstractcs));
    ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__abstractcs 
        = (0x08000000U | (0xe0ffffffU & ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__abstractcs));
    ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__abstractcs 
        = ((0xffffefffU & ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__abstractcs) 
           | ((0U != (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__state_q)) 
              << 0x0000000cU));
    ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__abstractcs 
        = ((0xfffff8ffU & ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__abstractcs) 
           | ((IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__cmderr_q) 
              << 8U));
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__abstractauto_d 
        = vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__abstractauto_q;
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__abstractauto_d 
        = (0xffff0fffU & vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__abstractauto_d);
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__havereset_d_aligned 
        = vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__havereset_q;
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmcontrol_d 
        = vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmcontrol_q;
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__cmderr_d 
        = vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__cmderr_q;
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__command_d 
        = vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__command_q;
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__progbuf_d[0U] 
        = vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__progbuf_q[0U];
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__progbuf_d[1U] 
        = vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__progbuf_q[1U];
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__progbuf_d[2U] 
        = vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__progbuf_q[2U];
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__progbuf_d[3U] 
        = vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__progbuf_q[3U];
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__progbuf_d[4U] 
        = vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__progbuf_q[4U];
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__progbuf_d[5U] 
        = vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__progbuf_q[5U];
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__progbuf_d[6U] 
        = vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__progbuf_q[6U];
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__progbuf_d[7U] 
        = vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__progbuf_q[7U];
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__data_d 
        = vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__data_q;
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_d 
        = vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_q;
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbaddr_d 
        = ((4U & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_sba__DOT__state_q))
            ? ((2U & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_sba__DOT__state_q))
                ? vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbaddr_q
                : ((1U & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_sba__DOT__state_q))
                    ? vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbaddr_q
                    : vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2035))
            : ((2U & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_sba__DOT__state_q))
                ? ((1U & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_sba__DOT__state_q))
                    ? vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2035
                    : vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbaddr_q)
                : vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbaddr_q));
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbdata_d 
        = vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbdata_q;
    ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__resp_queue_data = 0U;
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__cmd_valid_d = 0U;
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__sbaddress_write_valid = 0U;
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__sbdata_read_valid = 0U;
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__sbdata_write_valid = 0U;
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__clear_resumeack = 0U;
    ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs = 0U;
    ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__a_abstractcs = 0U;
    if ((((IData)(vlSelfRef.ariane_testharness__DOT__debug_req_valid) 
          & (0x0000000100000000ULL == (0x0000000300000000ULL 
                                       & vlSelfRef.ariane_testharness__DOT__debug_req))) 
         & (2U != (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__i_fifo__DOT__i_fifo_v3__DOT__status_cnt_q)))) {
        if ((((((((((4U <= (0x0000007fU & (IData)((vlSelfRef.ariane_testharness__DOT__debug_req 
                                                   >> 0x00000022U)))) 
                    && (5U >= (0x0000007fU & (IData)(
                                                     (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                      >> 0x00000022U))))) 
                   | (0x10U == (0x0000007fU & (IData)(
                                                      (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                       >> 0x00000022U))))) 
                  | (0x11U == (0x0000007fU & (IData)(
                                                     (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                      >> 0x00000022U))))) 
                 | (0x12U == (0x0000007fU & (IData)(
                                                    (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                     >> 0x00000022U))))) 
                | (0x16U == (0x0000007fU & (IData)(
                                                   (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                    >> 0x00000022U))))) 
               | (0x18U == (0x0000007fU & (IData)((vlSelfRef.ariane_testharness__DOT__debug_req 
                                                   >> 0x00000022U))))) 
              | (0x17U == (0x0000007fU & (IData)((vlSelfRef.ariane_testharness__DOT__debug_req 
                                                  >> 0x00000022U))))) 
             | ((0x20U <= (0x0000007fU & (IData)((vlSelfRef.ariane_testharness__DOT__debug_req 
                                                  >> 0x00000022U)))) 
                && (0x27U >= (0x0000007fU & (IData)(
                                                    (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                     >> 0x00000022U))))))) {
            if (((4U <= (0x0000007fU & (IData)((vlSelfRef.ariane_testharness__DOT__debug_req 
                                                >> 0x00000022U)))) 
                 && (5U >= (0x0000007fU & (IData)((vlSelfRef.ariane_testharness__DOT__debug_req 
                                                   >> 0x00000022U)))))) {
                ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__resp_queue_data 
                    = (IData)((vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__data_q 
                               >> (0x00000020U & ((IData)(
                                                          (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                           >> 0x00000022U)) 
                                                  << 5U))));
                if ((0U != (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__state_q))) {
                    if ((0U == (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__cmderr_q))) {
                        vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__cmderr_d = 1U;
                    }
                } else {
                    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__cmd_valid_d 
                        = (1U & (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__abstractauto_q 
                                 >> (0x0000000fU & 
                                     ((IData)((vlSelfRef.ariane_testharness__DOT__debug_req 
                                               >> 0x00000022U)) 
                                      - (IData)(4U)))));
                }
            } else if ((0x10U == (0x0000007fU & (IData)(
                                                        (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                         >> 0x00000022U))))) {
                ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__resp_queue_data 
                    = vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmcontrol_q;
            } else if ((0x11U == (0x0000007fU & (IData)(
                                                        (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                         >> 0x00000022U))))) {
                ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__resp_queue_data 
                    = ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmstatus;
            } else if ((0x12U == (0x0000007fU & (IData)(
                                                        (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                         >> 0x00000022U))))) {
                ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__resp_queue_data 
                    = (IData)((0x0000000000212380ULL 
                               >> (0x0000003fU & ((IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__selected_hart) 
                                                  << 5U))));
            } else if ((0x16U == (0x0000007fU & (IData)(
                                                        (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                         >> 0x00000022U))))) {
                ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__resp_queue_data 
                    = ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__abstractcs;
            } else if ((0x18U == (0x0000007fU & (IData)(
                                                        (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                         >> 0x00000022U))))) {
                ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__resp_queue_data 
                    = vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__abstractauto_q;
            } else if ((0x17U == (0x0000007fU & (IData)(
                                                        (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                         >> 0x00000022U))))) {
                ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__resp_queue_data = 0U;
            } else {
                ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__resp_queue_data 
                    = vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__progbuf_q
                    [(7U & (IData)((vlSelfRef.ariane_testharness__DOT__debug_req 
                                    >> 0x00000022U)))];
                if ((0U != (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__state_q))) {
                    if ((0U == (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__cmderr_q))) {
                        vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__cmderr_d = 1U;
                    }
                } else {
                    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__cmd_valid_d 
                        = (1U & (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__abstractauto_q 
                                 >> ((IData)(0x00000010U) 
                                     + (0x0000001fU 
                                        & ((0x00000010U 
                                            | (0x0000000fU 
                                               & (IData)(
                                                         (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                          >> 0x00000022U)))) 
                                           - (IData)(0x10U))))));
                }
            }
        } else if (((((((((0x40U == (0x0000007fU & (IData)(
                                                           (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                            >> 0x00000022U)))) 
                          | (0x13U == (0x0000007fU 
                                       & (IData)((vlSelfRef.ariane_testharness__DOT__debug_req 
                                                  >> 0x00000022U))))) 
                         | (0x34U == (0x0000007fU & (IData)(
                                                            (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                             >> 0x00000022U))))) 
                        | (0x35U == (0x0000007fU & (IData)(
                                                           (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                            >> 0x00000022U))))) 
                       | (0x38U == (0x0000007fU & (IData)(
                                                          (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                           >> 0x00000022U))))) 
                      | (0x39U == (0x0000007fU & (IData)(
                                                         (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                          >> 0x00000022U))))) 
                     | (0x3aU == (0x0000007fU & (IData)(
                                                        (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                         >> 0x00000022U))))) 
                    | (0x3cU == (0x0000007fU & (IData)(
                                                       (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                        >> 0x00000022U)))))) {
            if ((0x40U == (0x0000007fU & (IData)((vlSelfRef.ariane_testharness__DOT__debug_req 
                                                  >> 0x00000022U))))) {
                ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__resp_queue_data 
                    = ((IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__halted_q) 
                       & (- (IData)((1U > (0x00007fffU 
                                           & (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__hartsel 
                                              >> 5U))))));
            } else if ((0x13U == (0x0000007fU & (IData)(
                                                        (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                         >> 0x00000022U))))) {
                ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__resp_queue_data 
                    = ((IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__halted_q) 
                       & (- (IData)((1U > (0x000003ffU 
                                           & (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmcontrol_q 
                                              >> 6U))))));
            } else if ((0x34U == (0x0000007fU & (IData)(
                                                        (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                         >> 0x00000022U))))) {
                ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__resp_queue_data 
                    = ((IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__halted_q) 
                       & (- (IData)((1U > (0x0000001fU 
                                           & (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmcontrol_q 
                                              >> 0x0000000bU))))));
            } else if ((0x35U == (0x0000007fU & (IData)(
                                                        (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                         >> 0x00000022U))))) {
                ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__resp_queue_data 
                    = vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__halted_q;
            } else if ((0x38U == (0x0000007fU & (IData)(
                                                        (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                         >> 0x00000022U))))) {
                ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__resp_queue_data 
                    = vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_q;
            } else if ((0x39U == (0x0000007fU & (IData)(
                                                        (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                         >> 0x00000022U))))) {
                ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__resp_queue_data 
                    = (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbaddr_q);
            } else if ((0x3aU == (0x0000007fU & (IData)(
                                                        (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                         >> 0x00000022U))))) {
                ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__resp_queue_data 
                    = (IData)((vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbaddr_q 
                               >> 0x20U));
            } else if ((1U & ((0U != (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_sba__DOT__state_q)) 
                              | (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_q 
                                 >> 0x00000016U)))) {
                vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_d 
                    = (0x00400000U | vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_d);
            } else {
                vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__sbdata_read_valid 
                    = (0U == (7U & (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_q 
                                    >> 0x0000000cU)));
                ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__resp_queue_data 
                    = (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbdata_q);
            }
        } else if ((0x3dU == (0x0000007fU & (IData)(
                                                    (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                     >> 0x00000022U))))) {
            if ((1U & ((0U != (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_sba__DOT__state_q)) 
                       | (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_q 
                          >> 0x00000016U)))) {
                vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_d 
                    = (0x00400000U | vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_d);
            } else {
                ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__resp_queue_data 
                    = (IData)((vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbdata_q 
                               >> 0x20U));
            }
        }
        if ((1U & (~ VL_ONEHOT_I((((((((0x3dU == (0x0000007fU 
                                                  & (IData)(
                                                            (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                             >> 0x00000022U)))) 
                                       << 4U) | (((0x3cU 
                                                   == 
                                                   (0x0000007fU 
                                                    & (IData)(
                                                              (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                               >> 0x00000022U)))) 
                                                  << 3U) 
                                                 | ((0x3aU 
                                                     == 
                                                     (0x0000007fU 
                                                      & (IData)(
                                                                (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                                 >> 0x00000022U)))) 
                                                    << 2U))) 
                                     | (((0x39U == 
                                          (0x0000007fU 
                                           & (IData)(
                                                     (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                      >> 0x00000022U)))) 
                                         << 1U) | (0x38U 
                                                   == 
                                                   (0x0000007fU 
                                                    & (IData)(
                                                              (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                               >> 0x00000022U)))))) 
                                    << 0x0000000cU) 
                                   | (((((0x35U == 
                                          (0x0000007fU 
                                           & (IData)(
                                                     (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                      >> 0x00000022U)))) 
                                         << 3U) | (
                                                   (0x34U 
                                                    == 
                                                    (0x0000007fU 
                                                     & (IData)(
                                                               (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                                >> 0x00000022U)))) 
                                                   << 2U)) 
                                       | (((0x13U == 
                                            (0x0000007fU 
                                             & (IData)(
                                                       (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                        >> 0x00000022U)))) 
                                           << 1U) | 
                                          (0x40U == 
                                           (0x0000007fU 
                                            & (IData)(
                                                      (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                       >> 0x00000022U)))))) 
                                      << 8U)) | (((
                                                   ((((0x20U 
                                                       <= 
                                                       (0x0000007fU 
                                                        & (IData)(
                                                                  (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                                   >> 0x00000022U)))) 
                                                      & (0x27U 
                                                         >= 
                                                         (0x0000007fU 
                                                          & (IData)(
                                                                    (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                                     >> 0x00000022U))))) 
                                                     << 3U) 
                                                    | ((0x17U 
                                                        == 
                                                        (0x0000007fU 
                                                         & (IData)(
                                                                   (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                                    >> 0x00000022U)))) 
                                                       << 2U)) 
                                                   | (((0x18U 
                                                        == 
                                                        (0x0000007fU 
                                                         & (IData)(
                                                                   (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                                    >> 0x00000022U)))) 
                                                       << 1U) 
                                                      | (0x16U 
                                                         == 
                                                         (0x0000007fU 
                                                          & (IData)(
                                                                    (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                                     >> 0x00000022U)))))) 
                                                  << 4U) 
                                                 | ((((0x12U 
                                                       == 
                                                       (0x0000007fU 
                                                        & (IData)(
                                                                  (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                                   >> 0x00000022U)))) 
                                                      << 3U) 
                                                     | ((0x11U 
                                                         == 
                                                         (0x0000007fU 
                                                          & (IData)(
                                                                    (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                                     >> 0x00000022U)))) 
                                                        << 2U)) 
                                                    | (((0x10U 
                                                         == 
                                                         (0x0000007fU 
                                                          & (IData)(
                                                                    (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                                     >> 0x00000022U)))) 
                                                        << 1U) 
                                                       | ((4U 
                                                           <= 
                                                           (0x0000007fU 
                                                            & (IData)(
                                                                      (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                                       >> 0x00000022U)))) 
                                                          & (5U 
                                                             >= 
                                                             (0x0000007fU 
                                                              & (IData)(
                                                                        (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                                         >> 0x00000022U))))))))))))) {
            if ((0U != (((((((0x3dU == (0x0000007fU 
                                        & (IData)((vlSelfRef.ariane_testharness__DOT__debug_req 
                                                   >> 0x00000022U)))) 
                             << 4U) | (((0x3cU == (0x0000007fU 
                                                   & (IData)(
                                                             (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                              >> 0x00000022U)))) 
                                        << 3U) | ((0x3aU 
                                                   == 
                                                   (0x0000007fU 
                                                    & (IData)(
                                                              (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                               >> 0x00000022U)))) 
                                                  << 2U))) 
                           | (((0x39U == (0x0000007fU 
                                          & (IData)(
                                                    (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                     >> 0x00000022U)))) 
                               << 1U) | (0x38U == (0x0000007fU 
                                                   & (IData)(
                                                             (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                              >> 0x00000022U)))))) 
                          << 0x0000000cU) | (((((0x35U 
                                                 == 
                                                 (0x0000007fU 
                                                  & (IData)(
                                                            (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                             >> 0x00000022U)))) 
                                                << 3U) 
                                               | ((0x34U 
                                                   == 
                                                   (0x0000007fU 
                                                    & (IData)(
                                                              (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                               >> 0x00000022U)))) 
                                                  << 2U)) 
                                              | (((0x13U 
                                                   == 
                                                   (0x0000007fU 
                                                    & (IData)(
                                                              (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                               >> 0x00000022U)))) 
                                                  << 1U) 
                                                 | (0x40U 
                                                    == 
                                                    (0x0000007fU 
                                                     & (IData)(
                                                               (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                                >> 0x00000022U)))))) 
                                             << 8U)) 
                        | (((((((0x20U <= (0x0000007fU 
                                           & (IData)(
                                                     (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                      >> 0x00000022U)))) 
                                & (0x27U >= (0x0000007fU 
                                             & (IData)(
                                                       (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                        >> 0x00000022U))))) 
                               << 3U) | ((0x17U == 
                                          (0x0000007fU 
                                           & (IData)(
                                                     (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                      >> 0x00000022U)))) 
                                         << 2U)) | 
                             (((0x18U == (0x0000007fU 
                                          & (IData)(
                                                    (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                     >> 0x00000022U)))) 
                               << 1U) | (0x16U == (0x0000007fU 
                                                   & (IData)(
                                                             (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                              >> 0x00000022U)))))) 
                            << 4U) | ((((0x12U == (0x0000007fU 
                                                   & (IData)(
                                                             (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                              >> 0x00000022U)))) 
                                        << 3U) | ((0x11U 
                                                   == 
                                                   (0x0000007fU 
                                                    & (IData)(
                                                              (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                               >> 0x00000022U)))) 
                                                  << 2U)) 
                                      | (((0x10U == 
                                           (0x0000007fU 
                                            & (IData)(
                                                      (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                       >> 0x00000022U)))) 
                                          << 1U) | 
                                         ((4U <= (0x0000007fU 
                                                  & (IData)(
                                                            (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                             >> 0x00000022U)))) 
                                          & (5U >= 
                                             (0x0000007fU 
                                              & (IData)(
                                                        (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                         >> 0x00000022U))))))))))) {
                if (VL_UNLIKELY((vlSymsp->_vm_contextp__->assertOn()))) {
                    VL_WRITEF_NX("[%0t] %%Error: dm_csrs.sv:294: Assertion failed in %m: unique case, but multiple matches found for '8'h%X'\n",4, 'M',vlSymsp->name(),"ariane_testharness.i_dm_top.i_dm_csrs.csr_read_write", 'T',-12
                                 , '#',64,VL_TIME_UNITED_Q(1)
                                 , '#',8,(0x0000007fU 
                                          & (IData)(
                                                    (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                     >> 0x00000022U))));
                    VL_STOP_MT("/home/kiman/riscv-tools/cva6-pulp-v1.0.0/corev_apu/riscv-dbg/src/dm_csrs.sv", 294, "");
                }
            }
        }
    }
    if ((((IData)(vlSelfRef.ariane_testharness__DOT__debug_req_valid) 
          & (0x0000000200000000ULL == (0x0000000300000000ULL 
                                       & vlSelfRef.ariane_testharness__DOT__debug_req))) 
         & (2U != (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__i_fifo__DOT__i_fifo_v3__DOT__status_cnt_q)))) {
        if ((((((((((4U <= (0x0000007fU & (IData)((vlSelfRef.ariane_testharness__DOT__debug_req 
                                                   >> 0x00000022U)))) 
                    && (5U >= (0x0000007fU & (IData)(
                                                     (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                      >> 0x00000022U))))) 
                   | (0x10U == (0x0000007fU & (IData)(
                                                      (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                       >> 0x00000022U))))) 
                  | (0x11U == (0x0000007fU & (IData)(
                                                     (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                      >> 0x00000022U))))) 
                 | (0x12U == (0x0000007fU & (IData)(
                                                    (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                     >> 0x00000022U))))) 
                | (0x16U == (0x0000007fU & (IData)(
                                                   (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                    >> 0x00000022U))))) 
               | (0x17U == (0x0000007fU & (IData)((vlSelfRef.ariane_testharness__DOT__debug_req 
                                                   >> 0x00000022U))))) 
              | (0x18U == (0x0000007fU & (IData)((vlSelfRef.ariane_testharness__DOT__debug_req 
                                                  >> 0x00000022U))))) 
             | ((0x20U <= (0x0000007fU & (IData)((vlSelfRef.ariane_testharness__DOT__debug_req 
                                                  >> 0x00000022U)))) 
                && (0x27U >= (0x0000007fU & (IData)(
                                                    (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                     >> 0x00000022U))))))) {
            if (((4U <= (0x0000007fU & (IData)((vlSelfRef.ariane_testharness__DOT__debug_req 
                                                >> 0x00000022U)))) 
                 && (5U >= (0x0000007fU & (IData)((vlSelfRef.ariane_testharness__DOT__debug_req 
                                                   >> 0x00000022U)))))) {
                if ((0U != (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__state_q))) {
                    if ((0U == (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__cmderr_q))) {
                        vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__cmderr_d = 1U;
                    }
                } else {
                    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__data_d 
                        = (((~ (0x00000000ffffffffULL 
                                << (0x00000020U & ((IData)(
                                                           (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                            >> 0x00000022U)) 
                                                   << 5U)))) 
                            & vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__data_d) 
                           | ((QData)((IData)((IData)(vlSelfRef.ariane_testharness__DOT__debug_req))) 
                              << (0x00000020U & ((IData)(
                                                         (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                          >> 0x00000022U)) 
                                                 << 5U))));
                    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__cmd_valid_d 
                        = (1U & (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__abstractauto_q 
                                 >> (0x0000000fU & 
                                     ((IData)((vlSelfRef.ariane_testharness__DOT__debug_req 
                                               >> 0x00000022U)) 
                                      - (IData)(4U)))));
                }
            } else if ((0x10U == (0x0000007fU & (IData)(
                                                        (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                         >> 0x00000022U))))) {
                vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmcontrol_d 
                    = (IData)(vlSelfRef.ariane_testharness__DOT__debug_req);
                if ((0x10000000U & vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmcontrol_d)) {
                    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__havereset_d_aligned 
                        = ((~ ((IData)(1U) << (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__selected_hart))) 
                           & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__havereset_d_aligned));
                }
            } else if ((0x11U != (0x0000007fU & (IData)(
                                                        (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                         >> 0x00000022U))))) {
                if ((0x12U != (0x0000007fU & (IData)(
                                                     (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                      >> 0x00000022U))))) {
                    if ((0x16U == (0x0000007fU & (IData)(
                                                         (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                          >> 0x00000022U))))) {
                        ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__a_abstractcs 
                            = (IData)(vlSelfRef.ariane_testharness__DOT__debug_req);
                        if ((0U != (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__state_q))) {
                            if ((0U == (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__cmderr_q))) {
                                vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__cmderr_d = 1U;
                            }
                        } else {
                            vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__cmderr_d 
                                = ((~ (ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__a_abstractcs 
                                       >> 8U)) & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__cmderr_q));
                        }
                    } else if ((0x17U == (0x0000007fU 
                                          & (IData)(
                                                    (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                     >> 0x00000022U))))) {
                        if ((0U != (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__state_q))) {
                            if ((0U == (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__cmderr_q))) {
                                vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__cmderr_d = 1U;
                            }
                        } else {
                            vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__cmd_valid_d = 1U;
                            vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__command_d 
                                = (IData)(vlSelfRef.ariane_testharness__DOT__debug_req);
                        }
                    } else if ((0x18U == (0x0000007fU 
                                          & (IData)(
                                                    (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                     >> 0x00000022U))))) {
                        if ((0U != (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__state_q))) {
                            if ((0U == (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__cmderr_q))) {
                                vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__cmderr_d = 1U;
                            }
                        } else {
                            vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__abstractauto_d = 0U;
                            vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__abstractauto_d 
                                = ((0xfffff000U & vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__abstractauto_d) 
                                   | (3U & (IData)(vlSelfRef.ariane_testharness__DOT__debug_req)));
                            vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__abstractauto_d 
                                = ((0x0000ffffU & vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__abstractauto_d) 
                                   | (0x00ff0000U & 
                                      ((IData)((vlSelfRef.ariane_testharness__DOT__debug_req 
                                                >> 0x00000010U)) 
                                       << 0x00000010U)));
                        }
                    } else if ((0U != (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__state_q))) {
                        if ((0U == (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__cmderr_q))) {
                            vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__cmderr_d = 1U;
                        }
                    } else {
                        VL_ASSIGNSEL_WI(256, 32, (0x000000e0U 
                                                  & ((IData)(
                                                             (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                              >> 0x00000022U)) 
                                                     << 5U)), vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__progbuf_d, (IData)(vlSelfRef.ariane_testharness__DOT__debug_req));
                        vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__cmd_valid_d 
                            = (1U & (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__abstractauto_q 
                                     >> ((IData)(0x00000010U) 
                                         + (0x0000001fU 
                                            & ((0x00000010U 
                                                | (0x0000000fU 
                                                   & (IData)(
                                                             (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                              >> 0x00000022U)))) 
                                               - (IData)(0x10U))))));
                    }
                }
            }
        } else if ((0x38U == (0x0000007fU & (IData)(
                                                    (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                     >> 0x00000022U))))) {
            if ((0U != (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_sba__DOT__state_q))) {
                vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_d 
                    = (0x00400000U | vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_d);
            } else {
                ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs 
                    = (IData)(vlSelfRef.ariane_testharness__DOT__debug_req);
                vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_d 
                    = ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs;
                vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_d 
                    = ((0xffbfffffU & vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_d) 
                       | (0x00400000U & (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_q 
                                         & ((~ (ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs 
                                                >> 0x00000016U)) 
                                            << 0x00000016U))));
                vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_d 
                    = ((0xffff8fffU & vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_d) 
                       | (0x00007000U & (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_q 
                                         & ((~ (ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs 
                                                >> 0x0000000cU)) 
                                            << 0x0000000cU))));
            }
        } else if ((0x39U == (0x0000007fU & (IData)(
                                                    (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                     >> 0x00000022U))))) {
            if ((1U & ((0U != (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_sba__DOT__state_q)) 
                       | (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_q 
                          >> 0x00000016U)))) {
                vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_d 
                    = (0x00400000U | vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_d);
            } else {
                vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbaddr_d 
                    = ((0xffffffff00000000ULL & vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbaddr_d) 
                       | (IData)((IData)(vlSelfRef.ariane_testharness__DOT__debug_req)));
                vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__sbaddress_write_valid 
                    = (0U == (7U & (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_q 
                                    >> 0x0000000cU)));
            }
        } else if ((0x3aU == (0x0000007fU & (IData)(
                                                    (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                     >> 0x00000022U))))) {
            if ((1U & ((0U != (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_sba__DOT__state_q)) 
                       | (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_q 
                          >> 0x00000016U)))) {
                vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_d 
                    = (0x00400000U | vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_d);
            } else {
                vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbaddr_d 
                    = ((0x00000000ffffffffULL & vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbaddr_d) 
                       | ((QData)((IData)((IData)(vlSelfRef.ariane_testharness__DOT__debug_req))) 
                          << 0x00000020U));
            }
        } else if ((0x3cU == (0x0000007fU & (IData)(
                                                    (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                     >> 0x00000022U))))) {
            if ((1U & ((0U != (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_sba__DOT__state_q)) 
                       | (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_q 
                          >> 0x00000016U)))) {
                vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_d 
                    = (0x00400000U | vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_d);
            } else {
                vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbdata_d 
                    = ((0xffffffff00000000ULL & vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbdata_d) 
                       | (IData)((IData)(vlSelfRef.ariane_testharness__DOT__debug_req)));
                vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__sbdata_write_valid 
                    = (0U == (7U & (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_q 
                                    >> 0x0000000cU)));
            }
        } else if ((0x3dU == (0x0000007fU & (IData)(
                                                    (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                     >> 0x00000022U))))) {
            if ((1U & ((0U != (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_sba__DOT__state_q)) 
                       | (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_q 
                          >> 0x00000016U)))) {
                vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_d 
                    = (0x00400000U | vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_d);
            } else {
                vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbdata_d 
                    = ((0x00000000ffffffffULL & vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbdata_d) 
                       | ((QData)((IData)((IData)(vlSelfRef.ariane_testharness__DOT__debug_req))) 
                          << 0x00000020U));
            }
        }
        if ((1U & (~ VL_ONEHOT_I((((((((0x3dU == (0x0000007fU 
                                                  & (IData)(
                                                            (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                             >> 0x00000022U)))) 
                                       << 3U) | ((0x3cU 
                                                  == 
                                                  (0x0000007fU 
                                                   & (IData)(
                                                             (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                              >> 0x00000022U)))) 
                                                 << 2U)) 
                                     | (((0x3aU == 
                                          (0x0000007fU 
                                           & (IData)(
                                                     (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                      >> 0x00000022U)))) 
                                         << 1U) | (0x39U 
                                                   == 
                                                   (0x0000007fU 
                                                    & (IData)(
                                                              (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                               >> 0x00000022U)))))) 
                                    << 9U) | (((0x38U 
                                                == 
                                                (0x0000007fU 
                                                 & (IData)(
                                                           (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                            >> 0x00000022U)))) 
                                               << 8U) 
                                              | ((((0x20U 
                                                    <= 
                                                    (0x0000007fU 
                                                     & (IData)(
                                                               (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                                >> 0x00000022U)))) 
                                                   & (0x27U 
                                                      >= 
                                                      (0x0000007fU 
                                                       & (IData)(
                                                                 (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                                  >> 0x00000022U))))) 
                                                  << 7U) 
                                                 | ((0x18U 
                                                     == 
                                                     (0x0000007fU 
                                                      & (IData)(
                                                                (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                                 >> 0x00000022U)))) 
                                                    << 6U)))) 
                                  | ((((0x17U == (0x0000007fU 
                                                  & (IData)(
                                                            (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                             >> 0x00000022U)))) 
                                       << 5U) | (((0x16U 
                                                   == 
                                                   (0x0000007fU 
                                                    & (IData)(
                                                              (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                               >> 0x00000022U)))) 
                                                  << 4U) 
                                                 | ((0x12U 
                                                     == 
                                                     (0x0000007fU 
                                                      & (IData)(
                                                                (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                                 >> 0x00000022U)))) 
                                                    << 3U))) 
                                     | (((0x11U == 
                                          (0x0000007fU 
                                           & (IData)(
                                                     (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                      >> 0x00000022U)))) 
                                         << 2U) | (
                                                   ((0x10U 
                                                     == 
                                                     (0x0000007fU 
                                                      & (IData)(
                                                                (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                                 >> 0x00000022U)))) 
                                                    << 1U) 
                                                   | ((4U 
                                                       <= 
                                                       (0x0000007fU 
                                                        & (IData)(
                                                                  (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                                   >> 0x00000022U)))) 
                                                      & (5U 
                                                         >= 
                                                         (0x0000007fU 
                                                          & (IData)(
                                                                    (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                                     >> 0x00000022U))))))))))))) {
            if ((0U != (((((((0x3dU == (0x0000007fU 
                                        & (IData)((vlSelfRef.ariane_testharness__DOT__debug_req 
                                                   >> 0x00000022U)))) 
                             << 3U) | ((0x3cU == (0x0000007fU 
                                                  & (IData)(
                                                            (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                             >> 0x00000022U)))) 
                                       << 2U)) | ((
                                                   (0x3aU 
                                                    == 
                                                    (0x0000007fU 
                                                     & (IData)(
                                                               (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                                >> 0x00000022U)))) 
                                                   << 1U) 
                                                  | (0x39U 
                                                     == 
                                                     (0x0000007fU 
                                                      & (IData)(
                                                                (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                                 >> 0x00000022U)))))) 
                          << 9U) | (((0x38U == (0x0000007fU 
                                                & (IData)(
                                                          (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                           >> 0x00000022U)))) 
                                     << 8U) | ((((0x20U 
                                                  <= 
                                                  (0x0000007fU 
                                                   & (IData)(
                                                             (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                              >> 0x00000022U)))) 
                                                 & (0x27U 
                                                    >= 
                                                    (0x0000007fU 
                                                     & (IData)(
                                                               (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                                >> 0x00000022U))))) 
                                                << 7U) 
                                               | ((0x18U 
                                                   == 
                                                   (0x0000007fU 
                                                    & (IData)(
                                                              (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                               >> 0x00000022U)))) 
                                                  << 6U)))) 
                        | ((((0x17U == (0x0000007fU 
                                        & (IData)((vlSelfRef.ariane_testharness__DOT__debug_req 
                                                   >> 0x00000022U)))) 
                             << 5U) | (((0x16U == (0x0000007fU 
                                                   & (IData)(
                                                             (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                              >> 0x00000022U)))) 
                                        << 4U) | ((0x12U 
                                                   == 
                                                   (0x0000007fU 
                                                    & (IData)(
                                                              (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                               >> 0x00000022U)))) 
                                                  << 3U))) 
                           | (((0x11U == (0x0000007fU 
                                          & (IData)(
                                                    (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                     >> 0x00000022U)))) 
                               << 2U) | (((0x10U == 
                                           (0x0000007fU 
                                            & (IData)(
                                                      (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                       >> 0x00000022U)))) 
                                          << 1U) | 
                                         ((4U <= (0x0000007fU 
                                                  & (IData)(
                                                            (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                             >> 0x00000022U)))) 
                                          & (5U >= 
                                             (0x0000007fU 
                                              & (IData)(
                                                        (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                         >> 0x00000022U))))))))))) {
                if (VL_UNLIKELY((vlSymsp->_vm_contextp__->assertOn()))) {
                    VL_WRITEF_NX("[%0t] %%Error: dm_csrs.sv:360: Assertion failed in %m: unique case, but multiple matches found for '8'h%X'\n",4, 'M',vlSymsp->name(),"ariane_testharness.i_dm_top.i_dm_csrs.csr_read_write", 'T',-12
                                 , '#',64,VL_TIME_UNITED_Q(1)
                                 , '#',8,(0x0000007fU 
                                          & (IData)(
                                                    (vlSelfRef.ariane_testharness__DOT__debug_req 
                                                     >> 0x00000022U))));
                    VL_STOP_MT("/home/kiman/riscv-tools/cva6-pulp-v1.0.0/corev_apu/riscv-dbg/src/dm_csrs.sv", 360, "");
                }
            }
        }
    }
    if (((IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__exception) 
         | ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2653) 
            | (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2654)))) {
        vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__cmderr_d 
            = ((IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__exception)
                ? 3U : ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2653)
                         ? 2U : (4U & (- (IData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2654))))));
    }
    if (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__data_valid) {
        vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__data_d 
            = vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__data_mem_csrs;
    }
    if ((2U & vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmcontrol_q)) {
        vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__havereset_d_aligned 
            = (1U | (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__havereset_d_aligned));
    }
    if (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__sberror_valid) {
        vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_d 
            = ((0xffff8fffU & vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_d) 
               | (0x00003000U & ((- (IData)((IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__sberror_valid))) 
                                 << 0x0000000cU)));
    }
    if (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__sbdata_valid) {
        vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbdata_d 
            = ((8U & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_axi_master__DOT__state_q))
                ? ((4U & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_axi_master__DOT__state_q))
                    ? vlSelfRef.ariane_testharness__DOT__i_dm_axi_master__DOT__cache_line_q
                    : ((2U & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_axi_master__DOT__state_q))
                        ? vlSelfRef.ariane_testharness__DOT__i_dm_axi_master__DOT__cache_line_q
                        : ((1U & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_axi_master__DOT__state_q))
                            ? vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2061
                            : vlSelfRef.ariane_testharness__DOT__i_dm_axi_master__DOT__cache_line_q)))
                : ((4U & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_axi_master__DOT__state_q))
                    ? vlSelfRef.ariane_testharness__DOT__i_dm_axi_master__DOT__cache_line_q
                    : ((2U & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_axi_master__DOT__state_q))
                        ? vlSelfRef.ariane_testharness__DOT__i_dm_axi_master__DOT__cache_line_q
                        : ((1U & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_axi_master__DOT__state_q))
                            ? ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_408)
                                ? ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_503)
                                    ? vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2061
                                    : ((2U == (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_axi_master__DOT__amo_q))
                                        ? (((2U == (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_axi_master__DOT__size_q))
                                             ? 0x0000000100000001ULL
                                             : 1ULL) 
                                           & (- (QData)((IData)(
                                                                (1U 
                                                                 != 
                                                                 (3U 
                                                                  & vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__data_nodes__BRA__69__03a0__KET__[2U]))))))
                                        : vlSelfRef.ariane_testharness__DOT__i_dm_axi_master__DOT__cache_line_q))
                                : vlSelfRef.ariane_testharness__DOT__i_dm_axi_master__DOT__cache_line_q)
                            : vlSelfRef.ariane_testharness__DOT__i_dm_axi_master__DOT__cache_line_q))));
    }
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmcontrol_d 
        = (0xfbffffffU & vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmcontrol_d);
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmcontrol_d 
        = (0xdfffffffU & vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmcontrol_d);
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmcontrol_d 
        = (0xfffffff3U & vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmcontrol_d);
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmcontrol_d 
        = (0xf7ffffffU & vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmcontrol_d);
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmcontrol_d 
        = (0xffffffcfU & vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmcontrol_d);
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmcontrol_d 
        = (0xefffffffU & vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmcontrol_d);
    if ((1U & ((~ (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmcontrol_q 
                   >> 0x0000001eU)) & (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmcontrol_d 
                                       >> 0x0000001eU)))) {
        vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__clear_resumeack = 1U;
    }
    if (((vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmcontrol_q 
          >> 0x0000001eU) & (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_mem__DOT__resuming_q))) {
        vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmcontrol_d 
            = (0xbfffffffU & vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmcontrol_d);
    }
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_d 
        = (0x20000000U | (0x1fffffffU & vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_d));
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_d 
        = ((0xffdfffffU & vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_d) 
           | ((0U != (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_sba__DOT__state_q)) 
              << 0x00000015U));
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_d 
        = (0x00000808U | (0xfffff000U & vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_d));
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_d 
        = (0x00060000U | (0xfff1ffffU & vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__sbcs_d));
    vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__i_fifo__DOT__i_fifo_v3__DOT__mem_n 
        = vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__i_fifo__DOT__i_fifo_v3__DOT__mem_q;
    if (((IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__resp_queue_push) 
         & (2U != (IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__i_fifo__DOT__i_fifo_v3__DOT__status_cnt_q)))) {
        vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__i_fifo__DOT__i_fifo_v3__DOT__mem_n 
            = (((~ (0x00000000ffffffffULL << (0x0000003fU 
                                              & ((IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__i_fifo__DOT__i_fifo_v3__DOT__write_pointer_q) 
                                                 << 5U)))) 
                & vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__i_fifo__DOT__i_fifo_v3__DOT__mem_n) 
               | ((QData)((IData)(ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__resp_queue_data)) 
                  << (0x0000003fU & ((IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__i_fifo__DOT__i_fifo_v3__DOT__write_pointer_q) 
                                     << 5U))));
    }
}

void Variane_testharness___024root___nba_comb__TOP__38(Variane_testharness___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Variane_testharness___024root___nba_comb__TOP__38\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*0:0*/ ariane_testharness__DOT__i_cva6_rvfi__DOT____VlemCall_0__is_rd_fpr;
    CData/*0:0*/ ariane_testharness__DOT__i_cva6_rvfi__DOT__unnamedblk1__DOT__unnamedblk2__DOT__exception;
    ariane_testharness__DOT__i_cva6_rvfi__DOT__unnamedblk1__DOT__unnamedblk2__DOT__exception = 0;
    CData/*0:0*/ __Vfunc_is_rd_fpr__341__Vfuncout;
    __Vfunc_is_rd_fpr__341__Vfuncout = 0;
    CData/*7:0*/ __Vfunc_is_rd_fpr__341__op;
    __Vfunc_is_rd_fpr__341__op = 0;
    IData/*31:0*/ __VExpandSel_Lsb_1;
    IData/*31:0*/ __VExpandSel_Lsb_2;
    IData/*31:0*/ __VExpandSel_Lsb_3;
    IData/*31:0*/ __VExpandSel_Lsb_4;
    IData/*31:0*/ __VExpandSel_Lsb_5;
    IData/*31:0*/ __VExpandSel_Lsb_6;
    IData/*31:0*/ __VExpandSel_Lsb_7;
    IData/*31:0*/ __VExpandSel_Lsb_8;
    IData/*31:0*/ __VExpandSel_Lsb_9;
    IData/*31:0*/ __VExpandSel_Lsb_10;
    IData/*31:0*/ __VExpandSel_Lsb_11;
    IData/*31:0*/ __VExpandSel_Lsb_12;
    IData/*31:0*/ __VExpandSel_Lsb_13;
    IData/*31:0*/ __VExpandSel_Lsb_14;
    // Body
    ariane_testharness__DOT__i_cva6_rvfi__DOT__unnamedblk1__DOT__unnamedblk2__DOT__exception 
        = (1U & ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[9U] 
                  >> 0x00000013U) & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[0U]));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[23U] 
        = ((0xbfffffffU & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[23U]) 
           | (0x40000000U & ((((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_ack) 
                               & (~ vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[0U])) 
                              | ((IData)(ariane_testharness__DOT__i_cva6_rvfi__DOT__unnamedblk1__DOT__unnamedblk2__DOT__exception) 
                                 & (((0x000000000000000bULL 
                                      == (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[7U])) 
                                           << 0x00000035U) 
                                          | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[6U])) 
                                              << 0x00000015U) 
                                             | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[5U])) 
                                                >> 0x0000000bU)))) 
                                     | (9ULL == (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[7U])) 
                                                  << 0x00000035U) 
                                                 | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[6U])) 
                                                     << 0x00000015U) 
                                                    | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[5U])) 
                                                       >> 0x0000000bU))))) 
                                    | (8ULL == (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[7U])) 
                                                 << 0x00000035U) 
                                                | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[6U])) 
                                                    << 0x00000015U) 
                                                   | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[5U])) 
                                                      >> 0x0000000bU))))))) 
                             << 0x0000001eU)));
    __VExpandSel_Lsb_1 = (0x00000fffU & ((IData)(0x00000130U) 
                                         * (7U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_scoreboard__DOT__commit_pointer_q))));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[20U] 
        = ((0x3fffffffU & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[20U]) 
           | ((((0U == (0x0000001fU & ((IData)(0x00000130U) 
                                       * (7U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_scoreboard__DOT__commit_pointer_q)))))
                 ? 0U : (vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                         [(((IData)(0x0000001fU) + __VExpandSel_Lsb_1) 
                           >> 5U)] << ((IData)(0x00000020U) 
                                       - (0x0000001fU 
                                          & ((IData)(0x00000130U) 
                                             * (7U 
                                                & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_scoreboard__DOT__commit_pointer_q))))))) 
               | (vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                  [(__VExpandSel_Lsb_1 >> 5U)] >> (0x0000001fU 
                                                   & ((IData)(0x00000130U) 
                                                      * 
                                                      (7U 
                                                       & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_scoreboard__DOT__commit_pointer_q)))))) 
              << 0x0000001eU));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[21U] 
        = ((0xc0000000U & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[21U]) 
           | ((((0U == (0x0000001fU & ((IData)(0x00000130U) 
                                       * (7U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_scoreboard__DOT__commit_pointer_q)))))
                 ? 0U : (vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                         [(((IData)(0x0000001fU) + __VExpandSel_Lsb_1) 
                           >> 5U)] << ((IData)(0x00000020U) 
                                       - (0x0000001fU 
                                          & ((IData)(0x00000130U) 
                                             * (7U 
                                                & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_scoreboard__DOT__commit_pointer_q))))))) 
               | (vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                  [(__VExpandSel_Lsb_1 >> 5U)] >> (0x0000001fU 
                                                   & ((IData)(0x00000130U) 
                                                      * 
                                                      (7U 
                                                       & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_scoreboard__DOT__commit_pointer_q)))))) 
              >> 2U));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[18U] 
        = ((0x1fffffffU & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[18U]) 
           | ((IData)((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[7U])) 
                        << 0x00000035U) | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[6U])) 
                                            << 0x00000015U) 
                                           | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[5U])) 
                                              >> 0x0000000bU)))) 
              << 0x0000001dU));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[19U] 
        = (((IData)((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[7U])) 
                      << 0x00000035U) | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[6U])) 
                                          << 0x00000015U) 
                                         | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[5U])) 
                                            >> 0x0000000bU)))) 
            >> 3U) | ((IData)(((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[7U])) 
                                 << 0x00000035U) | 
                                (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[6U])) 
                                  << 0x00000015U) | 
                                 ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[5U])) 
                                  >> 0x0000000bU))) 
                               >> 0x00000020U)) << 0x0000001dU));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[20U] 
        = ((0xc0000000U & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[20U]) 
           | (((IData)(((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[7U])) 
                          << 0x00000035U) | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[6U])) 
                                              << 0x00000015U) 
                                             | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[5U])) 
                                                >> 0x0000000bU))) 
                        >> 0x00000020U)) >> 3U) | ((IData)(ariane_testharness__DOT__i_cva6_rvfi__DOT__unnamedblk1__DOT__unnamedblk2__DOT__exception) 
                                                   << 0x0000001dU)));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[18U] 
        = (0x01000000U | ((0xf803ffffU & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[18U]) 
                          | ((((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__debug_mode_q)
                                ? 2U : (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__priv_lvl)) 
                              << 0x00000019U) | (0x007c0000U 
                                                 & ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[12U] 
                                                     << 0x00000014U) 
                                                    | (0x000c0000U 
                                                       & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[11U] 
                                                          >> 0x0000000cU)))))));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[18U] 
        = ((0xfffc1fffU & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[18U]) 
           | (0x0003e000U & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[11U] 
                             >> 0x0000000cU)));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[14U] 
        = ((0xffffe0ffU & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[14U]) 
           | (0x00001f00U & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[11U] 
                             >> 0x0000000cU)));
    __Vfunc_is_rd_fpr__341__op = (0x000000ffU & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[12U] 
                                                 >> 3U));
    __Vfunc_is_rd_fpr__341__Vfuncout = 0;
    __Vfunc_is_rd_fpr__341__Vfuncout = ((((((((((0x61U 
                                                 <= (IData)(__Vfunc_is_rd_fpr__341__op)) 
                                                && (0x64U 
                                                    >= (IData)(__Vfunc_is_rd_fpr__341__op))) 
                                               || ((0x69U 
                                                    <= (IData)(__Vfunc_is_rd_fpr__341__op)) 
                                                   && (0x72U 
                                                       >= (IData)(__Vfunc_is_rd_fpr__341__op)))) 
                                              || (0x74U 
                                                  == (IData)(__Vfunc_is_rd_fpr__341__op))) 
                                             || (0x75U 
                                                 == (IData)(__Vfunc_is_rd_fpr__341__op))) 
                                            || (0x76U 
                                                == (IData)(__Vfunc_is_rd_fpr__341__op))) 
                                           || (0x78U 
                                               == (IData)(__Vfunc_is_rd_fpr__341__op))) 
                                          || ((0x7bU 
                                               <= (IData)(__Vfunc_is_rd_fpr__341__op)) 
                                              && (0x7fU 
                                                  >= (IData)(__Vfunc_is_rd_fpr__341__op)))) 
                                         || ((0x86U 
                                              <= (IData)(__Vfunc_is_rd_fpr__341__op)) 
                                             && (0x89U 
                                                 >= (IData)(__Vfunc_is_rd_fpr__341__op)))) 
                                        || (0xb8U == (IData)(__Vfunc_is_rd_fpr__341__op)));
    ariane_testharness__DOT__i_cva6_rvfi__DOT____VlemCall_0__is_rd_fpr 
        = __Vfunc_is_rd_fpr__341__Vfuncout;
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[10U] 
        = ((0x000000ffU & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[10U]) 
           | ((IData)((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[14U])) 
                        << 0x0000002eU) | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[13U])) 
                                            << 0x0000000eU) 
                                           | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[12U])) 
                                              >> 0x00000012U)))) 
              << 8U));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[11U] 
        = (((IData)((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[14U])) 
                      << 0x0000002eU) | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[13U])) 
                                          << 0x0000000eU) 
                                         | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[12U])) 
                                            >> 0x00000012U)))) 
            >> 0x00000018U) | ((IData)(((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[14U])) 
                                          << 0x0000002eU) 
                                         | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[13U])) 
                                             << 0x0000000eU) 
                                            | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[12U])) 
                                               >> 0x00000012U))) 
                                        >> 0x00000020U)) 
                               << 8U));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[12U] 
        = (((IData)(((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[14U])) 
                       << 0x0000002eU) | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[13U])) 
                                           << 0x0000000eU) 
                                          | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[12U])) 
                                             >> 0x00000012U))) 
                     >> 0x00000020U)) >> 0x00000018U) 
           | ((IData)(((IData)(ariane_testharness__DOT__i_cva6_rvfi__DOT____VlemCall_0__is_rd_fpr)
                        ? (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[11U])) 
                            << 0x0000002cU) | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[10U])) 
                                                << 0x0000000cU) 
                                               | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[9U])) 
                                                  >> 0x00000014U)))
                        : (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__wdata_commit_id[1U])) 
                            << 0x00000020U) | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__wdata_commit_id[0U]))))) 
              << 8U));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[13U] 
        = (((IData)(((IData)(ariane_testharness__DOT__i_cva6_rvfi__DOT____VlemCall_0__is_rd_fpr)
                      ? (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[11U])) 
                          << 0x0000002cU) | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[10U])) 
                                              << 0x0000000cU) 
                                             | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[9U])) 
                                                >> 0x00000014U)))
                      : (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__wdata_commit_id[1U])) 
                          << 0x00000020U) | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__wdata_commit_id[0U]))))) 
            >> 0x00000018U) | ((IData)((((IData)(ariane_testharness__DOT__i_cva6_rvfi__DOT____VlemCall_0__is_rd_fpr)
                                          ? (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[11U])) 
                                              << 0x0000002cU) 
                                             | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[10U])) 
                                                 << 0x0000000cU) 
                                                | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[9U])) 
                                                   >> 0x00000014U)))
                                          : (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__wdata_commit_id[1U])) 
                                              << 0x00000020U) 
                                             | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__wdata_commit_id[0U])))) 
                                        >> 0x00000020U)) 
                               << 8U));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[14U] 
        = ((0xffffff00U & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[14U]) 
           | ((IData)((((IData)(ariane_testharness__DOT__i_cva6_rvfi__DOT____VlemCall_0__is_rd_fpr)
                         ? (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[11U])) 
                             << 0x0000002cU) | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[10U])) 
                                                 << 0x0000000cU) 
                                                | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[9U])) 
                                                   >> 0x00000014U)))
                         : (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__wdata_commit_id[1U])) 
                             << 0x00000020U) | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__wdata_commit_id[0U])))) 
                       >> 0x00000020U)) >> 0x00000018U));
    __VExpandSel_Lsb_2 = ((IData)(0x00000070U) + (0x00000fffU 
                                                  & ((IData)(0x00000130U) 
                                                     * 
                                                     (7U 
                                                      & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_scoreboard__DOT__commit_pointer_q)))));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[6U] 
        = ((0x000000ffU & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[6U]) 
           | ((IData)((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                        [(((IData)(0x0000003fU) 
                                           + __VExpandSel_Lsb_2) 
                                          >> 5U)])) 
                        << ((0U == (0x0000001fU & __VExpandSel_Lsb_2))
                             ? 0x00000020U : ((IData)(0x00000040U) 
                                              - (0x0000001fU 
                                                 & __VExpandSel_Lsb_2)))) 
                       | (((0U == (0x0000001fU & __VExpandSel_Lsb_2))
                            ? 0ULL : ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                      [
                                                      (((IData)(0x0000001fU) 
                                                        + __VExpandSel_Lsb_2) 
                                                       >> 5U)])) 
                                      << ((IData)(0x00000020U) 
                                          - (0x0000001fU 
                                             & __VExpandSel_Lsb_2)))) 
                          | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                             [(__VExpandSel_Lsb_2 
                                               >> 5U)])) 
                             >> (0x0000001fU & __VExpandSel_Lsb_2))))) 
              << 8U));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[7U] 
        = (((IData)((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                      [(((IData)(0x0000003fU) 
                                         + __VExpandSel_Lsb_2) 
                                        >> 5U)])) << 
                      ((0U == (0x0000001fU & __VExpandSel_Lsb_2))
                        ? 0x00000020U : ((IData)(0x00000040U) 
                                         - (0x0000001fU 
                                            & __VExpandSel_Lsb_2)))) 
                     | (((0U == (0x0000001fU & __VExpandSel_Lsb_2))
                          ? 0ULL : ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                    [
                                                    (((IData)(0x0000001fU) 
                                                      + __VExpandSel_Lsb_2) 
                                                     >> 5U)])) 
                                    << ((IData)(0x00000020U) 
                                        - (0x0000001fU 
                                           & __VExpandSel_Lsb_2)))) 
                        | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                           [(__VExpandSel_Lsb_2 
                                             >> 5U)])) 
                           >> (0x0000001fU & __VExpandSel_Lsb_2))))) 
            >> 0x00000018U) | ((IData)(((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                          [
                                                          (((IData)(0x0000003fU) 
                                                            + __VExpandSel_Lsb_2) 
                                                           >> 5U)])) 
                                          << ((0U == 
                                               (0x0000001fU 
                                                & __VExpandSel_Lsb_2))
                                               ? 0x00000020U
                                               : ((IData)(0x00000040U) 
                                                  - 
                                                  (0x0000001fU 
                                                   & __VExpandSel_Lsb_2)))) 
                                         | (((0U == 
                                              (0x0000001fU 
                                               & __VExpandSel_Lsb_2))
                                              ? 0ULL
                                              : ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                                 [
                                                                 (((IData)(0x0000001fU) 
                                                                   + __VExpandSel_Lsb_2) 
                                                                  >> 5U)])) 
                                                 << 
                                                 ((IData)(0x00000020U) 
                                                  - 
                                                  (0x0000001fU 
                                                   & __VExpandSel_Lsb_2)))) 
                                            | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                               [
                                                               (__VExpandSel_Lsb_2 
                                                                >> 5U)])) 
                                               >> (0x0000001fU 
                                                   & __VExpandSel_Lsb_2)))) 
                                        >> 0x00000020U)) 
                               << 8U));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[8U] 
        = ((0xffffff00U & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[8U]) 
           | ((IData)(((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                         [(((IData)(0x0000003fU) 
                                            + __VExpandSel_Lsb_2) 
                                           >> 5U)])) 
                         << ((0U == (0x0000001fU & __VExpandSel_Lsb_2))
                              ? 0x00000020U : ((IData)(0x00000040U) 
                                               - (0x0000001fU 
                                                  & __VExpandSel_Lsb_2)))) 
                        | (((0U == (0x0000001fU & __VExpandSel_Lsb_2))
                             ? 0ULL : ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                       [
                                                       (((IData)(0x0000001fU) 
                                                         + __VExpandSel_Lsb_2) 
                                                        >> 5U)])) 
                                       << ((IData)(0x00000020U) 
                                           - (0x0000001fU 
                                              & __VExpandSel_Lsb_2)))) 
                           | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                              [(__VExpandSel_Lsb_2 
                                                >> 5U)])) 
                              >> (0x0000001fU & __VExpandSel_Lsb_2)))) 
                       >> 0x00000020U)) >> 0x00000018U));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[4U] 
        = ((0x0000ffffU & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[4U]) 
           | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__rvfi_mem_paddr) 
              << 0x00000010U));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[5U] 
        = (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__rvfi_mem_paddr) 
            >> 0x00000010U) | ((IData)((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__rvfi_mem_paddr 
                                        >> 0x00000020U)) 
                               << 0x00000010U));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[6U] 
        = ((0xffffff00U & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[6U]) 
           | ((IData)((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__rvfi_mem_paddr 
                       >> 0x00000020U)) >> 0x00000010U));
    __VExpandSel_Lsb_3 = ((IData)(0x00000060U) + (0x00000fffU 
                                                  & ((IData)(0x00000130U) 
                                                     * 
                                                     (7U 
                                                      & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_scoreboard__DOT__commit_pointer_q)))));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[4U] 
        = ((0xffffff00U & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[4U]) 
           | (0x000000ffU & (((0U == (0x0000001fU & __VExpandSel_Lsb_3))
                               ? 0U : (vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                       [(((IData)(7U) 
                                          + __VExpandSel_Lsb_3) 
                                         >> 5U)] << 
                                       ((IData)(0x00000020U) 
                                        - (0x0000001fU 
                                           & __VExpandSel_Lsb_3)))) 
                             | (vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                [(__VExpandSel_Lsb_3 
                                  >> 5U)] >> (0x0000001fU 
                                              & __VExpandSel_Lsb_3)))));
    __VExpandSel_Lsb_4 = ((IData)(0x00000020U) + (0x00000fffU 
                                                  & ((IData)(0x00000130U) 
                                                     * 
                                                     (7U 
                                                      & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_scoreboard__DOT__commit_pointer_q)))));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[0U] 
        = (IData)((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                    [(((IData)(0x0000003fU) 
                                       + __VExpandSel_Lsb_4) 
                                      >> 5U)])) << 
                    ((0U == (0x0000001fU & __VExpandSel_Lsb_4))
                      ? 0x00000020U : ((IData)(0x00000040U) 
                                       - (0x0000001fU 
                                          & __VExpandSel_Lsb_4)))) 
                   | (((0U == (0x0000001fU & __VExpandSel_Lsb_4))
                        ? 0ULL : ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                  [
                                                  (((IData)(0x0000001fU) 
                                                    + __VExpandSel_Lsb_4) 
                                                   >> 5U)])) 
                                  << ((IData)(0x00000020U) 
                                      - (0x0000001fU 
                                         & __VExpandSel_Lsb_4)))) 
                      | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                         [(__VExpandSel_Lsb_4 
                                           >> 5U)])) 
                         >> (0x0000001fU & __VExpandSel_Lsb_4)))));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[1U] 
        = (IData)(((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                     [(((IData)(0x0000003fU) 
                                        + __VExpandSel_Lsb_4) 
                                       >> 5U)])) << 
                     ((0U == (0x0000001fU & __VExpandSel_Lsb_4))
                       ? 0x00000020U : ((IData)(0x00000040U) 
                                        - (0x0000001fU 
                                           & __VExpandSel_Lsb_4)))) 
                    | (((0U == (0x0000001fU & __VExpandSel_Lsb_4))
                         ? 0ULL : ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                   [
                                                   (((IData)(0x0000001fU) 
                                                     + __VExpandSel_Lsb_4) 
                                                    >> 5U)])) 
                                   << ((IData)(0x00000020U) 
                                       - (0x0000001fU 
                                          & __VExpandSel_Lsb_4)))) 
                       | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                          [(__VExpandSel_Lsb_4 
                                            >> 5U)])) 
                          >> (0x0000001fU & __VExpandSel_Lsb_4)))) 
                   >> 0x00000020U));
    __VExpandSel_Lsb_5 = ((IData)(0x00000068U) + (0x00000fffU 
                                                  & ((IData)(0x00000130U) 
                                                     * 
                                                     (7U 
                                                      & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_scoreboard__DOT__commit_pointer_q)))));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[4U] 
        = ((0xffff00ffU & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[4U]) 
           | (0x0000ff00U & ((((0U == (0x0000001fU 
                                       & __VExpandSel_Lsb_5))
                                ? 0U : (vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                        [(((IData)(7U) 
                                           + __VExpandSel_Lsb_5) 
                                          >> 5U)] << 
                                        ((IData)(0x00000020U) 
                                         - (0x0000001fU 
                                            & __VExpandSel_Lsb_5)))) 
                              | (vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                 [(__VExpandSel_Lsb_5 
                                   >> 5U)] >> (0x0000001fU 
                                               & __VExpandSel_Lsb_5))) 
                             << 8U)));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[2U] 
        = (IData)((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[11U])) 
                    << 0x0000002cU) | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[10U])) 
                                        << 0x0000000cU) 
                                       | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[9U])) 
                                          >> 0x00000014U))));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[3U] 
        = (IData)(((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[11U])) 
                     << 0x0000002cU) | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[10U])) 
                                         << 0x0000000cU) 
                                        | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[9U])) 
                                           >> 0x00000014U))) 
                   >> 0x00000020U));
    __VExpandSel_Lsb_6 = ((IData)(0x000000f0U) + (0x00000fffU 
                                                  & ((IData)(0x00000130U) 
                                                     * 
                                                     (7U 
                                                      & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_scoreboard__DOT__commit_pointer_q)))));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[16U] 
        = ((0x00001fffU & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[16U]) 
           | ((IData)((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                        [(((IData)(0x0000003fU) 
                                           + __VExpandSel_Lsb_6) 
                                          >> 5U)])) 
                        << ((0U == (0x0000001fU & __VExpandSel_Lsb_6))
                             ? 0x00000020U : ((IData)(0x00000040U) 
                                              - (0x0000001fU 
                                                 & __VExpandSel_Lsb_6)))) 
                       | (((0U == (0x0000001fU & __VExpandSel_Lsb_6))
                            ? 0ULL : ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                      [
                                                      (((IData)(0x0000001fU) 
                                                        + __VExpandSel_Lsb_6) 
                                                       >> 5U)])) 
                                      << ((IData)(0x00000020U) 
                                          - (0x0000001fU 
                                             & __VExpandSel_Lsb_6)))) 
                          | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                             [(__VExpandSel_Lsb_6 
                                               >> 5U)])) 
                             >> (0x0000001fU & __VExpandSel_Lsb_6))))) 
              << 0x0000000dU));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[17U] 
        = (((IData)((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                      [(((IData)(0x0000003fU) 
                                         + __VExpandSel_Lsb_6) 
                                        >> 5U)])) << 
                      ((0U == (0x0000001fU & __VExpandSel_Lsb_6))
                        ? 0x00000020U : ((IData)(0x00000040U) 
                                         - (0x0000001fU 
                                            & __VExpandSel_Lsb_6)))) 
                     | (((0U == (0x0000001fU & __VExpandSel_Lsb_6))
                          ? 0ULL : ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                    [
                                                    (((IData)(0x0000001fU) 
                                                      + __VExpandSel_Lsb_6) 
                                                     >> 5U)])) 
                                    << ((IData)(0x00000020U) 
                                        - (0x0000001fU 
                                           & __VExpandSel_Lsb_6)))) 
                        | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                           [(__VExpandSel_Lsb_6 
                                             >> 5U)])) 
                           >> (0x0000001fU & __VExpandSel_Lsb_6))))) 
            >> 0x00000013U) | ((IData)(((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                          [
                                                          (((IData)(0x0000003fU) 
                                                            + __VExpandSel_Lsb_6) 
                                                           >> 5U)])) 
                                          << ((0U == 
                                               (0x0000001fU 
                                                & __VExpandSel_Lsb_6))
                                               ? 0x00000020U
                                               : ((IData)(0x00000040U) 
                                                  - 
                                                  (0x0000001fU 
                                                   & __VExpandSel_Lsb_6)))) 
                                         | (((0U == 
                                              (0x0000001fU 
                                               & __VExpandSel_Lsb_6))
                                              ? 0ULL
                                              : ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                                 [
                                                                 (((IData)(0x0000001fU) 
                                                                   + __VExpandSel_Lsb_6) 
                                                                  >> 5U)])) 
                                                 << 
                                                 ((IData)(0x00000020U) 
                                                  - 
                                                  (0x0000001fU 
                                                   & __VExpandSel_Lsb_6)))) 
                                            | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                               [
                                                               (__VExpandSel_Lsb_6 
                                                                >> 5U)])) 
                                               >> (0x0000001fU 
                                                   & __VExpandSel_Lsb_6)))) 
                                        >> 0x00000020U)) 
                               << 0x0000000dU));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[18U] 
        = ((0xffffe000U & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[18U]) 
           | ((IData)(((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                         [(((IData)(0x0000003fU) 
                                            + __VExpandSel_Lsb_6) 
                                           >> 5U)])) 
                         << ((0U == (0x0000001fU & __VExpandSel_Lsb_6))
                              ? 0x00000020U : ((IData)(0x00000040U) 
                                               - (0x0000001fU 
                                                  & __VExpandSel_Lsb_6)))) 
                        | (((0U == (0x0000001fU & __VExpandSel_Lsb_6))
                             ? 0ULL : ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                       [
                                                       (((IData)(0x0000001fU) 
                                                         + __VExpandSel_Lsb_6) 
                                                        >> 5U)])) 
                                       << ((IData)(0x00000020U) 
                                           - (0x0000001fU 
                                              & __VExpandSel_Lsb_6)))) 
                           | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                              [(__VExpandSel_Lsb_6 
                                                >> 5U)])) 
                              >> (0x0000001fU & __VExpandSel_Lsb_6)))) 
                       >> 0x00000020U)) >> 0x00000013U));
    __VExpandSel_Lsb_7 = ((IData)(0x000000b0U) + (0x00000fffU 
                                                  & ((IData)(0x00000130U) 
                                                     * 
                                                     (7U 
                                                      & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_scoreboard__DOT__commit_pointer_q)))));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[14U] 
        = ((0x00001fffU & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[14U]) 
           | ((IData)((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                        [(((IData)(0x0000003fU) 
                                           + __VExpandSel_Lsb_7) 
                                          >> 5U)])) 
                        << ((0U == (0x0000001fU & __VExpandSel_Lsb_7))
                             ? 0x00000020U : ((IData)(0x00000040U) 
                                              - (0x0000001fU 
                                                 & __VExpandSel_Lsb_7)))) 
                       | (((0U == (0x0000001fU & __VExpandSel_Lsb_7))
                            ? 0ULL : ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                      [
                                                      (((IData)(0x0000001fU) 
                                                        + __VExpandSel_Lsb_7) 
                                                       >> 5U)])) 
                                      << ((IData)(0x00000020U) 
                                          - (0x0000001fU 
                                             & __VExpandSel_Lsb_7)))) 
                          | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                             [(__VExpandSel_Lsb_7 
                                               >> 5U)])) 
                             >> (0x0000001fU & __VExpandSel_Lsb_7))))) 
              << 0x0000000dU));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[15U] 
        = (((IData)((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                      [(((IData)(0x0000003fU) 
                                         + __VExpandSel_Lsb_7) 
                                        >> 5U)])) << 
                      ((0U == (0x0000001fU & __VExpandSel_Lsb_7))
                        ? 0x00000020U : ((IData)(0x00000040U) 
                                         - (0x0000001fU 
                                            & __VExpandSel_Lsb_7)))) 
                     | (((0U == (0x0000001fU & __VExpandSel_Lsb_7))
                          ? 0ULL : ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                    [
                                                    (((IData)(0x0000001fU) 
                                                      + __VExpandSel_Lsb_7) 
                                                     >> 5U)])) 
                                    << ((IData)(0x00000020U) 
                                        - (0x0000001fU 
                                           & __VExpandSel_Lsb_7)))) 
                        | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                           [(__VExpandSel_Lsb_7 
                                             >> 5U)])) 
                           >> (0x0000001fU & __VExpandSel_Lsb_7))))) 
            >> 0x00000013U) | ((IData)(((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                          [
                                                          (((IData)(0x0000003fU) 
                                                            + __VExpandSel_Lsb_7) 
                                                           >> 5U)])) 
                                          << ((0U == 
                                               (0x0000001fU 
                                                & __VExpandSel_Lsb_7))
                                               ? 0x00000020U
                                               : ((IData)(0x00000040U) 
                                                  - 
                                                  (0x0000001fU 
                                                   & __VExpandSel_Lsb_7)))) 
                                         | (((0U == 
                                              (0x0000001fU 
                                               & __VExpandSel_Lsb_7))
                                              ? 0ULL
                                              : ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                                 [
                                                                 (((IData)(0x0000001fU) 
                                                                   + __VExpandSel_Lsb_7) 
                                                                  >> 5U)])) 
                                                 << 
                                                 ((IData)(0x00000020U) 
                                                  - 
                                                  (0x0000001fU 
                                                   & __VExpandSel_Lsb_7)))) 
                                            | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                               [
                                                               (__VExpandSel_Lsb_7 
                                                                >> 5U)])) 
                                               >> (0x0000001fU 
                                                   & __VExpandSel_Lsb_7)))) 
                                        >> 0x00000020U)) 
                               << 0x0000000dU));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[16U] 
        = ((0xffffe000U & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[16U]) 
           | ((IData)(((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                         [(((IData)(0x0000003fU) 
                                            + __VExpandSel_Lsb_7) 
                                           >> 5U)])) 
                         << ((0U == (0x0000001fU & __VExpandSel_Lsb_7))
                              ? 0x00000020U : ((IData)(0x00000040U) 
                                               - (0x0000001fU 
                                                  & __VExpandSel_Lsb_7)))) 
                        | (((0U == (0x0000001fU & __VExpandSel_Lsb_7))
                             ? 0ULL : ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                       [
                                                       (((IData)(0x0000001fU) 
                                                         + __VExpandSel_Lsb_7) 
                                                        >> 5U)])) 
                                       << ((IData)(0x00000020U) 
                                           - (0x0000001fU 
                                              & __VExpandSel_Lsb_7)))) 
                           | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                              [(__VExpandSel_Lsb_7 
                                                >> 5U)])) 
                              >> (0x0000001fU & __VExpandSel_Lsb_7)))) 
                       >> 0x00000020U)) >> 0x00000013U));
    ariane_testharness__DOT__i_cva6_rvfi__DOT__unnamedblk1__DOT__unnamedblk2__DOT__exception 
        = (1U & ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[24U] 
                  >> 5U) & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[0U]));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[47U] 
        = ((0x1fffffffU & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[47U]) 
           | (0x20000000U & (((((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_ack) 
                                >> 1U) & (~ vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[0U])) 
                              | ((IData)(ariane_testharness__DOT__i_cva6_rvfi__DOT__unnamedblk1__DOT__unnamedblk2__DOT__exception) 
                                 & (((0x000000000000000bULL 
                                      == (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[7U])) 
                                           << 0x00000035U) 
                                          | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[6U])) 
                                              << 0x00000015U) 
                                             | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[5U])) 
                                                >> 0x0000000bU)))) 
                                     | (9ULL == (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[7U])) 
                                                  << 0x00000035U) 
                                                 | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[6U])) 
                                                     << 0x00000015U) 
                                                    | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[5U])) 
                                                       >> 0x0000000bU))))) 
                                    | (8ULL == (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[7U])) 
                                                 << 0x00000035U) 
                                                | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[6U])) 
                                                    << 0x00000015U) 
                                                   | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[5U])) 
                                                      >> 0x0000000bU))))))) 
                             << 0x0000001dU)));
    __VExpandSel_Lsb_8 = (0x00000fffU & ((IData)(0x00000130U) 
                                         * (7U & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_scoreboard__DOT__commit_pointer_q) 
                                                  >> 3U))));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[44U] 
        = ((0x1fffffffU & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[44U]) 
           | ((((0U == (0x0000001fU & __VExpandSel_Lsb_8))
                 ? 0U : (vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                         [(((IData)(0x0000001fU) + __VExpandSel_Lsb_8) 
                           >> 5U)] << ((IData)(0x00000020U) 
                                       - (0x0000001fU 
                                          & __VExpandSel_Lsb_8)))) 
               | (vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                  [(__VExpandSel_Lsb_8 >> 5U)] >> (0x0000001fU 
                                                   & __VExpandSel_Lsb_8))) 
              << 0x0000001dU));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[45U] 
        = ((0xe0000000U & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[45U]) 
           | ((((0U == (0x0000001fU & __VExpandSel_Lsb_8))
                 ? 0U : (vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                         [(((IData)(0x0000001fU) + __VExpandSel_Lsb_8) 
                           >> 5U)] << ((IData)(0x00000020U) 
                                       - (0x0000001fU 
                                          & __VExpandSel_Lsb_8)))) 
               | (vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                  [(__VExpandSel_Lsb_8 >> 5U)] >> (0x0000001fU 
                                                   & __VExpandSel_Lsb_8))) 
              >> 3U));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[42U] 
        = ((0x0fffffffU & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[42U]) 
           | ((IData)((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[7U])) 
                        << 0x00000035U) | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[6U])) 
                                            << 0x00000015U) 
                                           | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[5U])) 
                                              >> 0x0000000bU)))) 
              << 0x0000001cU));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[43U] 
        = (((IData)((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[7U])) 
                      << 0x00000035U) | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[6U])) 
                                          << 0x00000015U) 
                                         | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[5U])) 
                                            >> 0x0000000bU)))) 
            >> 4U) | ((IData)(((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[7U])) 
                                 << 0x00000035U) | 
                                (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[6U])) 
                                  << 0x00000015U) | 
                                 ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[5U])) 
                                  >> 0x0000000bU))) 
                               >> 0x00000020U)) << 0x0000001cU));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[44U] 
        = ((0xe0000000U & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[44U]) 
           | (((IData)(((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[7U])) 
                          << 0x00000035U) | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[6U])) 
                                              << 0x00000015U) 
                                             | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_commit[5U])) 
                                                >> 0x0000000bU))) 
                        >> 0x00000020U)) >> 4U) | ((IData)(ariane_testharness__DOT__i_cva6_rvfi__DOT__unnamedblk1__DOT__unnamedblk2__DOT__exception) 
                                                   << 0x0000001cU)));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[42U] 
        = (0x00800000U | ((0xfc01ffffU & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[42U]) 
                          | ((((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__debug_mode_q)
                                ? 2U : (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__priv_lvl)) 
                              << 0x00000018U) | (0x003e0000U 
                                                 & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[26U] 
                                                    << 1U)))));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[42U] 
        = ((0xfffe0fffU & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[42U]) 
           | (0x0001f000U & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[26U] 
                             << 1U)));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[38U] 
        = ((0xfffff07fU & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[38U]) 
           | (0x00000f80U & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[26U] 
                             << 1U)));
    __Vfunc_is_rd_fpr__341__op = (0x000000ffU & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[26U] 
                                                 >> 0x00000015U));
    __Vfunc_is_rd_fpr__341__Vfuncout = 0;
    __Vfunc_is_rd_fpr__341__Vfuncout = ((((((((((0x61U 
                                                 <= (IData)(__Vfunc_is_rd_fpr__341__op)) 
                                                && (0x64U 
                                                    >= (IData)(__Vfunc_is_rd_fpr__341__op))) 
                                               || ((0x69U 
                                                    <= (IData)(__Vfunc_is_rd_fpr__341__op)) 
                                                   && (0x72U 
                                                       >= (IData)(__Vfunc_is_rd_fpr__341__op)))) 
                                              || (0x74U 
                                                  == (IData)(__Vfunc_is_rd_fpr__341__op))) 
                                             || (0x75U 
                                                 == (IData)(__Vfunc_is_rd_fpr__341__op))) 
                                            || (0x76U 
                                                == (IData)(__Vfunc_is_rd_fpr__341__op))) 
                                           || (0x78U 
                                               == (IData)(__Vfunc_is_rd_fpr__341__op))) 
                                          || ((0x7bU 
                                               <= (IData)(__Vfunc_is_rd_fpr__341__op)) 
                                              && (0x7fU 
                                                  >= (IData)(__Vfunc_is_rd_fpr__341__op)))) 
                                         || ((0x86U 
                                              <= (IData)(__Vfunc_is_rd_fpr__341__op)) 
                                             && (0x89U 
                                                 >= (IData)(__Vfunc_is_rd_fpr__341__op)))) 
                                        || (0xb8U == (IData)(__Vfunc_is_rd_fpr__341__op)));
    ariane_testharness__DOT__i_cva6_rvfi__DOT____VlemCall_0__is_rd_fpr 
        = __Vfunc_is_rd_fpr__341__Vfuncout;
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[34U] 
        = ((0x0000007fU & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[34U]) 
           | ((IData)((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[29U])) 
                        << 0x0000003cU) | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[28U])) 
                                            << 0x0000001cU) 
                                           | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[27U])) 
                                              >> 4U)))) 
              << 7U));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[35U] 
        = (((IData)((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[29U])) 
                      << 0x0000003cU) | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[28U])) 
                                          << 0x0000001cU) 
                                         | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[27U])) 
                                            >> 4U)))) 
            >> 0x00000019U) | ((IData)(((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[29U])) 
                                          << 0x0000003cU) 
                                         | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[28U])) 
                                             << 0x0000001cU) 
                                            | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[27U])) 
                                               >> 4U))) 
                                        >> 0x00000020U)) 
                               << 7U));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[36U] 
        = (((IData)(((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[29U])) 
                       << 0x0000003cU) | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[28U])) 
                                           << 0x0000001cU) 
                                          | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[27U])) 
                                             >> 4U))) 
                     >> 0x00000020U)) >> 0x00000019U) 
           | ((IData)(((IData)(ariane_testharness__DOT__i_cva6_rvfi__DOT____VlemCall_0__is_rd_fpr)
                        ? (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[26U])) 
                            << 0x0000003aU) | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[25U])) 
                                                << 0x0000001aU) 
                                               | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[24U])) 
                                                  >> 6U)))
                        : (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__wdata_commit_id[3U])) 
                            << 0x00000020U) | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__wdata_commit_id[2U]))))) 
              << 7U));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[37U] 
        = (((IData)(((IData)(ariane_testharness__DOT__i_cva6_rvfi__DOT____VlemCall_0__is_rd_fpr)
                      ? (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[26U])) 
                          << 0x0000003aU) | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[25U])) 
                                              << 0x0000001aU) 
                                             | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[24U])) 
                                                >> 6U)))
                      : (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__wdata_commit_id[3U])) 
                          << 0x00000020U) | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__wdata_commit_id[2U]))))) 
            >> 0x00000019U) | ((IData)((((IData)(ariane_testharness__DOT__i_cva6_rvfi__DOT____VlemCall_0__is_rd_fpr)
                                          ? (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[26U])) 
                                              << 0x0000003aU) 
                                             | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[25U])) 
                                                 << 0x0000001aU) 
                                                | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[24U])) 
                                                   >> 6U)))
                                          : (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__wdata_commit_id[3U])) 
                                              << 0x00000020U) 
                                             | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__wdata_commit_id[2U])))) 
                                        >> 0x00000020U)) 
                               << 7U));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[38U] 
        = ((0xffffff80U & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[38U]) 
           | ((IData)((((IData)(ariane_testharness__DOT__i_cva6_rvfi__DOT____VlemCall_0__is_rd_fpr)
                         ? (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[26U])) 
                             << 0x0000003aU) | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[25U])) 
                                                 << 0x0000001aU) 
                                                | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[24U])) 
                                                   >> 6U)))
                         : (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__wdata_commit_id[3U])) 
                             << 0x00000020U) | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__wdata_commit_id[2U])))) 
                       >> 0x00000020U)) >> 0x00000019U));
    __VExpandSel_Lsb_9 = ((IData)(0x00000070U) + (0x00000fffU 
                                                  & ((IData)(0x00000130U) 
                                                     * 
                                                     (7U 
                                                      & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_scoreboard__DOT__commit_pointer_q) 
                                                         >> 3U)))));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[30U] 
        = ((0x0000007fU & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[30U]) 
           | ((IData)((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                        [(((IData)(0x0000003fU) 
                                           + __VExpandSel_Lsb_9) 
                                          >> 5U)])) 
                        << ((0U == (0x0000001fU & __VExpandSel_Lsb_9))
                             ? 0x00000020U : ((IData)(0x00000040U) 
                                              - (0x0000001fU 
                                                 & __VExpandSel_Lsb_9)))) 
                       | (((0U == (0x0000001fU & __VExpandSel_Lsb_9))
                            ? 0ULL : ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                      [
                                                      (((IData)(0x0000001fU) 
                                                        + __VExpandSel_Lsb_9) 
                                                       >> 5U)])) 
                                      << ((IData)(0x00000020U) 
                                          - (0x0000001fU 
                                             & __VExpandSel_Lsb_9)))) 
                          | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                             [(__VExpandSel_Lsb_9 
                                               >> 5U)])) 
                             >> (0x0000001fU & __VExpandSel_Lsb_9))))) 
              << 7U));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[31U] 
        = (((IData)((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                      [(((IData)(0x0000003fU) 
                                         + __VExpandSel_Lsb_9) 
                                        >> 5U)])) << 
                      ((0U == (0x0000001fU & __VExpandSel_Lsb_9))
                        ? 0x00000020U : ((IData)(0x00000040U) 
                                         - (0x0000001fU 
                                            & __VExpandSel_Lsb_9)))) 
                     | (((0U == (0x0000001fU & __VExpandSel_Lsb_9))
                          ? 0ULL : ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                    [
                                                    (((IData)(0x0000001fU) 
                                                      + __VExpandSel_Lsb_9) 
                                                     >> 5U)])) 
                                    << ((IData)(0x00000020U) 
                                        - (0x0000001fU 
                                           & __VExpandSel_Lsb_9)))) 
                        | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                           [(__VExpandSel_Lsb_9 
                                             >> 5U)])) 
                           >> (0x0000001fU & __VExpandSel_Lsb_9))))) 
            >> 0x00000019U) | ((IData)(((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                          [
                                                          (((IData)(0x0000003fU) 
                                                            + __VExpandSel_Lsb_9) 
                                                           >> 5U)])) 
                                          << ((0U == 
                                               (0x0000001fU 
                                                & __VExpandSel_Lsb_9))
                                               ? 0x00000020U
                                               : ((IData)(0x00000040U) 
                                                  - 
                                                  (0x0000001fU 
                                                   & __VExpandSel_Lsb_9)))) 
                                         | (((0U == 
                                              (0x0000001fU 
                                               & __VExpandSel_Lsb_9))
                                              ? 0ULL
                                              : ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                                 [
                                                                 (((IData)(0x0000001fU) 
                                                                   + __VExpandSel_Lsb_9) 
                                                                  >> 5U)])) 
                                                 << 
                                                 ((IData)(0x00000020U) 
                                                  - 
                                                  (0x0000001fU 
                                                   & __VExpandSel_Lsb_9)))) 
                                            | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                               [
                                                               (__VExpandSel_Lsb_9 
                                                                >> 5U)])) 
                                               >> (0x0000001fU 
                                                   & __VExpandSel_Lsb_9)))) 
                                        >> 0x00000020U)) 
                               << 7U));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[32U] 
        = ((0xffffff80U & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[32U]) 
           | ((IData)(((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                         [(((IData)(0x0000003fU) 
                                            + __VExpandSel_Lsb_9) 
                                           >> 5U)])) 
                         << ((0U == (0x0000001fU & __VExpandSel_Lsb_9))
                              ? 0x00000020U : ((IData)(0x00000040U) 
                                               - (0x0000001fU 
                                                  & __VExpandSel_Lsb_9)))) 
                        | (((0U == (0x0000001fU & __VExpandSel_Lsb_9))
                             ? 0ULL : ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                       [
                                                       (((IData)(0x0000001fU) 
                                                         + __VExpandSel_Lsb_9) 
                                                        >> 5U)])) 
                                       << ((IData)(0x00000020U) 
                                           - (0x0000001fU 
                                              & __VExpandSel_Lsb_9)))) 
                           | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                              [(__VExpandSel_Lsb_9 
                                                >> 5U)])) 
                              >> (0x0000001fU & __VExpandSel_Lsb_9)))) 
                       >> 0x00000020U)) >> 0x00000019U));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[28U] 
        = ((0x00007fffU & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[28U]) 
           | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__rvfi_mem_paddr) 
              << 0x0000000fU));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[29U] 
        = (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__rvfi_mem_paddr) 
            >> 0x00000011U) | ((IData)((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__rvfi_mem_paddr 
                                        >> 0x00000020U)) 
                               << 0x0000000fU));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[30U] 
        = ((0xffffff80U & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[30U]) 
           | ((IData)((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__rvfi_mem_paddr 
                       >> 0x00000020U)) >> 0x00000011U));
    __VExpandSel_Lsb_10 = ((IData)(0x00000060U) + (0x00000fffU 
                                                   & ((IData)(0x00000130U) 
                                                      * 
                                                      (7U 
                                                       & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_scoreboard__DOT__commit_pointer_q) 
                                                          >> 3U)))));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[27U] 
        = ((0x7fffffffU & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[27U]) 
           | ((((0U == (0x0000001fU & __VExpandSel_Lsb_10))
                 ? 0U : (vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                         [(((IData)(7U) + __VExpandSel_Lsb_10) 
                           >> 5U)] << ((IData)(0x00000020U) 
                                       - (0x0000001fU 
                                          & __VExpandSel_Lsb_10)))) 
               | (vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                  [(__VExpandSel_Lsb_10 >> 5U)] >> 
                  (0x0000001fU & __VExpandSel_Lsb_10))) 
              << 0x0000001fU));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[28U] 
        = ((0xffffff80U & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[28U]) 
           | (0x0000007fU & ((((0U == (0x0000001fU 
                                       & __VExpandSel_Lsb_10))
                                ? 0U : (vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                        [(((IData)(7U) 
                                           + __VExpandSel_Lsb_10) 
                                          >> 5U)] << 
                                        ((IData)(0x00000020U) 
                                         - (0x0000001fU 
                                            & __VExpandSel_Lsb_10)))) 
                              | (vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                 [(__VExpandSel_Lsb_10 
                                   >> 5U)] >> (0x0000001fU 
                                               & __VExpandSel_Lsb_10))) 
                             >> 1U)));
    __VExpandSel_Lsb_11 = ((IData)(0x00000020U) + (0x00000fffU 
                                                   & ((IData)(0x00000130U) 
                                                      * 
                                                      (7U 
                                                       & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_scoreboard__DOT__commit_pointer_q) 
                                                          >> 3U)))));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[23U] 
        = ((0x7fffffffU & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[23U]) 
           | ((IData)((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                        [(((IData)(0x0000003fU) 
                                           + __VExpandSel_Lsb_11) 
                                          >> 5U)])) 
                        << ((0U == (0x0000001fU & __VExpandSel_Lsb_11))
                             ? 0x00000020U : ((IData)(0x00000040U) 
                                              - (0x0000001fU 
                                                 & __VExpandSel_Lsb_11)))) 
                       | (((0U == (0x0000001fU & __VExpandSel_Lsb_11))
                            ? 0ULL : ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                      [
                                                      (((IData)(0x0000001fU) 
                                                        + __VExpandSel_Lsb_11) 
                                                       >> 5U)])) 
                                      << ((IData)(0x00000020U) 
                                          - (0x0000001fU 
                                             & __VExpandSel_Lsb_11)))) 
                          | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                             [(__VExpandSel_Lsb_11 
                                               >> 5U)])) 
                             >> (0x0000001fU & __VExpandSel_Lsb_11))))) 
              << 0x0000001fU));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[24U] 
        = (((IData)((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                      [(((IData)(0x0000003fU) 
                                         + __VExpandSel_Lsb_11) 
                                        >> 5U)])) << 
                      ((0U == (0x0000001fU & __VExpandSel_Lsb_11))
                        ? 0x00000020U : ((IData)(0x00000040U) 
                                         - (0x0000001fU 
                                            & __VExpandSel_Lsb_11)))) 
                     | (((0U == (0x0000001fU & __VExpandSel_Lsb_11))
                          ? 0ULL : ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                    [
                                                    (((IData)(0x0000001fU) 
                                                      + __VExpandSel_Lsb_11) 
                                                     >> 5U)])) 
                                    << ((IData)(0x00000020U) 
                                        - (0x0000001fU 
                                           & __VExpandSel_Lsb_11)))) 
                        | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                           [(__VExpandSel_Lsb_11 
                                             >> 5U)])) 
                           >> (0x0000001fU & __VExpandSel_Lsb_11))))) 
            >> 1U) | ((IData)(((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                 [(
                                                   ((IData)(0x0000003fU) 
                                                    + __VExpandSel_Lsb_11) 
                                                   >> 5U)])) 
                                 << ((0U == (0x0000001fU 
                                             & __VExpandSel_Lsb_11))
                                      ? 0x00000020U
                                      : ((IData)(0x00000040U) 
                                         - (0x0000001fU 
                                            & __VExpandSel_Lsb_11)))) 
                                | (((0U == (0x0000001fU 
                                            & __VExpandSel_Lsb_11))
                                     ? 0ULL : ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                               [
                                                               (((IData)(0x0000001fU) 
                                                                 + __VExpandSel_Lsb_11) 
                                                                >> 5U)])) 
                                               << ((IData)(0x00000020U) 
                                                   - 
                                                   (0x0000001fU 
                                                    & __VExpandSel_Lsb_11)))) 
                                   | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                      [
                                                      (__VExpandSel_Lsb_11 
                                                       >> 5U)])) 
                                      >> (0x0000001fU 
                                          & __VExpandSel_Lsb_11)))) 
                               >> 0x00000020U)) << 0x0000001fU));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[25U] 
        = ((0x80000000U & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[25U]) 
           | ((IData)(((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                         [(((IData)(0x0000003fU) 
                                            + __VExpandSel_Lsb_11) 
                                           >> 5U)])) 
                         << ((0U == (0x0000001fU & __VExpandSel_Lsb_11))
                              ? 0x00000020U : ((IData)(0x00000040U) 
                                               - (0x0000001fU 
                                                  & __VExpandSel_Lsb_11)))) 
                        | (((0U == (0x0000001fU & __VExpandSel_Lsb_11))
                             ? 0ULL : ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                       [
                                                       (((IData)(0x0000001fU) 
                                                         + __VExpandSel_Lsb_11) 
                                                        >> 5U)])) 
                                       << ((IData)(0x00000020U) 
                                           - (0x0000001fU 
                                              & __VExpandSel_Lsb_11)))) 
                           | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                              [(__VExpandSel_Lsb_11 
                                                >> 5U)])) 
                              >> (0x0000001fU & __VExpandSel_Lsb_11)))) 
                       >> 0x00000020U)) >> 1U));
    __VExpandSel_Lsb_12 = ((IData)(0x00000068U) + (0x00000fffU 
                                                   & ((IData)(0x00000130U) 
                                                      * 
                                                      (7U 
                                                       & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_scoreboard__DOT__commit_pointer_q) 
                                                          >> 3U)))));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[28U] 
        = ((0xffff807fU & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[28U]) 
           | (0x00007f80U & ((((0U == (0x0000001fU 
                                       & __VExpandSel_Lsb_12))
                                ? 0U : (vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                        [(((IData)(7U) 
                                           + __VExpandSel_Lsb_12) 
                                          >> 5U)] << 
                                        ((IData)(0x00000020U) 
                                         - (0x0000001fU 
                                            & __VExpandSel_Lsb_12)))) 
                              | (vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                 [(__VExpandSel_Lsb_12 
                                   >> 5U)] >> (0x0000001fU 
                                               & __VExpandSel_Lsb_12))) 
                             << 7U)));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[25U] 
        = ((0x7fffffffU & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[25U]) 
           | ((IData)((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[26U])) 
                        << 0x0000003aU) | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[25U])) 
                                            << 0x0000001aU) 
                                           | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[24U])) 
                                              >> 6U)))) 
              << 0x0000001fU));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[26U] 
        = (((IData)((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[26U])) 
                      << 0x0000003aU) | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[25U])) 
                                          << 0x0000001aU) 
                                         | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[24U])) 
                                            >> 6U)))) 
            >> 1U) | ((IData)(((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[26U])) 
                                 << 0x0000003aU) | 
                                (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[25U])) 
                                  << 0x0000001aU) | 
                                 ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[24U])) 
                                  >> 6U))) >> 0x00000020U)) 
                      << 0x0000001fU));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[27U] 
        = ((0x80000000U & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[27U]) 
           | ((IData)(((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[26U])) 
                         << 0x0000003aU) | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[25U])) 
                                             << 0x0000001aU) 
                                            | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_instr_id_commit[24U])) 
                                               >> 6U))) 
                       >> 0x00000020U)) >> 1U));
    __VExpandSel_Lsb_13 = ((IData)(0x000000f0U) + (0x00000fffU 
                                                   & ((IData)(0x00000130U) 
                                                      * 
                                                      (7U 
                                                       & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_scoreboard__DOT__commit_pointer_q) 
                                                          >> 3U)))));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[40U] 
        = ((0x00000fffU & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[40U]) 
           | ((IData)((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                        [(((IData)(0x0000003fU) 
                                           + __VExpandSel_Lsb_13) 
                                          >> 5U)])) 
                        << ((0U == (0x0000001fU & __VExpandSel_Lsb_13))
                             ? 0x00000020U : ((IData)(0x00000040U) 
                                              - (0x0000001fU 
                                                 & __VExpandSel_Lsb_13)))) 
                       | (((0U == (0x0000001fU & __VExpandSel_Lsb_13))
                            ? 0ULL : ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                      [
                                                      (((IData)(0x0000001fU) 
                                                        + __VExpandSel_Lsb_13) 
                                                       >> 5U)])) 
                                      << ((IData)(0x00000020U) 
                                          - (0x0000001fU 
                                             & __VExpandSel_Lsb_13)))) 
                          | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                             [(__VExpandSel_Lsb_13 
                                               >> 5U)])) 
                             >> (0x0000001fU & __VExpandSel_Lsb_13))))) 
              << 0x0000000cU));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[41U] 
        = (((IData)((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                      [(((IData)(0x0000003fU) 
                                         + __VExpandSel_Lsb_13) 
                                        >> 5U)])) << 
                      ((0U == (0x0000001fU & __VExpandSel_Lsb_13))
                        ? 0x00000020U : ((IData)(0x00000040U) 
                                         - (0x0000001fU 
                                            & __VExpandSel_Lsb_13)))) 
                     | (((0U == (0x0000001fU & __VExpandSel_Lsb_13))
                          ? 0ULL : ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                    [
                                                    (((IData)(0x0000001fU) 
                                                      + __VExpandSel_Lsb_13) 
                                                     >> 5U)])) 
                                    << ((IData)(0x00000020U) 
                                        - (0x0000001fU 
                                           & __VExpandSel_Lsb_13)))) 
                        | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                           [(__VExpandSel_Lsb_13 
                                             >> 5U)])) 
                           >> (0x0000001fU & __VExpandSel_Lsb_13))))) 
            >> 0x00000014U) | ((IData)(((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                          [
                                                          (((IData)(0x0000003fU) 
                                                            + __VExpandSel_Lsb_13) 
                                                           >> 5U)])) 
                                          << ((0U == 
                                               (0x0000001fU 
                                                & __VExpandSel_Lsb_13))
                                               ? 0x00000020U
                                               : ((IData)(0x00000040U) 
                                                  - 
                                                  (0x0000001fU 
                                                   & __VExpandSel_Lsb_13)))) 
                                         | (((0U == 
                                              (0x0000001fU 
                                               & __VExpandSel_Lsb_13))
                                              ? 0ULL
                                              : ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                                 [
                                                                 (((IData)(0x0000001fU) 
                                                                   + __VExpandSel_Lsb_13) 
                                                                  >> 5U)])) 
                                                 << 
                                                 ((IData)(0x00000020U) 
                                                  - 
                                                  (0x0000001fU 
                                                   & __VExpandSel_Lsb_13)))) 
                                            | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                               [
                                                               (__VExpandSel_Lsb_13 
                                                                >> 5U)])) 
                                               >> (0x0000001fU 
                                                   & __VExpandSel_Lsb_13)))) 
                                        >> 0x00000020U)) 
                               << 0x0000000cU));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[42U] 
        = ((0xfffff000U & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[42U]) 
           | ((IData)(((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                         [(((IData)(0x0000003fU) 
                                            + __VExpandSel_Lsb_13) 
                                           >> 5U)])) 
                         << ((0U == (0x0000001fU & __VExpandSel_Lsb_13))
                              ? 0x00000020U : ((IData)(0x00000040U) 
                                               - (0x0000001fU 
                                                  & __VExpandSel_Lsb_13)))) 
                        | (((0U == (0x0000001fU & __VExpandSel_Lsb_13))
                             ? 0ULL : ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                       [
                                                       (((IData)(0x0000001fU) 
                                                         + __VExpandSel_Lsb_13) 
                                                        >> 5U)])) 
                                       << ((IData)(0x00000020U) 
                                           - (0x0000001fU 
                                              & __VExpandSel_Lsb_13)))) 
                           | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                              [(__VExpandSel_Lsb_13 
                                                >> 5U)])) 
                              >> (0x0000001fU & __VExpandSel_Lsb_13)))) 
                       >> 0x00000020U)) >> 0x00000014U));
    __VExpandSel_Lsb_14 = ((IData)(0x000000b0U) + (0x00000fffU 
                                                   & ((IData)(0x00000130U) 
                                                      * 
                                                      (7U 
                                                       & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_scoreboard__DOT__commit_pointer_q) 
                                                          >> 3U)))));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[38U] 
        = ((0x00000fffU & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[38U]) 
           | ((IData)((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                        [(((IData)(0x0000003fU) 
                                           + __VExpandSel_Lsb_14) 
                                          >> 5U)])) 
                        << ((0U == (0x0000001fU & __VExpandSel_Lsb_14))
                             ? 0x00000020U : ((IData)(0x00000040U) 
                                              - (0x0000001fU 
                                                 & __VExpandSel_Lsb_14)))) 
                       | (((0U == (0x0000001fU & __VExpandSel_Lsb_14))
                            ? 0ULL : ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                      [
                                                      (((IData)(0x0000001fU) 
                                                        + __VExpandSel_Lsb_14) 
                                                       >> 5U)])) 
                                      << ((IData)(0x00000020U) 
                                          - (0x0000001fU 
                                             & __VExpandSel_Lsb_14)))) 
                          | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                             [(__VExpandSel_Lsb_14 
                                               >> 5U)])) 
                             >> (0x0000001fU & __VExpandSel_Lsb_14))))) 
              << 0x0000000cU));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[39U] 
        = (((IData)((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                      [(((IData)(0x0000003fU) 
                                         + __VExpandSel_Lsb_14) 
                                        >> 5U)])) << 
                      ((0U == (0x0000001fU & __VExpandSel_Lsb_14))
                        ? 0x00000020U : ((IData)(0x00000040U) 
                                         - (0x0000001fU 
                                            & __VExpandSel_Lsb_14)))) 
                     | (((0U == (0x0000001fU & __VExpandSel_Lsb_14))
                          ? 0ULL : ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                    [
                                                    (((IData)(0x0000001fU) 
                                                      + __VExpandSel_Lsb_14) 
                                                     >> 5U)])) 
                                    << ((IData)(0x00000020U) 
                                        - (0x0000001fU 
                                           & __VExpandSel_Lsb_14)))) 
                        | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                           [(__VExpandSel_Lsb_14 
                                             >> 5U)])) 
                           >> (0x0000001fU & __VExpandSel_Lsb_14))))) 
            >> 0x00000014U) | ((IData)(((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                          [
                                                          (((IData)(0x0000003fU) 
                                                            + __VExpandSel_Lsb_14) 
                                                           >> 5U)])) 
                                          << ((0U == 
                                               (0x0000001fU 
                                                & __VExpandSel_Lsb_14))
                                               ? 0x00000020U
                                               : ((IData)(0x00000040U) 
                                                  - 
                                                  (0x0000001fU 
                                                   & __VExpandSel_Lsb_14)))) 
                                         | (((0U == 
                                              (0x0000001fU 
                                               & __VExpandSel_Lsb_14))
                                              ? 0ULL
                                              : ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                                 [
                                                                 (((IData)(0x0000001fU) 
                                                                   + __VExpandSel_Lsb_14) 
                                                                  >> 5U)])) 
                                                 << 
                                                 ((IData)(0x00000020U) 
                                                  - 
                                                  (0x0000001fU 
                                                   & __VExpandSel_Lsb_14)))) 
                                            | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                               [
                                                               (__VExpandSel_Lsb_14 
                                                                >> 5U)])) 
                                               >> (0x0000001fU 
                                                   & __VExpandSel_Lsb_14)))) 
                                        >> 0x00000020U)) 
                               << 0x0000000cU));
    vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[40U] 
        = ((0xfffff000U & vlSelfRef.ariane_testharness__DOT____Vcellout__i_cva6_rvfi__rvfi_o[40U]) 
           | ((IData)(((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                         [(((IData)(0x0000003fU) 
                                            + __VExpandSel_Lsb_14) 
                                           >> 5U)])) 
                         << ((0U == (0x0000001fU & __VExpandSel_Lsb_14))
                              ? 0x00000020U : ((IData)(0x00000040U) 
                                               - (0x0000001fU 
                                                  & __VExpandSel_Lsb_14)))) 
                        | (((0U == (0x0000001fU & __VExpandSel_Lsb_14))
                             ? 0ULL : ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                                       [
                                                       (((IData)(0x0000001fU) 
                                                         + __VExpandSel_Lsb_14) 
                                                        >> 5U)])) 
                                       << ((IData)(0x00000020U) 
                                           - (0x0000001fU 
                                              & __VExpandSel_Lsb_14)))) 
                           | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
                                              [(__VExpandSel_Lsb_14 
                                                >> 5U)])) 
                              >> (0x0000001fU & __VExpandSel_Lsb_14)))) 
                       >> 0x00000020U)) >> 0x00000014U));
}

void Variane_testharness___024root___nba_comb__TOP__39(Variane_testharness___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Variane_testharness___024root___nba_comb__TOP__39\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    VlWide<10>/*319:0*/ __Vtemp_4;
    IData/*31:0*/ __Vilp1;
    // Body
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2059 = (
                                                   (1U 
                                                    & ((~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT____Vcellinp__gen_perf_counter__DOT__perf_counters_i__if_empty_i)) 
                                                       & ((~ (IData)(
                                                                     (vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__issue_q 
                                                                      >> 0x00000020U))) 
                                                          | (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_instr_issue_id))))
                                                    ? 
                                                   (0x0000000100000000ULL 
                                                    | (QData)((IData)(
                                                                      ((((- (IData)(
                                                                                (1U 
                                                                                & (~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__rvfi_is_compressed))))) 
                                                                         & ((vlSelfRef.__VdfgRegularize_h6e95ff9d_0_200[10U] 
                                                                             << 2U) 
                                                                            | (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_200[9U] 
                                                                               >> 0x0000001eU))) 
                                                                        << 0x00000010U) 
                                                                       | (0x0000ffffU 
                                                                          & (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_200[9U] 
                                                                             >> 0x0000000eU))))))
                                                    : 
                                                   (((QData)((IData)(
                                                                     ((~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_instr_issue_id)) 
                                                                      & (vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__issue_q 
                                                                         >> 0x00000020U)))) 
                                                     << 0x00000020U) 
                                                    | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__issue_q))));
    __Vilp1 = 0U;
    while ((__Vilp1 <= 0x0000004bU)) {
        vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_n[__Vilp1] 
            = vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_q
            [__Vilp1];
        __Vilp1 = ((IData)(1U) + __Vilp1);
    }
    if ((((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__issue_q[15U] 
           >> 0x00000013U) & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_instr_issue_id)) 
         & (~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flush_unissued_instr_ctrl_id)))) {
        if ((0x097fU >= (0x00000fffU & ((IData)(0x00000130U) 
                                        * (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_scoreboard__DOT__issue_pointer_q))))) {
            __Vtemp_4[0U] = (IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__issue_q);
            __Vtemp_4[1U] = 0U;
            __Vtemp_4[2U] = 0U;
            __Vtemp_4[3U] = 0U;
            __Vtemp_4[4U] = 0U;
            __Vtemp_4[5U] = ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__rs2_forwarding_id_ex) 
                             << 0x00000010U);
            __Vtemp_4[6U] = (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__rs2_forwarding_id_ex) 
                              >> 0x00000010U) | ((IData)(
                                                         (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__rs2_forwarding_id_ex 
                                                          >> 0x00000020U)) 
                                                 << 0x00000010U));
            __Vtemp_4[7U] = (((IData)((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__rs2_forwarding_id_ex 
                                       >> 0x00000020U)) 
                              >> 0x00000010U) | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__rs1_forwarding_id_ex) 
                                                 << 0x00000010U));
            __Vtemp_4[8U] = (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__rs1_forwarding_id_ex) 
                              >> 0x00000010U) | ((IData)(
                                                         (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__rs1_forwarding_id_ex 
                                                          >> 0x00000020U)) 
                                                 << 0x00000010U));
            __Vtemp_4[9U] = ((IData)((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__rs1_forwarding_id_ex 
                                      >> 0x00000020U)) 
                             >> 0x00000010U);
            VL_ASSIGNSEL_WW(2432, 304, (0x00000fffU 
                                        & ((IData)(0x00000130U) 
                                           * (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_scoreboard__DOT__issue_pointer_q))), vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_n, __Vtemp_4);
        }
    }
    if ((0U != (IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__lsu_rmask))) {
        VL_ASSIGNSEL_WQ(2432, 64, ((IData)(0x00000070U) 
                                   + (0x00000fffU & 
                                      ((IData)(0x00000130U) 
                                       * (7U & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__rvfi_lsu_ctrl[0U])))), vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_n, 
                        (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__rvfi_lsu_ctrl[6U])) 
                          << 0x00000025U) | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__rvfi_lsu_ctrl[5U])) 
                                              << 5U) 
                                             | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__rvfi_lsu_ctrl[4U])) 
                                                >> 0x0000001bU))));
        VL_ASSIGNSEL_WI(2432, 8, ((IData)(0x00000068U) 
                                  + (0x00000fffU & 
                                     ((IData)(0x00000130U) 
                                      * (7U & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__rvfi_lsu_ctrl[0U])))), vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_n, vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__lsu_rmask);
    } else if ((0U != (IData)(vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__lsu_wmask))) {
        VL_ASSIGNSEL_WQ(2432, 64, ((IData)(0x00000070U) 
                                   + (0x00000fffU & 
                                      ((IData)(0x00000130U) 
                                       * (7U & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__rvfi_lsu_ctrl[0U])))), vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_n, 
                        (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__rvfi_lsu_ctrl[6U])) 
                          << 0x00000025U) | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__rvfi_lsu_ctrl[5U])) 
                                              << 5U) 
                                             | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__rvfi_lsu_ctrl[4U])) 
                                                >> 0x0000001bU))));
        VL_ASSIGNSEL_WI(2432, 8, ((IData)(0x00000060U) 
                                  + (0x00000fffU & 
                                     ((IData)(0x00000130U) 
                                      * (7U & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__rvfi_lsu_ctrl[0U])))), vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_n, vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__lsu_wmask);
        VL_ASSIGNSEL_WQ(2432, 64, ((IData)(0x00000020U) 
                                   + (0x00000fffU & 
                                      ((IData)(0x00000130U) 
                                       * (7U & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__rvfi_lsu_ctrl[0U])))), vlSelfRef.ariane_testharness__DOT__i_cva6_rvfi__DOT__mem_n, 
                        (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__wbdata_ex_id[3U])) 
                          << 0x00000020U) | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__wbdata_ex_id[2U]))));
    }
    if (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__fetch_ready_id_if) {
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1899[0U] 
            = (IData)((((QData)((IData)(((- (IData)(
                                                    (1U 
                                                     & (~ vlSelfRef.__VdfgRegularize_h6e95ff9d_0_200[0U])))) 
                                         & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__rvfi_is_compressed)
                                             ? (0x0000ffffU 
                                                & (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_200[9U] 
                                                   >> 0x0000000eU))
                                             : vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__instruction)))) 
                        << 1U) | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__is_control_flow_instr))));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1899[1U] 
            = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__decoded_instruction[0U] 
                << 1U) | (IData)(((((QData)((IData)(
                                                    ((- (IData)(
                                                                (1U 
                                                                 & (~ vlSelfRef.__VdfgRegularize_h6e95ff9d_0_200[0U])))) 
                                                     & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__rvfi_is_compressed)
                                                         ? 
                                                        (0x0000ffffU 
                                                         & (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_200[9U] 
                                                            >> 0x0000000eU))
                                                         : vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__instruction)))) 
                                    << 1U) | (QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__is_control_flow_instr))) 
                                  >> 0x00000020U)));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1899[2U] 
            = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__decoded_instruction[0U] 
                >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__decoded_instruction[1U] 
                                   << 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1899[3U] 
            = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__decoded_instruction[1U] 
                >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__decoded_instruction[2U] 
                                   << 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1899[4U] 
            = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__decoded_instruction[2U] 
                >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__decoded_instruction[3U] 
                                   << 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1899[5U] 
            = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__decoded_instruction[3U] 
                >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__decoded_instruction[4U] 
                                   << 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1899[6U] 
            = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__decoded_instruction[4U] 
                >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__decoded_instruction[5U] 
                                   << 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1899[7U] 
            = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__decoded_instruction[5U] 
                >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__decoded_instruction[6U] 
                                   << 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1899[8U] 
            = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__decoded_instruction[6U] 
                >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__decoded_instruction[7U] 
                                   << 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1899[9U] 
            = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__decoded_instruction[7U] 
                >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__decoded_instruction[8U] 
                                   << 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1899[10U] 
            = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__decoded_instruction[8U] 
                >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__decoded_instruction[9U] 
                                   << 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1899[11U] 
            = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__decoded_instruction[9U] 
                >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__decoded_instruction[10U] 
                                   << 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1899[12U] 
            = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__decoded_instruction[10U] 
                >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__decoded_instruction[11U] 
                                   << 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1899[13U] 
            = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__decoded_instruction[11U] 
                >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__decoded_instruction[12U] 
                                   << 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1899[14U] 
            = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__decoded_instruction[12U] 
                >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__decoded_instruction[13U] 
                                   << 1U));
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1899[15U] 
            = (0x00080000U | ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__decoded_instruction[13U] 
                               >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__decoded_instruction[14U] 
                                                  << 1U)));
    } else {
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1899[0U] 
            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__issue_q[0U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1899[1U] 
            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__issue_q[1U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1899[2U] 
            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__issue_q[2U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1899[3U] 
            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__issue_q[3U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1899[4U] 
            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__issue_q[4U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1899[5U] 
            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__issue_q[5U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1899[6U] 
            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__issue_q[6U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1899[7U] 
            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__issue_q[7U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1899[8U] 
            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__issue_q[8U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1899[9U] 
            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__issue_q[9U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1899[10U] 
            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__issue_q[10U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1899[11U] 
            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__issue_q[11U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1899[12U] 
            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__issue_q[12U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1899[13U] 
            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__issue_q[13U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1899[14U] 
            = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__issue_q[14U];
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1899[15U] 
            = ((((~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_instr_issue_id)) 
                 & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__issue_q[15U] 
                    >> 0x00000013U)) << 0x00000013U) 
               | (0x0007ffffU & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__id_stage_i__DOT__issue_q[15U]));
    }
}

void Variane_testharness___024root___nba_sequent__TOP__0(Variane_testharness___024root* vlSelf);
void Variane_testharness_rv64i_ctrl_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_rv64i_ctrl_cov__0(Variane_testharness_rv64i_ctrl_cov* vlSelf);
void Variane_testharness_m_ext_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_m_ext_cov__0(Variane_testharness_m_ext_cov* vlSelf);
void Variane_testharness_rv64i_mem_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_rv64i_mem_cov__0(Variane_testharness_rv64i_mem_cov* vlSelf);
void Variane_testharness_extra_isa_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_extra_isa_cov__0(Variane_testharness_extra_isa_cov* vlSelf);
void Variane_testharness_rv64i_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_rv64i_cov__0(Variane_testharness_rv64i_cov* vlSelf);
void Variane_testharness_fence_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_fence_cov__0(Variane_testharness_fence_cov* vlSelf);
void Variane_testharness_core_config_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_core_config_cov__0(Variane_testharness_core_config_cov* vlSelf);
void Variane_testharness_d_ext_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_d_ext_cov__0(Variane_testharness_d_ext_cov* vlSelf);
void Variane_testharness_f_ext_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_f_ext_cov__0(Variane_testharness_f_ext_cov* vlSelf);
void Variane_testharness_perf_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_perf_cov__0(Variane_testharness_perf_cov* vlSelf);
void Variane_testharness_privilege_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_privilege_cov__0(Variane_testharness_privilege_cov* vlSelf);
void Variane_testharness_wfi_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_wfi_cov__0(Variane_testharness_wfi_cov* vlSelf);
void Variane_testharness_compressed_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_compressed_cov__0(Variane_testharness_compressed_cov* vlSelf);
void Variane_testharness_fp_ctrl_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_fp_ctrl_cov__0(Variane_testharness_fp_ctrl_cov* vlSelf);
void Variane_testharness_trap_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_trap_cov__0(Variane_testharness_trap_cov* vlSelf);
void Variane_testharness_atomic_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_atomic_cov__0(Variane_testharness_atomic_cov* vlSelf);
void Variane_testharness_interrupt_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_interrupt_cov__0(Variane_testharness_interrupt_cov* vlSelf);
void Variane_testharness_csr_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_csr_cov__0(Variane_testharness_csr_cov* vlSelf);
void Variane_testharness_pmp_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_pmp_cov__0(Variane_testharness_pmp_cov* vlSelf);
void Variane_testharness_reset_boot_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_reset_boot_cov__0(Variane_testharness_reset_boot_cov* vlSelf);
void Variane_testharness_exception_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_exception_cov__0(Variane_testharness_exception_cov* vlSelf);
void Variane_testharness_memory_map_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_memory_map_cov__0(Variane_testharness_memory_map_cov* vlSelf);
void Variane_testharness_fence_t_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_fence_t_cov__0(Variane_testharness_fence_t_cov* vlSelf);
void Variane_testharness_superscalar_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_superscalar_cov__0(Variane_testharness_superscalar_cov* vlSelf);
void Variane_testharness_sv39_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_sv39_cov__0(Variane_testharness_sv39_cov* vlSelf);
void Variane_testharness___024root___nba_sequent__TOP__1(Variane_testharness___024root* vlSelf);
void Variane_testharness___024root___nba_sequent__TOP__2(Variane_testharness___024root* vlSelf);
void Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___nba_sequent__TOP__ariane_testharness__DOT__master__BRA__9__KET____0(Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* vlSelf);
void Variane_testharness___024root___nba_sequent__TOP__4(Variane_testharness___024root* vlSelf);
void Variane_testharness___024root___nba_sequent__TOP__5(Variane_testharness___024root* vlSelf);
void Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___nba_sequent__TOP__ariane_testharness__DOT__dram__0(Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* vlSelf);
void Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___nba_sequent__TOP__ariane_testharness__DOT__master__BRA__8__KET____0(Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* vlSelf);
void Variane_testharness_REG_BUS__A20_D20___nba_sequent__TOP__ariane_testharness__DOT__i_ariane_peripherals__DOT__reg_bus__0(Variane_testharness_REG_BUS__A20_D20* vlSelf);
void Variane_testharness___024root___nba_sequent__TOP__6(Variane_testharness___024root* vlSelf);
void Variane_testharness___024root___nba_sequent__TOP__7(Variane_testharness___024root* vlSelf);
void Variane_testharness___024root___nba_sequent__TOP__8(Variane_testharness___024root* vlSelf);
void Variane_testharness___024root___nba_sequent__TOP__9(Variane_testharness___024root* vlSelf);
extern const VlUnpacked<CData/*0:0*/, 32> Variane_testharness__ConstPool__TABLE_h6035051e_0;
extern const VlUnpacked<CData/*0:0*/, 32> Variane_testharness__ConstPool__TABLE_h2e24eb72_0;
void Variane_testharness___024root___nba_sequent__TOP__11(Variane_testharness___024root* vlSelf);
void Variane_testharness___024root___nba_sequent__TOP__13(Variane_testharness___024root* vlSelf);
void Variane_testharness___024root___nba_comb__TOP__0(Variane_testharness___024root* vlSelf);
void Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40___nba_comb__TOP__ariane_testharness__DOT__slave__BRA__0__KET____0(Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40* vlSelf);
void Variane_testharness___024root___nba_comb__TOP__1(Variane_testharness___024root* vlSelf);
void Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40___nba_comb__TOP__ariane_testharness__DOT__slave__BRA__0__KET____1(Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40* vlSelf);
void Variane_testharness___024root___nba_comb__TOP__2(Variane_testharness___024root* vlSelf);
void Variane_testharness___024root___act_sequent__TOP__9(Variane_testharness___024root* vlSelf);
void Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___nba_comb__TOP__ariane_testharness__DOT__master__BRA__9__KET____0(Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* vlSelf);
void Variane_testharness___024root___nba_sequent__TOP__14(Variane_testharness___024root* vlSelf);
void Variane_testharness_cva6_cov_if___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif__0(Variane_testharness_cva6_cov_if* vlSelf);
void Variane_testharness___024root___nba_comb__TOP__5(Variane_testharness___024root* vlSelf);
void Variane_testharness___024root___nba_comb__TOP__6(Variane_testharness___024root* vlSelf);
void Variane_testharness___024root___nba_comb__TOP__7(Variane_testharness___024root* vlSelf);
void Variane_testharness___024root___nba_comb__TOP__8(Variane_testharness___024root* vlSelf);
void Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__master__BRA__9__KET____0(Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* vlSelf);
void Variane_testharness___024root___nba_comb__TOP__9(Variane_testharness___024root* vlSelf);
void Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40___act_comb__TOP__ariane_testharness__DOT__slave__BRA__1__KET____0(Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40* vlSelf);
void Variane_testharness___024root___nba_comb__TOP__10(Variane_testharness___024root* vlSelf);
void Variane_testharness___024root___nba_comb__TOP__11(Variane_testharness___024root* vlSelf);
void Variane_testharness___024root___nba_sequent__TOP__15(Variane_testharness___024root* vlSelf);
void Variane_testharness___024root___nba_comb__TOP__12(Variane_testharness___024root* vlSelf);
void Variane_testharness___024root___nba_comb__TOP__13(Variane_testharness___024root* vlSelf);
void Variane_testharness___024root___nba_comb__TOP__15(Variane_testharness___024root* vlSelf);
extern const VlUnpacked<CData/*0:0*/, 128> Variane_testharness__ConstPool__TABLE_h3a30ff47_0;
void Variane_testharness___024root___nba_comb__TOP__18(Variane_testharness___024root* vlSelf);
void Variane_testharness___024root___nba_comb__TOP__19(Variane_testharness___024root* vlSelf);
void Variane_testharness_cva6_cov_if___nba_comb__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif__0(Variane_testharness_cva6_cov_if* vlSelf);
void Variane_testharness___024root___nba_comb__TOP__20(Variane_testharness___024root* vlSelf);
void Variane_testharness_cva6_cov_if___nba_comb__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif__1(Variane_testharness_cva6_cov_if* vlSelf);
void Variane_testharness___024root___nba_comb__TOP__21(Variane_testharness___024root* vlSelf);
void Variane_testharness_cva6_cov_if___nba_comb__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif__2(Variane_testharness_cva6_cov_if* vlSelf);
void Variane_testharness___024root___nba_comb__TOP__22(Variane_testharness___024root* vlSelf);
void Variane_testharness___024root___act_comb__TOP__8(Variane_testharness___024root* vlSelf);
void Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40___act_comb__TOP__ariane_testharness__DOT__slave__BRA__0__KET____0(Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40* vlSelf);
void Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__master__BRA__6__KET____0(Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* vlSelf);
void Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__master__BRA__5__KET____0(Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* vlSelf);
void Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__master__BRA__4__KET____0(Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* vlSelf);
void Variane_testharness___024root___act_comb__TOP__9(Variane_testharness___024root* vlSelf);
void Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__master__BRA__9__KET____1(Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* vlSelf);
void Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__master__BRA__8__KET____0(Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* vlSelf);
void Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__master__BRA__0__KET____0(Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* vlSelf);
void Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__dram__0(Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* vlSelf);
void Variane_testharness___024root___act_comb__TOP__10(Variane_testharness___024root* vlSelf);
void Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__dram__1(Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* vlSelf);
void Variane_testharness___024root___nba_comb__TOP__29(Variane_testharness___024root* vlSelf);
void Variane_testharness___024root___nba_comb__TOP__30(Variane_testharness___024root* vlSelf);
void Variane_testharness___024root___nba_comb__TOP__32(Variane_testharness___024root* vlSelf);
void Variane_testharness___024root___act_comb__TOP__15(Variane_testharness___024root* vlSelf);
void Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__dram__2(Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* vlSelf);
void Variane_testharness___024root___act_comb__TOP__16(Variane_testharness___024root* vlSelf);
void Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__master__BRA__0__KET____1(Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* vlSelf);
void Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__dram__3(Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* vlSelf);
void Variane_testharness___024root___act_comb__TOP__6(Variane_testharness___024root* vlSelf);
void Variane_testharness___024root___act_comb__TOP__12(Variane_testharness___024root* vlSelf);
void Variane_testharness___024root___act_comb__TOP__17(Variane_testharness___024root* vlSelf);
void Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__master__BRA__9__KET____2(Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* vlSelf);
void Variane_testharness___024root___act_comb__TOP__18(Variane_testharness___024root* vlSelf);
void Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40___act_comb__TOP__ariane_testharness__DOT__slave__BRA__1__KET____1(Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40* vlSelf);
void Variane_testharness___024root___act_comb__TOP__19(Variane_testharness___024root* vlSelf);

void Variane_testharness___024root___eval_body__nba(Variane_testharness___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Variane_testharness___024root___eval_body__nba\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if ((1ULL & vlSelfRef.__VnbaTriggered[0U])) {
        Variane_testharness___024root___nba_sequent__TOP__0(vlSelf);
        Variane_testharness_rv64i_ctrl_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_rv64i_ctrl_cov__0((&vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_rv64i_ctrl_cov));
        Variane_testharness_m_ext_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_m_ext_cov__0((&vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_m_ext_cov));
        Variane_testharness_rv64i_mem_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_rv64i_mem_cov__0((&vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_rv64i_mem_cov));
        Variane_testharness_extra_isa_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_extra_isa_cov__0((&vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_extra_isa_cov));
        Variane_testharness_rv64i_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_rv64i_cov__0((&vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_rv64i_cov));
        Variane_testharness_fence_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_fence_cov__0((&vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_fence_cov));
        Variane_testharness_core_config_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_core_config_cov__0((&vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_core_config_cov));
        Variane_testharness_d_ext_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_d_ext_cov__0((&vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_d_ext_cov));
        Variane_testharness_f_ext_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_f_ext_cov__0((&vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_f_ext_cov));
        Variane_testharness_perf_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_perf_cov__0((&vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_perf_cov));
        Variane_testharness_privilege_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_privilege_cov__0((&vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_privilege_cov));
        Variane_testharness_wfi_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_wfi_cov__0((&vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_wfi_cov));
        Variane_testharness_compressed_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_compressed_cov__0((&vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_compressed_cov));
        Variane_testharness_fp_ctrl_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_fp_ctrl_cov__0((&vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_fp_ctrl_cov));
        Variane_testharness_trap_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_trap_cov__0((&vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_trap_cov));
        Variane_testharness_atomic_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_atomic_cov__0((&vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_atomic_cov));
        Variane_testharness_interrupt_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_interrupt_cov__0((&vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_interrupt_cov));
        Variane_testharness_csr_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_csr_cov__0((&vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_csr_cov));
        Variane_testharness_pmp_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_pmp_cov__0((&vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_pmp_cov));
        Variane_testharness_reset_boot_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_reset_boot_cov__0((&vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_reset_boot_cov));
        Variane_testharness_exception_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_exception_cov__0((&vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_exception_cov));
        Variane_testharness_memory_map_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_memory_map_cov__0((&vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_memory_map_cov));
        Variane_testharness_fence_t_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_fence_t_cov__0((&vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_fence_t_cov));
        Variane_testharness_superscalar_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_superscalar_cov__0((&vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_superscalar_cov));
        Variane_testharness_sv39_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_sv39_cov__0((&vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_sv39_cov));
    }
    if ((0x0001800000000000ULL & vlSelfRef.__VnbaTriggered[1U])) {
        Variane_testharness___024root___nba_sequent__TOP__1(vlSelf);
    }
    if (((0x0000100000000000ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        Variane_testharness___024root___nba_sequent__TOP__2(vlSelf);
        Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___nba_sequent__TOP__ariane_testharness__DOT__master__BRA__9__KET____0((&vlSymsp->TOP__ariane_testharness__DOT__master__BRA__9__KET__));
    }
    if (((0x0004000000000000ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        {
            // Inlined CFunc: _nba_sequent__TOP__3
            vlSelfRef.__Vdly__ariane_testharness__DOT__i_rstgen_main__DOT__i_rstgen_bypass__DOT__synch_regs_q 
                = vlSelfRef.ariane_testharness__DOT__i_rstgen_main__DOT__i_rstgen_bypass__DOT__synch_regs_q;
            vlSelfRef.__Vdly__ariane_testharness__DOT__i_rstgen_main__DOT__i_rstgen_bypass__DOT__synch_regs_q 
                = ((IData)(vlSelfRef.ariane_testharness__DOT__i_rstgen_main__DOT__i_rstgen_bypass__DOT__rst_n)
                    ? (1U | (0x0000000eU & ((IData)(vlSelfRef.ariane_testharness__DOT__i_rstgen_main__DOT__i_rstgen_bypass__DOT__synch_regs_q) 
                                            << 1U)))
                    : 0U);
        }
    }
    if (((0x0000200000000000ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        Variane_testharness___024root___nba_sequent__TOP__4(vlSelf);
        Variane_testharness___024root___nba_sequent__TOP__5(vlSelf);
        Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___nba_sequent__TOP__ariane_testharness__DOT__dram__0((&vlSymsp->TOP__ariane_testharness__DOT__dram));
        Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___nba_sequent__TOP__ariane_testharness__DOT__master__BRA__8__KET____0((&vlSymsp->TOP__ariane_testharness__DOT__master__BRA__8__KET__));
        Variane_testharness_REG_BUS__A20_D20___nba_sequent__TOP__ariane_testharness__DOT__i_ariane_peripherals__DOT__reg_bus__0((&vlSymsp->TOP__ariane_testharness__DOT__i_ariane_peripherals__DOT__reg_bus));
        Variane_testharness___024root___nba_sequent__TOP__6(vlSelf);
    }
    if (((0x0000400000000000ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        Variane_testharness___024root___nba_sequent__TOP__7(vlSelf);
        Variane_testharness___024root___nba_sequent__TOP__8(vlSelf);
        Variane_testharness___024root___nba_sequent__TOP__9(vlSelf);
    }
    if ((0x0003000000000000ULL & vlSelfRef.__VnbaTriggered[1U])) {
        {
            // Inlined CFunc: _nba_sequent__TOP__10
            vlSelfRef.ariane_testharness__DOT__jtag_TDO_driven 
                = ((IData)(vlSelfRef.ariane_testharness__DOT__i_SimJTAG__DOT_____05Fjtag_TRSTn) 
                   && (Variane_testharness__ConstPool__TABLE_h6035051e_0
                       [vlSelfRef.__VdfgRegularize_h6e95ff9d_0_202] 
                       | Variane_testharness__ConstPool__TABLE_h2e24eb72_0
                       [vlSelfRef.__VdfgRegularize_h6e95ff9d_0_202]));
            vlSelfRef.ariane_testharness__DOT__jtag_TDO_data 
                = ((IData)(vlSelfRef.ariane_testharness__DOT__i_SimJTAG__DOT_____05Fjtag_TRSTn) 
                   && (1U & (Variane_testharness__ConstPool__TABLE_h6035051e_0
                             [vlSelfRef.__VdfgRegularize_h6e95ff9d_0_202]
                              ? (IData)(vlSelfRef.ariane_testharness__DOT__i_dmi_jtag__DOT__i_dmi_jtag_tap__DOT__jtag_ir_shift_q)
                              : ((1U == (IData)(vlSelfRef.ariane_testharness__DOT__i_dmi_jtag__DOT__i_dmi_jtag_tap__DOT__jtag_ir_q))
                                  ? vlSelfRef.ariane_testharness__DOT__i_dmi_jtag__DOT__i_dmi_jtag_tap__DOT__idcode_q
                                  : ((0x10U == (IData)(vlSelfRef.ariane_testharness__DOT__i_dmi_jtag__DOT__i_dmi_jtag_tap__DOT__jtag_ir_q))
                                      ? vlSelfRef.ariane_testharness__DOT__i_dmi_jtag__DOT__i_dmi_jtag_tap__DOT__dtmcs_q
                                      : ((0x11U == (IData)(vlSelfRef.ariane_testharness__DOT__i_dmi_jtag__DOT__i_dmi_jtag_tap__DOT__jtag_ir_q))
                                          ? (IData)(vlSelfRef.ariane_testharness__DOT__i_dmi_jtag__DOT__dr_q)
                                          : (IData)(vlSelfRef.ariane_testharness__DOT__i_dmi_jtag__DOT__i_dmi_jtag_tap__DOT__bypass_q)))))));
        }
    }
    if ((0x0001800000000000ULL & vlSelfRef.__VnbaTriggered[1U])) {
        Variane_testharness___024root___nba_sequent__TOP__11(vlSelf);
    }
    if (((0x0000100000000000ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        {
            // Inlined CFunc: _nba_sequent__TOP__12
            vlSelfRef.ariane_testharness__DOT__i_rstgen_main__DOT__i_rstgen_bypass__DOT__rst_n 
                = ((~ (vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__i_dm_csrs__DOT__dmcontrol_q 
                       >> 1U)) & (IData)(vlSelfRef.rst_ni));
            vlSelfRef.ariane_testharness__DOT__debug_req_core 
                = ((IData)(vlSelfRef.ariane_testharness__DOT__i_dm_top__DOT__haltreq) 
                   & ((~ (0U != vlSelfRef.ariane_testharness__DOT__dmi_del_cnt_q)) 
                      & (IData)(vlSelfRef.ariane_testharness__DOT__debug_enable)));
            if (vlSelfRef.rst_ni) {
                vlSelfRef.ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__rdata_q 
                    = (((~ (IData)(vlSelfRef.ariane_testharness__DOT__we)) 
                        & (IData)(vlSelfRef.ariane_testharness__DOT__req))
                        ? vlSelfRef.ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram
                       [vlSelfRef.ariane_testharness__DOT__i_sram__DOT____Vcellinp__i_tc_sram__addr_i]
                        : vlSelfRef.ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram
                       [vlSelfRef.ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__r_addr_q]);
                if (vlSelfRef.ariane_testharness__DOT__req) {
                    if ((1U & (~ (IData)(vlSelfRef.ariane_testharness__DOT__we)))) {
                        vlSelfRef.ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__r_addr_q 
                            = vlSelfRef.ariane_testharness__DOT__i_sram__DOT____Vcellinp__i_tc_sram__addr_i;
                    }
                }
            } else {
                vlSelfRef.ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__r_addr_q = 0U;
            }
            if (vlSelfRef.__VdlySet__ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram__v0) {
                vlSelfRef.ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram[vlSelfRef.__VdlyDim0__ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram__v0] 
                    = ((0xffffffffffffff00ULL & vlSelfRef.ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram
                        [vlSelfRef.__VdlyDim0__ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram__v0]) 
                       | (IData)((IData)(vlSelfRef.__VdlyVal__ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram__v0)));
            }
            if (vlSelfRef.__VdlySet__ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram__v1) {
                vlSelfRef.ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram[vlSelfRef.__VdlyDim0__ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram__v1] 
                    = ((0xffffffffffff00ffULL & vlSelfRef.ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram
                        [vlSelfRef.__VdlyDim0__ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram__v1]) 
                       | ((QData)((IData)(vlSelfRef.__VdlyVal__ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram__v1)) 
                          << 8U));
            }
            if (vlSelfRef.__VdlySet__ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram__v2) {
                vlSelfRef.ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram[vlSelfRef.__VdlyDim0__ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram__v2] 
                    = ((0xffffffffff00ffffULL & vlSelfRef.ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram
                        [vlSelfRef.__VdlyDim0__ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram__v2]) 
                       | ((QData)((IData)(vlSelfRef.__VdlyVal__ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram__v2)) 
                          << 0x00000010U));
            }
            if (vlSelfRef.__VdlySet__ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram__v3) {
                vlSelfRef.ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram[vlSelfRef.__VdlyDim0__ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram__v3] 
                    = ((0xffffffff00ffffffULL & vlSelfRef.ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram
                        [vlSelfRef.__VdlyDim0__ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram__v3]) 
                       | ((QData)((IData)(vlSelfRef.__VdlyVal__ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram__v3)) 
                          << 0x00000018U));
            }
            if (vlSelfRef.__VdlySet__ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram__v4) {
                vlSelfRef.ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram[vlSelfRef.__VdlyDim0__ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram__v4] 
                    = ((0xffffff00ffffffffULL & vlSelfRef.ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram
                        [vlSelfRef.__VdlyDim0__ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram__v4]) 
                       | ((QData)((IData)(vlSelfRef.__VdlyVal__ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram__v4)) 
                          << 0x00000020U));
            }
            if (vlSelfRef.__VdlySet__ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram__v5) {
                vlSelfRef.ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram[vlSelfRef.__VdlyDim0__ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram__v5] 
                    = ((0xffff00ffffffffffULL & vlSelfRef.ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram
                        [vlSelfRef.__VdlyDim0__ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram__v5]) 
                       | ((QData)((IData)(vlSelfRef.__VdlyVal__ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram__v5)) 
                          << 0x00000028U));
            }
            if (vlSelfRef.__VdlySet__ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram__v6) {
                vlSelfRef.ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram[vlSelfRef.__VdlyDim0__ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram__v6] 
                    = ((0xff00ffffffffffffULL & vlSelfRef.ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram
                        [vlSelfRef.__VdlyDim0__ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram__v6]) 
                       | ((QData)((IData)(vlSelfRef.__VdlyVal__ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram__v6)) 
                          << 0x00000030U));
            }
            if (vlSelfRef.__VdlySet__ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram__v7) {
                vlSelfRef.ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram[vlSelfRef.__VdlyDim0__ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram__v7] 
                    = ((0x00ffffffffffffffULL & vlSelfRef.ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram
                        [vlSelfRef.__VdlyDim0__ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram__v7]) 
                       | ((QData)((IData)(vlSelfRef.__VdlyVal__ariane_testharness__DOT__i_sram__DOT__i_tc_sram__DOT__sram__v7)) 
                          << 0x00000038U));
            }
        }
    }
    if ((1ULL & vlSelfRef.__VnbaTriggered[0U])) {
        Variane_testharness___024root___nba_sequent__TOP__13(vlSelf);
    }
    if (((0x0000200000000000ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        Variane_testharness___024root___nba_comb__TOP__0(vlSelf);
        Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40___nba_comb__TOP__ariane_testharness__DOT__slave__BRA__0__KET____0((&vlSymsp->TOP__ariane_testharness__DOT__slave__BRA__0__KET__));
        Variane_testharness___024root___nba_comb__TOP__1(vlSelf);
        Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40___nba_comb__TOP__ariane_testharness__DOT__slave__BRA__0__KET____1((&vlSymsp->TOP__ariane_testharness__DOT__slave__BRA__0__KET__));
    }
    if (((0x0000200000000008ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        Variane_testharness___024root___nba_comb__TOP__2(vlSelf);
    }
    if (((0x000021c000000000ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        Variane_testharness___024root___act_sequent__TOP__9(vlSelf);
    }
    if (((0x0000300000000000ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___nba_comb__TOP__ariane_testharness__DOT__master__BRA__9__KET____0((&vlSymsp->TOP__ariane_testharness__DOT__master__BRA__9__KET__));
        {
            // Inlined CFunc: _nba_comb__TOP__4
            vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_levels__BRA__3__KET____DOT__gen_level__BRA__4__KET____DOT__sel 
                = (1U & ((~ (IData)(vlSymsp->TOP__ariane_testharness__DOT__master__BRA__9__KET__.__VdfgRegularize_h6e95ff9d_0_344)) 
                         | ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__rr_q) 
                            & ((IData)(vlSymsp->TOP__ariane_testharness__DOT__master__BRA__9__KET__.__VdfgRegularize_h6e95ff9d_0_344) 
                               >> 1U))));
            vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_levels__BRA__2__KET____DOT__gen_level__BRA__2__KET____DOT__sel 
                = (1U & ((~ (0U != (3U & (IData)(vlSymsp->TOP__ariane_testharness__DOT__master__BRA__9__KET__.__VdfgRegularize_h6e95ff9d_0_344)))) 
                         | (((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__rr_q) 
                             >> 1U) & ((IData)(vlSymsp->TOP__ariane_testharness__DOT__master__BRA__9__KET__.__VdfgRegularize_h6e95ff9d_0_344) 
                                       >> 2U))));
            vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_levels__BRA__3__KET____DOT__gen_level__BRA__4__KET____DOT__sel 
                = (1U & ((~ (IData)(vlSymsp->TOP__ariane_testharness__DOT__master__BRA__9__KET__.__VdfgRegularize_h6e95ff9d_0_345)) 
                         | ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__rr_q) 
                            & ((IData)(vlSymsp->TOP__ariane_testharness__DOT__master__BRA__9__KET__.__VdfgRegularize_h6e95ff9d_0_345) 
                               >> 1U))));
            vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__gen_levels__BRA__2__KET____DOT__gen_level__BRA__2__KET____DOT__sel 
                = (1U & ((~ (0U != (3U & (IData)(vlSymsp->TOP__ariane_testharness__DOT__master__BRA__9__KET__.__VdfgRegularize_h6e95ff9d_0_345)))) 
                         | (((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_r_mux__DOT__gen_arbiter__DOT__rr_q) 
                             >> 1U) & ((IData)(vlSymsp->TOP__ariane_testharness__DOT__master__BRA__9__KET__.__VdfgRegularize_h6e95ff9d_0_345) 
                                       >> 2U))));
            vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_levels__BRA__3__KET____DOT__gen_level__BRA__4__KET____DOT__sel 
                = (1U & ((~ (IData)(vlSymsp->TOP__ariane_testharness__DOT__master__BRA__9__KET__.__VdfgRegularize_h6e95ff9d_0_1024)) 
                         | ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__1__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__rr_q) 
                            & ((IData)(vlSymsp->TOP__ariane_testharness__DOT__master__BRA__9__KET__.__VdfgRegularize_h6e95ff9d_0_1024) 
                               >> 1U))));
            vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_levels__BRA__3__KET____DOT__gen_level__BRA__4__KET____DOT__sel 
                = (1U & ((~ (IData)(vlSymsp->TOP__ariane_testharness__DOT__master__BRA__9__KET__.__VdfgRegularize_h6e95ff9d_0_1025)) 
                         | ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__rr_q) 
                            & ((IData)(vlSymsp->TOP__ariane_testharness__DOT__master__BRA__9__KET__.__VdfgRegularize_h6e95ff9d_0_1025) 
                               >> 1U))));
            vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_levels__BRA__2__KET____DOT__gen_level__BRA__2__KET____DOT__sel 
                = (1U & ((~ (0U != (IData)(vlSymsp->TOP__ariane_testharness__DOT__master__BRA__9__KET__.__VdfgRegularize_h6e95ff9d_0_1025))) 
                         | (((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__rr_q) 
                             >> 1U) & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__req_nodes__BRA__12__KET__))));
            vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__req_nodes__BRA__2__KET__ 
                = ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__req_nodes__BRA__12__KET__) 
                   | (0U != (IData)(vlSymsp->TOP__ariane_testharness__DOT__master__BRA__9__KET__.__VdfgRegularize_h6e95ff9d_0_1025)));
        }
    }
    if (((0x0000200000000000ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        Variane_testharness___024root___nba_sequent__TOP__14(vlSelf);
        Variane_testharness_cva6_cov_if___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif__0((&vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif));
    }
    if (((0x0000600000000000ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        Variane_testharness___024root___nba_comb__TOP__5(vlSelf);
        Variane_testharness___024root___nba_comb__TOP__6(vlSelf);
        Variane_testharness___024root___nba_comb__TOP__7(vlSelf);
    }
    if (((0x0000401000000000ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        Variane_testharness___024root___nba_comb__TOP__8(vlSelf);
    }
    if (((0x00003007fefffff8ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__master__BRA__9__KET____0((&vlSymsp->TOP__ariane_testharness__DOT__master__BRA__9__KET__));
        Variane_testharness___024root___nba_comb__TOP__9(vlSelf);
    }
    if (((0x000021c000000008ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40___act_comb__TOP__ariane_testharness__DOT__slave__BRA__1__KET____0((&vlSymsp->TOP__ariane_testharness__DOT__slave__BRA__1__KET__));
    }
    if (((0x0000300000000008ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        Variane_testharness___024root___nba_comb__TOP__10(vlSelf);
    }
    if (((0x000031c000000008ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        Variane_testharness___024root___nba_comb__TOP__11(vlSelf);
    }
    if (((0x0000400000000000ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        Variane_testharness___024root___nba_sequent__TOP__15(vlSelf);
    }
    if (((0x0004000000000000ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        {
            // Inlined CFunc: _nba_sequent__TOP__16
            vlSelfRef.ariane_testharness__DOT__i_rstgen_main__DOT__i_rstgen_bypass__DOT__synch_regs_q 
                = vlSelfRef.__Vdly__ariane_testharness__DOT__i_rstgen_main__DOT__i_rstgen_bypass__DOT__synch_regs_q;
        }
    }
    if (((0x0000200000000000ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        Variane_testharness___024root___nba_comb__TOP__12(vlSelf);
    }
    if (((0x0000700000000000ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        Variane_testharness___024root___nba_comb__TOP__13(vlSelf);
    }
    if (((0x0000600000000008ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        {
            // Inlined CFunc: _nba_comb__TOP__14
            vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_wbuf_i__DOT__hpdcache_wbuf_i__DOT__wbuf_data_valid_d 
                = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_wbuf_i__DOT__hpdcache_wbuf_i__DOT__wbuf_data_valid_q;
            if (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__wbuf_write) 
                 & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_wbuf_i__DOT__hpdcache_wbuf_i__DOT__wbuf_write_free))) {
                vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_wbuf_i__DOT__hpdcache_wbuf_i__DOT__wbuf_data_valid_d 
                    = ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_wbuf_i__DOT__hpdcache_wbuf_i__DOT__wbuf_data_valid_d) 
                       | (0x00ffU & ((IData)(1U) << (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_wbuf_i__DOT__hpdcache_wbuf_i__DOT__wbuf_data_free_ptr_q))));
            }
            if (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__dcache_wbuf_data_valid) 
                 & vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_data_ready[0U])) {
                vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_wbuf_i__DOT__hpdcache_wbuf_i__DOT__wbuf_data_valid_d 
                    = ((~ ((IData)(1U) << (7U & (IData)(
                                                        (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_wbuf_i__DOT__hpdcache_wbuf_i__DOT__send_data_q 
                                                         >> 0x00000035U))))) 
                       & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_wbuf_i__DOT__hpdcache_wbuf_i__DOT__wbuf_data_valid_d));
            }
        }
    }
    if (((0x0000600000000001ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        Variane_testharness___024root___nba_comb__TOP__15(vlSelf);
    }
    if (((0x0000403000000000ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        {
            // Inlined CFunc: _nba_comb__TOP__16
            vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__inp_pipe_ready__BRA__1__KET__ 
                = (1U & ((~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__inp_pipe_valid_q)) 
                         | Variane_testharness__ConstPool__TABLE_h3a30ff47_0
                         [vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1027]));
            vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__gen_input_pipeline__BRA__0__KET____DOT__reg_ena 
                = (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__inp_pipe_valid_q) 
                    >> 1U) & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__inp_pipe_ready__BRA__1__KET__));
        }
    }
    if (((0x0000481000000000ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        {
            // Inlined CFunc: _act_comb__TOP__4
            vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__3__KET____DOT__i_opgroup_block__DOT__fmt_in_ready 
                = ((2U & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__3__KET____DOT__i_opgroup_block__DOT__fmt_in_ready) 
                          << 1U)) | (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__3__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__i_fpnew_cast_multi__DOT__inp_pipe_ready__BRA__1__KET__));
        }
    }
    if (((0x00003007fefffff8ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        Variane_testharness___024root___nba_comb__TOP__18(vlSelf);
    }
    if (((0x0000600000000000ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        Variane_testharness___024root___nba_comb__TOP__19(vlSelf);
        Variane_testharness_cva6_cov_if___nba_comb__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif__0((&vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif));
        Variane_testharness___024root___nba_comb__TOP__20(vlSelf);
        Variane_testharness_cva6_cov_if___nba_comb__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif__1((&vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif));
        Variane_testharness___024root___nba_comb__TOP__21(vlSelf);
        Variane_testharness_cva6_cov_if___nba_comb__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif__2((&vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif));
        Variane_testharness___024root___nba_comb__TOP__22(vlSelf);
    }
    if (((0x0000300000000008ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        {
            // Inlined CFunc: _nba_comb__TOP__23
            vlSelfRef.__VdfgRegularize_h6e95ff9d_0_886 
                = ((((((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_miss_handler_i__DOT__i_r_metadata_fifo__DOT__gen_fifo__DOT__wptr_q) 
                       << 3U) | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_miss_handler_i__DOT__i_r_metadata_fifo__DOT__gen_fifo__DOT__wexec) 
                                 << 2U)) | (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_miss_handler_i__DOT__i_r_metadata_fifo__DOT__gen_fifo__DOT__rptr_q) 
                                             << 1U) 
                                            | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_miss_handler_i__DOT__refill_fifo_resp_meta_rok) 
                                               & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_miss_handler_i__DOT__refill_fifo_resp_meta_r)))) 
                    << 3U) | (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_miss_handler_i__DOT__i_r_metadata_fifo__DOT__gen_fifo__DOT__crossover_q) 
                               << 2U) | (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_miss_handler_i__DOT__i_r_metadata_fifo__DOT__gen_fifo__DOT__wptr_q) 
                                          << 1U) | (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_miss_handler_i__DOT__i_r_metadata_fifo__DOT__gen_fifo__DOT__rptr_q))));
            vlSelfRef.__VdfgRegularize_h6e95ff9d_0_885 
                = ((((((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_miss_handler_i__DOT__genblk5__DOT__i_rdata_fifo__DOT__gen_fifo__DOT__wptr_q) 
                       << 3U) | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_miss_handler_i__DOT__genblk5__DOT__i_rdata_fifo__DOT__gen_fifo__DOT__wexec) 
                                 << 2U)) | (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_miss_handler_i__DOT__genblk5__DOT__i_rdata_fifo__DOT__gen_fifo__DOT__rptr_q) 
                                             << 1U) 
                                            | ((~ (
                                                   (~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_miss_handler_i__DOT__genblk5__DOT__i_rdata_fifo__DOT__gen_fifo__DOT__crossover_q)) 
                                                   & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_miss_handler_i__DOT__genblk5__DOT__i_rdata_fifo__DOT__gen_fifo__DOT__match_ptr))) 
                                               & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_miss_handler_i__DOT__refill_fifo_resp_data_r)))) 
                    << 3U) | (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_miss_handler_i__DOT__genblk5__DOT__i_rdata_fifo__DOT__gen_fifo__DOT__crossover_q) 
                               << 2U) | (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_miss_handler_i__DOT__genblk5__DOT__i_rdata_fifo__DOT__gen_fifo__DOT__wptr_q) 
                                          << 1U) | (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_hpdcache__DOT__hpdcache_miss_handler_i__DOT__genblk5__DOT__i_rdata_fifo__DOT__gen_fifo__DOT__rptr_q))));
        }
    }
    if (((0x0000443000000000ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        {
            // Inlined CFunc: _act_comb__TOP__3
            vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__fmt_in_ready 
                = ((2U & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__fmt_in_ready) 
                          << 1U)) | (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__inp_pipe_ready__BRA__1__KET__));
        }
    }
    if (((0x000031c7fefffff8ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        Variane_testharness___024root___act_comb__TOP__8(vlSelf);
        Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40___act_comb__TOP__ariane_testharness__DOT__slave__BRA__0__KET____0((&vlSymsp->TOP__ariane_testharness__DOT__slave__BRA__0__KET__));
        Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__master__BRA__6__KET____0((&vlSymsp->TOP__ariane_testharness__DOT__master__BRA__6__KET__));
        Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__master__BRA__5__KET____0((&vlSymsp->TOP__ariane_testharness__DOT__master__BRA__5__KET__));
        Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__master__BRA__4__KET____0((&vlSymsp->TOP__ariane_testharness__DOT__master__BRA__4__KET__));
        Variane_testharness___024root___act_comb__TOP__9(vlSelf);
        Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__master__BRA__9__KET____1((&vlSymsp->TOP__ariane_testharness__DOT__master__BRA__9__KET__));
        Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__master__BRA__8__KET____0((&vlSymsp->TOP__ariane_testharness__DOT__master__BRA__8__KET__));
        Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__master__BRA__0__KET____0((&vlSymsp->TOP__ariane_testharness__DOT__master__BRA__0__KET__));
        Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__dram__0((&vlSymsp->TOP__ariane_testharness__DOT__dram));
        Variane_testharness___024root___act_comb__TOP__10(vlSelf);
        Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__dram__1((&vlSymsp->TOP__ariane_testharness__DOT__dram));
        {
            // Inlined CFunc: _act_comb__TOP__11
            vlSelfRef.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_lrsc__DOT__art_check_req 
                = ((~ ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_lrsc__DOT__w_state_q) 
                       >> 2U)) & ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_586) 
                                  & (IData)(vlSymsp->TOP__ariane_testharness__DOT__dram.__VdfgRegularize_h6e95ff9d_0_2596)));
        }
    }
    if (((0x00007007fefffff8ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        Variane_testharness___024root___nba_comb__TOP__29(vlSelf);
    }
    if (((0x0000600000000002ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        Variane_testharness___024root___nba_comb__TOP__30(vlSelf);
    }
    if (((0x0000601000000000ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        {
            // Inlined CFunc: _nba_comb__TOP__31
            vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1027 
                = ((((((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flush_ctrl_id) 
                       << 3U) | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__out_ready) 
                                 << 2U)) | (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__divsqrt_done__BRA__0__KET__) 
                                             << 1U) 
                                            | (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__unit_ready))) 
                    << 3U) | ((4U & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__inp_pipe_valid_q) 
                                     << 2U)) | (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__state_q)));
            vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__wt_valid_ex_id 
                = ((((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__x_valid_ex_id) 
                     << 4U) | (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flu_valid_ex_id) 
                                << 3U) | (4U & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT____Vcellout__i_pipe_reg_load__d_o[9U] 
                                                >> 0x0000000cU)))) 
                   | (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__store_valid_ex_id) 
                       << 1U) | (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__i_arbiter__DOT__gen_arbiter__DOT__gnt_nodes__BRA__1__KET__)));
            vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__sqrt_valid 
                = ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__inp_pipe_valid_q) 
                   & ((~ ((7U == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__inp_pipe_op_q__BRA__4__03a0__KET__)) 
                          | (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flush_ctrl_id))) 
                      & Variane_testharness__ConstPool__TABLE_h3a30ff47_0
                      [vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1027]));
            vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__div_valid 
                = ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__inp_pipe_valid_q) 
                   & ((7U == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__inp_pipe_op_q__BRA__4__03a0__KET__)) 
                      & ((~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__flush_ctrl_id)) 
                         & Variane_testharness__ConstPool__TABLE_h3a30ff47_0
                         [vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1027])));
            vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__op_starting 
                = ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__sqrt_valid) 
                   | (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__div_valid));
            vlSelfRef.__VdfgRegularize_h6e95ff9d_0_85 
                = ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__unit_ready) 
                   & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__op_starting));
            if (vlSelfRef.__VdfgRegularize_h6e95ff9d_0_85) {
                vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__Zero_a_SN 
                    = ((~ (0U != (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__Exp_a_D))) 
                       & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__Mant_a_prenorm_zero_S));
                vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__Zero_b_SN 
                    = ((~ (0U != (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__Exp_b_D))) 
                       & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__Mant_b_prenorm_zero_S));
                vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__Inf_a_SN 
                    = ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__Mant_a_prenorm_zero_S) 
                       & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__Exp_a_prenorm_Inf_NaN_S));
                vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__Inf_b_SN 
                    = ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__Mant_b_prenorm_zero_S) 
                       & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__Exp_b_prenorm_Inf_NaN_S));
                vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__NaN_a_SN 
                    = ((~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__Mant_a_prenorm_zero_S)) 
                       & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__Exp_a_prenorm_Inf_NaN_S));
                vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__NaN_b_SN 
                    = ((~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__Mant_b_prenorm_zero_S)) 
                       & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__Exp_b_prenorm_Inf_NaN_S));
                vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__Special_case_SB 
                    = (1U & (~ ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__div_valid)
                                 ? ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__Zero_a_SN) 
                                    | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__Zero_b_SN) 
                                       | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__Inf_a_SN) 
                                          | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__Inf_b_SN) 
                                             | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__NaN_a_SN) 
                                                | (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__NaN_b_SN))))))
                                 : ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__Zero_a_SN) 
                                    | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__Inf_a_SN) 
                                       | ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__Sign_a_D) 
                                          | (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__NaN_a_SN)))))));
            } else {
                vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__Zero_a_SN 
                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__Zero_a_SP;
                vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__Zero_b_SN 
                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__Zero_b_SP;
                vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__Inf_a_SN 
                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__Inf_a_SP;
                vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__Inf_b_SN 
                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__Inf_b_SP;
                vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__NaN_a_SN 
                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__NaN_a_SP;
                vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__NaN_b_SN 
                    = vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__preprocess_U0__DOT__NaN_b_SP;
                vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__fpu_gen__DOT__fpu_i__DOT__fpu_gen__DOT__i_fpnew_bulk__DOT__gen_operation_groups__BRA__1__KET____DOT__i_opgroup_block__DOT__gen_merged_slice__DOT__i_multifmt_slice__DOT__gen_num_lanes__BRA__0__KET____DOT__active_lane__DOT__lane_instance__DOT__gen_pulp_divsqrt__DOT__i_fpnew_divsqrt_multi__DOT__i_divsqrt_lei__DOT__Special_case_SB = 0U;
            }
        }
    }
    if (((0x00006c1000000000ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        Variane_testharness___024root___nba_comb__TOP__32(vlSelf);
    }
    if (((0x0000600000000001ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        Variane_testharness___024root___nba_comb__TOP__33(vlSelf);
    }
    if (((0x000031cffefffff8ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        Variane_testharness___024root___nba_comb__TOP__34(vlSelf);
    }
    if (((0x000033c7fefffff8ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        Variane_testharness___024root___act_comb__TOP__15(vlSelf);
        Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__dram__2((&vlSymsp->TOP__ariane_testharness__DOT__dram));
        Variane_testharness___024root___act_comb__TOP__16(vlSelf);
        Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__master__BRA__0__KET____1((&vlSymsp->TOP__ariane_testharness__DOT__master__BRA__0__KET__));
        Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__dram__3((&vlSymsp->TOP__ariane_testharness__DOT__dram));
    }
    if (((0x00007007fefffffaULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        Variane_testharness___024root___act_comb__TOP__6(vlSelf);
    }
    if (((0x0000700000000002ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        Variane_testharness___024root___nba_comb__TOP__38(vlSelf);
    }
    if (((0x00007c1000000000ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        Variane_testharness___024root___nba_comb__TOP__39(vlSelf);
    }
    if (((0x00006c1000000001ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        Variane_testharness___024root___act_comb__TOP__12(vlSelf);
    }
    if (((0x000033c7fffffff8ULL & vlSelfRef.__VnbaTriggered[1U]) 
         | (1ULL & vlSelfRef.__VnbaTriggered[0U]))) {
        Variane_testharness___024root___act_comb__TOP__17(vlSelf);
        Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___act_comb__TOP__ariane_testharness__DOT__master__BRA__9__KET____2((&vlSymsp->TOP__ariane_testharness__DOT__master__BRA__9__KET__));
        Variane_testharness___024root___act_comb__TOP__18(vlSelf);
        Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40___act_comb__TOP__ariane_testharness__DOT__slave__BRA__1__KET____1((&vlSymsp->TOP__ariane_testharness__DOT__slave__BRA__1__KET__));
        Variane_testharness___024root___act_comb__TOP__19(vlSelf);
    }
}

void Variane_testharness___024root___trigger_orInto__act_ext_vec(VlUnpacked<QData/*63:0*/, 2> &out, const VlUnpacked<QData/*63:0*/, 3> &in) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Variane_testharness___024root___trigger_orInto__act_ext_vec\n"); );
    // Locals
    IData/*31:0*/ n;
    // Body
    n = 0U;
    do {
        out[n] = (out[n] | in[n]);
        n = ((IData)(1U) + n);
    } while ((1U >= n));
}

bool Variane_testharness___024root___trigger_anySet__act_ext(const VlUnpacked<QData/*63:0*/, 3> &in) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Variane_testharness___024root___trigger_anySet__act_ext\n"); );
    // Locals
    IData/*31:0*/ n;
    // Body
    n = 0U;
    do {
        if (in[n]) {
            return (1U);
        }
        n = ((IData)(1U) + n);
    } while ((3U > n));
    return (0U);
}

void Variane_testharness___024root___trigger_clear__act(VlUnpacked<QData/*63:0*/, 2> &out) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Variane_testharness___024root___trigger_clear__act\n"); );
    // Locals
    IData/*31:0*/ n;
    // Body
    n = 0U;
    do {
        out[n] = 0ULL;
        n = ((IData)(1U) + n);
    } while ((2U > n));
}

#ifdef VL_DEBUG
void Variane_testharness___024root___eval_debug_assertions(Variane_testharness___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Variane_testharness___024root___eval_debug_assertions\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if (VL_UNLIKELY(((vlSelfRef.clk_i & 0xfeU)))) {
        Verilated::overWidthError("clk_i");
    }
    if (VL_UNLIKELY(((vlSelfRef.rtc_i & 0xfeU)))) {
        Verilated::overWidthError("rtc_i");
    }
    if (VL_UNLIKELY(((vlSelfRef.rst_ni & 0xfeU)))) {
        Verilated::overWidthError("rst_ni");
    }
}
#endif  // VL_DEBUG
