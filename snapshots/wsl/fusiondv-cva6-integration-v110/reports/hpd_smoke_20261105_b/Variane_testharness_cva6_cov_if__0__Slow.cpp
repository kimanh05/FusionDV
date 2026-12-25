// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

VL_ATTR_COLD void Variane_testharness_cva6_cov_if___stl_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif__0(Variane_testharness_cva6_cov_if* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                Variane_testharness_cva6_cov_if___stl_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif__0\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_154 = (1U 
                                                  & ((~ 
                                                      ((vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_57[2U] 
                                                        >> 5U) 
                                                       | (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__halt_ctrl))) 
                                                     & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_57[9U] 
                                                        >> 0x00000013U)));
    vlSelfRef.st[0U] = ((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[0U] 
                         << 3U) | (((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__wfi_q) 
                                    << 2U) | (((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__enable_translation_csr_ex) 
                                               << 1U) 
                                              | (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__en_ld_st_translation_q))));
    vlSelfRef.st[1U] = ((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[0U] 
                         >> 0x0000001dU) | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[1U] 
                                            << 3U));
    vlSelfRef.st[2U] = ((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[1U] 
                         >> 0x0000001dU) | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[2U] 
                                            << 3U));
    vlSelfRef.st[3U] = ((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[2U] 
                         >> 0x0000001dU) | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[3U] 
                                            << 3U));
    vlSelfRef.st[4U] = ((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[3U] 
                         >> 0x0000001dU) | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[4U] 
                                            << 3U));
    vlSelfRef.st[5U] = ((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[4U] 
                         >> 0x0000001dU) | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[5U] 
                                            << 3U));
    vlSelfRef.st[6U] = ((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[5U] 
                         >> 0x0000001dU) | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[6U] 
                                            << 3U));
    vlSelfRef.st[7U] = ((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[6U] 
                         >> 0x0000001dU) | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[7U] 
                                            << 3U));
    vlSelfRef.st[8U] = ((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[7U] 
                         >> 0x0000001dU) | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[8U] 
                                            << 3U));
    vlSelfRef.st[9U] = ((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[8U] 
                         >> 0x0000001dU) | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[9U] 
                                            << 3U));
    vlSelfRef.st[10U] = ((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[9U] 
                          >> 0x0000001dU) | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[10U] 
                                             << 3U));
    vlSelfRef.st[11U] = ((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[10U] 
                          >> 0x0000001dU) | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[11U] 
                                             << 3U));
    vlSelfRef.st[12U] = ((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[11U] 
                          >> 0x0000001dU) | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[12U] 
                                             << 3U));
    vlSelfRef.st[13U] = ((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[12U] 
                          >> 0x0000001dU) | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[13U] 
                                             << 3U));
    vlSelfRef.st[14U] = ((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[13U] 
                          >> 0x0000001dU) | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[14U] 
                                             << 3U));
    vlSelfRef.st[15U] = ((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[14U] 
                          >> 0x0000001dU) | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[15U] 
                                             << 3U));
    vlSelfRef.st[16U] = ((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[15U] 
                          >> 0x0000001dU) | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[16U] 
                                             << 3U));
    vlSelfRef.st[17U] = ((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[16U] 
                          >> 0x0000001dU) | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[17U] 
                                             << 3U));
    vlSelfRef.st[18U] = ((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[17U] 
                          >> 0x0000001dU) | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[18U] 
                                             << 3U));
    vlSelfRef.st[19U] = ((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[18U] 
                          >> 0x0000001dU) | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[19U] 
                                             << 3U));
    vlSelfRef.st[20U] = ((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[19U] 
                          >> 0x0000001dU) | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[20U] 
                                             << 3U));
    vlSelfRef.st[21U] = ((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[20U] 
                          >> 0x0000001dU) | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[21U] 
                                             << 3U));
    vlSelfRef.st[22U] = ((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[21U] 
                          >> 0x0000001dU) | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[22U] 
                                             << 3U));
    vlSelfRef.st[23U] = ((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[22U] 
                          >> 0x0000001dU) | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[23U] 
                                             << 3U));
    vlSelfRef.st[24U] = ((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[23U] 
                          >> 0x0000001dU) | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[24U] 
                                             << 3U));
    vlSelfRef.st[25U] = ((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[24U] 
                          >> 0x0000001dU) | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[25U] 
                                             << 3U));
    vlSelfRef.st[26U] = ((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[25U] 
                          >> 0x0000001dU) | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[26U] 
                                             << 3U));
    vlSelfRef.st[27U] = ((0xfffffff8U & vlSelfRef.st[27U]) 
                         | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpaddr_q[26U] 
                            >> 0x0000001dU));
    vlSelfRef.st[27U] = ((7U & vlSelfRef.st[27U]) | 
                         (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U] 
                          << 3U));
    vlSelfRef.st[28U] = ((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[0U] 
                          >> 0x0000001dU) | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U] 
                                             << 3U));
    vlSelfRef.st[29U] = ((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[1U] 
                          >> 0x0000001dU) | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U] 
                                             << 3U));
    vlSelfRef.st[30U] = ((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[2U] 
                          >> 0x0000001dU) | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U] 
                                             << 3U));
    vlSelfRef.st[31U] = ((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__pmpcfg_q[3U] 
                          >> 0x0000001dU) | ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fence_t_ceil_q) 
                                             << 3U));
    vlSelfRef.st[32U] = (((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fence_t_ceil_q) 
                          >> 0x0000001dU) | ((IData)(
                                                     (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fence_t_ceil_q 
                                                      >> 0x00000020U)) 
                                             << 3U));
    vlSelfRef.st[33U] = (((IData)((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fence_t_ceil_q 
                                   >> 0x00000020U)) 
                          >> 0x0000001dU) | ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fence_t_pad_q) 
                                             << 3U));
    vlSelfRef.st[34U] = (((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fence_t_pad_q) 
                          >> 0x0000001dU) | ((IData)(
                                                     (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fence_t_pad_q 
                                                      >> 0x00000020U)) 
                                             << 3U));
    vlSelfRef.st[35U] = ((0xfffff000U & vlSelfRef.st[35U]) 
                         | (((IData)((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fence_t_pad_q 
                                      >> 0x00000020U)) 
                             >> 0x0000001dU) | ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mcountinhibit_q) 
                                                << 3U)));
    vlSelfRef.st[35U] = (0x00000fffU & vlSelfRef.st[35U]);
    vlSelfRef.st[36U] = ((0x00000ff8U & ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__scounteren_q) 
                                         << 3U)) | 
                         (0xfffff000U & ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__scounteren_q) 
                                         << 3U)));
    vlSelfRef.st[37U] = ((((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__scounteren_q) 
                           >> 0x0000001dU) | (0x00000ff8U 
                                              & ((IData)(
                                                         (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__scounteren_q 
                                                          >> 0x00000020U)) 
                                                 << 3U))) 
                         | (0xfffff000U & ((IData)(
                                                   (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__scounteren_q 
                                                    >> 0x00000020U)) 
                                           << 3U)));
    vlSelfRef.st[38U] = ((((IData)((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__scounteren_q 
                                    >> 0x00000020U)) 
                           >> 0x0000001dU) | (0x00000ff8U 
                                              & ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mcounteren_q) 
                                                 << 3U))) 
                         | (0xfffff000U & ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mcounteren_q) 
                                           << 3U)));
    vlSelfRef.st[39U] = ((((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mcounteren_q) 
                           >> 0x0000001dU) | (0x00000ff8U 
                                              & ((IData)(
                                                         (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mcounteren_q 
                                                          >> 0x00000020U)) 
                                                 << 3U))) 
                         | (0xfffff000U & ((IData)(
                                                   (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mcounteren_q 
                                                    >> 0x00000020U)) 
                                           << 3U)));
    vlSelfRef.st[40U] = ((((IData)((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mcounteren_q 
                                    >> 0x00000020U)) 
                           >> 0x0000001dU) | (0x00000ff8U 
                                              & ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__instret_q) 
                                                 << 3U))) 
                         | (0xfffff000U & ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__instret_q) 
                                           << 3U)));
    vlSelfRef.st[41U] = ((((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__instret_q) 
                           >> 0x0000001dU) | (0x00000ff8U 
                                              & ((IData)(
                                                         (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__instret_q 
                                                          >> 0x00000020U)) 
                                                 << 3U))) 
                         | (0xfffff000U & ((IData)(
                                                   (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__instret_q 
                                                    >> 0x00000020U)) 
                                           << 3U)));
    vlSelfRef.st[42U] = ((0xfffffff8U & vlSelfRef.st[42U]) 
                         | ((IData)((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__instret_q 
                                     >> 0x00000020U)) 
                            >> 0x0000001dU));
    vlSelfRef.st[42U] = ((7U & vlSelfRef.st[42U]) | 
                         ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__cycle_q) 
                          << 3U));
    vlSelfRef.st[43U] = (((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__cycle_q) 
                          >> 0x0000001dU) | ((IData)(
                                                     (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__cycle_q 
                                                      >> 0x00000020U)) 
                                             << 3U));
    vlSelfRef.st[44U] = (((IData)((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__cycle_q 
                                   >> 0x00000020U)) 
                          >> 0x0000001dU) | ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dcache_q) 
                                             << 3U));
    vlSelfRef.st[45U] = (((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dcache_q) 
                          >> 0x0000001dU) | ((IData)(
                                                     (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dcache_q 
                                                      >> 0x00000020U)) 
                                             << 3U));
    vlSelfRef.st[46U] = (((IData)((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dcache_q 
                                   >> 0x00000020U)) 
                          >> 0x0000001dU) | ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__icache_q) 
                                             << 3U));
    vlSelfRef.st[47U] = (((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__icache_q) 
                          >> 0x0000001dU) | ((IData)(
                                                     (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__icache_q 
                                                      >> 0x00000020U)) 
                                             << 3U));
    vlSelfRef.st[48U] = (((IData)((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__icache_q 
                                   >> 0x00000020U)) 
                          >> 0x0000001dU) | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fcsr_q 
                                             << 3U));
    vlSelfRef.st[49U] = ((0xfffffff8U & vlSelfRef.st[49U]) 
                         | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__fcsr_q 
                            >> 0x0000001dU));
    vlSelfRef.st[49U] = ((7U & vlSelfRef.st[49U]) | 
                         ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dscratch1_q) 
                          << 3U));
    vlSelfRef.st[50U] = (((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dscratch1_q) 
                          >> 0x0000001dU) | ((IData)(
                                                     (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dscratch1_q 
                                                      >> 0x00000020U)) 
                                             << 3U));
    vlSelfRef.st[51U] = (((IData)((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dscratch1_q 
                                   >> 0x00000020U)) 
                          >> 0x0000001dU) | ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dscratch0_q) 
                                             << 3U));
    vlSelfRef.st[52U] = (((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dscratch0_q) 
                          >> 0x0000001dU) | ((IData)(
                                                     (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dscratch0_q 
                                                      >> 0x00000020U)) 
                                             << 3U));
    vlSelfRef.st[53U] = (((IData)((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dscratch0_q 
                                   >> 0x00000020U)) 
                          >> 0x0000001dU) | ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dpc_q) 
                                             << 3U));
    vlSelfRef.st[54U] = (((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dpc_q) 
                          >> 0x0000001dU) | ((IData)(
                                                     (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dpc_q 
                                                      >> 0x00000020U)) 
                                             << 3U));
    vlSelfRef.st[55U] = (((IData)((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dpc_q 
                                   >> 0x00000020U)) 
                          >> 0x0000001dU) | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dcsr_q 
                                             << 3U));
    vlSelfRef.st[56U] = ((0xfffffff8U & vlSelfRef.st[56U]) 
                         | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__dcsr_q 
                            >> 0x0000001dU));
    vlSelfRef.st[56U] = ((7U & vlSelfRef.st[56U]) | 
                         ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__sscratch_q) 
                          << 3U));
    vlSelfRef.st[57U] = (((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__sscratch_q) 
                          >> 0x0000001dU) | ((IData)(
                                                     (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__sscratch_q 
                                                      >> 0x00000020U)) 
                                             << 3U));
    vlSelfRef.st[58U] = (((IData)((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__sscratch_q 
                                   >> 0x00000020U)) 
                          >> 0x0000001dU) | ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mscratch_q) 
                                             << 3U));
    vlSelfRef.st[59U] = (((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mscratch_q) 
                          >> 0x0000001dU) | ((IData)(
                                                     (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mscratch_q 
                                                      >> 0x00000020U)) 
                                             << 3U));
    vlSelfRef.st[60U] = (((IData)((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mscratch_q 
                                   >> 0x00000020U)) 
                          >> 0x0000001dU) | ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__stval_q) 
                                             << 3U));
    vlSelfRef.st[61U] = (((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__stval_q) 
                          >> 0x0000001dU) | ((IData)(
                                                     (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__stval_q 
                                                      >> 0x00000020U)) 
                                             << 3U));
    vlSelfRef.st[62U] = (((IData)((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__stval_q 
                                   >> 0x00000020U)) 
                          >> 0x0000001dU) | ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__scause_q) 
                                             << 3U));
    vlSelfRef.st[63U] = (((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__scause_q) 
                          >> 0x0000001dU) | ((IData)(
                                                     (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__scause_q 
                                                      >> 0x00000020U)) 
                                             << 3U));
    vlSelfRef.st[64U] = ((0xfffffff8U & vlSelfRef.st[64U]) 
                         | ((IData)((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__scause_q 
                                     >> 0x00000020U)) 
                            >> 0x0000001dU));
    vlSelfRef.st[64U] = ((7U & vlSelfRef.st[64U]) | 
                         ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__sepc_q) 
                          << 3U));
    vlSelfRef.st[65U] = (((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__sepc_q) 
                          >> 0x0000001dU) | ((IData)(
                                                     (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__sepc_q 
                                                      >> 0x00000020U)) 
                                             << 3U));
    vlSelfRef.st[66U] = (((IData)((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__sepc_q 
                                   >> 0x00000020U)) 
                          >> 0x0000001dU) | ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mtval_q) 
                                             << 3U));
    vlSelfRef.st[67U] = (((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mtval_q) 
                          >> 0x0000001dU) | ((IData)(
                                                     (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mtval_q 
                                                      >> 0x00000020U)) 
                                             << 3U));
    vlSelfRef.st[68U] = (((IData)((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mtval_q 
                                   >> 0x00000020U)) 
                          >> 0x0000001dU) | ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mcause_q) 
                                             << 3U));
    vlSelfRef.st[69U] = (((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mcause_q) 
                          >> 0x0000001dU) | ((IData)(
                                                     (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mcause_q 
                                                      >> 0x00000020U)) 
                                             << 3U));
    vlSelfRef.st[70U] = (((IData)((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mcause_q 
                                   >> 0x00000020U)) 
                          >> 0x0000001dU) | ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mepc_q) 
                                             << 3U));
    vlSelfRef.st[71U] = (((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mepc_q) 
                          >> 0x0000001dU) | ((IData)(
                                                     (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mepc_q 
                                                      >> 0x00000020U)) 
                                             << 3U));
    vlSelfRef.st[72U] = ((0xfffffff8U & vlSelfRef.st[72U]) 
                         | ((IData)((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mepc_q 
                                     >> 0x00000020U)) 
                            >> 0x0000001dU));
    vlSelfRef.st[72U] = ((7U & vlSelfRef.st[72U]) | 
                         ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mie_q) 
                          << 3U));
    vlSelfRef.st[73U] = (((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mie_q) 
                          >> 0x0000001dU) | ((IData)(
                                                     (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mie_q 
                                                      >> 0x00000020U)) 
                                             << 3U));
    vlSelfRef.st[74U] = (((IData)((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mie_q 
                                   >> 0x00000020U)) 
                          >> 0x0000001dU) | ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mip_q) 
                                             << 3U));
    vlSelfRef.st[75U] = (((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mip_q) 
                          >> 0x0000001dU) | ((IData)(
                                                     (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mip_q 
                                                      >> 0x00000020U)) 
                                             << 3U));
    vlSelfRef.st[76U] = (((IData)((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mip_q 
                                   >> 0x00000020U)) 
                          >> 0x0000001dU) | ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mideleg_q) 
                                             << 3U));
    vlSelfRef.st[77U] = (((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mideleg_q) 
                          >> 0x0000001dU) | ((IData)(
                                                     (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mideleg_q 
                                                      >> 0x00000020U)) 
                                             << 3U));
    vlSelfRef.st[78U] = (((IData)((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mideleg_q 
                                   >> 0x00000020U)) 
                          >> 0x0000001dU) | ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__medeleg_q) 
                                             << 3U));
    vlSelfRef.st[79U] = (((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__medeleg_q) 
                          >> 0x0000001dU) | ((IData)(
                                                     (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__medeleg_q 
                                                      >> 0x00000020U)) 
                                             << 3U));
    vlSelfRef.st[80U] = ((0xfffffff8U & vlSelfRef.st[80U]) 
                         | ((IData)((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__medeleg_q 
                                     >> 0x00000020U)) 
                            >> 0x0000001dU));
    vlSelfRef.st[80U] = ((7U & vlSelfRef.st[80U]) | 
                         ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__stvec_q) 
                          << 3U));
    vlSelfRef.st[81U] = (((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__stvec_q) 
                          >> 0x0000001dU) | ((IData)(
                                                     (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__stvec_q 
                                                      >> 0x00000020U)) 
                                             << 3U));
    vlSelfRef.st[82U] = (((IData)((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__stvec_q 
                                   >> 0x00000020U)) 
                          >> 0x0000001dU) | ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mtvec_q) 
                                             << 3U));
    vlSelfRef.st[83U] = (((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mtvec_q) 
                          >> 0x0000001dU) | ((IData)(
                                                     (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mtvec_q 
                                                      >> 0x00000020U)) 
                                             << 3U));
    vlSelfRef.st[84U] = (((IData)((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mtvec_q 
                                   >> 0x00000020U)) 
                          >> 0x0000001dU) | ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__satp_q) 
                                             << 3U));
    vlSelfRef.st[85U] = (((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__satp_q) 
                          >> 0x0000001dU) | ((IData)(
                                                     (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__satp_q 
                                                      >> 0x00000020U)) 
                                             << 3U));
    vlSelfRef.st[86U] = (((IData)((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__satp_q 
                                   >> 0x00000020U)) 
                          >> 0x0000001dU) | ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mstatus_q) 
                                             << 3U));
    vlSelfRef.st[87U] = (((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mstatus_q) 
                          >> 0x0000001dU) | ((IData)(
                                                     (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mstatus_q 
                                                      >> 0x00000020U)) 
                                             << 3U));
    vlSelfRef.st[88U] = ((0x00000038U & vlSelfRef.st[88U]) 
                         | (0x0000003fU & ((IData)(
                                                   (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__csr_regfile_i__DOT__mstatus_q 
                                                    >> 0x00000020U)) 
                                           >> 0x0000001dU)));
    vlSelfRef.st[88U] = ((7U & vlSelfRef.st[88U]) | 
                         (0x0000003fU & ((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_921) 
                                         << 3U)));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2774 = ((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_326) 
                                                   & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_154));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_1179 = (
                                                   ((6U 
                                                     == 
                                                     (0x0000000fU 
                                                      & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_57[12U] 
                                                         >> 0x0000000bU)))
                                                     ? 
                                                    (((QData)((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_57[11U])) 
                                                      << 0x0000002cU) 
                                                     | (((QData)((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_57[10U])) 
                                                         << 0x0000000cU) 
                                                        | ((QData)((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_57[9U])) 
                                                           >> 0x00000014U)))
                                                     : 
                                                    ((- (QData)((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_326))) 
                                                     & (QData)((IData)(
                                                                       (0x0000001fU 
                                                                        & (vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_57[7U] 
                                                                           >> 0x00000010U)))))) 
                                                   & (- (QData)((IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_154))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_607 = ((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__no_st_pending_commit) 
                                                  & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_154));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2773 = (1U 
                                                   & (- (IData)(
                                                                ((IData)(vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_1181) 
                                                                 & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_154)))));
    vlSelfRef.__VdfgRegularize_h6e95ff9d_0_2779 = (IData)(
                                                          ((0x00003000U 
                                                            == 
                                                            (0x00007800U 
                                                             & vlSymsp->TOP.__VdfgRegularize_h6e95ff9d_0_57[12U])) 
                                                           & (IData)(vlSelfRef.__VdfgRegularize_h6e95ff9d_0_154)));
}

