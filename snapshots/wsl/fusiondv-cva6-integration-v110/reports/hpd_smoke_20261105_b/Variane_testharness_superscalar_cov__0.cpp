// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_superscalar_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_superscalar_cov__0(Variane_testharness_superscalar_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_superscalar_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_superscalar_cov__0\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    CData/*7:0*/ __Vfunc_op_is_branch__1__op;
    __Vfunc_op_is_branch__1__op = 0;
    // Body
    if ((8U & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_rstgen_main__DOT__i_rstgen_bypass__DOT__synch_regs_q))) {
        __Vfunc_op_is_branch__1__op = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_issue_read_operands__DOT__operator_q;
        vlSelfRef.__VlemCall_0__op_is_branch = ((((
                                                   ((0x11U 
                                                     == (IData)(__Vfunc_op_is_branch__1__op)) 
                                                    || (0x12U 
                                                        == (IData)(__Vfunc_op_is_branch__1__op))) 
                                                   || (0x0dU 
                                                       == (IData)(__Vfunc_op_is_branch__1__op))) 
                                                  || (0x0fU 
                                                      == (IData)(__Vfunc_op_is_branch__1__op))) 
                                                 || (0x0eU 
                                                     == (IData)(__Vfunc_op_is_branch__1__op))) 
                                                || (0x10U 
                                                    == (IData)(__Vfunc_op_is_branch__1__op)));
        VL_NULL_CHECK(vlSelfRef.__PVT__cg_superscalar_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/superscalar_cov.sv", 42)->__VnoInFunc_sample(vlSymsp, vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_scoreboard__DOT__issue_en, (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_scoreboard__DOT__num_commit), vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__issue_stage_i__DOT__i_issue_read_operands__DOT__branch_valid_q, (IData)(vlSelfRef.__VlemCall_0__op_is_branch), 
                                                                                (1U 
                                                                                & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__resolved_branch[0U] 
                                                                                >> 3U)), 
                                                                                (1U 
                                                                                & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__resolved_branch[0U] 
                                                                                >> 4U)));
    }
}
