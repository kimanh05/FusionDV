// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_trap_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_trap_cov__0(Variane_testharness_trap_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_trap_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_trap_cov__0\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    IData/*31:0*/ __Vtask_dev_note__2__d;
    __Vtask_dev_note__2__d = 0;
    VlWide<22>/*690:0*/ __Vfunc_tval_class__6__t;
    VL_ZERO_W(691, __Vfunc_tval_class__6__t);
    QData/*63:0*/ __Vfunc_tval_class__6__tv;
    __Vfunc_tval_class__6__tv = 0;
    QData/*63:0*/ __Vfunc_tval_class__6__enc;
    __Vfunc_tval_class__6__enc = 0;
    VlWide<22>/*690:0*/ __Vfunc_tval_class__7__t;
    VL_ZERO_W(691, __Vfunc_tval_class__7__t);
    QData/*63:0*/ __Vfunc_tval_class__7__tv;
    __Vfunc_tval_class__7__tv = 0;
    QData/*63:0*/ __Vfunc_tval_class__7__enc;
    __Vfunc_tval_class__7__enc = 0;
    QData/*63:0*/ __Vfunc_walk_code__10__v;
    __Vfunc_walk_code__10__v = 0;
    IData/*31:0*/ __Vfunc_walk_code__10__width;
    __Vfunc_walk_code__10__width = 0;
    IData/*31:0*/ __Vfunc_walk_code__10__unnamedblk5__DOT__k;
    __Vfunc_walk_code__10__unnamedblk5__DOT__k = 0;
    QData/*63:0*/ __Vfunc_walk_code__10__m;
    __Vfunc_walk_code__10__m = 0;
    std::string __Vtemp_2;
    // Body
    if ((8U & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_rstgen_main__DOT__i_rstgen_bypass__DOT__synch_regs_q))) {
        if (((IData)(vlSelfRef.__PVT__vec_v) & (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[17U] 
                                                  >> 3U) 
                                                 | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U] 
                                                    >> 0x00000012U)) 
                                                | (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U] 
                                                   >> 0x00000011U)))) {
            vlSelfRef.__PVT__unnamedblk1__DOT__hpc 
                = ((8U & vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[17U])
                    ? (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[16U])) 
                        << 0x00000021U) | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[15U])) 
                                            << 1U) 
                                           | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret[14U])) 
                                              >> 0x0000001fU)))
                    : (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[16U])) 
                        << 0x00000021U) | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[15U])) 
                                            << 1U) 
                                           | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[14U])) 
                                              >> 0x0000001fU))));
            if ((vlSelfRef.__PVT__unnamedblk1__DOT__hpc 
                 == vlSelfRef.__PVT__exp_pc)) {
                vlSelfRef.__PVT__unnamedblk1__DOT__tc 
                    = (((IData)(vlSelfRef.__PVT__vec_vect) 
                        & (vlSelfRef.__PVT__pt[17U] 
                           >> 0x00000010U)) ? 2U : 1U);
            } else if ((((IData)(vlSelfRef.__PVT__vec_vect) 
                         & (vlSelfRef.__PVT__pt[17U] 
                            >> 0x00000010U)) & (vlSelfRef.__PVT__unnamedblk1__DOT__hpc 
                                                == vlSelfRef.__PVT__exp_rtl))) {
                VL_SFORMAT_NX(vlSelfRef.__Vtask_dev_note__2__msg
                              ,"%s vectored irq %0d: handler pc=0x%0h, base+4*cause=0x%0h",4
                              , '#',40,((IData)(vlSelfRef.__PVT__vec_to_s)
                                         ? 0x0000007374766563ULL
                                         : 0x0000006d74766563ULL)
                              , '#',6,(0x0000003fU 
                                       & (vlSelfRef.__PVT__pt[17U] 
                                          >> 0x0000000aU))
                              , '#',64,vlSelfRef.__PVT__unnamedblk1__DOT__hpc
                              , '#',64,vlSelfRef.__PVT__exp_pc);
                __Vtask_dev_note__2__d = 1U;
                vlSelfRef.__PVT__unnamedblk1__DOT__tc = 2U;
                vlSymsp->TOP__cva6_cov_pkg.dev_cnt[(0x0000000fU 
                                                    & __Vtask_dev_note__2__d)] 
                    = ((IData)(1U) + ((0x0aU >= (0x0000000fU 
                                                 & __Vtask_dev_note__2__d))
                                       ? vlSymsp->TOP__cva6_cov_pkg.dev_cnt
                                      [(0x0000000fU 
                                        & __Vtask_dev_note__2__d)]
                                       : 0U));
                if (VL_UNLIKELY(((3U >= ((0x0aU >= 
                                          (0x0000000fU 
                                           & __Vtask_dev_note__2__d))
                                          ? vlSymsp->TOP__cva6_cov_pkg.dev_cnt
                                         [(0x0000000fU 
                                           & __Vtask_dev_note__2__d)]
                                          : 0U))))) {
                    __Vtemp_2 = Variane_testharness___024unit::__Venumtab_enum_name905
                        [(0x0000000fU & __Vtask_dev_note__2__d)];
                    VL_WRITEF_NX("[CVA6_COV][DEVIATION] %s #%0d @%0t: %s\n",5, 'T',-12
                                 , 'S',&(__Vtemp_2)
                                 , '#',32,((0x0aU >= 
                                            (0x0000000fU 
                                             & __Vtask_dev_note__2__d))
                                            ? vlSymsp->TOP__cva6_cov_pkg.dev_cnt
                                           [(0x0000000fU 
                                             & __Vtask_dev_note__2__d)]
                                            : 0U), '#',64,VL_TIME_UNITED_Q(1)
                                 , 'S',&(vlSelfRef.__Vtask_dev_note__2__msg));
                }
            } else {
                vlSelfRef.__PVT__unnamedblk1__DOT__tc = 0U;
            }
            VL_NULL_CHECK(vlSelfRef.__PVT__cg_trap_vector_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 136)->__VnoInFunc_sample(vlSymsp, vlSelfRef.__PVT__vec_to_s, 
                                                                                (1U 
                                                                                & (vlSelfRef.__PVT__pt[17U] 
                                                                                >> 0x00000010U)), (IData)(vlSelfRef.__PVT__vec_vect), 
                                                                                (0x0000003fU 
                                                                                & (vlSelfRef.__PVT__pt[17U] 
                                                                                >> 0x0000000aU)), (IData)(vlSelfRef.__PVT__unnamedblk1__DOT__tc));
            vlSelfRef.__PVT__vec_v = 0U;
        }
        if (vlSelfRef.__PVT__ctx_v) {
            vlSelfRef.__PVT__unnamedblk2__DOT__to_s 
                = (1U == (3U & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[88U] 
                                >> 4U)));
            if (vlSelfRef.__PVT__unnamedblk2__DOT__to_s) {
                vlSelfRef.__PVT__unnamedblk2__DOT__epc 
                    = (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[66U])) 
                        << 0x0000003dU) | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[65U])) 
                                            << 0x0000001dU) 
                                           | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[64U])) 
                                              >> 3U)));
                vlSelfRef.__PVT__unnamedblk2__DOT__cause 
                    = (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[64U])) 
                        << 0x0000003dU) | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[63U])) 
                                            << 0x0000001dU) 
                                           | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[62U])) 
                                              >> 3U)));
                vlSelfRef.__PVT__unnamedblk2__DOT__tval 
                    = (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[62U])) 
                        << 0x0000003dU) | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[61U])) 
                                            << 0x0000001dU) 
                                           | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[60U])) 
                                              >> 3U)));
            } else {
                vlSelfRef.__PVT__unnamedblk2__DOT__epc 
                    = (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[72U])) 
                        << 0x0000003dU) | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[71U])) 
                                            << 0x0000001dU) 
                                           | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[70U])) 
                                              >> 3U)));
                vlSelfRef.__PVT__unnamedblk2__DOT__cause 
                    = (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[70U])) 
                        << 0x0000003dU) | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[69U])) 
                                            << 0x0000001dU) 
                                           | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[68U])) 
                                              >> 3U)));
                vlSelfRef.__PVT__unnamedblk2__DOT__tval 
                    = (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[68U])) 
                        << 0x0000003dU) | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[67U])) 
                                            << 0x0000001dU) 
                                           | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[66U])) 
                                              >> 3U)));
            }
            if ((vlSelfRef.__PVT__unnamedblk2__DOT__epc 
                 == (((QData)((IData)(vlSelfRef.__PVT__pt[16U])) 
                      << 0x00000021U) | (((QData)((IData)(vlSelfRef.__PVT__pt[15U])) 
                                          << 1U) | 
                                         ((QData)((IData)(vlSelfRef.__PVT__pt[14U])) 
                                          >> 0x0000001fU))))) {
                VL_NULL_CHECK(vlSelfRef.__PVT__cg_trap_context_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 147)->__VnoInFunc_sample(vlSymsp, 
                                                                                (3U 
                                                                                & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[88U] 
                                                                                >> 4U)), 0U, 1U, 4U, 0U, 0U, 0U, 0U, 5U);
            }
            if ((vlSelfRef.__PVT__unnamedblk2__DOT__cause 
                 == (((QData)((IData)(vlSelfRef.__PVT__pt[21U])) 
                      << 0x0000002fU) | (((QData)((IData)(vlSelfRef.__PVT__pt[20U])) 
                                          << 0x0000000fU) 
                                         | ((QData)((IData)(vlSelfRef.__PVT__pt[19U])) 
                                            >> 0x00000011U))))) {
                VL_NULL_CHECK(vlSelfRef.__PVT__cg_trap_context_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 148)->__VnoInFunc_sample(vlSymsp, 
                                                                                (3U 
                                                                                & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[88U] 
                                                                                >> 4U)), 1U, 1U, 4U, 0U, 0U, 0U, 0U, 5U);
            }
            __Vfunc_tval_class__6__tv = vlSelfRef.__PVT__unnamedblk2__DOT__tval;
            __Vfunc_tval_class__6__t[0U] = vlSelfRef.__PVT__pt[0U];
            __Vfunc_tval_class__6__t[1U] = vlSelfRef.__PVT__pt[1U];
            __Vfunc_tval_class__6__t[2U] = vlSelfRef.__PVT__pt[2U];
            __Vfunc_tval_class__6__t[3U] = vlSelfRef.__PVT__pt[3U];
            __Vfunc_tval_class__6__t[4U] = vlSelfRef.__PVT__pt[4U];
            __Vfunc_tval_class__6__t[5U] = vlSelfRef.__PVT__pt[5U];
            __Vfunc_tval_class__6__t[6U] = vlSelfRef.__PVT__pt[6U];
            __Vfunc_tval_class__6__t[7U] = vlSelfRef.__PVT__pt[7U];
            __Vfunc_tval_class__6__t[8U] = vlSelfRef.__PVT__pt[8U];
            __Vfunc_tval_class__6__t[9U] = vlSelfRef.__PVT__pt[9U];
            __Vfunc_tval_class__6__t[10U] = vlSelfRef.__PVT__pt[10U];
            __Vfunc_tval_class__6__t[11U] = vlSelfRef.__PVT__pt[11U];
            __Vfunc_tval_class__6__t[12U] = vlSelfRef.__PVT__pt[12U];
            __Vfunc_tval_class__6__t[13U] = vlSelfRef.__PVT__pt[13U];
            __Vfunc_tval_class__6__t[14U] = vlSelfRef.__PVT__pt[14U];
            __Vfunc_tval_class__6__t[15U] = vlSelfRef.__PVT__pt[15U];
            __Vfunc_tval_class__6__t[16U] = vlSelfRef.__PVT__pt[16U];
            __Vfunc_tval_class__6__t[17U] = vlSelfRef.__PVT__pt[17U];
            __Vfunc_tval_class__6__t[18U] = vlSelfRef.__PVT__pt[18U];
            __Vfunc_tval_class__6__t[19U] = vlSelfRef.__PVT__pt[19U];
            __Vfunc_tval_class__6__t[20U] = vlSelfRef.__PVT__pt[20U];
            __Vfunc_tval_class__6__t[21U] = vlSelfRef.__PVT__pt[21U];
            {
                vlSelfRef.__VlemCall_0__tval_class = 0;
                __Vfunc_tval_class__6__enc = 0;
                __Vfunc_tval_class__6__enc = ((0x20000000U 
                                               & __Vfunc_tval_class__6__t[13U])
                                               ? (QData)((IData)(
                                                                 (0x0000ffffU 
                                                                  & ((__Vfunc_tval_class__6__t[14U] 
                                                                      << 1U) 
                                                                     | (__Vfunc_tval_class__6__t[13U] 
                                                                        >> 0x0000001fU)))))
                                               : (QData)((IData)(
                                                                 ((__Vfunc_tval_class__6__t[14U] 
                                                                   << 1U) 
                                                                  | (__Vfunc_tval_class__6__t[13U] 
                                                                     >> 0x0000001fU)))));
                if ((0ULL == __Vfunc_tval_class__6__tv)) {
                    vlSelfRef.__VlemCall_0__tval_class = 0U;
                    goto __Vlabel0;
                }
                if ((((~ (__Vfunc_tval_class__6__t[17U] 
                          >> 0x00000010U)) & ((((((
                                                   (((0ULL 
                                                      == 
                                                      (((QData)((IData)(__Vfunc_tval_class__6__t[21U])) 
                                                        << 0x0000002fU) 
                                                       | (((QData)((IData)(__Vfunc_tval_class__6__t[20U])) 
                                                           << 0x0000000fU) 
                                                          | ((QData)((IData)(__Vfunc_tval_class__6__t[19U])) 
                                                             >> 0x00000011U)))) 
                                                     | (1ULL 
                                                        == 
                                                        (((QData)((IData)(__Vfunc_tval_class__6__t[21U])) 
                                                          << 0x0000002fU) 
                                                         | (((QData)((IData)(__Vfunc_tval_class__6__t[20U])) 
                                                             << 0x0000000fU) 
                                                            | ((QData)((IData)(__Vfunc_tval_class__6__t[19U])) 
                                                               >> 0x00000011U))))) 
                                                    | (4ULL 
                                                       == 
                                                       (((QData)((IData)(__Vfunc_tval_class__6__t[21U])) 
                                                         << 0x0000002fU) 
                                                        | (((QData)((IData)(__Vfunc_tval_class__6__t[20U])) 
                                                            << 0x0000000fU) 
                                                           | ((QData)((IData)(__Vfunc_tval_class__6__t[19U])) 
                                                              >> 0x00000011U))))) 
                                                   | (5ULL 
                                                      == 
                                                      (((QData)((IData)(__Vfunc_tval_class__6__t[21U])) 
                                                        << 0x0000002fU) 
                                                       | (((QData)((IData)(__Vfunc_tval_class__6__t[20U])) 
                                                           << 0x0000000fU) 
                                                          | ((QData)((IData)(__Vfunc_tval_class__6__t[19U])) 
                                                             >> 0x00000011U))))) 
                                                  | (6ULL 
                                                     == 
                                                     (((QData)((IData)(__Vfunc_tval_class__6__t[21U])) 
                                                       << 0x0000002fU) 
                                                      | (((QData)((IData)(__Vfunc_tval_class__6__t[20U])) 
                                                          << 0x0000000fU) 
                                                         | ((QData)((IData)(__Vfunc_tval_class__6__t[19U])) 
                                                            >> 0x00000011U))))) 
                                                 | (7ULL 
                                                    == 
                                                    (((QData)((IData)(__Vfunc_tval_class__6__t[21U])) 
                                                      << 0x0000002fU) 
                                                     | (((QData)((IData)(__Vfunc_tval_class__6__t[20U])) 
                                                         << 0x0000000fU) 
                                                        | ((QData)((IData)(__Vfunc_tval_class__6__t[19U])) 
                                                           >> 0x00000011U))))) 
                                                | (0x000000000000000cULL 
                                                   == 
                                                   (((QData)((IData)(__Vfunc_tval_class__6__t[21U])) 
                                                     << 0x0000002fU) 
                                                    | (((QData)((IData)(__Vfunc_tval_class__6__t[20U])) 
                                                        << 0x0000000fU) 
                                                       | ((QData)((IData)(__Vfunc_tval_class__6__t[19U])) 
                                                          >> 0x00000011U))))) 
                                               | (0x000000000000000dULL 
                                                  == 
                                                  (((QData)((IData)(__Vfunc_tval_class__6__t[21U])) 
                                                    << 0x0000002fU) 
                                                   | (((QData)((IData)(__Vfunc_tval_class__6__t[20U])) 
                                                       << 0x0000000fU) 
                                                      | ((QData)((IData)(__Vfunc_tval_class__6__t[19U])) 
                                                         >> 0x00000011U))))) 
                                              | (0x000000000000000fULL 
                                                 == 
                                                 (((QData)((IData)(__Vfunc_tval_class__6__t[21U])) 
                                                   << 0x0000002fU) 
                                                  | (((QData)((IData)(__Vfunc_tval_class__6__t[20U])) 
                                                      << 0x0000000fU) 
                                                     | ((QData)((IData)(__Vfunc_tval_class__6__t[19U])) 
                                                        >> 0x00000011U)))))) 
                     & (__Vfunc_tval_class__6__tv == 
                        (((QData)((IData)(__Vfunc_tval_class__6__t[19U])) 
                          << 0x0000002fU) | (((QData)((IData)(__Vfunc_tval_class__6__t[18U])) 
                                              << 0x0000000fU) 
                                             | ((QData)((IData)(__Vfunc_tval_class__6__t[17U])) 
                                                >> 0x00000011U)))))) {
                    vlSelfRef.__VlemCall_0__tval_class = 3U;
                    goto __Vlabel0;
                }
                if (((__Vfunc_tval_class__6__t[13U] 
                      >> 0x0000001eU) & (__Vfunc_tval_class__6__tv 
                                         == __Vfunc_tval_class__6__enc))) {
                    vlSelfRef.__VlemCall_0__tval_class = 2U;
                    goto __Vlabel0;
                }
                if ((__Vfunc_tval_class__6__tv == (
                                                   ((QData)((IData)(__Vfunc_tval_class__6__t[16U])) 
                                                    << 0x00000021U) 
                                                   | (((QData)((IData)(__Vfunc_tval_class__6__t[15U])) 
                                                       << 1U) 
                                                      | ((QData)((IData)(__Vfunc_tval_class__6__t[14U])) 
                                                         >> 0x0000001fU))))) {
                    vlSelfRef.__VlemCall_0__tval_class = 1U;
                    goto __Vlabel0;
                }
                vlSelfRef.__VlemCall_0__tval_class = 4U;
                __Vlabel0: ;
            }
            if ((4U != (IData)(vlSelfRef.__VlemCall_0__tval_class))) {
                __Vfunc_tval_class__7__tv = vlSelfRef.__PVT__unnamedblk2__DOT__tval;
                __Vfunc_tval_class__7__t[0U] = vlSelfRef.__PVT__pt[0U];
                __Vfunc_tval_class__7__t[1U] = vlSelfRef.__PVT__pt[1U];
                __Vfunc_tval_class__7__t[2U] = vlSelfRef.__PVT__pt[2U];
                __Vfunc_tval_class__7__t[3U] = vlSelfRef.__PVT__pt[3U];
                __Vfunc_tval_class__7__t[4U] = vlSelfRef.__PVT__pt[4U];
                __Vfunc_tval_class__7__t[5U] = vlSelfRef.__PVT__pt[5U];
                __Vfunc_tval_class__7__t[6U] = vlSelfRef.__PVT__pt[6U];
                __Vfunc_tval_class__7__t[7U] = vlSelfRef.__PVT__pt[7U];
                __Vfunc_tval_class__7__t[8U] = vlSelfRef.__PVT__pt[8U];
                __Vfunc_tval_class__7__t[9U] = vlSelfRef.__PVT__pt[9U];
                __Vfunc_tval_class__7__t[10U] = vlSelfRef.__PVT__pt[10U];
                __Vfunc_tval_class__7__t[11U] = vlSelfRef.__PVT__pt[11U];
                __Vfunc_tval_class__7__t[12U] = vlSelfRef.__PVT__pt[12U];
                __Vfunc_tval_class__7__t[13U] = vlSelfRef.__PVT__pt[13U];
                __Vfunc_tval_class__7__t[14U] = vlSelfRef.__PVT__pt[14U];
                __Vfunc_tval_class__7__t[15U] = vlSelfRef.__PVT__pt[15U];
                __Vfunc_tval_class__7__t[16U] = vlSelfRef.__PVT__pt[16U];
                __Vfunc_tval_class__7__t[17U] = vlSelfRef.__PVT__pt[17U];
                __Vfunc_tval_class__7__t[18U] = vlSelfRef.__PVT__pt[18U];
                __Vfunc_tval_class__7__t[19U] = vlSelfRef.__PVT__pt[19U];
                __Vfunc_tval_class__7__t[20U] = vlSelfRef.__PVT__pt[20U];
                __Vfunc_tval_class__7__t[21U] = vlSelfRef.__PVT__pt[21U];
                {
                    vlSelfRef.__VlemCall_1__tval_class = 0;
                    __Vfunc_tval_class__7__enc = 0;
                    __Vfunc_tval_class__7__enc = ((0x20000000U 
                                                   & __Vfunc_tval_class__7__t[13U])
                                                   ? (QData)((IData)(
                                                                     (0x0000ffffU 
                                                                      & ((__Vfunc_tval_class__7__t[14U] 
                                                                          << 1U) 
                                                                         | (__Vfunc_tval_class__7__t[13U] 
                                                                            >> 0x0000001fU)))))
                                                   : (QData)((IData)(
                                                                     ((__Vfunc_tval_class__7__t[14U] 
                                                                       << 1U) 
                                                                      | (__Vfunc_tval_class__7__t[13U] 
                                                                         >> 0x0000001fU)))));
                    if ((0ULL == __Vfunc_tval_class__7__tv)) {
                        vlSelfRef.__VlemCall_1__tval_class = 0U;
                        goto __Vlabel1;
                    }
                    if ((((~ (__Vfunc_tval_class__7__t[17U] 
                              >> 0x00000010U)) & ((
                                                   (((((((0ULL 
                                                          == 
                                                          (((QData)((IData)(__Vfunc_tval_class__7__t[21U])) 
                                                            << 0x0000002fU) 
                                                           | (((QData)((IData)(__Vfunc_tval_class__7__t[20U])) 
                                                               << 0x0000000fU) 
                                                              | ((QData)((IData)(__Vfunc_tval_class__7__t[19U])) 
                                                                 >> 0x00000011U)))) 
                                                         | (1ULL 
                                                            == 
                                                            (((QData)((IData)(__Vfunc_tval_class__7__t[21U])) 
                                                              << 0x0000002fU) 
                                                             | (((QData)((IData)(__Vfunc_tval_class__7__t[20U])) 
                                                                 << 0x0000000fU) 
                                                                | ((QData)((IData)(__Vfunc_tval_class__7__t[19U])) 
                                                                   >> 0x00000011U))))) 
                                                        | (4ULL 
                                                           == 
                                                           (((QData)((IData)(__Vfunc_tval_class__7__t[21U])) 
                                                             << 0x0000002fU) 
                                                            | (((QData)((IData)(__Vfunc_tval_class__7__t[20U])) 
                                                                << 0x0000000fU) 
                                                               | ((QData)((IData)(__Vfunc_tval_class__7__t[19U])) 
                                                                  >> 0x00000011U))))) 
                                                       | (5ULL 
                                                          == 
                                                          (((QData)((IData)(__Vfunc_tval_class__7__t[21U])) 
                                                            << 0x0000002fU) 
                                                           | (((QData)((IData)(__Vfunc_tval_class__7__t[20U])) 
                                                               << 0x0000000fU) 
                                                              | ((QData)((IData)(__Vfunc_tval_class__7__t[19U])) 
                                                                 >> 0x00000011U))))) 
                                                      | (6ULL 
                                                         == 
                                                         (((QData)((IData)(__Vfunc_tval_class__7__t[21U])) 
                                                           << 0x0000002fU) 
                                                          | (((QData)((IData)(__Vfunc_tval_class__7__t[20U])) 
                                                              << 0x0000000fU) 
                                                             | ((QData)((IData)(__Vfunc_tval_class__7__t[19U])) 
                                                                >> 0x00000011U))))) 
                                                     | (7ULL 
                                                        == 
                                                        (((QData)((IData)(__Vfunc_tval_class__7__t[21U])) 
                                                          << 0x0000002fU) 
                                                         | (((QData)((IData)(__Vfunc_tval_class__7__t[20U])) 
                                                             << 0x0000000fU) 
                                                            | ((QData)((IData)(__Vfunc_tval_class__7__t[19U])) 
                                                               >> 0x00000011U))))) 
                                                    | (0x000000000000000cULL 
                                                       == 
                                                       (((QData)((IData)(__Vfunc_tval_class__7__t[21U])) 
                                                         << 0x0000002fU) 
                                                        | (((QData)((IData)(__Vfunc_tval_class__7__t[20U])) 
                                                            << 0x0000000fU) 
                                                           | ((QData)((IData)(__Vfunc_tval_class__7__t[19U])) 
                                                              >> 0x00000011U))))) 
                                                   | (0x000000000000000dULL 
                                                      == 
                                                      (((QData)((IData)(__Vfunc_tval_class__7__t[21U])) 
                                                        << 0x0000002fU) 
                                                       | (((QData)((IData)(__Vfunc_tval_class__7__t[20U])) 
                                                           << 0x0000000fU) 
                                                          | ((QData)((IData)(__Vfunc_tval_class__7__t[19U])) 
                                                             >> 0x00000011U))))) 
                                                  | (0x000000000000000fULL 
                                                     == 
                                                     (((QData)((IData)(__Vfunc_tval_class__7__t[21U])) 
                                                       << 0x0000002fU) 
                                                      | (((QData)((IData)(__Vfunc_tval_class__7__t[20U])) 
                                                          << 0x0000000fU) 
                                                         | ((QData)((IData)(__Vfunc_tval_class__7__t[19U])) 
                                                            >> 0x00000011U)))))) 
                         & (__Vfunc_tval_class__7__tv 
                            == (((QData)((IData)(__Vfunc_tval_class__7__t[19U])) 
                                 << 0x0000002fU) | 
                                (((QData)((IData)(__Vfunc_tval_class__7__t[18U])) 
                                  << 0x0000000fU) | 
                                 ((QData)((IData)(__Vfunc_tval_class__7__t[17U])) 
                                  >> 0x00000011U)))))) {
                        vlSelfRef.__VlemCall_1__tval_class = 3U;
                        goto __Vlabel1;
                    }
                    if (((__Vfunc_tval_class__7__t[13U] 
                          >> 0x0000001eU) & (__Vfunc_tval_class__7__tv 
                                             == __Vfunc_tval_class__7__enc))) {
                        vlSelfRef.__VlemCall_1__tval_class = 2U;
                        goto __Vlabel1;
                    }
                    if ((__Vfunc_tval_class__7__tv 
                         == (((QData)((IData)(__Vfunc_tval_class__7__t[16U])) 
                              << 0x00000021U) | (((QData)((IData)(__Vfunc_tval_class__7__t[15U])) 
                                                  << 1U) 
                                                 | ((QData)((IData)(__Vfunc_tval_class__7__t[14U])) 
                                                    >> 0x0000001fU))))) {
                        vlSelfRef.__VlemCall_1__tval_class = 1U;
                        goto __Vlabel1;
                    }
                    vlSelfRef.__VlemCall_1__tval_class = 4U;
                    __Vlabel1: ;
                }
                VL_NULL_CHECK(vlSelfRef.__PVT__cg_trap_context_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 150)->__VnoInFunc_sample(vlSymsp, 
                                                                                (3U 
                                                                                & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[88U] 
                                                                                >> 4U)), 2U, 1U, (IData)(vlSelfRef.__VlemCall_1__tval_class), 1U, 0U, 0U, 0U, 5U);
            }
            vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__ds = 5U;
            if ((0U == (3U & (vlSelfRef.__PVT__pt[17U] 
                              >> 8U)))) {
                vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__ds 
                    = ((0x00010000U & vlSelfRef.__PVT__pt[17U])
                        ? ((IData)(vlSelfRef.__PVT__unnamedblk2__DOT__to_s)
                            ? 3U : 2U) : ((IData)(vlSelfRef.__PVT__unnamedblk2__DOT__to_s)
                                           ? 1U : 0U));
            }
            if ((IData)((((0x00000100U == (0x00010300U 
                                           & vlSelfRef.__PVT__pt[17U])) 
                          & (0x30U == (0x30U & vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[88U]))) 
                         & (9ULL == (((QData)((IData)(vlSelfRef.__PVT__pt[21U])) 
                                      << 0x0000002fU) 
                                     | (((QData)((IData)(vlSelfRef.__PVT__pt[20U])) 
                                         << 0x0000000fU) 
                                        | ((QData)((IData)(vlSelfRef.__PVT__pt[19U])) 
                                           >> 0x00000011U))))))) {
                vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__ds = 4U;
            }
            if ((5U != (IData)(vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__ds))) {
                VL_NULL_CHECK(vlSelfRef.__PVT__cg_trap_context_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 161)->__VnoInFunc_sample(vlSymsp, 
                                                                                (3U 
                                                                                & (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[88U] 
                                                                                >> 4U)), 0U, 0U, 4U, 0U, 0U, 0U, 0U, (IData)(vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__ds));
            }
            vlSelfRef.__PVT__ctx_v = 0U;
        }
        if (((((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[9U] 
                >> 5U) & (~ (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[8U] 
                             >> 3U))) & (0U != (3U 
                                                & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[8U] 
                                                   >> 4U)))) 
             & ((0x0340U == (0x00000fffU & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[8U] 
                                            >> 0x00000010U))) 
                | (0x0140U == (0x00000fffU & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[8U] 
                                              >> 0x00000010U)))))) {
            __Vfunc_walk_code__10__width = 0x00000040U;
            __Vfunc_walk_code__10__v = (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[4U])) 
                                         << 0x0000003dU) 
                                        | (((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[3U])) 
                                            << 0x0000001dU) 
                                           | ((QData)((IData)(vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[2U])) 
                                              >> 3U)));
            {
                vlSelfRef.__VlemCall_2__walk_code = 0U;
                __Vfunc_walk_code__10__m = 0;
                __Vfunc_walk_code__10__m = ((0x00000040U 
                                             <= __Vfunc_walk_code__10__width)
                                             ? 0xffffffffffffffffULL
                                             : (VL_SHIFTL_QQI(64,64,32, 1ULL, __Vfunc_walk_code__10__width) 
                                                - 1ULL));
                __Vfunc_walk_code__10__v = (__Vfunc_walk_code__10__v 
                                            & __Vfunc_walk_code__10__m);
                if ((0ULL == __Vfunc_walk_code__10__v)) {
                    vlSelfRef.__VlemCall_2__walk_code = 0U;
                    goto __Vlabel2;
                }
                if ((__Vfunc_walk_code__10__v == __Vfunc_walk_code__10__m)) {
                    vlSelfRef.__VlemCall_2__walk_code = 1U;
                    goto __Vlabel2;
                }
                if (VL_ONEHOT_Q(__Vfunc_walk_code__10__v)) {
                    __Vfunc_walk_code__10__unnamedblk5__DOT__k = 0U;
                    __Vfunc_walk_code__10__unnamedblk5__DOT__k = 0U;
                    while ((__Vfunc_walk_code__10__unnamedblk5__DOT__k 
                            < __Vfunc_walk_code__10__width)) {
                        if ((1U & (IData)((__Vfunc_walk_code__10__v 
                                           >> (0x0000003fU 
                                               & __Vfunc_walk_code__10__unnamedblk5__DOT__k))))) {
                            vlSelfRef.__VlemCall_2__walk_code 
                                = ((IData)(2U) + __Vfunc_walk_code__10__unnamedblk5__DOT__k);
                            goto __Vlabel2;
                        }
                        __Vfunc_walk_code__10__unnamedblk5__DOT__k 
                            = ((IData)(1U) + __Vfunc_walk_code__10__unnamedblk5__DOT__k);
                    }
                }
                vlSelfRef.__VlemCall_2__walk_code = 0xffffffffU;
                __Vlabel2: ;
            }
            VL_NULL_CHECK(vlSelfRef.__PVT__cg_trap_context_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/trap_cov.sv", 168)->__VnoInFunc_sample(vlSymsp, 3U, 0U, 0U, 4U, 0U, vlSelfRef.__VlemCall_2__walk_code, 
                                                                                (0x0140U 
                                                                                == 
                                                                                (0x00000fffU 
                                                                                & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[8U] 
                                                                                >> 0x00000010U))), 1U, 5U);
        }
        if ((IData)(((0U == (0x00000030U & vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U])) 
                     & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U] 
                        >> 0x00000012U)))) {
            vlSelfRef.__PVT__pt[0U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[0U];
            vlSelfRef.__PVT__pt[1U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[1U];
            vlSelfRef.__PVT__pt[2U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[2U];
            vlSelfRef.__PVT__pt[3U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[3U];
            vlSelfRef.__PVT__pt[4U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[4U];
            vlSelfRef.__PVT__pt[5U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[5U];
            vlSelfRef.__PVT__pt[6U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[6U];
            vlSelfRef.__PVT__pt[7U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[7U];
            vlSelfRef.__PVT__pt[8U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[8U];
            vlSelfRef.__PVT__pt[9U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[9U];
            vlSelfRef.__PVT__pt[10U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[10U];
            vlSelfRef.__PVT__pt[11U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[11U];
            vlSelfRef.__PVT__pt[12U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[12U];
            vlSelfRef.__PVT__pt[13U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[13U];
            vlSelfRef.__PVT__pt[14U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[14U];
            vlSelfRef.__PVT__pt[15U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[15U];
            vlSelfRef.__PVT__pt[16U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[16U];
            vlSelfRef.__PVT__pt[17U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U];
            vlSelfRef.__PVT__pt[18U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[18U];
            vlSelfRef.__PVT__pt[19U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[19U];
            vlSelfRef.__PVT__pt[20U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[20U];
            vlSelfRef.__PVT__pt[21U] = vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U];
            vlSelfRef.__PVT__vec_to_s = (1U == (3U 
                                                & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U] 
                                                   >> 6U)));
            vlSelfRef.__PVT__unnamedblk4__DOT__tvec 
                = ((IData)(vlSelfRef.__PVT__vec_to_s)
                    ? (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[82U])) 
                        << 0x0000003dU) | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[81U])) 
                                            << 0x0000001dU) 
                                           | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[80U])) 
                                              >> 3U)))
                    : (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[84U])) 
                        << 0x0000003dU) | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[83U])) 
                                            << 0x0000001dU) 
                                           | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[82U])) 
                                              >> 3U))));
            vlSelfRef.__PVT__vec_vect = (1U & (IData)(vlSelfRef.__PVT__unnamedblk4__DOT__tvec));
            vlSelfRef.__PVT__exp_pc = (0xfffffffffffffffcULL 
                                       & vlSelfRef.__PVT__unnamedblk4__DOT__tvec);
            vlSelfRef.__PVT__exp_rtl = vlSelfRef.__PVT__exp_pc;
            if (((IData)(vlSelfRef.__PVT__vec_vect) 
                 & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U] 
                    >> 0x00000010U))) {
                vlSelfRef.__PVT__exp_pc = (vlSelfRef.__PVT__exp_pc 
                                           + (QData)((IData)(
                                                             (0x000000fcU 
                                                              & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U] 
                                                                 >> 8U)))));
                vlSelfRef.__PVT__exp_rtl = ((0xffffffffffffff00ULL 
                                             & vlSelfRef.__PVT__unnamedblk4__DOT__tvec) 
                                            | (QData)((IData)(
                                                              (0x000000fcU 
                                                               & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U] 
                                                                  >> 8U)))));
            }
            vlSelfRef.__PVT__ctx_v = 1U;
            vlSelfRef.__PVT__vec_v = 1U;
        }
    } else {
        vlSelfRef.__PVT__ctx_v = 0U;
        vlSelfRef.__PVT__vec_v = 0U;
    }
}