VL_ATTR_COLD void Variane_testharness_cva6_cov_if___ctor_var_reset(Variane_testharness_cva6_cov_if* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                Variane_testharness_cva6_cov_if___ctor_var_reset\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    const uint64_t __VscopeHash = VL_MURMUR64_HASH(vlSelf->vlNamep);
    vlSelf->clk = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 16707436170211756652ull);
    vlSelf->rst_n = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 1638864771569018232ull);
    VL_SCOPED_RAND_RESET_W(1096, vlSelf->ret, __VscopeHash, 11268780503345276587ull);
    VL_SCOPED_RAND_RESET_W(2822, vlSelf->st, __VscopeHash, 5703567563794871410ull);
    vlSelf->__VdfgRegularize_h6e95ff9d_0_21 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_22 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_23 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_81 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_154 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_171 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_190 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_191 = 0;
    VL_ZERO_RESET_W(235, vlSelf->__VdfgRegularize_h6e95ff9d_0_258);
    vlSelf->__VdfgRegularize_h6e95ff9d_0_430 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_607 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_714 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_715 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_1179 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_1187 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_1188 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_1918 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2558 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2773 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2774 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2779 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2786 = 0;
}

VL_ATTR_COLD void Variane_testharness_cva6_cov_if___configure_coverage(Variane_testharness_cva6_cov_if* vlSelf, bool first) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                Variane_testharness_cva6_cov_if___configure_coverage\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    (void)first;  // Prevent unused variable warning
}
