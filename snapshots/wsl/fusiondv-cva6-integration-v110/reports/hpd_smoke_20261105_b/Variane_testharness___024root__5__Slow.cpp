// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

extern const VlWide<8>/*255:0*/ Variane_testharness__ConstPool__CONST_h78c62b7d_0;
extern const VlWide<8>/*255:0*/ Variane_testharness__ConstPool__CONST_he00643b2_0;

VL_ATTR_COLD void Variane_testharness___024root___stl_sequent__TOP__5(Variane_testharness___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Variane_testharness___024root___stl_sequent__TOP__5\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*0:0*/ ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__privilege_violation;
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__privilege_violation = 0;
    CData/*0:0*/ ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_read;
    ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__csr_read = 0;
    CData/*0:0*/ ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__aw_push;
    ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__aw_push = 0;
    VlWide<3>/*69:0*/ ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req;
    VL_ZERO_W(70, ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req);
    CData/*1:0*/ ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__claim_re;
    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__claim_re = 0;
    CData/*1:0*/ ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__complete_we;
    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__complete_we = 0;
    SData/*9:0*/ ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__cc_o;
    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__cc_o = 0;
    IData/*30:0*/ ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o;
    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o = 0;
    CData/*1:0*/ ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__ie_re_o;
    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__ie_re_o = 0;
    CData/*1:0*/ ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__threshold_re_o;
    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__threshold_re_o = 0;
    VlWide<8>/*234:0*/ __VdfgRegularize_h6e95ff9d_0_1917;
    VL_ZERO_W(235, __VdfgRegularize_h6e95ff9d_0_1917);
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_1970;
    __VdfgRegularize_h6e95ff9d_0_1970 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2120;
    __VdfgRegularize_h6e95ff9d_0_2120 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2573;
    __VdfgRegularize_h6e95ff9d_0_2573 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2682;
    __VdfgRegularize_h6e95ff9d_0_2682 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2683;
    __VdfgRegularize_h6e95ff9d_0_2683 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2783;
    __VdfgRegularize_h6e95ff9d_0_2783 = 0;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_3408;
    __VdfgRegularize_h6e95ff9d_0_3408 = 0;
    IData/*31:0*/ __VExpandSel_Lsb_1;
    IData/*31:0*/ __VExpandSel_Lsb_3;
    SData/*31:0*/ __VExpandSel_Lsb_4;
    SData/*31:0*/ __VExpandSel_Lsb_5;
    // Body
    vlSelfRef.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__int_axi_b_id 
        = (0x0000001fU & (((2U & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_lrsc__DOT__w_state_q))
                            ? ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_lrsc__DOT__w_id_q) 
                               & (- (IData)((1U & (~ (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_lrsc__DOT__w_state_q))))))
                            : (((vlSelfRef.ariane_testharness__DOT__i_axi2mem__DOT__ax_req_q[2U] 
                                 << 0x00000013U) | 
                                (vlSelfRef.ariane_testharness__DOT__i_axi2mem__DOT__ax_req_q[2U] 
                                 >> 0x0000000dU)) & 
                               ((- (IData)((1U & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_lrsc__DOT__w_state_q)))) 
                                & (- (IData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__dram.b_valid)))))) 
                          & (- (IData)((1U & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_lrsc__DOT__w_state_q) 
                                              >> 2U))))));
    vlSelfRef.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__int_axi_b_valid 
        = (IData)((((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_lrsc__DOT__w_state_q) 
                    >> 2U) & ((2U & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_lrsc__DOT__w_state_q))
                               ? (~ (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_lrsc__DOT__w_state_q))
                               : ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_lrsc__DOT__w_state_q) 
                                  & (IData)(vlSymsp->TOP__ariane_testharness__DOT__dram.b_valid)))));
    vlSelfRef.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__int_axi_r_valid 
        = ((2U == (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_lrsc__DOT__r_state_q)) 
           & ((0U != (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_lrsc__DOT__r_state_q)) 
              & ((1U != (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_lrsc__DOT__r_state_q)) 
                 & (IData)(vlSymsp->TOP__ariane_testharness__DOT__dram.r_valid))));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__amo_valid_commit 
        = ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__commit_stage_i__DOT__instr_0_is_amo) 
           & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_154));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__lsu_commit_commit_ex 
        = ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2775) 
           & ((4U > (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__lsu_i__DOT__i_store_unit__DOT__store_buffer_i__DOT__commit_status_cnt_q)) 
              & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_154)));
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
    ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U] 
        = (0x0000001eU | ((0xffffffe0U & ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U]) 
                          | (1U & (((8U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS))
                                     ? (IData)((2U 
                                                == 
                                                (7U 
                                                 & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS))))
                                     : ((4U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS))
                                         ? ((~ ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS) 
                                                >> 1U)) 
                                            & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS) 
                                               | ((2U 
                                                   != (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_r_buffer_i__DOT__i_axi_single_slice__DOT__i_fifo__DOT__impl__DOT__i_fifo_v3__DOT__status_cnt_q)) 
                                                  & (0U 
                                                     != (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__ARLEN_Q)))))
                                         : (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS) 
                                             >> 1U) 
                                            | (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1157)))) 
                                   | (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane_peripherals__DOT__reg_bus.write)))));
    __VExpandSel_Lsb_1 = ((IData)(1U) + (0x00000020U 
                                         & (((8U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS))
                                              ? ((~ 
                                                  ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS) 
                                                   >> 2U)) 
                                                 & ((2U 
                                                     & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS))
                                                     ? 
                                                    ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS) 
                                                     & (0x00000080U 
                                                        == 
                                                        (0x000000e0U 
                                                         & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_aw_buffer_i__DOT__s_data_out[2U])))
                                                     : (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS)))
                                              : ((4U 
                                                  & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS))
                                                  ? 
                                                 (3U 
                                                  == 
                                                  (3U 
                                                   & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS)))
                                                  : (IData)(
                                                            ((0x00000080U 
                                                              == 
                                                              (0x000000e0U 
                                                               & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_aw_buffer_i__DOT__s_data_out[2U])) 
                                                             & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_719))))) 
                                            << 5U)));
    ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U] 
        = ((0x0000001fU & ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U]) 
           | ((((0U == (0x0000001fU & __VExpandSel_Lsb_1))
                 ? 0U : (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_w_buffer_i__DOT__s_data_out
                         [(((IData)(0x0000001fU) + __VExpandSel_Lsb_1) 
                           >> 5U)] << ((IData)(0x00000020U) 
                                       - (0x0000001fU 
                                          & __VExpandSel_Lsb_1)))) 
               | (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_w_buffer_i__DOT__s_data_out
                  [(__VExpandSel_Lsb_1 >> 5U)] >> (0x0000001fU 
                                                   & __VExpandSel_Lsb_1))) 
              << 5U));
    ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
        = ((0xffffffe0U & ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U]) 
           | ((((0U == (0x0000001fU & __VExpandSel_Lsb_1))
                 ? 0U : (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_w_buffer_i__DOT__s_data_out
                         [(((IData)(0x0000001fU) + __VExpandSel_Lsb_1) 
                           >> 5U)] << ((IData)(0x00000020U) 
                                       - (0x0000001fU 
                                          & __VExpandSel_Lsb_1)))) 
               | (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_w_buffer_i__DOT__s_data_out
                  [(__VExpandSel_Lsb_1 >> 5U)] >> (0x0000001fU 
                                                   & __VExpandSel_Lsb_1))) 
              >> 0x0000001bU));
    ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
        = ((0xffffffdfU & ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U]) 
           | ((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane_peripherals__DOT__reg_bus.write) 
              << 5U));
    ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
        = ((0x0000003fU & ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U]) 
           | (((8U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS))
                ? (((2U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS))
                     ? ((1U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS))
                         ? ((vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_aw_buffer_i__DOT__s_data_out[3U] 
                             << 0x0000001bU) | (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_aw_buffer_i__DOT__s_data_out[2U] 
                                                >> 5U))
                         : ((vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_ar_buffer_i__DOT__s_data_out[3U] 
                             << 0x0000001bU) | (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_ar_buffer_i__DOT__s_data_out[2U] 
                                                >> 5U)))
                     : (((IData)(4U) + ((vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_aw_buffer_i__DOT__s_data_out[3U] 
                                         << 0x0000001bU) 
                                        | (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_aw_buffer_i__DOT__s_data_out[2U] 
                                           >> 5U))) 
                        & (- (IData)((1U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS)))))) 
                   & (- (IData)((1U & (~ ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS) 
                                          >> 2U))))))
                : ((4U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS))
                    ? ((2U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS))
                        ? (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__AWADDR_Q)
                        : (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__ARADDR_Q))
                    : ((2U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS))
                        ? ((1U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS))
                            ? (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__ARADDR_Q)
                            : ((IData)(4U) + ((vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_ar_buffer_i__DOT__s_data_out[3U] 
                                               << 0x0000001bU) 
                                              | (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_ar_buffer_i__DOT__s_data_out[2U] 
                                                 >> 5U))))
                        : ((- (IData)((1U & (~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS))))) 
                           & ((0U == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_ar_buffer_i__DOT__i_axi_single_slice__DOT__i_fifo__DOT__impl__DOT__i_fifo_v3__DOT__status_cnt_q))
                               ? ((- (IData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1336))) 
                                  & ((vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_aw_buffer_i__DOT__s_data_out[3U] 
                                      << 0x0000001bU) 
                                     | (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_aw_buffer_i__DOT__s_data_out[2U] 
                                        >> 5U))) : 
                              ((vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_ar_buffer_i__DOT__s_data_out[3U] 
                                << 0x0000001bU) | (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_ar_buffer_i__DOT__s_data_out[2U] 
                                                   >> 5U))))))) 
              << 6U));
    ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
        = (((8U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS))
             ? (((2U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS))
                  ? ((1U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS))
                      ? ((vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_aw_buffer_i__DOT__s_data_out[3U] 
                          << 0x0000001bU) | (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_aw_buffer_i__DOT__s_data_out[2U] 
                                             >> 5U))
                      : ((vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_ar_buffer_i__DOT__s_data_out[3U] 
                          << 0x0000001bU) | (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_ar_buffer_i__DOT__s_data_out[2U] 
                                             >> 5U)))
                  : (((IData)(4U) + ((vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_aw_buffer_i__DOT__s_data_out[3U] 
                                      << 0x0000001bU) 
                                     | (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_aw_buffer_i__DOT__s_data_out[2U] 
                                        >> 5U))) & 
                     (- (IData)((1U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS)))))) 
                & (- (IData)((1U & (~ ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS) 
                                       >> 2U)))))) : 
            ((4U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS))
              ? ((2U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS))
                  ? (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__AWADDR_Q)
                  : (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__ARADDR_Q))
              : ((2U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS))
                  ? ((1U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS))
                      ? (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__ARADDR_Q)
                      : ((IData)(4U) + ((vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_ar_buffer_i__DOT__s_data_out[3U] 
                                         << 0x0000001bU) 
                                        | (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_ar_buffer_i__DOT__s_data_out[2U] 
                                           >> 5U))))
                  : ((- (IData)((1U & (~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS))))) 
                     & ((0U == (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_ar_buffer_i__DOT__i_axi_single_slice__DOT__i_fifo__DOT__impl__DOT__i_fifo_v3__DOT__status_cnt_q))
                         ? ((- (IData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1336))) 
                            & ((vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_aw_buffer_i__DOT__s_data_out[3U] 
                                << 0x0000001bU) | (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_aw_buffer_i__DOT__s_data_out[2U] 
                                                   >> 5U)))
                         : ((vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_ar_buffer_i__DOT__s_data_out[3U] 
                             << 0x0000001bU) | (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_ar_buffer_i__DOT__s_data_out[2U] 
                                                >> 5U))))))) 
           >> 0x0000001aU);
    vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT____Vcellinp__gen_demux__DOT__gen_ar_id_counter__DOT__i_ar_id_counter__push_mst_select_i 
        = ((0x0000000000001000ULL > (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[2U])) 
                                      << 0x0000002aU) 
                                     | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[1U])) 
                                         << 0x0000000aU) 
                                        | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[0U])) 
                                           >> 0x00000016U))))
            ? 9U : (((0x0000000000020000ULL > (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[2U])) 
                                                << 0x0000002aU) 
                                               | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[1U])) 
                                                   << 0x0000000aU) 
                                                  | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[0U])) 
                                                     >> 0x00000016U)))) 
                     & (0x0000000000010000ULL <= (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[2U])) 
                                                   << 0x0000002aU) 
                                                  | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[1U])) 
                                                      << 0x0000000aU) 
                                                     | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[0U])) 
                                                        >> 0x00000016U)))))
                     ? 8U : (((0x00000000020c0000ULL 
                               > (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[2U])) 
                                   << 0x0000002aU) 
                                  | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[1U])) 
                                      << 0x0000000aU) 
                                     | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[0U])) 
                                        >> 0x00000016U)))) 
                              & (0x0000000002000000ULL 
                                 <= (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[2U])) 
                                      << 0x0000002aU) 
                                     | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[1U])) 
                                         << 0x0000000aU) 
                                        | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[0U])) 
                                           >> 0x00000016U)))))
                              ? 7U : (((0x000000000fffffffULL 
                                        > (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[2U])) 
                                            << 0x0000002aU) 
                                           | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[1U])) 
                                               << 0x0000000aU) 
                                              | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[0U])) 
                                                 >> 0x00000016U)))) 
                                       & (0x000000000c000000ULL 
                                          <= (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[2U])) 
                                               << 0x0000002aU) 
                                              | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[1U])) 
                                                  << 0x0000000aU) 
                                                 | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[0U])) 
                                                    >> 0x00000016U)))))
                                       ? 6U : (((0x0000000010001000ULL 
                                                 > 
                                                 (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[2U])) 
                                                   << 0x0000002aU) 
                                                  | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[1U])) 
                                                      << 0x0000000aU) 
                                                     | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[0U])) 
                                                        >> 0x00000016U)))) 
                                                & (0x0000000010000000ULL 
                                                   <= 
                                                   (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[2U])) 
                                                     << 0x0000002aU) 
                                                    | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[1U])) 
                                                        << 0x0000000aU) 
                                                       | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[0U])) 
                                                          >> 0x00000016U)))))
                                                ? 5U
                                                : (
                                                   ((0x0000000018001000ULL 
                                                     > 
                                                     (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[2U])) 
                                                       << 0x0000002aU) 
                                                      | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[1U])) 
                                                          << 0x0000000aU) 
                                                         | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[0U])) 
                                                            >> 0x00000016U)))) 
                                                    & (0x0000000018000000ULL 
                                                       <= 
                                                       (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[2U])) 
                                                         << 0x0000002aU) 
                                                        | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[1U])) 
                                                            << 0x0000000aU) 
                                                           | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[0U])) 
                                                              >> 0x00000016U)))))
                                                    ? 4U
                                                    : 
                                                   (((0x0000000020800000ULL 
                                                      > 
                                                      (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[2U])) 
                                                        << 0x0000002aU) 
                                                       | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[1U])) 
                                                           << 0x0000000aU) 
                                                          | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[0U])) 
                                                             >> 0x00000016U)))) 
                                                     & (0x0000000020000000ULL 
                                                        <= 
                                                        (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[2U])) 
                                                          << 0x0000002aU) 
                                                         | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[1U])) 
                                                             << 0x0000000aU) 
                                                            | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[0U])) 
                                                               >> 0x00000016U)))))
                                                     ? 3U
                                                     : 
                                                    (((0x0000000030010000ULL 
                                                       > 
                                                       (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[2U])) 
                                                         << 0x0000002aU) 
                                                        | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[1U])) 
                                                            << 0x0000000aU) 
                                                           | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[0U])) 
                                                              >> 0x00000016U)))) 
                                                      & (0x0000000030000000ULL 
                                                         <= 
                                                         (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[2U])) 
                                                           << 0x0000002aU) 
                                                          | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[1U])) 
                                                              << 0x0000000aU) 
                                                             | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[0U])) 
                                                                >> 0x00000016U)))))
                                                      ? 2U
                                                      : 
                                                     ((((0x00000000c0000000ULL 
                                                         > 
                                                         (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[2U])) 
                                                           << 0x0000002aU) 
                                                          | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[1U])) 
                                                              << 0x0000000aU) 
                                                             | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[0U])) 
                                                                >> 0x00000016U)))) 
                                                        & (0x0000000080000000ULL 
                                                           <= 
                                                           (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[2U])) 
                                                             << 0x0000002aU) 
                                                            | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[1U])) 
                                                                << 0x0000000aU) 
                                                               | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[0U])) 
                                                                  >> 0x00000016U))))) 
                                                       | (IData)(vlSymsp->TOP__ariane_testharness__DOT__slave__BRA__0__KET__.__VdfgRegularize_h6e95ff9d_0_2574))
                                                       ? 
                                                      (1U 
                                                       & (- (IData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__slave__BRA__0__KET__.__VdfgRegularize_h6e95ff9d_0_2574))))
                                                       : 0x0aU)))))))));
    vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT____Vcellinp__gen_demux__DOT__i_w_fifo__data_i 
        = ((0x0000000000001000ULL > (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[2U])) 
                                      << 0x0000002aU) 
                                     | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[1U])) 
                                         << 0x0000000aU) 
                                        | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[0U])) 
                                           >> 0x00000016U))))
            ? 9U : (((0x0000000000020000ULL > (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[2U])) 
                                                << 0x0000002aU) 
                                               | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[1U])) 
                                                   << 0x0000000aU) 
                                                  | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[0U])) 
                                                     >> 0x00000016U)))) 
                     & (0x0000000000010000ULL <= (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[2U])) 
                                                   << 0x0000002aU) 
                                                  | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[1U])) 
                                                      << 0x0000000aU) 
                                                     | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[0U])) 
                                                        >> 0x00000016U)))))
                     ? 8U : (((0x00000000020c0000ULL 
                               > (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[2U])) 
                                   << 0x0000002aU) 
                                  | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[1U])) 
                                      << 0x0000000aU) 
                                     | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[0U])) 
                                        >> 0x00000016U)))) 
                              & (0x0000000002000000ULL 
                                 <= (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[2U])) 
                                      << 0x0000002aU) 
                                     | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[1U])) 
                                         << 0x0000000aU) 
                                        | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[0U])) 
                                           >> 0x00000016U)))))
                              ? 7U : (((0x000000000fffffffULL 
                                        > (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[2U])) 
                                            << 0x0000002aU) 
                                           | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[1U])) 
                                               << 0x0000000aU) 
                                              | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[0U])) 
                                                 >> 0x00000016U)))) 
                                       & (0x000000000c000000ULL 
                                          <= (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[2U])) 
                                               << 0x0000002aU) 
                                              | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[1U])) 
                                                  << 0x0000000aU) 
                                                 | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[0U])) 
                                                    >> 0x00000016U)))))
                                       ? 6U : (((0x0000000010001000ULL 
                                                 > 
                                                 (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[2U])) 
                                                   << 0x0000002aU) 
                                                  | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[1U])) 
                                                      << 0x0000000aU) 
                                                     | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[0U])) 
                                                        >> 0x00000016U)))) 
                                                & (0x0000000010000000ULL 
                                                   <= 
                                                   (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[2U])) 
                                                     << 0x0000002aU) 
                                                    | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[1U])) 
                                                        << 0x0000000aU) 
                                                       | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[0U])) 
                                                          >> 0x00000016U)))))
                                                ? 5U
                                                : (
                                                   ((0x0000000018001000ULL 
                                                     > 
                                                     (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[2U])) 
                                                       << 0x0000002aU) 
                                                      | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[1U])) 
                                                          << 0x0000000aU) 
                                                         | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[0U])) 
                                                            >> 0x00000016U)))) 
                                                    & (0x0000000018000000ULL 
                                                       <= 
                                                       (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[2U])) 
                                                         << 0x0000002aU) 
                                                        | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[1U])) 
                                                            << 0x0000000aU) 
                                                           | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[0U])) 
                                                              >> 0x00000016U)))))
                                                    ? 4U
                                                    : 
                                                   (((0x0000000020800000ULL 
                                                      > 
                                                      (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[2U])) 
                                                        << 0x0000002aU) 
                                                       | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[1U])) 
                                                           << 0x0000000aU) 
                                                          | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[0U])) 
                                                             >> 0x00000016U)))) 
                                                     & (0x0000000020000000ULL 
                                                        <= 
                                                        (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[2U])) 
                                                          << 0x0000002aU) 
                                                         | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[1U])) 
                                                             << 0x0000000aU) 
                                                            | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[0U])) 
                                                               >> 0x00000016U)))))
                                                     ? 3U
                                                     : 
                                                    (((0x0000000030010000ULL 
                                                       > 
                                                       (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[2U])) 
                                                         << 0x0000002aU) 
                                                        | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[1U])) 
                                                            << 0x0000000aU) 
                                                           | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[0U])) 
                                                              >> 0x00000016U)))) 
                                                      & (0x0000000030000000ULL 
                                                         <= 
                                                         (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[2U])) 
                                                           << 0x0000002aU) 
                                                          | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[1U])) 
                                                              << 0x0000000aU) 
                                                             | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[0U])) 
                                                                >> 0x00000016U)))))
                                                      ? 2U
                                                      : 
                                                     ((((0x00000000c0000000ULL 
                                                         > 
                                                         (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[2U])) 
                                                           << 0x0000002aU) 
                                                          | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[1U])) 
                                                              << 0x0000000aU) 
                                                             | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[0U])) 
                                                                >> 0x00000016U)))) 
                                                        & (0x0000000080000000ULL 
                                                           <= 
                                                           (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[2U])) 
                                                             << 0x0000002aU) 
                                                            | (((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[1U])) 
                                                                << 0x0000000aU) 
                                                               | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[0U])) 
                                                                  >> 0x00000016U))))) 
                                                       | (IData)(vlSymsp->TOP__ariane_testharness__DOT__slave__BRA__0__KET__.__VdfgRegularize_h6e95ff9d_0_2575))
                                                       ? 
                                                      (1U 
                                                       & (- (IData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__slave__BRA__0__KET__.__VdfgRegularize_h6e95ff9d_0_2575))))
                                                       : 0x0aU)))))))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_232 = (((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__i_amos__DOT__id_q) 
                                                   == 
                                                   (0x0000001fU 
                                                    & (vlSelfRef.ariane_testharness__DOT__i_axi2mem__DOT__ax_req_q[2U] 
                                                       >> 0x0000000dU))) 
                                                  & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_riscv_atomics__DOT__i_atomics__DOT__int_axi_r_valid));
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
    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp = 1ULL;
    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[0U] = 0U;
    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[1U] = 0U;
    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[2U] = 0U;
    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o = 0U;
    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o = 0U;
    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__ie_o = 0ULL;
    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__ie_we_o = 0U;
    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__ie_re_o = 0U;
    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__threshold_o = 0U;
    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__threshold_we_o = 0U;
    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__threshold_re_o = 0U;
    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__cc_o = 0U;
    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__complete_we = 0U;
    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__claim_re = 0U;
    if ((1U & ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U])) {
        if ((0x00000020U & ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U])) {
            if (((((((((0x0c000000U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                         << 0x0000001aU) 
                                        | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                           >> 6U))) 
                       | (0x0c000004U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                           << 0x0000001aU) 
                                          | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                             >> 6U)))) 
                      | (0x0c000008U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                          << 0x0000001aU) 
                                         | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                            >> 6U)))) 
                     | (0x0c00000cU == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                         << 0x0000001aU) 
                                        | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                           >> 6U)))) 
                    | (0x0c000010U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                        << 0x0000001aU) 
                                       | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                          >> 6U)))) 
                   | (0x0c000014U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                       << 0x0000001aU) 
                                      | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                         >> 6U)))) 
                  | (0x0c000018U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                      << 0x0000001aU) 
                                     | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                        >> 6U)))) | 
                 (0x0c00001cU == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                   << 0x0000001aU) 
                                  | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                     >> 6U))))) {
                if ((0x0c000000U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                      << 0x0000001aU) 
                                     | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                        >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[0U] 
                        = ((0xfffffff8U & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[0U]) 
                           | (7U & (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U] 
                                    >> 5U)));
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o 
                        = (1U | vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o);
                } else if ((0x0c000004U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[0U] 
                        = ((0xffffffc7U & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[0U]) 
                           | (0x00000038U & (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U] 
                                             >> 2U)));
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o 
                        = (2U | vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o);
                } else if ((0x0c000008U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[0U] 
                        = ((0xfffffe3fU & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[0U]) 
                           | (0x000001c0U & (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U] 
                                             << 1U)));
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o 
                        = (4U | vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o);
                } else if ((0x0c00000cU == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[0U] 
                        = ((0xfffff1ffU & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[0U]) 
                           | (0x00000e00U & (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U] 
                                             << 4U)));
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o 
                        = (8U | vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o);
                } else if ((0x0c000010U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[0U] 
                        = ((0xffff8fffU & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[0U]) 
                           | (0x00007000U & (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U] 
                                             << 7U)));
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o 
                        = (0x00000010U | vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o);
                } else if ((0x0c000014U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[0U] 
                        = ((0xfffc7fffU & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[0U]) 
                           | (0x00038000U & (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U] 
                                             << 0x0000000aU)));
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o 
                        = (0x00000020U | vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o);
                } else if ((0x0c000018U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[0U] 
                        = ((0xffe3ffffU & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[0U]) 
                           | (0x001c0000U & (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U] 
                                             << 0x0000000dU)));
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o 
                        = (0x00000040U | vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o);
                } else {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[0U] 
                        = ((0xff1fffffU & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[0U]) 
                           | (0x00e00000U & (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U] 
                                             << 0x00000010U)));
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o 
                        = (0x00000080U | vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o);
                }
            } else if (((((((((0x0c000020U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                << 0x0000001aU) 
                                               | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                  >> 6U))) 
                              | (0x0c000024U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                  << 0x0000001aU) 
                                                 | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                    >> 6U)))) 
                             | (0x0c000028U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                 << 0x0000001aU) 
                                                | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                   >> 6U)))) 
                            | (0x0c00002cU == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                << 0x0000001aU) 
                                               | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                  >> 6U)))) 
                           | (0x0c000030U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                               << 0x0000001aU) 
                                              | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                 >> 6U)))) 
                          | (0x0c000034U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                              << 0x0000001aU) 
                                             | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                >> 6U)))) 
                         | (0x0c000038U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) 
                        | (0x0c00003cU == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                            << 0x0000001aU) 
                                           | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                              >> 6U))))) {
                if ((0x0c000020U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                      << 0x0000001aU) 
                                     | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                        >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[0U] 
                        = ((0xf8ffffffU & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[0U]) 
                           | (0x07000000U & (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U] 
                                             << 0x00000013U)));
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o 
                        = (0x00000100U | vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o);
                } else if ((0x0c000024U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[0U] 
                        = ((0xc7ffffffU & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[0U]) 
                           | (0x38000000U & (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U] 
                                             << 0x00000016U)));
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o 
                        = (0x00000200U | vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o);
                } else if ((0x0c000028U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[0U] 
                        = ((0x3fffffffU & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[0U]) 
                           | (0xc0000000U & (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U] 
                                             << 0x00000019U)));
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[1U] 
                        = ((0xfffffffeU & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[1U]) 
                           | (1U & (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U] 
                                    >> 7U)));
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o 
                        = (0x00000400U | vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o);
                } else if ((0x0c00002cU == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[1U] 
                        = ((0xfffffff1U & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[1U]) 
                           | (0x0000000eU & (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U] 
                                             >> 4U)));
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o 
                        = (0x00000800U | vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o);
                } else if ((0x0c000030U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[1U] 
                        = ((0xffffff8fU & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[1U]) 
                           | (0x00000070U & (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U] 
                                             >> 1U)));
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o 
                        = (0x00001000U | vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o);
                } else if ((0x0c000034U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[1U] 
                        = ((0xfffffc7fU & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[1U]) 
                           | (0x00000380U & (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U] 
                                             << 2U)));
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o 
                        = (0x00002000U | vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o);
                } else if ((0x0c000038U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[1U] 
                        = ((0xffffe3ffU & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[1U]) 
                           | (0x00001c00U & (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U] 
                                             << 5U)));
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o 
                        = (0x00004000U | vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o);
                } else {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[1U] 
                        = ((0xffff1fffU & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[1U]) 
                           | (0x0000e000U & (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U] 
                                             << 8U)));
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o 
                        = (0x00008000U | vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o);
                }
            } else if (((((((((0x0c000040U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                << 0x0000001aU) 
                                               | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                  >> 6U))) 
                              | (0x0c000044U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                  << 0x0000001aU) 
                                                 | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                    >> 6U)))) 
                             | (0x0c000048U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                 << 0x0000001aU) 
                                                | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                   >> 6U)))) 
                            | (0x0c00004cU == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                << 0x0000001aU) 
                                               | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                  >> 6U)))) 
                           | (0x0c000050U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                               << 0x0000001aU) 
                                              | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                 >> 6U)))) 
                          | (0x0c000054U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                              << 0x0000001aU) 
                                             | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                >> 6U)))) 
                         | (0x0c000058U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) 
                        | (0x0c00005cU == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                            << 0x0000001aU) 
                                           | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                              >> 6U))))) {
                if ((0x0c000040U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                      << 0x0000001aU) 
                                     | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                        >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[1U] 
                        = ((0xfff8ffffU & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[1U]) 
                           | (0x00070000U & (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U] 
                                             << 0x0000000bU)));
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o 
                        = (0x00010000U | vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o);
                } else if ((0x0c000044U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[1U] 
                        = ((0xffc7ffffU & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[1U]) 
                           | (0x00380000U & (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U] 
                                             << 0x0000000eU)));
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o 
                        = (0x00020000U | vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o);
                } else if ((0x0c000048U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[1U] 
                        = ((0xfe3fffffU & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[1U]) 
                           | (0x01c00000U & (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U] 
                                             << 0x00000011U)));
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o 
                        = (0x00040000U | vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o);
                } else if ((0x0c00004cU == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[1U] 
                        = ((0xf1ffffffU & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[1U]) 
                           | (0x0e000000U & (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U] 
                                             << 0x00000014U)));
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o 
                        = (0x00080000U | vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o);
                } else if ((0x0c000050U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[1U] 
                        = ((0x8fffffffU & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[1U]) 
                           | (0x70000000U & (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U] 
                                             << 0x00000017U)));
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o 
                        = (0x00100000U | vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o);
                } else if ((0x0c000054U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[1U] 
                        = ((0x7fffffffU & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[1U]) 
                           | (0x80000000U & (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U] 
                                             << 0x0000001aU)));
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[2U] 
                        = ((0x1ffffffcU & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[2U]) 
                           | (3U & (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U] 
                                    >> 6U)));
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o 
                        = (0x00200000U | vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o);
                } else if ((0x0c000058U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[2U] 
                        = ((0x1fffffe3U & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[2U]) 
                           | (0x0000001cU & (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U] 
                                             >> 3U)));
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o 
                        = (0x00400000U | vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o);
                } else {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[2U] 
                        = ((0x1fffff1fU & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[2U]) 
                           | (0x000000e0U & ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U]));
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o 
                        = (0x00800000U | vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o);
                }
            } else if (((((((((0x0c000060U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                << 0x0000001aU) 
                                               | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                  >> 6U))) 
                              | (0x0c000064U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                  << 0x0000001aU) 
                                                 | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                    >> 6U)))) 
                             | (0x0c000068U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                 << 0x0000001aU) 
                                                | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                   >> 6U)))) 
                            | (0x0c00006cU == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                << 0x0000001aU) 
                                               | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                  >> 6U)))) 
                           | (0x0c000070U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                               << 0x0000001aU) 
                                              | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                 >> 6U)))) 
                          | (0x0c000074U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                              << 0x0000001aU) 
                                             | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                >> 6U)))) 
                         | (0x0c000078U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) 
                        | (0x0c002000U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                            << 0x0000001aU) 
                                           | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                              >> 6U))))) {
                if ((0x0c000060U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                      << 0x0000001aU) 
                                     | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                        >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[2U] 
                        = ((0x1ffff8ffU & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[2U]) 
                           | (0x00000700U & (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U] 
                                             << 3U)));
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o 
                        = (0x01000000U | vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o);
                } else if ((0x0c000064U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[2U] 
                        = ((0x1fffc7ffU & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[2U]) 
                           | (0x00003800U & (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U] 
                                             << 6U)));
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o 
                        = (0x02000000U | vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o);
                } else if ((0x0c000068U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[2U] 
                        = ((0x1ffe3fffU & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[2U]) 
                           | (0x0001c000U & (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U] 
                                             << 9U)));
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o 
                        = (0x04000000U | vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o);
                } else if ((0x0c00006cU == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[2U] 
                        = ((0x1ff1ffffU & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[2U]) 
                           | (0x000e0000U & (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U] 
                                             << 0x0000000cU)));
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o 
                        = (0x08000000U | vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o);
                } else if ((0x0c000070U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[2U] 
                        = ((0x1f8fffffU & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[2U]) 
                           | (0x00700000U & (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U] 
                                             << 0x0000000fU)));
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o 
                        = (0x10000000U | vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o);
                } else if ((0x0c000074U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[2U] 
                        = ((0x1c7fffffU & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[2U]) 
                           | (0x03800000U & (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U] 
                                             << 0x00000012U)));
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o 
                        = (0x20000000U | vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o);
                } else if ((0x0c000078U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[2U] 
                        = ((0x03ffffffU & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__prio_o[2U]) 
                           | (0x1c000000U & (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U] 
                                             << 0x00000015U)));
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o 
                        = (0x40000000U | vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_we_o);
                } else {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__ie_o 
                        = ((0x3fffffff80000000ULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__ie_o) 
                           | (IData)((IData)((0x7fffffffU 
                                              & ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                  << 0x0000001bU) 
                                                 | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U] 
                                                    >> 5U))))));
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__ie_we_o 
                        = (1U | (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__ie_we_o));
                }
            } else if ((0x0c002080U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                         << 0x0000001aU) 
                                        | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                           >> 6U)))) {
                vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__ie_o 
                    = ((0x000000007fffffffULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__ie_o) 
                       | ((QData)((IData)((0x7fffffffU 
                                           & ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               << 0x0000001bU) 
                                              | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U] 
                                                 >> 5U))))) 
                          << 0x0000001fU));
                vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__ie_we_o 
                    = (2U | (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__ie_we_o));
            } else if ((0x0c200000U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                         << 0x0000001aU) 
                                        | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                           >> 6U)))) {
                vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__threshold_o 
                    = ((0x38U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__threshold_o)) 
                       | (7U & (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U] 
                                >> 5U)));
                vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__threshold_we_o 
                    = (1U | (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__threshold_we_o));
            } else if ((0x0c201000U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                         << 0x0000001aU) 
                                        | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                           >> 6U)))) {
                vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__threshold_o 
                    = ((7U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__threshold_o)) 
                       | (0x00000038U & (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U] 
                                         >> 2U)));
                vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__threshold_we_o 
                    = (2U | (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__threshold_we_o));
            } else if ((0x0c200004U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                         << 0x0000001aU) 
                                        | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                           >> 6U)))) {
                ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__cc_o 
                    = ((0x03e0U & (IData)(ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__cc_o)) 
                       | (0x0000001fU & (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U] 
                                         >> 5U)));
                ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__complete_we 
                    = (1U | (IData)(ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__complete_we));
            } else if ((0x0c201004U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                         << 0x0000001aU) 
                                        | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                           >> 6U)))) {
                ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__cc_o 
                    = ((0x001fU & (IData)(ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__cc_o)) 
                       | (0x000003e0U & ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[0U]));
                ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__complete_we 
                    = (2U | (IData)(ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__complete_we));
            } else {
                vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                    = (2ULL | vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp);
            }
            if ((1U & (~ VL_ONEHOT_Q((((QData)((IData)(
                                                       ((((0x0c201004U 
                                                           == 
                                                           ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                             << 0x0000001aU) 
                                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                               >> 6U))) 
                                                          << 4U) 
                                                         | (((0x0c200004U 
                                                              == 
                                                              ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                << 0x0000001aU) 
                                                               | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                  >> 6U))) 
                                                             << 3U) 
                                                            | ((0x0c201000U 
                                                                == 
                                                                ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                  << 0x0000001aU) 
                                                                 | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                    >> 6U))) 
                                                               << 2U))) 
                                                        | (((0x0c200000U 
                                                             == 
                                                             ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                               << 0x0000001aU) 
                                                              | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                 >> 6U))) 
                                                            << 1U) 
                                                           | (0x0c002080U 
                                                              == 
                                                              ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                << 0x0000001aU) 
                                                               | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                  >> 6U))))))) 
                                       << 0x00000020U) 
                                      | (QData)((IData)(
                                                        (((((((((0x0c002000U 
                                                                 == 
                                                                 ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                   << 0x0000001aU) 
                                                                  | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                     >> 6U))) 
                                                                << 3U) 
                                                               | ((0x0c000078U 
                                                                   == 
                                                                   ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                     << 0x0000001aU) 
                                                                    | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                       >> 6U))) 
                                                                  << 2U)) 
                                                              | (((0x0c000074U 
                                                                   == 
                                                                   ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                     << 0x0000001aU) 
                                                                    | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                       >> 6U))) 
                                                                  << 1U) 
                                                                 | (0x0c000070U 
                                                                    == 
                                                                    ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                      << 0x0000001aU) 
                                                                     | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                        >> 6U))))) 
                                                             << 0x0000000cU) 
                                                            | (((((0x0c00006cU 
                                                                   == 
                                                                   ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                     << 0x0000001aU) 
                                                                    | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                       >> 6U))) 
                                                                  << 3U) 
                                                                 | ((0x0c000068U 
                                                                     == 
                                                                     ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                       << 0x0000001aU) 
                                                                      | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                         >> 6U))) 
                                                                    << 2U)) 
                                                                | (((0x0c000064U 
                                                                     == 
                                                                     ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                       << 0x0000001aU) 
                                                                      | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                         >> 6U))) 
                                                                    << 1U) 
                                                                   | (0x0c000060U 
                                                                      == 
                                                                      ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                        << 0x0000001aU) 
                                                                       | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                          >> 6U))))) 
                                                               << 8U)) 
                                                           | ((((((0x0c00005cU 
                                                                   == 
                                                                   ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                     << 0x0000001aU) 
                                                                    | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                       >> 6U))) 
                                                                  << 3U) 
                                                                 | ((0x0c000058U 
                                                                     == 
                                                                     ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                       << 0x0000001aU) 
                                                                      | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                         >> 6U))) 
                                                                    << 2U)) 
                                                                | (((0x0c000054U 
                                                                     == 
                                                                     ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                       << 0x0000001aU) 
                                                                      | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                         >> 6U))) 
                                                                    << 1U) 
                                                                   | (0x0c000050U 
                                                                      == 
                                                                      ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                        << 0x0000001aU) 
                                                                       | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                          >> 6U))))) 
                                                               << 4U) 
                                                              | ((((0x0c00004cU 
                                                                    == 
                                                                    ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                      << 0x0000001aU) 
                                                                     | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                        >> 6U))) 
                                                                   << 3U) 
                                                                  | ((0x0c000048U 
                                                                      == 
                                                                      ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                        << 0x0000001aU) 
                                                                       | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                          >> 6U))) 
                                                                     << 2U)) 
                                                                 | (((0x0c000044U 
                                                                      == 
                                                                      ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                        << 0x0000001aU) 
                                                                       | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                          >> 6U))) 
                                                                     << 1U) 
                                                                    | (0x0c000040U 
                                                                       == 
                                                                       ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                         << 0x0000001aU) 
                                                                        | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                           >> 6U))))))) 
                                                          << 0x00000010U) 
                                                         | (((((((0x0c00003cU 
                                                                  == 
                                                                  ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                    << 0x0000001aU) 
                                                                   | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                      >> 6U))) 
                                                                 << 3U) 
                                                                | ((0x0c000038U 
                                                                    == 
                                                                    ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                      << 0x0000001aU) 
                                                                     | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                        >> 6U))) 
                                                                   << 2U)) 
                                                               | (((0x0c000034U 
                                                                    == 
                                                                    ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                      << 0x0000001aU) 
                                                                     | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                        >> 6U))) 
                                                                   << 1U) 
                                                                  | (0x0c000030U 
                                                                     == 
                                                                     ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                       << 0x0000001aU) 
                                                                      | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                         >> 6U))))) 
                                                              << 0x0000000cU) 
                                                             | (((((0x0c00002cU 
                                                                    == 
                                                                    ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                      << 0x0000001aU) 
                                                                     | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                        >> 6U))) 
                                                                   << 3U) 
                                                                  | ((0x0c000028U 
                                                                      == 
                                                                      ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                        << 0x0000001aU) 
                                                                       | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                          >> 6U))) 
                                                                     << 2U)) 
                                                                 | (((0x0c000024U 
                                                                      == 
                                                                      ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                        << 0x0000001aU) 
                                                                       | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                          >> 6U))) 
                                                                     << 1U) 
                                                                    | (0x0c000020U 
                                                                       == 
                                                                       ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                         << 0x0000001aU) 
                                                                        | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                           >> 6U))))) 
                                                                << 8U)) 
                                                            | ((((((0x0c00001cU 
                                                                    == 
                                                                    ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                      << 0x0000001aU) 
                                                                     | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                        >> 6U))) 
                                                                   << 3U) 
                                                                  | ((0x0c000018U 
                                                                      == 
                                                                      ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                        << 0x0000001aU) 
                                                                       | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                          >> 6U))) 
                                                                     << 2U)) 
                                                                 | (((0x0c000014U 
                                                                      == 
                                                                      ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                        << 0x0000001aU) 
                                                                       | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                          >> 6U))) 
                                                                     << 1U) 
                                                                    | (0x0c000010U 
                                                                       == 
                                                                       ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                         << 0x0000001aU) 
                                                                        | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                           >> 6U))))) 
                                                                << 4U) 
                                                               | ((((0x0c00000cU 
                                                                     == 
                                                                     ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                       << 0x0000001aU) 
                                                                      | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                         >> 6U))) 
                                                                    << 3U) 
                                                                   | ((0x0c000008U 
                                                                       == 
                                                                       ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                         << 0x0000001aU) 
                                                                        | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                           >> 6U))) 
                                                                      << 2U)) 
                                                                  | (((0x0c000004U 
                                                                       == 
                                                                       ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                         << 0x0000001aU) 
                                                                        | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                           >> 6U))) 
                                                                      << 1U) 
                                                                     | (0x0c000000U 
                                                                        == 
                                                                        ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                          << 0x0000001aU) 
                                                                         | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                            >> 6U))))))))))))))) {
                if ((0ULL != (((QData)((IData)(((((0x0c201004U 
                                                   == 
                                                   ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                     << 0x0000001aU) 
                                                    | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                       >> 6U))) 
                                                  << 4U) 
                                                 | (((0x0c200004U 
                                                      == 
                                                      ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                        << 0x0000001aU) 
                                                       | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                          >> 6U))) 
                                                     << 3U) 
                                                    | ((0x0c201000U 
                                                        == 
                                                        ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                          << 0x0000001aU) 
                                                         | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                            >> 6U))) 
                                                       << 2U))) 
                                                | (((0x0c200000U 
                                                     == 
                                                     ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                       << 0x0000001aU) 
                                                      | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                         >> 6U))) 
                                                    << 1U) 
                                                   | (0x0c002080U 
                                                      == 
                                                      ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                        << 0x0000001aU) 
                                                       | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                          >> 6U))))))) 
                               << 0x00000020U) | (QData)((IData)(
                                                                 (((((((((0x0c002000U 
                                                                          == 
                                                                          ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                            << 0x0000001aU) 
                                                                           | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                              >> 6U))) 
                                                                         << 3U) 
                                                                        | ((0x0c000078U 
                                                                            == 
                                                                            ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                              << 0x0000001aU) 
                                                                             | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                           << 2U)) 
                                                                       | (((0x0c000074U 
                                                                            == 
                                                                            ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                              << 0x0000001aU) 
                                                                             | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                           << 1U) 
                                                                          | (0x0c000070U 
                                                                             == 
                                                                             ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                               << 0x0000001aU) 
                                                                              | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))))) 
                                                                      << 0x0000000cU) 
                                                                     | (((((0x0c00006cU 
                                                                            == 
                                                                            ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                              << 0x0000001aU) 
                                                                             | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                           << 3U) 
                                                                          | ((0x0c000068U 
                                                                              == 
                                                                              ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                               | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                             << 2U)) 
                                                                         | (((0x0c000064U 
                                                                              == 
                                                                              ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                               | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                             << 1U) 
                                                                            | (0x0c000060U 
                                                                               == 
                                                                               ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                                | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))))) 
                                                                        << 8U)) 
                                                                    | ((((((0x0c00005cU 
                                                                            == 
                                                                            ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                              << 0x0000001aU) 
                                                                             | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                           << 3U) 
                                                                          | ((0x0c000058U 
                                                                              == 
                                                                              ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                               | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                             << 2U)) 
                                                                         | (((0x0c000054U 
                                                                              == 
                                                                              ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                               | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                             << 1U) 
                                                                            | (0x0c000050U 
                                                                               == 
                                                                               ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                                | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))))) 
                                                                        << 4U) 
                                                                       | ((((0x0c00004cU 
                                                                             == 
                                                                             ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                               << 0x0000001aU) 
                                                                              | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                            << 3U) 
                                                                           | ((0x0c000048U 
                                                                               == 
                                                                               ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                                | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                              << 2U)) 
                                                                          | (((0x0c000044U 
                                                                               == 
                                                                               ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                                | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                              << 1U) 
                                                                             | (0x0c000040U 
                                                                                == 
                                                                                ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                                | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))))))) 
                                                                   << 0x00000010U) 
                                                                  | (((((((0x0c00003cU 
                                                                           == 
                                                                           ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                             << 0x0000001aU) 
                                                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                               >> 6U))) 
                                                                          << 3U) 
                                                                         | ((0x0c000038U 
                                                                             == 
                                                                             ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                               << 0x0000001aU) 
                                                                              | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                            << 2U)) 
                                                                        | (((0x0c000034U 
                                                                             == 
                                                                             ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                               << 0x0000001aU) 
                                                                              | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                            << 1U) 
                                                                           | (0x0c000030U 
                                                                              == 
                                                                              ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                               | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))))) 
                                                                       << 0x0000000cU) 
                                                                      | (((((0x0c00002cU 
                                                                             == 
                                                                             ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                               << 0x0000001aU) 
                                                                              | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                            << 3U) 
                                                                           | ((0x0c000028U 
                                                                               == 
                                                                               ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                                | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                              << 2U)) 
                                                                          | (((0x0c000024U 
                                                                               == 
                                                                               ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                                | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                              << 1U) 
                                                                             | (0x0c000020U 
                                                                                == 
                                                                                ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                                | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))))) 
                                                                         << 8U)) 
                                                                     | ((((((0x0c00001cU 
                                                                             == 
                                                                             ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                               << 0x0000001aU) 
                                                                              | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                            << 3U) 
                                                                           | ((0x0c000018U 
                                                                               == 
                                                                               ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                                | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                              << 2U)) 
                                                                          | (((0x0c000014U 
                                                                               == 
                                                                               ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                                | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                              << 1U) 
                                                                             | (0x0c000010U 
                                                                                == 
                                                                                ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                                | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))))) 
                                                                         << 4U) 
                                                                        | ((((0x0c00000cU 
                                                                              == 
                                                                              ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                               | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                             << 3U) 
                                                                            | ((0x0c000008U 
                                                                                == 
                                                                                ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                                | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                               << 2U)) 
                                                                           | (((0x0c000004U 
                                                                                == 
                                                                                ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                                | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                               << 1U) 
                                                                              | (0x0c000000U 
                                                                                == 
                                                                                ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                                | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))))))))))))) {
                    if (VL_UNLIKELY((vlSymsp->_vm_contextp__->assertOn()))) {
                        VL_WRITEF_NX("[%0t] %%Error: plic_regmap.sv:46: Assertion failed in %m: unique case, but multiple matches found for '32'h%X'\n",4, 'M',vlSymsp->name(),"ariane_testharness.i_ariane_peripherals.i_plic.i_plic_regs", 'T',-12
                                     , '#',64,VL_TIME_UNITED_Q(1)
                                     , '#',32,((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                << 0x0000001aU) 
                                               | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                  >> 6U)));
                        VL_STOP_MT("/home/kiman/riscv-tools/cva6-pulp-v1.0.0/corev_apu/rv_plic/rtl/plic_regmap.sv", 46, "");
                    }
                }
            }
        } else {
            if (((((((((0x0c000000U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                         << 0x0000001aU) 
                                        | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                           >> 6U))) 
                       | (0x0c000004U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                           << 0x0000001aU) 
                                          | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                             >> 6U)))) 
                      | (0x0c000008U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                          << 0x0000001aU) 
                                         | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                            >> 6U)))) 
                     | (0x0c00000cU == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                         << 0x0000001aU) 
                                        | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                           >> 6U)))) 
                    | (0x0c000010U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                        << 0x0000001aU) 
                                       | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                          >> 6U)))) 
                   | (0x0c000014U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                       << 0x0000001aU) 
                                      | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                         >> 6U)))) 
                  | (0x0c000018U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                      << 0x0000001aU) 
                                     | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                        >> 6U)))) | 
                 (0x0c00001cU == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                   << 0x0000001aU) 
                                  | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                     >> 6U))))) {
                if ((0x0c000000U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                      << 0x0000001aU) 
                                     | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                        >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                        = ((0x00000003ffffffe3ULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                           | ((QData)((IData)((7U & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_i[0U]))) 
                              << 2U));
                    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o 
                        = (1U | ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o);
                } else if ((0x0c000004U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                        = ((0x00000003ffffffe3ULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                           | ((QData)((IData)((7U & 
                                               (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_i[0U] 
                                                >> 3U)))) 
                              << 2U));
                    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o 
                        = (2U | ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o);
                } else if ((0x0c000008U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                        = ((0x00000003ffffffe3ULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                           | ((QData)((IData)((7U & 
                                               (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_i[0U] 
                                                >> 6U)))) 
                              << 2U));
                    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o 
                        = (4U | ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o);
                } else if ((0x0c00000cU == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                        = ((0x00000003ffffffe3ULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                           | ((QData)((IData)((7U & 
                                               (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_i[0U] 
                                                >> 9U)))) 
                              << 2U));
                    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o 
                        = (8U | ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o);
                } else if ((0x0c000010U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                        = ((0x00000003ffffffe3ULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                           | ((QData)((IData)((7U & 
                                               (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_i[0U] 
                                                >> 0x0000000cU)))) 
                              << 2U));
                    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o 
                        = (0x00000010U | ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o);
                } else if ((0x0c000014U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                        = ((0x00000003ffffffe3ULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                           | ((QData)((IData)((7U & 
                                               (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_i[0U] 
                                                >> 0x0000000fU)))) 
                              << 2U));
                    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o 
                        = (0x00000020U | ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o);
                } else if ((0x0c000018U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                        = ((0x00000003ffffffe3ULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                           | ((QData)((IData)((7U & 
                                               (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_i[0U] 
                                                >> 0x00000012U)))) 
                              << 2U));
                    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o 
                        = (0x00000040U | ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o);
                } else {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                        = ((0x00000003ffffffe3ULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                           | ((QData)((IData)((7U & 
                                               (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_i[0U] 
                                                >> 0x00000015U)))) 
                              << 2U));
                    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o 
                        = (0x00000080U | ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o);
                }
            } else if (((((((((0x0c000020U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                << 0x0000001aU) 
                                               | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                  >> 6U))) 
                              | (0x0c000024U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                  << 0x0000001aU) 
                                                 | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                    >> 6U)))) 
                             | (0x0c000028U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                 << 0x0000001aU) 
                                                | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                   >> 6U)))) 
                            | (0x0c00002cU == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                << 0x0000001aU) 
                                               | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                  >> 6U)))) 
                           | (0x0c000030U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                               << 0x0000001aU) 
                                              | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                 >> 6U)))) 
                          | (0x0c000034U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                              << 0x0000001aU) 
                                             | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                >> 6U)))) 
                         | (0x0c000038U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) 
                        | (0x0c00003cU == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                            << 0x0000001aU) 
                                           | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                              >> 6U))))) {
                if ((0x0c000020U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                      << 0x0000001aU) 
                                     | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                        >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                        = ((0x00000003ffffffe3ULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                           | ((QData)((IData)((7U & 
                                               (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_i[0U] 
                                                >> 0x00000018U)))) 
                              << 2U));
                    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o 
                        = (0x00000100U | ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o);
                } else if ((0x0c000024U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                        = ((0x00000003ffffffe3ULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                           | ((QData)((IData)((7U & 
                                               (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_i[0U] 
                                                >> 0x0000001bU)))) 
                              << 2U));
                    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o 
                        = (0x00000200U | ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o);
                } else if ((0x0c000028U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                        = ((0x00000003ffffffe3ULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                           | ((QData)((IData)((7U & 
                                               ((vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_i[1U] 
                                                 << 2U) 
                                                | (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_i[0U] 
                                                   >> 0x0000001eU))))) 
                              << 2U));
                    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o 
                        = (0x00000400U | ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o);
                } else if ((0x0c00002cU == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                        = ((0x00000003ffffffe3ULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                           | ((QData)((IData)((7U & 
                                               (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_i[1U] 
                                                >> 1U)))) 
                              << 2U));
                    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o 
                        = (0x00000800U | ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o);
                } else if ((0x0c000030U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                        = ((0x00000003ffffffe3ULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                           | ((QData)((IData)((7U & 
                                               (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_i[1U] 
                                                >> 4U)))) 
                              << 2U));
                    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o 
                        = (0x00001000U | ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o);
                } else if ((0x0c000034U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                        = ((0x00000003ffffffe3ULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                           | ((QData)((IData)((7U & 
                                               (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_i[1U] 
                                                >> 7U)))) 
                              << 2U));
                    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o 
                        = (0x00002000U | ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o);
                } else if ((0x0c000038U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                        = ((0x00000003ffffffe3ULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                           | ((QData)((IData)((7U & 
                                               (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_i[1U] 
                                                >> 0x0000000aU)))) 
                              << 2U));
                    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o 
                        = (0x00004000U | ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o);
                } else {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                        = ((0x00000003ffffffe3ULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                           | ((QData)((IData)((7U & 
                                               (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_i[1U] 
                                                >> 0x0000000dU)))) 
                              << 2U));
                    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o 
                        = (0x00008000U | ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o);
                }
            } else if (((((((((0x0c000040U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                << 0x0000001aU) 
                                               | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                  >> 6U))) 
                              | (0x0c000044U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                  << 0x0000001aU) 
                                                 | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                    >> 6U)))) 
                             | (0x0c000048U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                 << 0x0000001aU) 
                                                | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                   >> 6U)))) 
                            | (0x0c00004cU == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                << 0x0000001aU) 
                                               | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                  >> 6U)))) 
                           | (0x0c000050U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                               << 0x0000001aU) 
                                              | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                 >> 6U)))) 
                          | (0x0c000054U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                              << 0x0000001aU) 
                                             | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                >> 6U)))) 
                         | (0x0c000058U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) 
                        | (0x0c00005cU == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                            << 0x0000001aU) 
                                           | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                              >> 6U))))) {
                if ((0x0c000040U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                      << 0x0000001aU) 
                                     | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                        >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                        = ((0x00000003ffffffe3ULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                           | ((QData)((IData)((7U & 
                                               (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_i[1U] 
                                                >> 0x00000010U)))) 
                              << 2U));
                    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o 
                        = (0x00010000U | ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o);
                } else if ((0x0c000044U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                        = ((0x00000003ffffffe3ULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                           | ((QData)((IData)((7U & 
                                               (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_i[1U] 
                                                >> 0x00000013U)))) 
                              << 2U));
                    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o 
                        = (0x00020000U | ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o);
                } else if ((0x0c000048U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                        = ((0x00000003ffffffe3ULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                           | ((QData)((IData)((7U & 
                                               (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_i[1U] 
                                                >> 0x00000016U)))) 
                              << 2U));
                    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o 
                        = (0x00040000U | ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o);
                } else if ((0x0c00004cU == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                        = ((0x00000003ffffffe3ULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                           | ((QData)((IData)((7U & 
                                               (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_i[1U] 
                                                >> 0x00000019U)))) 
                              << 2U));
                    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o 
                        = (0x00080000U | ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o);
                } else if ((0x0c000050U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                        = ((0x00000003ffffffe3ULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                           | ((QData)((IData)((7U & 
                                               (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_i[1U] 
                                                >> 0x0000001cU)))) 
                              << 2U));
                    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o 
                        = (0x00100000U | ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o);
                } else if ((0x0c000054U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                        = ((0x00000003ffffffe3ULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                           | ((QData)((IData)((7U & 
                                               ((vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_i[2U] 
                                                 << 1U) 
                                                | (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_i[1U] 
                                                   >> 0x0000001fU))))) 
                              << 2U));
                    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o 
                        = (0x00200000U | ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o);
                } else if ((0x0c000058U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                        = ((0x00000003ffffffe3ULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                           | ((QData)((IData)((7U & 
                                               (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_i[2U] 
                                                >> 2U)))) 
                              << 2U));
                    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o 
                        = (0x00400000U | ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o);
                } else {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                        = ((0x00000003ffffffe3ULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                           | ((QData)((IData)((7U & 
                                               (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_i[2U] 
                                                >> 5U)))) 
                              << 2U));
                    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o 
                        = (0x00800000U | ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o);
                }
            } else if (((((((((0x0c000060U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                << 0x0000001aU) 
                                               | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                  >> 6U))) 
                              | (0x0c000064U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                  << 0x0000001aU) 
                                                 | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                    >> 6U)))) 
                             | (0x0c000068U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                 << 0x0000001aU) 
                                                | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                   >> 6U)))) 
                            | (0x0c00006cU == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                << 0x0000001aU) 
                                               | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                  >> 6U)))) 
                           | (0x0c000070U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                               << 0x0000001aU) 
                                              | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                 >> 6U)))) 
                          | (0x0c000074U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                              << 0x0000001aU) 
                                             | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                >> 6U)))) 
                         | (0x0c000078U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) 
                        | (0x0c001000U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                            << 0x0000001aU) 
                                           | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                              >> 6U))))) {
                if ((0x0c000060U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                      << 0x0000001aU) 
                                     | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                        >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                        = ((0x00000003ffffffe3ULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                           | ((QData)((IData)((7U & 
                                               (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_i[2U] 
                                                >> 8U)))) 
                              << 2U));
                    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o 
                        = (0x01000000U | ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o);
                } else if ((0x0c000064U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                        = ((0x00000003ffffffe3ULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                           | ((QData)((IData)((7U & 
                                               (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_i[2U] 
                                                >> 0x0000000bU)))) 
                              << 2U));
                    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o 
                        = (0x02000000U | ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o);
                } else if ((0x0c000068U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                        = ((0x00000003ffffffe3ULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                           | ((QData)((IData)((7U & 
                                               (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_i[2U] 
                                                >> 0x0000000eU)))) 
                              << 2U));
                    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o 
                        = (0x04000000U | ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o);
                } else if ((0x0c00006cU == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                        = ((0x00000003ffffffe3ULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                           | ((QData)((IData)((7U & 
                                               (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_i[2U] 
                                                >> 0x00000011U)))) 
                              << 2U));
                    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o 
                        = (0x08000000U | ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o);
                } else if ((0x0c000070U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                        = ((0x00000003ffffffe3ULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                           | ((QData)((IData)((7U & 
                                               (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_i[2U] 
                                                >> 0x00000014U)))) 
                              << 2U));
                    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o 
                        = (0x10000000U | ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o);
                } else if ((0x0c000074U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                        = ((0x00000003ffffffe3ULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                           | ((QData)((IData)((7U & 
                                               (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_i[2U] 
                                                >> 0x00000017U)))) 
                              << 2U));
                    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o 
                        = (0x20000000U | ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o);
                } else if ((0x0c000078U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                             << 0x0000001aU) 
                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                               >> 6U)))) {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                        = ((0x00000003ffffffe3ULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                           | ((QData)((IData)((7U & 
                                               (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__prio_i[2U] 
                                                >> 0x0000001aU)))) 
                              << 2U));
                    ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o 
                        = (0x40000000U | ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__prio_re_o);
                } else {
                    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                        = ((0x0000000200000003ULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                           | ((QData)((IData)((vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__ip 
                                               << 1U))) 
                              << 2U));
                }
            } else if ((0x0c002000U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                         << 0x0000001aU) 
                                        | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                           >> 6U)))) {
                vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                    = ((0x0000000200000003ULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                       | ((QData)((IData)((0x7fffffffU 
                                           & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__ie_i)))) 
                          << 2U));
                ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__ie_re_o 
                    = (1U | (IData)(ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__ie_re_o));
            } else if ((0x0c002080U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                         << 0x0000001aU) 
                                        | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                           >> 6U)))) {
                vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                    = ((0x0000000200000003ULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                       | ((QData)((IData)((0x7fffffffU 
                                           & (IData)(
                                                     (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__ie_i 
                                                      >> 0x1fU))))) 
                          << 2U));
                ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__ie_re_o 
                    = (2U | (IData)(ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__ie_re_o));
            } else if ((0x0c200000U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                         << 0x0000001aU) 
                                        | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                           >> 6U)))) {
                vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                    = ((0x00000003ffffffe3ULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                       | ((QData)((IData)((7U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__threshold_q)))) 
                          << 2U));
                ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__threshold_re_o 
                    = (1U | (IData)(ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__threshold_re_o));
            } else if ((0x0c201000U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                         << 0x0000001aU) 
                                        | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                           >> 6U)))) {
                vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                    = ((0x00000003ffffffe3ULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                       | ((QData)((IData)((7U & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__threshold_q) 
                                                 >> 3U)))) 
                          << 2U));
                ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__threshold_re_o 
                    = (2U | (IData)(ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__i_plic_regs__DOT__threshold_re_o));
            } else if ((0x0c200004U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                         << 0x0000001aU) 
                                        | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                           >> 6U)))) {
                vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                    = ((0x00000003ffffff83ULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                       | ((QData)((IData)((0x0000001fU 
                                           & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__claim_id)))) 
                          << 2U));
                ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__claim_re 
                    = (1U | (IData)(ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__claim_re));
            } else if ((0x0c201004U == ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                         << 0x0000001aU) 
                                        | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                           >> 6U)))) {
                vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                    = ((0x00000003ffffff83ULL & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                       | ((QData)((IData)((0x0000001fU 
                                           & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__claim_id) 
                                              >> 5U)))) 
                          << 2U));
                ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__claim_re 
                    = (2U | (IData)(ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__claim_re));
            } else {
                vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                    = (2ULL | vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp);
            }
            if ((1U & (~ VL_ONEHOT_Q((((QData)((IData)(
                                                       ((((0x0c201004U 
                                                           == 
                                                           ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                             << 0x0000001aU) 
                                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                               >> 6U))) 
                                                          << 5U) 
                                                         | (((0x0c200004U 
                                                              == 
                                                              ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                << 0x0000001aU) 
                                                               | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                  >> 6U))) 
                                                             << 4U) 
                                                            | ((0x0c201000U 
                                                                == 
                                                                ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                  << 0x0000001aU) 
                                                                 | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                    >> 6U))) 
                                                               << 3U))) 
                                                        | (((0x0c200000U 
                                                             == 
                                                             ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                               << 0x0000001aU) 
                                                              | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                 >> 6U))) 
                                                            << 2U) 
                                                           | (((0x0c002080U 
                                                                == 
                                                                ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                  << 0x0000001aU) 
                                                                 | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                    >> 6U))) 
                                                               << 1U) 
                                                              | (0x0c002000U 
                                                                 == 
                                                                 ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                   << 0x0000001aU) 
                                                                  | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                     >> 6U)))))))) 
                                       << 0x00000020U) 
                                      | (QData)((IData)(
                                                        (((((((((0x0c001000U 
                                                                 == 
                                                                 ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                   << 0x0000001aU) 
                                                                  | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                     >> 6U))) 
                                                                << 3U) 
                                                               | ((0x0c000078U 
                                                                   == 
                                                                   ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                     << 0x0000001aU) 
                                                                    | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                       >> 6U))) 
                                                                  << 2U)) 
                                                              | (((0x0c000074U 
                                                                   == 
                                                                   ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                     << 0x0000001aU) 
                                                                    | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                       >> 6U))) 
                                                                  << 1U) 
                                                                 | (0x0c000070U 
                                                                    == 
                                                                    ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                      << 0x0000001aU) 
                                                                     | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                        >> 6U))))) 
                                                             << 0x0000000cU) 
                                                            | (((((0x0c00006cU 
                                                                   == 
                                                                   ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                     << 0x0000001aU) 
                                                                    | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                       >> 6U))) 
                                                                  << 3U) 
                                                                 | ((0x0c000068U 
                                                                     == 
                                                                     ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                       << 0x0000001aU) 
                                                                      | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                         >> 6U))) 
                                                                    << 2U)) 
                                                                | (((0x0c000064U 
                                                                     == 
                                                                     ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                       << 0x0000001aU) 
                                                                      | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                         >> 6U))) 
                                                                    << 1U) 
                                                                   | (0x0c000060U 
                                                                      == 
                                                                      ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                        << 0x0000001aU) 
                                                                       | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                          >> 6U))))) 
                                                               << 8U)) 
                                                           | ((((((0x0c00005cU 
                                                                   == 
                                                                   ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                     << 0x0000001aU) 
                                                                    | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                       >> 6U))) 
                                                                  << 3U) 
                                                                 | ((0x0c000058U 
                                                                     == 
                                                                     ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                       << 0x0000001aU) 
                                                                      | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                         >> 6U))) 
                                                                    << 2U)) 
                                                                | (((0x0c000054U 
                                                                     == 
                                                                     ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                       << 0x0000001aU) 
                                                                      | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                         >> 6U))) 
                                                                    << 1U) 
                                                                   | (0x0c000050U 
                                                                      == 
                                                                      ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                        << 0x0000001aU) 
                                                                       | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                          >> 6U))))) 
                                                               << 4U) 
                                                              | ((((0x0c00004cU 
                                                                    == 
                                                                    ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                      << 0x0000001aU) 
                                                                     | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                        >> 6U))) 
                                                                   << 3U) 
                                                                  | ((0x0c000048U 
                                                                      == 
                                                                      ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                        << 0x0000001aU) 
                                                                       | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                          >> 6U))) 
                                                                     << 2U)) 
                                                                 | (((0x0c000044U 
                                                                      == 
                                                                      ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                        << 0x0000001aU) 
                                                                       | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                          >> 6U))) 
                                                                     << 1U) 
                                                                    | (0x0c000040U 
                                                                       == 
                                                                       ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                         << 0x0000001aU) 
                                                                        | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                           >> 6U))))))) 
                                                          << 0x00000010U) 
                                                         | (((((((0x0c00003cU 
                                                                  == 
                                                                  ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                    << 0x0000001aU) 
                                                                   | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                      >> 6U))) 
                                                                 << 3U) 
                                                                | ((0x0c000038U 
                                                                    == 
                                                                    ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                      << 0x0000001aU) 
                                                                     | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                        >> 6U))) 
                                                                   << 2U)) 
                                                               | (((0x0c000034U 
                                                                    == 
                                                                    ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                      << 0x0000001aU) 
                                                                     | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                        >> 6U))) 
                                                                   << 1U) 
                                                                  | (0x0c000030U 
                                                                     == 
                                                                     ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                       << 0x0000001aU) 
                                                                      | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                         >> 6U))))) 
                                                              << 0x0000000cU) 
                                                             | (((((0x0c00002cU 
                                                                    == 
                                                                    ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                      << 0x0000001aU) 
                                                                     | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                        >> 6U))) 
                                                                   << 3U) 
                                                                  | ((0x0c000028U 
                                                                      == 
                                                                      ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                        << 0x0000001aU) 
                                                                       | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                          >> 6U))) 
                                                                     << 2U)) 
                                                                 | (((0x0c000024U 
                                                                      == 
                                                                      ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                        << 0x0000001aU) 
                                                                       | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                          >> 6U))) 
                                                                     << 1U) 
                                                                    | (0x0c000020U 
                                                                       == 
                                                                       ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                         << 0x0000001aU) 
                                                                        | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                           >> 6U))))) 
                                                                << 8U)) 
                                                            | ((((((0x0c00001cU 
                                                                    == 
                                                                    ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                      << 0x0000001aU) 
                                                                     | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                        >> 6U))) 
                                                                   << 3U) 
                                                                  | ((0x0c000018U 
                                                                      == 
                                                                      ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                        << 0x0000001aU) 
                                                                       | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                          >> 6U))) 
                                                                     << 2U)) 
                                                                 | (((0x0c000014U 
                                                                      == 
                                                                      ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                        << 0x0000001aU) 
                                                                       | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                          >> 6U))) 
                                                                     << 1U) 
                                                                    | (0x0c000010U 
                                                                       == 
                                                                       ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                         << 0x0000001aU) 
                                                                        | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                           >> 6U))))) 
                                                                << 4U) 
                                                               | ((((0x0c00000cU 
                                                                     == 
                                                                     ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                       << 0x0000001aU) 
                                                                      | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                         >> 6U))) 
                                                                    << 3U) 
                                                                   | ((0x0c000008U 
                                                                       == 
                                                                       ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                         << 0x0000001aU) 
                                                                        | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                           >> 6U))) 
                                                                      << 2U)) 
                                                                  | (((0x0c000004U 
                                                                       == 
                                                                       ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                         << 0x0000001aU) 
                                                                        | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                           >> 6U))) 
                                                                      << 1U) 
                                                                     | (0x0c000000U 
                                                                        == 
                                                                        ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                          << 0x0000001aU) 
                                                                         | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                            >> 6U))))))))))))))) {
                if ((0ULL != (((QData)((IData)(((((0x0c201004U 
                                                   == 
                                                   ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                     << 0x0000001aU) 
                                                    | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                       >> 6U))) 
                                                  << 5U) 
                                                 | (((0x0c200004U 
                                                      == 
                                                      ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                        << 0x0000001aU) 
                                                       | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                          >> 6U))) 
                                                     << 4U) 
                                                    | ((0x0c201000U 
                                                        == 
                                                        ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                          << 0x0000001aU) 
                                                         | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                            >> 6U))) 
                                                       << 3U))) 
                                                | (((0x0c200000U 
                                                     == 
                                                     ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                       << 0x0000001aU) 
                                                      | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                         >> 6U))) 
                                                    << 2U) 
                                                   | (((0x0c002080U 
                                                        == 
                                                        ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                          << 0x0000001aU) 
                                                         | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                            >> 6U))) 
                                                       << 1U) 
                                                      | (0x0c002000U 
                                                         == 
                                                         ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                           << 0x0000001aU) 
                                                          | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                             >> 6U)))))))) 
                               << 0x00000020U) | (QData)((IData)(
                                                                 (((((((((0x0c001000U 
                                                                          == 
                                                                          ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                            << 0x0000001aU) 
                                                                           | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                              >> 6U))) 
                                                                         << 3U) 
                                                                        | ((0x0c000078U 
                                                                            == 
                                                                            ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                              << 0x0000001aU) 
                                                                             | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                           << 2U)) 
                                                                       | (((0x0c000074U 
                                                                            == 
                                                                            ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                              << 0x0000001aU) 
                                                                             | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                           << 1U) 
                                                                          | (0x0c000070U 
                                                                             == 
                                                                             ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                               << 0x0000001aU) 
                                                                              | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))))) 
                                                                      << 0x0000000cU) 
                                                                     | (((((0x0c00006cU 
                                                                            == 
                                                                            ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                              << 0x0000001aU) 
                                                                             | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                           << 3U) 
                                                                          | ((0x0c000068U 
                                                                              == 
                                                                              ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                               | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                             << 2U)) 
                                                                         | (((0x0c000064U 
                                                                              == 
                                                                              ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                               | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                             << 1U) 
                                                                            | (0x0c000060U 
                                                                               == 
                                                                               ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                                | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))))) 
                                                                        << 8U)) 
                                                                    | ((((((0x0c00005cU 
                                                                            == 
                                                                            ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                              << 0x0000001aU) 
                                                                             | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                           << 3U) 
                                                                          | ((0x0c000058U 
                                                                              == 
                                                                              ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                               | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                             << 2U)) 
                                                                         | (((0x0c000054U 
                                                                              == 
                                                                              ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                               | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                             << 1U) 
                                                                            | (0x0c000050U 
                                                                               == 
                                                                               ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                                | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))))) 
                                                                        << 4U) 
                                                                       | ((((0x0c00004cU 
                                                                             == 
                                                                             ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                               << 0x0000001aU) 
                                                                              | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                            << 3U) 
                                                                           | ((0x0c000048U 
                                                                               == 
                                                                               ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                                | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                              << 2U)) 
                                                                          | (((0x0c000044U 
                                                                               == 
                                                                               ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                                | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                              << 1U) 
                                                                             | (0x0c000040U 
                                                                                == 
                                                                                ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                                | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))))))) 
                                                                   << 0x00000010U) 
                                                                  | (((((((0x0c00003cU 
                                                                           == 
                                                                           ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                             << 0x0000001aU) 
                                                                            | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                               >> 6U))) 
                                                                          << 3U) 
                                                                         | ((0x0c000038U 
                                                                             == 
                                                                             ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                               << 0x0000001aU) 
                                                                              | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                            << 2U)) 
                                                                        | (((0x0c000034U 
                                                                             == 
                                                                             ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                               << 0x0000001aU) 
                                                                              | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                            << 1U) 
                                                                           | (0x0c000030U 
                                                                              == 
                                                                              ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                               | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))))) 
                                                                       << 0x0000000cU) 
                                                                      | (((((0x0c00002cU 
                                                                             == 
                                                                             ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                               << 0x0000001aU) 
                                                                              | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                            << 3U) 
                                                                           | ((0x0c000028U 
                                                                               == 
                                                                               ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                                | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                              << 2U)) 
                                                                          | (((0x0c000024U 
                                                                               == 
                                                                               ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                                | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                              << 1U) 
                                                                             | (0x0c000020U 
                                                                                == 
                                                                                ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                                | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))))) 
                                                                         << 8U)) 
                                                                     | ((((((0x0c00001cU 
                                                                             == 
                                                                             ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                               << 0x0000001aU) 
                                                                              | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                            << 3U) 
                                                                           | ((0x0c000018U 
                                                                               == 
                                                                               ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                                | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                              << 2U)) 
                                                                          | (((0x0c000014U 
                                                                               == 
                                                                               ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                                | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                              << 1U) 
                                                                             | (0x0c000010U 
                                                                                == 
                                                                                ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                                | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))))) 
                                                                         << 4U) 
                                                                        | ((((0x0c00000cU 
                                                                              == 
                                                                              ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                               | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                             << 3U) 
                                                                            | ((0x0c000008U 
                                                                                == 
                                                                                ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                                | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                               << 2U)) 
                                                                           | (((0x0c000004U 
                                                                                == 
                                                                                ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                                | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))) 
                                                                               << 1U) 
                                                                              | (0x0c000000U 
                                                                                == 
                                                                                ((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                                                << 0x0000001aU) 
                                                                                | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                                                >> 6U))))))))))))) {
                    if (VL_UNLIKELY((vlSymsp->_vm_contextp__->assertOn()))) {
                        VL_WRITEF_NX("[%0t] %%Error: plic_regmap.sv:198: Assertion failed in %m: unique case, but multiple matches found for '32'h%X'\n",4, 'M',vlSymsp->name(),"ariane_testharness.i_ariane_peripherals.i_plic.i_plic_regs", 'T',-12
                                     , '#',64,VL_TIME_UNITED_Q(1)
                                     , '#',32,((ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[2U] 
                                                << 0x0000001aU) 
                                               | (ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_req[1U] 
                                                  >> 6U)));
                        VL_STOP_MT("/home/kiman/riscv-tools/cva6-pulp-v1.0.0/corev_apu/rv_plic/rtl/plic_regmap.sv", 198, "");
                    }
                }
            }
        }
    }
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1930 = (
                                                   (0U 
                                                    != (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_481)) 
                                                   & ((~ 
                                                       ((((((((2U 
                                                               & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_ar_id_counter__DOT__i_ar_id_counter__DOT__gen_counters__BRA__15__KET____DOT__i_in_flight_cnt__DOT__counter_q) 
                                                                  << 1U)) 
                                                              | (1U 
                                                                 & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_ar_id_counter__DOT__i_ar_id_counter__DOT__gen_counters__BRA__14__KET____DOT__i_in_flight_cnt__DOT__counter_q))) 
                                                             << 6U) 
                                                            | (((2U 
                                                                 & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_ar_id_counter__DOT__i_ar_id_counter__DOT__gen_counters__BRA__13__KET____DOT__i_in_flight_cnt__DOT__counter_q) 
                                                                    << 1U)) 
                                                                | (1U 
                                                                   & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_ar_id_counter__DOT__i_ar_id_counter__DOT__gen_counters__BRA__12__KET____DOT__i_in_flight_cnt__DOT__counter_q))) 
                                                               << 4U)) 
                                                           | ((((2U 
                                                                 & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_ar_id_counter__DOT__i_ar_id_counter__DOT__gen_counters__BRA__11__KET____DOT__i_in_flight_cnt__DOT__counter_q) 
                                                                    << 1U)) 
                                                                | (1U 
                                                                   & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_ar_id_counter__DOT__i_ar_id_counter__DOT__gen_counters__BRA__10__KET____DOT__i_in_flight_cnt__DOT__counter_q))) 
                                                               << 2U) 
                                                              | ((2U 
                                                                  & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_ar_id_counter__DOT__i_ar_id_counter__DOT__gen_counters__BRA__9__KET____DOT__i_in_flight_cnt__DOT__counter_q) 
                                                                     << 1U)) 
                                                                 | (1U 
                                                                    & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_ar_id_counter__DOT__i_ar_id_counter__DOT__gen_counters__BRA__8__KET____DOT__i_in_flight_cnt__DOT__counter_q))))) 
                                                          << 8U) 
                                                         | (((((2U 
                                                                & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_ar_id_counter__DOT__i_ar_id_counter__DOT__gen_counters__BRA__7__KET____DOT__i_in_flight_cnt__DOT__counter_q) 
                                                                   << 1U)) 
                                                               | (1U 
                                                                  & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_ar_id_counter__DOT__i_ar_id_counter__DOT__gen_counters__BRA__6__KET____DOT__i_in_flight_cnt__DOT__counter_q))) 
                                                              << 6U) 
                                                             | (((2U 
                                                                  & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_ar_id_counter__DOT__i_ar_id_counter__DOT__gen_counters__BRA__5__KET____DOT__i_in_flight_cnt__DOT__counter_q) 
                                                                     << 1U)) 
                                                                 | (1U 
                                                                    & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_ar_id_counter__DOT__i_ar_id_counter__DOT__gen_counters__BRA__4__KET____DOT__i_in_flight_cnt__DOT__counter_q))) 
                                                                << 4U)) 
                                                            | ((((2U 
                                                                  & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_ar_id_counter__DOT__i_ar_id_counter__DOT__gen_counters__BRA__3__KET____DOT__i_in_flight_cnt__DOT__counter_q) 
                                                                     << 1U)) 
                                                                 | (1U 
                                                                    & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_ar_id_counter__DOT__i_ar_id_counter__DOT__gen_counters__BRA__2__KET____DOT__i_in_flight_cnt__DOT__counter_q))) 
                                                                << 2U) 
                                                               | ((2U 
                                                                   & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_ar_id_counter__DOT__i_ar_id_counter__DOT__gen_counters__BRA__1__KET____DOT__i_in_flight_cnt__DOT__counter_q) 
                                                                      << 1U)) 
                                                                  | (1U 
                                                                     & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_ar_id_counter__DOT__i_ar_id_counter__DOT__gen_counters__BRA__0__KET____DOT__i_in_flight_cnt__DOT__counter_q)))))) 
                                                        >> 
                                                        (0x0000000fU 
                                                         & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[0U] 
                                                            >> 7U)))) 
                                                      | ((0x0000000fU 
                                                          & (IData)(
                                                                    (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_ar_id_counter__DOT__i_ar_id_counter__DOT__mst_select_q 
                                                                     >> 
                                                                     (0x0000003cU 
                                                                      & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[0U] 
                                                                         >> 5U))))) 
                                                         == (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT____Vcellinp__gen_demux__DOT__gen_ar_id_counter__DOT__i_ar_id_counter__push_mst_select_i))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_418 = ((~ 
                                                   ((1U 
                                                     == (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_w_fifo__DOT__status_cnt_q)) 
                                                    | ((0U 
                                                        != (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_aw_id_counter__DOT__i_aw_id_counter__DOT__gen_counters__BRA__0__KET____DOT__i_in_flight_cnt__DOT__counter_q)) 
                                                       | ((0U 
                                                           != (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_aw_id_counter__DOT__i_aw_id_counter__DOT__gen_counters__BRA__1__KET____DOT__i_in_flight_cnt__DOT__counter_q)) 
                                                          | ((0U 
                                                              != (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_aw_id_counter__DOT__i_aw_id_counter__DOT__gen_counters__BRA__2__KET____DOT__i_in_flight_cnt__DOT__counter_q)) 
                                                             | ((0U 
                                                                 != (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_aw_id_counter__DOT__i_aw_id_counter__DOT__gen_counters__BRA__3__KET____DOT__i_in_flight_cnt__DOT__counter_q)) 
                                                                | ((0U 
                                                                    != (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_aw_id_counter__DOT__i_aw_id_counter__DOT__gen_counters__BRA__4__KET____DOT__i_in_flight_cnt__DOT__counter_q)) 
                                                                   | ((0U 
                                                                       != (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_aw_id_counter__DOT__i_aw_id_counter__DOT__gen_counters__BRA__5__KET____DOT__i_in_flight_cnt__DOT__counter_q)) 
                                                                      | ((0U 
                                                                          != (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_aw_id_counter__DOT__i_aw_id_counter__DOT__gen_counters__BRA__6__KET____DOT__i_in_flight_cnt__DOT__counter_q)) 
                                                                         | ((0U 
                                                                             != (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_aw_id_counter__DOT__i_aw_id_counter__DOT__gen_counters__BRA__7__KET____DOT__i_in_flight_cnt__DOT__counter_q)) 
                                                                            | ((0U 
                                                                                != (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_aw_id_counter__DOT__i_aw_id_counter__DOT__gen_counters__BRA__8__KET____DOT__i_in_flight_cnt__DOT__counter_q)) 
                                                                               | ((0U 
                                                                                != (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_aw_id_counter__DOT__i_aw_id_counter__DOT__gen_counters__BRA__9__KET____DOT__i_in_flight_cnt__DOT__counter_q)) 
                                                                                | ((0U 
                                                                                != (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_aw_id_counter__DOT__i_aw_id_counter__DOT__gen_counters__BRA__10__KET____DOT__i_in_flight_cnt__DOT__counter_q)) 
                                                                                | ((0U 
                                                                                != (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_aw_id_counter__DOT__i_aw_id_counter__DOT__gen_counters__BRA__11__KET____DOT__i_in_flight_cnt__DOT__counter_q)) 
                                                                                | ((0U 
                                                                                != (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_aw_id_counter__DOT__i_aw_id_counter__DOT__gen_counters__BRA__12__KET____DOT__i_in_flight_cnt__DOT__counter_q)) 
                                                                                | ((0U 
                                                                                != (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_aw_id_counter__DOT__i_aw_id_counter__DOT__gen_counters__BRA__13__KET____DOT__i_in_flight_cnt__DOT__counter_q)) 
                                                                                | ((0U 
                                                                                != (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_aw_id_counter__DOT__i_aw_id_counter__DOT__gen_counters__BRA__15__KET____DOT__i_in_flight_cnt__DOT__counter_q)) 
                                                                                | ((0U 
                                                                                != (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_aw_id_counter__DOT__i_aw_id_counter__DOT__gen_counters__BRA__14__KET____DOT__i_in_flight_cnt__DOT__counter_q)) 
                                                                                | (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__ar_id_cnt_full))))))))))))))))))) 
                                                  & (((~ 
                                                       ((((((((2U 
                                                               & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_aw_id_counter__DOT__i_aw_id_counter__DOT__gen_counters__BRA__15__KET____DOT__i_in_flight_cnt__DOT__counter_q) 
                                                                  << 1U)) 
                                                              | (1U 
                                                                 & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_aw_id_counter__DOT__i_aw_id_counter__DOT__gen_counters__BRA__14__KET____DOT__i_in_flight_cnt__DOT__counter_q))) 
                                                             << 6U) 
                                                            | (((2U 
                                                                 & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_aw_id_counter__DOT__i_aw_id_counter__DOT__gen_counters__BRA__13__KET____DOT__i_in_flight_cnt__DOT__counter_q) 
                                                                    << 1U)) 
                                                                | (1U 
                                                                   & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_aw_id_counter__DOT__i_aw_id_counter__DOT__gen_counters__BRA__12__KET____DOT__i_in_flight_cnt__DOT__counter_q))) 
                                                               << 4U)) 
                                                           | ((((2U 
                                                                 & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_aw_id_counter__DOT__i_aw_id_counter__DOT__gen_counters__BRA__11__KET____DOT__i_in_flight_cnt__DOT__counter_q) 
                                                                    << 1U)) 
                                                                | (1U 
                                                                   & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_aw_id_counter__DOT__i_aw_id_counter__DOT__gen_counters__BRA__10__KET____DOT__i_in_flight_cnt__DOT__counter_q))) 
                                                               << 2U) 
                                                              | ((2U 
                                                                  & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_aw_id_counter__DOT__i_aw_id_counter__DOT__gen_counters__BRA__9__KET____DOT__i_in_flight_cnt__DOT__counter_q) 
                                                                     << 1U)) 
                                                                 | (1U 
                                                                    & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_aw_id_counter__DOT__i_aw_id_counter__DOT__gen_counters__BRA__8__KET____DOT__i_in_flight_cnt__DOT__counter_q))))) 
                                                          << 8U) 
                                                         | (((((2U 
                                                                & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_aw_id_counter__DOT__i_aw_id_counter__DOT__gen_counters__BRA__7__KET____DOT__i_in_flight_cnt__DOT__counter_q) 
                                                                   << 1U)) 
                                                               | (1U 
                                                                  & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_aw_id_counter__DOT__i_aw_id_counter__DOT__gen_counters__BRA__6__KET____DOT__i_in_flight_cnt__DOT__counter_q))) 
                                                              << 6U) 
                                                             | (((2U 
                                                                  & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_aw_id_counter__DOT__i_aw_id_counter__DOT__gen_counters__BRA__5__KET____DOT__i_in_flight_cnt__DOT__counter_q) 
                                                                     << 1U)) 
                                                                 | (1U 
                                                                    & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_aw_id_counter__DOT__i_aw_id_counter__DOT__gen_counters__BRA__4__KET____DOT__i_in_flight_cnt__DOT__counter_q))) 
                                                                << 4U)) 
                                                            | ((((2U 
                                                                  & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_aw_id_counter__DOT__i_aw_id_counter__DOT__gen_counters__BRA__3__KET____DOT__i_in_flight_cnt__DOT__counter_q) 
                                                                     << 1U)) 
                                                                 | (1U 
                                                                    & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_aw_id_counter__DOT__i_aw_id_counter__DOT__gen_counters__BRA__2__KET____DOT__i_in_flight_cnt__DOT__counter_q))) 
                                                                << 2U) 
                                                               | ((2U 
                                                                   & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_aw_id_counter__DOT__i_aw_id_counter__DOT__gen_counters__BRA__1__KET____DOT__i_in_flight_cnt__DOT__counter_q) 
                                                                      << 1U)) 
                                                                  | (1U 
                                                                     & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_aw_id_counter__DOT__i_aw_id_counter__DOT__gen_counters__BRA__0__KET____DOT__i_in_flight_cnt__DOT__counter_q)))))) 
                                                        >> 
                                                        (0x0000000fU 
                                                         & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[0U] 
                                                            >> 7U)))) 
                                                      | ((0x0000000fU 
                                                          & (IData)(
                                                                    (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__gen_aw_id_counter__DOT__i_aw_id_counter__DOT__mst_select_q 
                                                                     >> 
                                                                     (0x0000003cU 
                                                                      & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[0U] 
                                                                         >> 5U))))) 
                                                         == (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT____Vcellinp__gen_demux__DOT__i_w_fifo__data_i))) 
                                                     & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_valid_arb)));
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
    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__complete = 0U;
    if (((IData)(ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__complete_we) 
         & (0U != (0x0000001fU & (IData)(ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__cc_o))))) {
        if ((0x1dU >= (0x0000001fU & ((IData)(ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__cc_o) 
                                      - (IData)(1U))))) {
            vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__complete 
                = (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__complete 
                   | (0x3fffffffU & ((IData)(1U) << 
                                     (0x0000001fU & 
                                      ((IData)(ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__cc_o) 
                                       - (IData)(1U))))));
        }
    }
    if ((((IData)(ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__complete_we) 
          >> 1U) & (0U != (0x0000001fU & ((IData)(ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__cc_o) 
                                          >> 5U))))) {
        if ((0x1dU >= (0x0000001fU & (((IData)(ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__cc_o) 
                                       >> 5U) - (IData)(1U))))) {
            vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__complete 
                = (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__complete 
                   | (0x3fffffffU & ((IData)(1U) << 
                                     (0x0000001fU & 
                                      (((IData)(ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT____Vcellout__i_plic_regs__cc_o) 
                                        >> 5U) - (IData)(1U))))));
        }
    }
    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__claim = 0U;
    if (((IData)(ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__claim_re) 
         & (0U != (0x0000001fU & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__claim_id))))) {
        if ((0x1dU >= (0x0000001fU & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__claim_id) 
                                      - (IData)(1U))))) {
            vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__claim 
                = (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__claim 
                   | (0x3fffffffU & ((IData)(1U) << 
                                     (0x0000001fU & 
                                      ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__claim_id) 
                                       - (IData)(1U))))));
        }
    }
    if ((((IData)(ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__claim_re) 
          >> 1U) & (0U != (0x0000001fU & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__claim_id) 
                                          >> 5U))))) {
        if ((0x1dU >= (0x0000001fU & (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__claim_id) 
                                       >> 5U) - (IData)(1U))))) {
            vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__claim 
                = (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__claim 
                   | (0x3fffffffU & ((IData)(1U) << 
                                     (0x0000001fU & 
                                      (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_plic__DOT__claim_id) 
                                        >> 5U) - (IData)(1U))))));
        }
    }
    if ((1U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp))) {
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1971 
            = ((0U == (0x000000ffU & (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_aw_buffer_i__DOT__s_data_out[4U] 
                                      >> 0x0000000dU)))
                ? (0x0000000fU & (0x88889888U >> (0x0000001cU 
                                                  & (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_aw_buffer_i__DOT__s_data_out[4U] 
                                                     >> 0x00000013U))))
                : 7U);
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1972 
            = ((0U == (0x000000ffU & (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_ar_buffer_i__DOT__s_data_out[4U] 
                                      >> 0x0000000dU)))
                ? ((3U == (7U & (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_ar_buffer_i__DOT__s_data_out[4U] 
                                 >> 0x00000015U))) ? 2U
                    : 1U) : 5U);
    } else {
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1971 = 0x0000000bU;
        vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1972 = 0x0aU;
    }
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2684 = (
                                                   (~ (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS)) 
                                                   & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                                                      & (IData)(
                                                                ((0x00000080U 
                                                                  != 
                                                                  (0x000000e0U 
                                                                   & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_ar_buffer_i__DOT__s_data_out[2U])) 
                                                                 | (0U 
                                                                    != 
                                                                    (0x001fe000U 
                                                                     & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_ar_buffer_i__DOT__s_data_out[4U]))))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2685 = (IData)(
                                                          (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp 
                                                           & (0x00000080U 
                                                              == 
                                                              (0x000000e0U 
                                                               & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_ar_buffer_i__DOT__s_data_out[2U]))));
    __VdfgRegularize_h6e95ff9d_0_2682 = ((0U != (0x000000ffU 
                                                 & (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_aw_buffer_i__DOT__s_data_out[4U] 
                                                    >> 0x0000000dU))) 
                                         & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2688 = ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                                                   & (3U 
                                                      == 
                                                      (3U 
                                                       & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2687 = (IData)(
                                                          (((2U 
                                                             == 
                                                             (7U 
                                                              & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS))) 
                                                            & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                                                           & (0U 
                                                              != 
                                                              (0x000000ffU 
                                                               & (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_ar_buffer_i__DOT__s_data_out[4U] 
                                                                  >> 0x0000000dU)))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_588 = ((0U 
                                                   != (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__ARLEN_Q)) 
                                                  & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp));
    __VdfgRegularize_h6e95ff9d_0_2683 = ((0U != (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_w_buffer_i__DOT__i_axi_single_slice__DOT__i_fifo__DOT__impl__DOT__i_fifo_v3__DOT__status_cnt_q)) 
                                         & ((~ (0x0000000fU 
                                                == 
                                                (0x0000000fU 
                                                 & (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_w_buffer_i__DOT__s_data_out[2U] 
                                                    >> 5U)))) 
                                            | (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1132 = (
                                                   (~ (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__ar_id_cnt_full)) 
                                                   & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1930));
    ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__aw_push 
        = ((~ (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__lock_aw_valid_q)) 
           & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_418));
    vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__aw_valid 
        = ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__lock_aw_valid_q) 
           | (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_418));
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
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2690 = (IData)(
                                                          ((0U 
                                                            == 
                                                            (0x001fe000U 
                                                             & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_ar_buffer_i__DOT__s_data_out[4U])) 
                                                           & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2685)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1158 = (
                                                   (2U 
                                                    != (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_r_buffer_i__DOT__i_axi_single_slice__DOT__i_fifo__DOT__impl__DOT__i_fifo_v3__DOT__status_cnt_q)) 
                                                   & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_588));
    if ((8U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS))) {
        vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__sample_AW 
            = (IData)(((3U == (7U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS))) 
                       & (IData)(__VdfgRegularize_h6e95ff9d_0_2682)));
        vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__incr_ARADDR 
            = vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2687;
    } else {
        vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__sample_AW 
            = ((~ ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS) 
                   >> 2U)) & ((IData)(__VdfgRegularize_h6e95ff9d_0_2682) 
                              & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_719)));
        vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__incr_ARADDR 
            = ((4U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS))
                ? ((~ ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS) 
                       >> 1U)) & ((1U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS))
                                   ? ((4U == (7U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__ARADDR_Q))) 
                                      & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_588))
                                   : (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1158)))
                : (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2688));
    }
    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_w_buffer_i__DOT__i_axi_single_slice__DOT____Vcellinp__i_fifo__pop_i 
        = ((0U != (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_w_buffer_i__DOT__i_axi_single_slice__DOT__i_fifo__DOT__impl__DOT__i_fifo_v3__DOT__status_cnt_q)) 
           & ((8U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS))
               ? (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2691)
               : (IData)(((7U == (7U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS))) 
                          & (IData)(__VdfgRegularize_h6e95ff9d_0_2683)))));
    __VdfgRegularize_h6e95ff9d_0_1970 = ((1U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS))
                                          ? (IData)(__VdfgRegularize_h6e95ff9d_0_2683)
                                          : ((0U != (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__AWLEN_Q)) 
                                             & ((0U 
                                                 != (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_w_buffer_i__DOT__i_axi_single_slice__DOT__i_fifo__DOT__impl__DOT__i_fifo_v3__DOT__status_cnt_q)) 
                                                & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp))));
    vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__ar_valid 
        = ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__lock_ar_valid_q) 
           | (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1132));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_603 = ((1U 
                                                   != (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_w_fifo__DOT__status_cnt_q)) 
                                                  & (IData)(ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__aw_push));
    vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_w_fifo__DOT__mem_n 
        = vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_w_fifo__DOT__mem_q;
    if (((IData)(ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__aw_push) 
         & (1U != (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_w_fifo__DOT__status_cnt_q)))) {
        vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_w_fifo__DOT__mem_n 
            = ((0xfffffff0U & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_w_fifo__DOT__mem_n)) 
               | (0x0fU & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT____Vcellinp__gen_demux__DOT__i_w_fifo__data_i)));
    }
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_50 = (((IData)(1U) 
                                                  << 
                                                  (0x0000000fU 
                                                   & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[0U] 
                                                      >> 7U))) 
                                                 & (- (IData)((IData)(ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__aw_push))));
    vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_aw_valids_i 
        = ((9U == (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT____Vcellinp__gen_demux__DOT__i_w_fifo__data_i)) 
           & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__aw_valid));
    vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__8__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_aw_valids_i 
        = ((8U == (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT____Vcellinp__gen_demux__DOT__i_w_fifo__data_i)) 
           & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__aw_valid));
    vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_aw_valids_i 
        = ((7U == (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT____Vcellinp__gen_demux__DOT__i_w_fifo__data_i)) 
           & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__aw_valid));
    vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__3__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_aw_valids_i 
        = ((3U == (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT____Vcellinp__gen_demux__DOT__i_w_fifo__data_i)) 
           & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__aw_valid));
    vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__2__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_aw_valids_i 
        = ((2U == (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT____Vcellinp__gen_demux__DOT__i_w_fifo__data_i)) 
           & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__aw_valid));
    vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_aw_valids_i 
        = ((6U == (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT____Vcellinp__gen_demux__DOT__i_w_fifo__data_i)) 
           & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__aw_valid));
    vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_aw_valids_i 
        = ((5U == (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT____Vcellinp__gen_demux__DOT__i_w_fifo__data_i)) 
           & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__aw_valid));
    vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_aw_valids_i 
        = ((4U == (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT____Vcellinp__gen_demux__DOT__i_w_fifo__data_i)) 
           & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__aw_valid));
    vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_aw_valids_i 
        = ((1U == (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT____Vcellinp__gen_demux__DOT__i_w_fifo__data_i)) 
           & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__aw_valid));
    vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_aw_valids_i 
        = ((0U == (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT____Vcellinp__gen_demux__DOT__i_w_fifo__data_i)) 
           & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__aw_valid));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_582 = ((0x0aU 
                                                   == (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT____Vcellinp__gen_demux__DOT__i_w_fifo__data_i)) 
                                                  & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__aw_valid));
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
    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__decr_AWLEN 
        = (IData)(((6U == (0x0eU & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS))) 
                   & (IData)(__VdfgRegularize_h6e95ff9d_0_1970)));
    vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__incr_AWADDR 
        = ((~ ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS) 
               >> 3U)) & ((4U & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS))
                           ? (((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__CS) 
                               >> 1U) & (IData)(__VdfgRegularize_h6e95ff9d_0_1970))
                           : ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__plic_rsp) 
                              & ((0U != (0x000000ffU 
                                         & (vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_aw_buffer_i__DOT__s_data_out[4U] 
                                            >> 0x0000000dU))) 
                                 & ((~ (IData)(((0x00000080U 
                                                 == 
                                                 (0x000000e0U 
                                                  & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_aw_buffer_i__DOT__s_data_out[2U])) 
                                                & (0U 
                                                   == 
                                                   (0x000001e0U 
                                                    & vlSelfRef.ariane_testharness__DOT__i_ariane_peripherals__DOT__i_axi2apb_64_32_plic__DOT__slave_w_buffer_i__DOT__s_data_out[2U]))))) 
                                    & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_719))))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2612 = (
                                                   (0x0aU 
                                                    == (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT____Vcellinp__gen_demux__DOT__gen_ar_id_counter__DOT__i_ar_id_counter__push_mst_select_i)) 
                                                   & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__ar_valid));
    vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_ar_valids_i 
        = ((9U == (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT____Vcellinp__gen_demux__DOT__gen_ar_id_counter__DOT__i_ar_id_counter__push_mst_select_i)) 
           & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__ar_valid));
    vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__8__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_ar_valids_i 
        = ((8U == (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT____Vcellinp__gen_demux__DOT__gen_ar_id_counter__DOT__i_ar_id_counter__push_mst_select_i)) 
           & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__ar_valid));
    vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_ar_valids_i 
        = ((7U == (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT____Vcellinp__gen_demux__DOT__gen_ar_id_counter__DOT__i_ar_id_counter__push_mst_select_i)) 
           & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__ar_valid));
    vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_ar_valids_i 
        = ((6U == (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT____Vcellinp__gen_demux__DOT__gen_ar_id_counter__DOT__i_ar_id_counter__push_mst_select_i)) 
           & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__ar_valid));
    vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_ar_valids_i 
        = ((5U == (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT____Vcellinp__gen_demux__DOT__gen_ar_id_counter__DOT__i_ar_id_counter__push_mst_select_i)) 
           & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__ar_valid));
    vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_ar_valids_i 
        = ((4U == (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT____Vcellinp__gen_demux__DOT__gen_ar_id_counter__DOT__i_ar_id_counter__push_mst_select_i)) 
           & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__ar_valid));
    vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__3__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_ar_valids_i 
        = ((3U == (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT____Vcellinp__gen_demux__DOT__gen_ar_id_counter__DOT__i_ar_id_counter__push_mst_select_i)) 
           & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__ar_valid));
    vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__2__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_ar_valids_i 
        = ((2U == (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT____Vcellinp__gen_demux__DOT__gen_ar_id_counter__DOT__i_ar_id_counter__push_mst_select_i)) 
           & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__ar_valid));
    vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_ar_valids_i 
        = ((1U == (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT____Vcellinp__gen_demux__DOT__gen_ar_id_counter__DOT__i_ar_id_counter__push_mst_select_i)) 
           & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__ar_valid));
    vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_ar_valids_i 
        = ((0U == (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT____Vcellinp__gen_demux__DOT__gen_ar_id_counter__DOT__i_ar_id_counter__push_mst_select_i)) 
           & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__ar_valid));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2122 = (1U 
                                                   & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__lock_q)
                                                       ? (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__req_q)
                                                       : (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_aw_valids_i)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2124 = (1U 
                                                   & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__8__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__lock_q)
                                                       ? (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__8__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__req_q)
                                                       : (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__8__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_aw_valids_i)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2126 = (1U 
                                                   & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__lock_q)
                                                       ? (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__req_q)
                                                       : (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_aw_valids_i)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2134 = (1U 
                                                   & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__3__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__lock_q)
                                                       ? (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__3__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__req_q)
                                                       : (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__3__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_aw_valids_i)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2136 = (1U 
                                                   & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__2__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__lock_q)
                                                       ? (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__2__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__req_q)
                                                       : (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__2__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_aw_valids_i)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2128 = (1U 
                                                   & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__lock_q)
                                                       ? (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__req_q)
                                                       : (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_aw_valids_i)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2130 = (1U 
                                                   & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__lock_q)
                                                       ? (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__req_q)
                                                       : (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_aw_valids_i)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2132 = (1U 
                                                   & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__lock_q)
                                                       ? (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__req_q)
                                                       : (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_aw_valids_i)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2138 = (1U 
                                                   & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__lock_q)
                                                       ? (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__req_q)
                                                       : (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_aw_valids_i)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3442[0U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__slv_w_chan[0U] 
            << 1U) | (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_w_valids_i));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3442[1U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__slv_w_chan[0U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__slv_w_chan[1U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3442[2U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__slv_w_chan[1U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__slv_w_chan[2U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3442[3U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__slv_w_chan[2U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__slv_w_chan[3U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3442[4U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_write__axi_aw_o[0U] 
            << 0x0000000bU) | (((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_aw_valids_i) 
                                << 0x0000000aU) | (
                                                   (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__slv_w_chan[3U] 
                                                    >> 0x0000001fU) 
                                                   | (vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__slv_w_chan[4U] 
                                                      << 1U))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3442[5U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_write__axi_aw_o[0U] 
            >> 0x00000015U) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_write__axi_aw_o[1U] 
                               << 0x0000000bU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3442[6U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_write__axi_aw_o[1U] 
            >> 0x00000015U) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_write__axi_aw_o[2U] 
                               << 0x0000000bU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3442[7U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_write__axi_aw_o[2U] 
            >> 0x00000015U) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_write__axi_aw_o[3U] 
                               << 0x0000000bU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3442[8U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_write__axi_aw_o[3U] 
            >> 0x00000015U) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_write__axi_aw_o[4U] 
                               << 0x0000000bU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3442[9U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_write__axi_aw_o[4U] 
            >> 0x00000015U) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_write__axi_aw_o[5U] 
                               << 0x0000000bU));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2140 = (1U 
                                                   & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__lock_q)
                                                       ? (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_aw_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__req_q)
                                                       : (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_aw_valids_i)));
    __VdfgRegularize_h6e95ff9d_0_2120 = ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__genblk1__DOT__i_atop_filter__DOT__aw_without_complete_w_downstream) 
                                         | (((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_582) 
                                             & (0U 
                                                == 
                                                (0x30U 
                                                 & (IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__i_hpdcache_mem_to_axi_write__DOT__atop)))) 
                                            & (~ (0x0000000fU 
                                                  == (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__genblk1__DOT__i_atop_filter__DOT__w_cnt_q)))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_228 = ((0U 
                                                   != 
                                                   (3U 
                                                    & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__i_hpdcache_mem_to_axi_write__DOT__atop) 
                                                       >> 4U))) 
                                                  & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_582));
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
    __VExpandSel_Lsb_3 = ((IData)(4U) + (0x00000078U 
                                         & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                            << 2U)));
    __VExpandSel_Lsb_4 = (0x000003ffU & ((IData)(0x00000036U) 
                                         * (0x0000000fU 
                                            & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__ex_stage_i__DOT__csr_buffer_i__DOT__csr_reg_q) 
                                               >> 1U))));
    __VExpandSel_Lsb_5 = (0x000003ffU & ((IData)(1U) 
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
                                         [(__VExpandSel_Lsb_3 
                                           >> 5U)] 
                                         >> (0x0000001fU 
                                             & __VExpandSel_Lsb_3)))
                                   ? (0x003fffffffffffffULL 
                                      & ((((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q
                                                           [
                                                           (((IData)(0x00000035U) 
                                                             + __VExpandSel_Lsb_4) 
                                                            >> 5U)])) 
                                           << ((0U 
                                                == 
                                                (0x0000001fU 
                                                 & __VExpandSel_Lsb_4))
                                                ? 0x00000020U
                                                : ((IData)(0x00000040U) 
                                                   - 
                                                   (0x0000001fU 
                                                    & __VExpandSel_Lsb_4)))) 
                                          | (((0U == 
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
                                                              + __VExpandSel_Lsb_5) 
                                                             >> 5U)])) 
                                            << ((0U 
                                                 == 
                                                 (0x0000001fU 
                                                  & __VExpandSel_Lsb_5))
                                                 ? 0x00000020U
                                                 : 
                                                ((IData)(0x00000040U) 
                                                 - 
                                                 (0x0000001fU 
                                                  & __VExpandSel_Lsb_5)))) 
                                           | (((0U 
                                                == 
                                                (0x0000001fU 
                                                 & __VExpandSel_Lsb_5))
                                                ? 0ULL
                                                : ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q
                                                                   [
                                                                   (((IData)(0x0000001fU) 
                                                                     + __VExpandSel_Lsb_5) 
                                                                    >> 5U)])) 
                                                   << 
                                                   ((IData)(0x00000020U) 
                                                    - 
                                                    (0x0000001fU 
                                                     & __VExpandSel_Lsb_5)))) 
                                              | ((QData)((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q
                                                                 [
                                                                 (__VExpandSel_Lsb_5 
                                                                  >> 5U)])) 
                                                 >> 
                                                 (0x0000001fU 
                                                  & __VExpandSel_Lsb_5)))) 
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
    vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__r_fifo_push 
        = ((4U != (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q)) 
           & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2612));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2121 = (1U 
                                                   & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__lock_q)
                                                       ? (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__req_q)
                                                       : (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_ar_valids_i)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2563[0U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[0U] 
            << 1U) | (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__9__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_ar_valids_i));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2563[1U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[0U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[1U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2563[2U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[1U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[2U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2563[3U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[2U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[3U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2563[4U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[3U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[4U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2563[5U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[4U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[5U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2123 = (1U 
                                                   & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__8__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__lock_q)
                                                       ? (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__8__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__req_q)
                                                       : (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__8__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_ar_valids_i)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2564[0U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[0U] 
            << 1U) | (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__8__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_ar_valids_i));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2564[1U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[0U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[1U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2564[2U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[1U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[2U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2564[3U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[2U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[3U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2564[4U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[3U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[4U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2564[5U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[4U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[5U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2125 = (1U 
                                                   & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__lock_q)
                                                       ? (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__req_q)
                                                       : (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_ar_valids_i)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2565[0U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[0U] 
            << 1U) | (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__7__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_ar_valids_i));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2565[1U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[0U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[1U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2565[2U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[1U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[2U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2565[3U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[2U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[3U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2565[4U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[3U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[4U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2565[5U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[4U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[5U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2127 = (1U 
                                                   & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__lock_q)
                                                       ? (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__req_q)
                                                       : (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_ar_valids_i)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2566[0U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[0U] 
            << 1U) | (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__6__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_ar_valids_i));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2566[1U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[0U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[1U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2566[2U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[1U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[2U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2566[3U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[2U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[3U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2566[4U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[3U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[4U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2566[5U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[4U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[5U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2129 = (1U 
                                                   & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__lock_q)
                                                       ? (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__req_q)
                                                       : (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_ar_valids_i)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2567[0U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[0U] 
            << 1U) | (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__5__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_ar_valids_i));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2567[1U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[0U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[1U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2567[2U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[1U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[2U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2567[3U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[2U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[3U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2567[4U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[3U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[4U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2567[5U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[4U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[5U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2131 = (1U 
                                                   & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__lock_q)
                                                       ? (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__req_q)
                                                       : (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_ar_valids_i)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2568[0U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[0U] 
            << 1U) | (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__4__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_ar_valids_i));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2568[1U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[0U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[1U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2568[2U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[1U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[2U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2568[3U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[2U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[3U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2568[4U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[3U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[4U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2568[5U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[4U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[5U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2133 = (1U 
                                                   & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__3__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__lock_q)
                                                       ? (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__3__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__req_q)
                                                       : (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__3__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_ar_valids_i)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2569[0U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[0U] 
            << 1U) | (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__3__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_ar_valids_i));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2569[1U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[0U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[1U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2569[2U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[1U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[2U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2569[3U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[2U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[3U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2569[4U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[3U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[4U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2569[5U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[4U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[5U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2135 = (1U 
                                                   & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__2__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__lock_q)
                                                       ? (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__2__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__req_q)
                                                       : (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__2__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_ar_valids_i)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2570[0U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[0U] 
            << 1U) | (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__2__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_ar_valids_i));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2570[1U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[0U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[1U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2570[2U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[1U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[2U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2570[3U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[2U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[3U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2570[4U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[3U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[4U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2570[5U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[4U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[5U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2137 = (1U 
                                                   & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__lock_q)
                                                       ? (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__req_q)
                                                       : (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_ar_valids_i)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1116[0U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[0U] 
            << 1U) | (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__1__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_ar_valids_i));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1116[1U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[0U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[1U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1116[2U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[1U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[2U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1116[3U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[2U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[3U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1116[4U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[3U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[4U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1116[5U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[4U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[5U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2139 = (1U 
                                                   & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__lock_q)
                                                       ? (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__DOT__gen_mux__DOT__i_ar_arbiter__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__req_q)
                                                       : (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_ar_valids_i)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2571[0U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[0U] 
            << 1U) | (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_mst_port_mux__BRA__0__KET____DOT__i_axi_mux__DOT____Vcellinp__gen_mux__DOT__gen_id_prepend__BRA__0__KET____DOT__i_id_prepend__slv_ar_valids_i));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2571[1U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[0U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[1U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2571[2U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[1U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[2U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2571[3U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[2U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[3U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2571[4U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[3U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[4U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2571[5U] 
        = ((vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[4U] 
            >> 0x0000001fU) | (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT____Vcellout__i_hpdcache_mem_to_axi_read__axi_ar_o[5U] 
                               << 1U));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_3437 = ((IData)(__VdfgRegularize_h6e95ff9d_0_2120) 
                                                   & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_573));
    vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__genblk1__DOT__i_atop_filter__DOT__r_resp_cmd__DOT____Vcellinp__i_fifo__push_i 
        = (IData)((((0U == (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__genblk1__DOT__i_atop_filter__DOT__w_state_q)) 
                    & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_228)) 
                   & ((1U != (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__genblk1__DOT__i_atop_filter__DOT__r_resp_cmd__DOT__i_fifo__DOT__i_fifo_v3__DOT__status_cnt_q)) 
                      & (1U != (3U & ((IData)(vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__i_hpdcache_mem_to_axi_write__DOT__atop) 
                                      >> 4U))))));
    vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__w_fifo_push 
        = (IData)((((((0U == (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__genblk1__DOT__i_atop_filter__DOT__w_state_q)) 
                      & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2726)) 
                     & (~ (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_228))) 
                    & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_582)) 
                   & (4U != (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q))));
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
    vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__mem_n 
        = vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__mem_q;
    if (((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__r_fifo_push) 
         & (4U != (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__status_cnt_q)))) {
        if ((0x2fU >= (0x0000003fU & ((IData)(0x0000000cU) 
                                      * (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__write_pointer_q))))) {
            vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__mem_n 
                = (((~ (0x0000000000000fffULL << (0x0000003fU 
                                                  & ((IData)(0x0000000cU) 
                                                     * (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__write_pointer_q))))) 
                    & vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__mem_n) 
                   | (0x0000ffffffffffffULL & ((QData)((IData)(
                                                               ((0x00000f00U 
                                                                 & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[0U] 
                                                                    << 1U)) 
                                                                | (0x000000ffU 
                                                                   & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_read_arb[0U] 
                                                                      >> 0x0000000eU))))) 
                                               << (0x0000003fU 
                                                   & ((IData)(0x0000000cU) 
                                                      * (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_r_fifo__DOT__write_pointer_q))))));
        }
    }
    vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__genblk1__DOT__i_atop_filter__DOT__r_resp_cmd__DOT__i_fifo__DOT__i_fifo_v3__DOT__mem_n 
        = vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__genblk1__DOT__i_atop_filter__DOT__r_resp_cmd__DOT__i_fifo__DOT__i_fifo_v3__DOT__mem_q;
    if (((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__genblk1__DOT__i_atop_filter__DOT__r_resp_cmd__DOT____Vcellinp__i_fifo__push_i) 
         & (1U != (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__genblk1__DOT__i_atop_filter__DOT__r_resp_cmd__DOT__i_fifo__DOT__i_fifo_v3__DOT__status_cnt_q)))) {
        vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__genblk1__DOT__i_atop_filter__DOT__r_resp_cmd__DOT__i_fifo__DOT__i_fifo_v3__DOT__mem_n 
            = ((0xffffff00U & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__genblk1__DOT__i_atop_filter__DOT__r_resp_cmd__DOT__i_fifo__DOT__i_fifo_v3__DOT__mem_n)) 
               | (0x000000ffU & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[0U] 
                                 >> 0x0000000eU)));
    }
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2722 = (3U 
                                                   & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__write_pointer_q) 
                                                      + (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__w_fifo_push)));
    vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__mem_n 
        = vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__mem_q;
    if (((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__w_fifo_push) 
         & (4U != (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q)))) {
        vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__mem_n 
            = (((~ ((IData)(0x000fU) << (0x0000000fU 
                                         & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__write_pointer_q) 
                                            << 2U)))) 
                & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__mem_n)) 
               | (0x0000ffffU & ((0x0000000fU & (vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__gen_cache_hpd__DOT__i_cache_subsystem__DOT__i_axi_arbiter__DOT__mem_req_write_arb[0U] 
                                                 >> 7U)) 
                                 << (0x0000000fU & 
                                     ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__write_pointer_q) 
                                      << 2U)))));
    }
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_495 = ((0U 
                                                   == (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q)) 
                                                  & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__w_fifo_push));
    vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__w_fifo_empty 
        = ((~ (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__w_fifo_push)) 
           & (0U == (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_w_fifo__DOT__status_cnt_q)));
    vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_commit_commit_ex 
        = ((~ vlSelfRef.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_exception_csr_commit[0U]) 
           & (IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.__VdfgRegularize_h6e95ff9d_0_2779));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1944 = (
                                                   (~ (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__w_fifo_empty)) 
                                                   & (2U 
                                                      != (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q)));
    __VdfgRegularize_h6e95ff9d_0_2573 = (1U & (~ ((2U 
                                                   == (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__i_b_fifo__DOT__status_cnt_q)) 
                                                  | (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__w_fifo_empty))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2119 = (1U 
                                                   & ((2U 
                                                       & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__genblk1__DOT__i_atop_filter__DOT__w_state_q))
                                                       ? 
                                                      (~ (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__genblk1__DOT__i_atop_filter__DOT__w_state_q))
                                                       : 
                                                      ((1U 
                                                        & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__genblk1__DOT__i_atop_filter__DOT__w_state_q))
                                                        ? 
                                                       ((~ (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__genblk1__DOT__i_atop_filter__DOT__aw_without_complete_w_downstream)) 
                                                        | (IData)(__VdfgRegularize_h6e95ff9d_0_2573))
                                                        : 
                                                       (((~ (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__genblk1__DOT__i_atop_filter__DOT__aw_without_complete_w_downstream)) 
                                                         & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_228)) 
                                                        | ((IData)(__VdfgRegularize_h6e95ff9d_0_2573) 
                                                           & (IData)(__VdfgRegularize_h6e95ff9d_0_2120))))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1361 = (
                                                   (4U 
                                                    & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__genblk1__DOT__i_atop_filter__DOT__w_state_q))
                                                    ? 
                                                   ((2U 
                                                     & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__genblk1__DOT__i_atop_filter__DOT__w_state_q))
                                                     ? (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1363)
                                                     : 
                                                    ((1U 
                                                      & (IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__genblk1__DOT__i_atop_filter__DOT__w_state_q))
                                                      ? (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1363)
                                                      : 
                                                     (0x00000042U 
                                                      | ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_err_slv__DOT__genblk1__DOT__i_atop_filter__DOT__id_q) 
                                                         << 2U))))
                                                    : 
                                                   (((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2119) 
                                                     << 7U) 
                                                    | (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1363)));
    vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__req_nodes__BRA__12__KET__ 
        = (1U & ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__lock_q)
                  ? ((IData)(vlSelfRef.ariane_testharness__DOT__i_axi_xbar__DOT__i_xbar__DOT__gen_slv_port_demux__BRA__0__KET____DOT__i_axi_demux__DOT__gen_demux__DOT__i_b_mux__DOT__gen_arbiter__DOT__gen_int_rr__DOT__gen_lock__DOT__req_q) 
                     >> 0x0000000aU) : ((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1361) 
                                        >> 6U)));
}

extern const VlWide<22>/*703:0*/ Variane_testharness__ConstPool__CONST_h19ecb3ed_0;
extern const VlWide<18>/*575:0*/ Variane_testharness__ConstPool__CONST_h523eb417_0;

VL_ATTR_COLD void Variane_testharness___024root___stl_sequent__TOP__6(Variane_testharness___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Variane_testharness___024root___stl_sequent__TOP__6\n"); );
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
