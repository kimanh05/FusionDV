// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_interrupt_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_interrupt_cov__0(Variane_testharness_interrupt_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_interrupt_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_interrupt_cov__0\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    IData/*31:0*/ __Vincrement1;
    __Vincrement1 = 0;
    CData/*2:0*/ __Vfunc_classify__1__Vfuncout;
    __Vfunc_classify__1__Vfuncout = 0;
    IData/*31:0*/ __Vfunc_classify__1__k;
    __Vfunc_classify__1__k = 0;
    QData/*63:0*/ __Vfunc_classify__1____VlefCall_0__pend_vec;
    __Vfunc_classify__1____VlefCall_0__pend_vec = 0;
    CData/*5:0*/ __Vfunc_classify__1__c;
    __Vfunc_classify__1__c = 0;
    CData/*0:0*/ __Vfunc_classify__1__p;
    __Vfunc_classify__1__p = 0;
    CData/*0:0*/ __Vfunc_classify__1__e;
    __Vfunc_classify__1__e = 0;
    CData/*0:0*/ __Vfunc_classify__1__d;
    __Vfunc_classify__1__d = 0;
    CData/*0:0*/ __Vfunc_classify__1__g;
    __Vfunc_classify__1__g = 0;
    CData/*1:0*/ __Vfunc_classify__1__pr;
    __Vfunc_classify__1__pr = 0;
    QData/*63:0*/ __Vfunc_pend_vec__2__Vfuncout;
    __Vfunc_pend_vec__2__Vfuncout = 0;
    CData/*2:0*/ __Vtask_s__3__msip;
    __Vtask_s__3__msip = 0;
    CData/*2:0*/ __Vtask_s__3__mtip;
    __Vtask_s__3__mtip = 0;
    CData/*1:0*/ __Vtask_s__3__ext;
    __Vtask_s__3__ext = 0;
    IData/*31:0*/ __Vtask_s__3__src;
    __Vtask_s__3__src = 0;
    CData/*2:0*/ __Vtask_s__3__gd;
    __Vtask_s__3__gd = 0;
    CData/*5:0*/ __Vtask_s__3__pset;
    __Vtask_s__3__pset = 0;
    CData/*0:0*/ __Vtask_s__3__pset_v;
    __Vtask_s__3__pset_v = 0;
    CData/*5:0*/ __Vtask_s__3__sel;
    __Vtask_s__3__sel = 0;
    CData/*2:0*/ __Vtask_s__5__msip;
    __Vtask_s__5__msip = 0;
    CData/*2:0*/ __Vtask_s__5__mtip;
    __Vtask_s__5__mtip = 0;
    CData/*1:0*/ __Vtask_s__5__ext;
    __Vtask_s__5__ext = 0;
    IData/*31:0*/ __Vtask_s__5__src;
    __Vtask_s__5__src = 0;
    CData/*2:0*/ __Vtask_s__5__gd;
    __Vtask_s__5__gd = 0;
    CData/*5:0*/ __Vtask_s__5__pset;
    __Vtask_s__5__pset = 0;
    CData/*0:0*/ __Vtask_s__5__pset_v;
    __Vtask_s__5__pset_v = 0;
    CData/*5:0*/ __Vtask_s__5__sel;
    __Vtask_s__5__sel = 0;
    CData/*2:0*/ __Vtask_s__7__msip;
    __Vtask_s__7__msip = 0;
    CData/*2:0*/ __Vtask_s__7__mtip;
    __Vtask_s__7__mtip = 0;
    CData/*1:0*/ __Vtask_s__7__ext;
    __Vtask_s__7__ext = 0;
    IData/*31:0*/ __Vtask_s__7__src;
    __Vtask_s__7__src = 0;
    CData/*2:0*/ __Vtask_s__7__gd;
    __Vtask_s__7__gd = 0;
    CData/*5:0*/ __Vtask_s__7__pset;
    __Vtask_s__7__pset = 0;
    CData/*0:0*/ __Vtask_s__7__pset_v;
    __Vtask_s__7__pset_v = 0;
    CData/*5:0*/ __Vtask_s__7__sel;
    __Vtask_s__7__sel = 0;
    CData/*2:0*/ __Vtask_s__9__msip;
    __Vtask_s__9__msip = 0;
    CData/*2:0*/ __Vtask_s__9__mtip;
    __Vtask_s__9__mtip = 0;
    CData/*1:0*/ __Vtask_s__9__ext;
    __Vtask_s__9__ext = 0;
    IData/*31:0*/ __Vtask_s__9__src;
    __Vtask_s__9__src = 0;
    CData/*2:0*/ __Vtask_s__9__gd;
    __Vtask_s__9__gd = 0;
    CData/*5:0*/ __Vtask_s__9__pset;
    __Vtask_s__9__pset = 0;
    CData/*0:0*/ __Vtask_s__9__pset_v;
    __Vtask_s__9__pset_v = 0;
    CData/*5:0*/ __Vtask_s__9__sel;
    __Vtask_s__9__sel = 0;
    CData/*2:0*/ __Vtask_s__12__msip;
    __Vtask_s__12__msip = 0;
    CData/*2:0*/ __Vtask_s__12__mtip;
    __Vtask_s__12__mtip = 0;
    CData/*1:0*/ __Vtask_s__12__ext;
    __Vtask_s__12__ext = 0;
    IData/*31:0*/ __Vtask_s__12__src;
    __Vtask_s__12__src = 0;
    CData/*2:0*/ __Vtask_s__12__gd;
    __Vtask_s__12__gd = 0;
    CData/*5:0*/ __Vtask_s__12__pset;
    __Vtask_s__12__pset = 0;
    CData/*0:0*/ __Vtask_s__12__pset_v;
    __Vtask_s__12__pset_v = 0;
    CData/*5:0*/ __Vtask_s__12__sel;
    __Vtask_s__12__sel = 0;
    CData/*2:0*/ __Vtask_s__14__msip;
    __Vtask_s__14__msip = 0;
    CData/*2:0*/ __Vtask_s__14__mtip;
    __Vtask_s__14__mtip = 0;
    CData/*1:0*/ __Vtask_s__14__ext;
    __Vtask_s__14__ext = 0;
    IData/*31:0*/ __Vtask_s__14__src;
    __Vtask_s__14__src = 0;
    CData/*2:0*/ __Vtask_s__14__gd;
    __Vtask_s__14__gd = 0;
    CData/*5:0*/ __Vtask_s__14__pset;
    __Vtask_s__14__pset = 0;
    CData/*0:0*/ __Vtask_s__14__pset_v;
    __Vtask_s__14__pset_v = 0;
    CData/*5:0*/ __Vtask_s__14__sel;
    __Vtask_s__14__sel = 0;
    IData/*31:0*/ __Vtask_s__16__src;
    __Vtask_s__16__src = 0;
    CData/*2:0*/ __Vtask_s__16__gd;
    __Vtask_s__16__gd = 0;
    CData/*2:0*/ __Vtask_s__18__msip;
    __Vtask_s__18__msip = 0;
    CData/*2:0*/ __Vtask_s__18__mtip;
    __Vtask_s__18__mtip = 0;
    CData/*1:0*/ __Vtask_s__18__ext;
    __Vtask_s__18__ext = 0;
    IData/*31:0*/ __Vtask_s__18__src;
    __Vtask_s__18__src = 0;
    CData/*2:0*/ __Vtask_s__18__gd;
    __Vtask_s__18__gd = 0;
    CData/*5:0*/ __Vtask_s__18__pset;
    __Vtask_s__18__pset = 0;
    CData/*0:0*/ __Vtask_s__18__pset_v;
    __Vtask_s__18__pset_v = 0;
    CData/*5:0*/ __Vtask_s__18__sel;
    __Vtask_s__18__sel = 0;
    CData/*2:0*/ __Vtask_s__20__msip;
    __Vtask_s__20__msip = 0;
    CData/*2:0*/ __Vtask_s__20__mtip;
    __Vtask_s__20__mtip = 0;
    CData/*1:0*/ __Vtask_s__20__ext;
    __Vtask_s__20__ext = 0;
    IData/*31:0*/ __Vtask_s__20__src;
    __Vtask_s__20__src = 0;
    CData/*2:0*/ __Vtask_s__20__gd;
    __Vtask_s__20__gd = 0;
    CData/*5:0*/ __Vtask_s__20__pset;
    __Vtask_s__20__pset = 0;
    CData/*0:0*/ __Vtask_s__20__pset_v;
    __Vtask_s__20__pset_v = 0;
    CData/*5:0*/ __Vtask_s__20__sel;
    __Vtask_s__20__sel = 0;
    CData/*2:0*/ __Vtask_s__22__msip;
    __Vtask_s__22__msip = 0;
    CData/*2:0*/ __Vtask_s__22__mtip;
    __Vtask_s__22__mtip = 0;
    CData/*1:0*/ __Vtask_s__22__ext;
    __Vtask_s__22__ext = 0;
    IData/*31:0*/ __Vtask_s__22__src;
    __Vtask_s__22__src = 0;
    CData/*2:0*/ __Vtask_s__22__gd;
    __Vtask_s__22__gd = 0;
    CData/*5:0*/ __Vtask_s__22__pset;
    __Vtask_s__22__pset = 0;
    CData/*0:0*/ __Vtask_s__22__pset_v;
    __Vtask_s__22__pset_v = 0;
    CData/*5:0*/ __Vtask_s__22__sel;
    __Vtask_s__22__sel = 0;
    CData/*2:0*/ __Vtask_s__24__msip;
    __Vtask_s__24__msip = 0;
    CData/*2:0*/ __Vtask_s__24__mtip;
    __Vtask_s__24__mtip = 0;
    CData/*1:0*/ __Vtask_s__24__ext;
    __Vtask_s__24__ext = 0;
    IData/*31:0*/ __Vtask_s__24__src;
    __Vtask_s__24__src = 0;
    CData/*2:0*/ __Vtask_s__24__gd;
    __Vtask_s__24__gd = 0;
    CData/*5:0*/ __Vtask_s__24__pset;
    __Vtask_s__24__pset = 0;
    CData/*0:0*/ __Vtask_s__24__pset_v;
    __Vtask_s__24__pset_v = 0;
    CData/*5:0*/ __Vtask_s__24__sel;
    __Vtask_s__24__sel = 0;
    CData/*5:0*/ __Vfunc_expected_winner__27__ps;
    __Vfunc_expected_winner__27__ps = 0;
    CData/*2:0*/ __Vtask_s__28__msip;
    __Vtask_s__28__msip = 0;
    CData/*2:0*/ __Vtask_s__28__mtip;
    __Vtask_s__28__mtip = 0;
    CData/*1:0*/ __Vtask_s__28__ext;
    __Vtask_s__28__ext = 0;
    IData/*31:0*/ __Vtask_s__28__src;
    __Vtask_s__28__src = 0;
    CData/*2:0*/ __Vtask_s__28__gd;
    __Vtask_s__28__gd = 0;
    CData/*5:0*/ __Vtask_s__28__pset;
    __Vtask_s__28__pset = 0;
    CData/*0:0*/ __Vtask_s__28__pset_v;
    __Vtask_s__28__pset_v = 0;
    CData/*5:0*/ __Vtask_s__28__sel;
    __Vtask_s__28__sel = 0;
    CData/*2:0*/ __Vtask_s__31__msip;
    __Vtask_s__31__msip = 0;
    CData/*2:0*/ __Vtask_s__31__mtip;
    __Vtask_s__31__mtip = 0;
    CData/*1:0*/ __Vtask_s__31__ext;
    __Vtask_s__31__ext = 0;
    IData/*31:0*/ __Vtask_s__31__src;
    __Vtask_s__31__src = 0;
    CData/*2:0*/ __Vtask_s__31__gd;
    __Vtask_s__31__gd = 0;
    CData/*5:0*/ __Vtask_s__31__pset;
    __Vtask_s__31__pset = 0;
    CData/*0:0*/ __Vtask_s__31__pset_v;
    __Vtask_s__31__pset_v = 0;
    CData/*5:0*/ __Vtask_s__31__sel;
    __Vtask_s__31__sel = 0;
    // Body
    if ((8U & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_rstgen_main__DOT__i_rstgen_bypass__DOT__synch_regs_q))) {
        if ((1U & (~ (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[88U] 
                      >> 3U)))) {
            vlSelfRef.__PVT__unnamedblk2__DOT__trap_irq 
                = ((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U] 
                    >> 0x00000010U) & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[21U] 
                                       >> 0x00000012U));
            vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k = 0U;
            while (VL_GTS_III(32, 6U, vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k)) {
                __Vfunc_classify__1__k = vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k;
                {
                    __Vfunc_classify__1__Vfuncout = 0;
                    __Vfunc_classify__1__c = 0;
                    __Vfunc_classify__1__p = 0U;
                    __Vfunc_classify__1__e = 0U;
                    __Vfunc_classify__1__d = 0U;
                    __Vfunc_classify__1__g = 0U;
                    __Vfunc_classify__1__pr = 0;
                    __Vfunc_classify__1__c = ((5U >= 
                                               (7U 
                                                & __Vfunc_classify__1__k))
                                               ? vlSelfRef.__PVT__SRC_CODE
                                              [(7U 
                                                & __Vfunc_classify__1__k)]
                                               : 0U);
                    __Vfunc_pend_vec__2__Vfuncout = 0;
                    __Vfunc_pend_vec__2__Vfuncout = 
                        ((((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[76U])) 
                           << 0x0000003dU) | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[75U])) 
                                               << 0x0000001dU) 
                                              | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[74U])) 
                                                 >> 3U))) 
                         | ((QData)((IData)((1U & ((IData)(vlSymsp->TOP.ariane_testharness__DOT__irqs) 
                                                   >> 1U)))) 
                            << 9U));
                    __Vfunc_classify__1____VlefCall_0__pend_vec 
                        = __Vfunc_pend_vec__2__Vfuncout;
                    __Vfunc_classify__1__p = (1U & (IData)(
                                                           (__Vfunc_classify__1____VlefCall_0__pend_vec 
                                                            >> (IData)(__Vfunc_classify__1__c))));
                    __Vfunc_classify__1__e = (1U & 
                                              (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                                               [(((IData)(0x00000903U) 
                                                  + (IData)(__Vfunc_classify__1__c)) 
                                                 >> 5U)] 
                                               >> (0x0000001fU 
                                                   & ((IData)(0x00000903U) 
                                                      + (IData)(__Vfunc_classify__1__c)))));
                    __Vfunc_classify__1__d = (1U & 
                                              (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                                               [(((IData)(0x00000983U) 
                                                  + (IData)(__Vfunc_classify__1__c)) 
                                                 >> 5U)] 
                                               >> (0x0000001fU 
                                                   & ((IData)(0x00000983U) 
                                                      + (IData)(__Vfunc_classify__1__c)))));
                    __Vfunc_classify__1__pr = (3U & 
                                               (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[88U] 
                                                >> 4U));
                    __Vfunc_classify__1__g = (1U & 
                                              (((IData)(__Vfunc_classify__1__d) 
                                                & (3U 
                                                   != (IData)(__Vfunc_classify__1__pr)))
                                                ? (
                                                   (0U 
                                                    == (IData)(__Vfunc_classify__1__pr)) 
                                                   | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                                      >> 4U))
                                                : (
                                                   (~ (IData)(__Vfunc_classify__1__d)) 
                                                   & ((3U 
                                                       != (IData)(__Vfunc_classify__1__pr)) 
                                                      | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                                         >> 6U)))));
                    if ((1U & (~ (IData)(__Vfunc_classify__1__p)))) {
                        __Vfunc_classify__1__Vfuncout = 0U;
                        goto __Vlabel0;
                    }
                    if ((1U & (~ (IData)(__Vfunc_classify__1__e)))) {
                        __Vfunc_classify__1__Vfuncout = 1U;
                        goto __Vlabel0;
                    }
                    if ((1U & (~ (IData)(__Vfunc_classify__1__g)))) {
                        __Vfunc_classify__1__Vfuncout = 2U;
                        goto __Vlabel0;
                    }
                    __Vfunc_classify__1__Vfuncout = 3U;
                    __Vlabel0: ;
                }
                vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__c 
                    = __Vfunc_classify__1__Vfuncout;
                vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__took 
                    = ((IData)(vlSelfRef.__PVT__unnamedblk2__DOT__trap_irq) 
                       & ((0x0000003fU & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U] 
                                          >> 0x0000000aU)) 
                          == ((5U >= (7U & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k))
                               ? vlSelfRef.__PVT__SRC_CODE
                              [(7U & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k)]
                               : 0U)));
                if ((((IData)(vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__c) 
                      != ((5U >= (7U & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k))
                           ? vlSelfRef.__PVT__cls_q
                          [(7U & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k)]
                           : 0U)) | (IData)(vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__took))) {
                    if (VL_LIKELY(((5U >= (7U & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k))))) {
                        vlSelfRef.__PVT__hold[(7U & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k)] = 0U;
                        vlSelfRef.__PVT__hold_done[(7U 
                                                    & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k)] = 0U;
                    }
                } else if ((0x00000020U > ((5U >= (7U 
                                                   & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k))
                                            ? vlSelfRef.__PVT__hold
                                           [(7U & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k)]
                                            : 0U))) {
                    if (VL_LIKELY(((5U >= (7U & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k))))) {
                        vlSelfRef.__PVT__hold[(7U & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k)] 
                            = ((IData)(1U) + ((5U >= 
                                               (7U 
                                                & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k))
                                               ? vlSelfRef.__PVT__hold
                                              [(7U 
                                                & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k)]
                                               : 0U));
                    }
                }
                if (VL_LIKELY(((5U >= (7U & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k))))) {
                    vlSelfRef.__PVT__cls_q[(7U & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k)] 
                        = vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__c;
                }
                if ((((0x00000020U == ((5U >= (7U & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k))
                                        ? vlSelfRef.__PVT__hold
                                       [(7U & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k)]
                                        : 0U)) & (~ 
                                                  ((5U 
                                                    >= 
                                                    (7U 
                                                     & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k)) 
                                                   && vlSelfRef.__PVT__hold_done
                                                   [
                                                   (7U 
                                                    & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k)]))) 
                     & (3U != (IData)(vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__c)))) {
                    if (VL_LIKELY(((5U >= (7U & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k))))) {
                        vlSelfRef.__PVT__hold_done[(7U 
                                                    & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k)] = 1U;
                    }
                    if ((0U == (IData)(vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__c))) {
                        vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__unnamedblk5__DOT__g = 0U;
                        vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__unnamedblk5__DOT__m = 0U;
                    } else if ((1U == (IData)(vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__c))) {
                        vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__unnamedblk5__DOT__g = 1U;
                        vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__unnamedblk5__DOT__m = 1U;
                    } else {
                        vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__unnamedblk5__DOT__g = 2U;
                        vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__unnamedblk5__DOT__m 
                            = (((~ (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[86U] 
                                    >> 6U)) & (0x30U 
                                               == (0x30U 
                                                   & vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[88U])))
                                ? 2U : 5U);
                    }
                    __Vtask_s__3__sel = 0U;
                    __Vtask_s__3__pset_v = 0U;
                    __Vtask_s__3__pset = 0U;
                    __Vtask_s__3__gd = vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__unnamedblk5__DOT__g;
                    __Vtask_s__3__src = vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k;
                    __Vtask_s__3__ext = 3U;
                    __Vtask_s__3__mtip = 5U;
                    __Vtask_s__3__msip = 5U;
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_interrupt_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 99)->__VnoInFunc_sample(vlSymsp, __Vtask_s__3__msip, (IData)(__Vtask_s__3__mtip), __Vtask_s__3__ext, __Vtask_s__3__src, (IData)(__Vtask_s__3__gd), __Vtask_s__3__pset, (IData)(__Vtask_s__3__pset_v), __Vtask_s__3__sel);
                    if ((3U == ((5U >= (7U & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k))
                                 ? vlSelfRef.__PVT__SRC_CODE
                                [(7U & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k)]
                                 : 0U))) {
                        __Vtask_s__5__sel = 0U;
                        __Vtask_s__5__pset_v = 0U;
                        __Vtask_s__5__pset = 0U;
                        __Vtask_s__5__gd = 6U;
                        __Vtask_s__5__src = 0U;
                        __Vtask_s__5__ext = 3U;
                        __Vtask_s__5__mtip = 5U;
                        __Vtask_s__5__msip = vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__unnamedblk5__DOT__m;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_interrupt_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 99)->__VnoInFunc_sample(vlSymsp, __Vtask_s__5__msip, (IData)(__Vtask_s__5__mtip), __Vtask_s__5__ext, __Vtask_s__5__src, (IData)(__Vtask_s__5__gd), __Vtask_s__5__pset, (IData)(__Vtask_s__5__pset_v), __Vtask_s__5__sel);
                    }
                    if ((7U == ((5U >= (7U & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k))
                                 ? vlSelfRef.__PVT__SRC_CODE
                                [(7U & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k)]
                                 : 0U))) {
                        __Vtask_s__7__sel = 0U;
                        __Vtask_s__7__pset_v = 0U;
                        __Vtask_s__7__pset = 0U;
                        __Vtask_s__7__gd = 6U;
                        __Vtask_s__7__src = 0U;
                        __Vtask_s__7__ext = 3U;
                        __Vtask_s__7__mtip = vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__unnamedblk5__DOT__m;
                        __Vtask_s__7__msip = 5U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_interrupt_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 99)->__VnoInFunc_sample(vlSymsp, __Vtask_s__7__msip, (IData)(__Vtask_s__7__mtip), __Vtask_s__7__ext, __Vtask_s__7__src, (IData)(__Vtask_s__7__gd), __Vtask_s__7__pset, (IData)(__Vtask_s__7__pset_v), __Vtask_s__7__sel);
                    }
                    if (((9U == ((5U >= (7U & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k))
                                  ? vlSelfRef.__PVT__SRC_CODE
                                 [(7U & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k)]
                                  : 0U)) | (0x0bU == 
                                            ((5U >= 
                                              (7U & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k))
                                              ? vlSelfRef.__PVT__SRC_CODE
                                             [(7U & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k)]
                                              : 0U)))) {
                        __Vtask_s__9__sel = 0U;
                        __Vtask_s__9__pset_v = 0U;
                        __Vtask_s__9__pset = 0U;
                        __Vtask_s__9__gd = 6U;
                        __Vtask_s__9__src = 0U;
                        __Vtask_s__9__ext = 2U;
                        __Vtask_s__9__mtip = 5U;
                        __Vtask_s__9__msip = 5U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_interrupt_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 99)->__VnoInFunc_sample(vlSymsp, __Vtask_s__9__msip, (IData)(__Vtask_s__9__mtip), __Vtask_s__9__ext, __Vtask_s__9__src, (IData)(__Vtask_s__9__gd), __Vtask_s__9__pset, (IData)(__Vtask_s__9__pset_v), __Vtask_s__9__sel);
                    }
                }
                if (((5U >= (7U & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k)) 
                     && vlSelfRef.__PVT__taken_wait
                     [(7U & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k)])) {
                    if (vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__took) {
                        if (VL_LIKELY(((5U >= (7U & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k))))) {
                            vlSelfRef.__PVT__taken_wait[(7U 
                                                         & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k)] = 0U;
                        }
                    } else {
                        vlSelfRef.__VlemCall_0__pend_vec = 0;
                        vlSelfRef.__VlemCall_0__pend_vec 
                            = ((((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[76U])) 
                                 << 0x0000003dU) | 
                                (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[75U])) 
                                  << 0x0000001dU) | 
                                 ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[74U])) 
                                  >> 3U))) | ((QData)((IData)(
                                                              (1U 
                                                               & ((IData)(vlSymsp->TOP.ariane_testharness__DOT__irqs) 
                                                                  >> 1U)))) 
                                              << 9U));
                        if ((1U & (IData)((vlSelfRef.__VlemCall_0__pend_vec 
                                           >> ((5U 
                                                >= 
                                                (7U 
                                                 & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k))
                                                ? vlSelfRef.__PVT__SRC_CODE
                                               [(7U 
                                                 & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k)]
                                                : 0U))))) {
                            if (VL_LIKELY(((5U >= (7U 
                                                   & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k))))) {
                                vlSelfRef.__PVT__clr_cnt[(7U 
                                                          & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k)] = 0U;
                            }
                        } else {
                            __Vincrement1 = ((IData)(1U) 
                                             + ((5U 
                                                 >= 
                                                 (7U 
                                                  & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k))
                                                 ? vlSelfRef.__PVT__clr_cnt
                                                [(7U 
                                                  & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k)]
                                                 : 0U));
                            if (VL_LIKELY(((5U >= (7U 
                                                   & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k))))) {
                                vlSelfRef.__PVT__clr_cnt[(7U 
                                                          & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k)] 
                                    = __Vincrement1;
                            }
                            if ((0x00000020U <= __Vincrement1)) {
                                if ((3U == ((5U >= 
                                             (7U & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k))
                                             ? vlSelfRef.__PVT__SRC_CODE
                                            [(7U & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k)]
                                             : 0U))) {
                                    __Vtask_s__12__sel = 0U;
                                    __Vtask_s__12__pset_v = 0U;
                                    __Vtask_s__12__pset = 0U;
                                    __Vtask_s__12__gd = 6U;
                                    __Vtask_s__12__src = 0U;
                                    __Vtask_s__12__ext = 3U;
                                    __Vtask_s__12__mtip = 5U;
                                    __Vtask_s__12__msip = 4U;
                                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_interrupt_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 99)->__VnoInFunc_sample(vlSymsp, __Vtask_s__12__msip, (IData)(__Vtask_s__12__mtip), __Vtask_s__12__ext, __Vtask_s__12__src, (IData)(__Vtask_s__12__gd), __Vtask_s__12__pset, (IData)(__Vtask_s__12__pset_v), __Vtask_s__12__sel);
                                }
                                if ((7U == ((5U >= 
                                             (7U & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k))
                                             ? vlSelfRef.__PVT__SRC_CODE
                                            [(7U & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k)]
                                             : 0U))) {
                                    __Vtask_s__14__sel = 0U;
                                    __Vtask_s__14__pset_v = 0U;
                                    __Vtask_s__14__pset = 0U;
                                    __Vtask_s__14__gd = 6U;
                                    __Vtask_s__14__src = 0U;
                                    __Vtask_s__14__ext = 3U;
                                    __Vtask_s__14__mtip = 4U;
                                    __Vtask_s__14__msip = 5U;
                                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_interrupt_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 99)->__VnoInFunc_sample(vlSymsp, __Vtask_s__14__msip, (IData)(__Vtask_s__14__mtip), __Vtask_s__14__ext, __Vtask_s__14__src, (IData)(__Vtask_s__14__gd), __Vtask_s__14__pset, (IData)(__Vtask_s__14__pset_v), __Vtask_s__14__sel);
                                }
                                if (VL_LIKELY(((5U 
                                                >= 
                                                (7U 
                                                 & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k))))) {
                                    vlSelfRef.__PVT__taken_wait[(7U 
                                                                 & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k)] = 0U;
                                }
                            }
                        }
                    }
                }
                vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k 
                    = ((IData)(1U) + vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk3__DOT__k);
            }
            if (((IData)(vlSelfRef.__PVT__unnamedblk2__DOT__trap_irq) 
                 & (~ (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U] 
                       >> 5U)))) {
                vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk6__DOT__k = 0xffffffffU;
                if ((1U == (0x0000003fU & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U] 
                                           >> 0x0000000aU)))) {
                    vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk6__DOT__k = 0U;
                }
                if ((3U == (0x0000003fU & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U] 
                                           >> 0x0000000aU)))) {
                    vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk6__DOT__k = 1U;
                }
                if ((5U == (0x0000003fU & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U] 
                                           >> 0x0000000aU)))) {
                    vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk6__DOT__k = 2U;
                }
                if ((7U == (0x0000003fU & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U] 
                                           >> 0x0000000aU)))) {
                    vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk6__DOT__k = 3U;
                }
                if ((9U == (0x0000003fU & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U] 
                                           >> 0x0000000aU)))) {
                    vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk6__DOT__k = 4U;
                }
                if ((0x0bU == (0x0000003fU & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U] 
                                              >> 0x0000000aU)))) {
                    vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk6__DOT__k = 5U;
                }
                if (VL_LTES_III(32, 0U, vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk6__DOT__k)) {
                    vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk6__DOT__unnamedblk8__DOT__to_s 
                        = (1U == (3U & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U] 
                                        >> 6U)));
                    __Vtask_s__16__gd = ((IData)(vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk6__DOT__unnamedblk8__DOT__to_s)
                                          ? 4U : 3U);
                    __Vtask_s__16__src = vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk6__DOT__k;
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_interrupt_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 99)->__VnoInFunc_sample(vlSymsp, 5U, 5U, 3U, __Vtask_s__16__src, (IData)(__Vtask_s__16__gd), 0U, 0U, 0U);
                    if ((3U == (0x0000003fU & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U] 
                                               >> 0x0000000aU)))) {
                        __Vtask_s__18__sel = 0U;
                        __Vtask_s__18__pset_v = 0U;
                        __Vtask_s__18__pset = 0U;
                        __Vtask_s__18__gd = 6U;
                        __Vtask_s__18__src = 0U;
                        __Vtask_s__18__ext = 3U;
                        __Vtask_s__18__mtip = 5U;
                        __Vtask_s__18__msip = 3U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_interrupt_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 99)->__VnoInFunc_sample(vlSymsp, __Vtask_s__18__msip, (IData)(__Vtask_s__18__mtip), __Vtask_s__18__ext, __Vtask_s__18__src, (IData)(__Vtask_s__18__gd), __Vtask_s__18__pset, (IData)(__Vtask_s__18__pset_v), __Vtask_s__18__sel);
                    }
                    if ((7U == (0x0000003fU & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U] 
                                               >> 0x0000000aU)))) {
                        __Vtask_s__20__sel = 0U;
                        __Vtask_s__20__pset_v = 0U;
                        __Vtask_s__20__pset = 0U;
                        __Vtask_s__20__gd = 6U;
                        __Vtask_s__20__src = 0U;
                        __Vtask_s__20__ext = 3U;
                        __Vtask_s__20__mtip = 3U;
                        __Vtask_s__20__msip = 5U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_interrupt_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 99)->__VnoInFunc_sample(vlSymsp, __Vtask_s__20__msip, (IData)(__Vtask_s__20__mtip), __Vtask_s__20__ext, __Vtask_s__20__src, (IData)(__Vtask_s__20__gd), __Vtask_s__20__pset, (IData)(__Vtask_s__20__pset_v), __Vtask_s__20__sel);
                    }
                    if ((IData)(((0x00002c00U == (0x0000fc00U 
                                                  & vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U])) 
                                 & (~ (IData)(vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk6__DOT__unnamedblk8__DOT__to_s))))) {
                        __Vtask_s__22__sel = 0U;
                        __Vtask_s__22__pset_v = 0U;
                        __Vtask_s__22__pset = 0U;
                        __Vtask_s__22__gd = 6U;
                        __Vtask_s__22__src = 0U;
                        __Vtask_s__22__ext = 0U;
                        __Vtask_s__22__mtip = 5U;
                        __Vtask_s__22__msip = 5U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_interrupt_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 99)->__VnoInFunc_sample(vlSymsp, __Vtask_s__22__msip, (IData)(__Vtask_s__22__mtip), __Vtask_s__22__ext, __Vtask_s__22__src, (IData)(__Vtask_s__22__gd), __Vtask_s__22__pset, (IData)(__Vtask_s__22__pset_v), __Vtask_s__22__sel);
                    }
                    if ((IData)(((0x00002400U == (0x0000fc00U 
                                                  & vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U])) 
                                 & (IData)(vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk6__DOT__unnamedblk8__DOT__to_s)))) {
                        __Vtask_s__24__sel = 0U;
                        __Vtask_s__24__pset_v = 0U;
                        __Vtask_s__24__pset = 0U;
                        __Vtask_s__24__gd = 6U;
                        __Vtask_s__24__src = 0U;
                        __Vtask_s__24__ext = 1U;
                        __Vtask_s__24__mtip = 5U;
                        __Vtask_s__24__msip = 5U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_interrupt_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 99)->__VnoInFunc_sample(vlSymsp, __Vtask_s__24__msip, (IData)(__Vtask_s__24__mtip), __Vtask_s__24__ext, __Vtask_s__24__src, (IData)(__Vtask_s__24__gd), __Vtask_s__24__pset, (IData)(__Vtask_s__24__pset_v), __Vtask_s__24__sel);
                    }
                    if (VL_LIKELY(((5U >= (7U & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk6__DOT__k))))) {
                        vlSelfRef.__PVT__taken_wait[(7U 
                                                     & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk6__DOT__k)] = 1U;
                        vlSelfRef.__PVT__clr_cnt[(7U 
                                                  & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk6__DOT__k)] = 0U;
                    }
                }
                vlSelfRef.__VlemCall_1__pend_vec = 0;
                vlSelfRef.__VlemCall_1__pend_vec = 
                    ((((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[76U])) 
                       << 0x0000003dU) | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[75U])) 
                                           << 0x0000001dU) 
                                          | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[74U])) 
                                             >> 3U))) 
                     | ((QData)((IData)((1U & ((IData)(vlSymsp->TOP.ariane_testharness__DOT__irqs) 
                                               >> 1U)))) 
                        << 9U));
                vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk6__DOT__pe 
                    = (vlSelfRef.__VlemCall_1__pend_vec 
                       & (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[74U])) 
                           << 0x0000003dU) | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[73U])) 
                                               << 0x0000001dU) 
                                              | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[72U])) 
                                                 >> 3U))));
                vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk6__DOT__ps 
                    = ((((4U & ((IData)((vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk6__DOT__pe 
                                         >> 0x0bU)) 
                                << 2U)) | ((2U & ((IData)(
                                                          (vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk6__DOT__pe 
                                                           >> 3U)) 
                                                  << 1U)) 
                                           | (1U & (IData)(
                                                           (vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk6__DOT__pe 
                                                            >> 7U))))) 
                        << 3U) | ((4U & ((IData)((vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk6__DOT__pe 
                                                  >> 9U)) 
                                         << 2U)) | 
                                  ((2U & ((IData)((vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk6__DOT__pe 
                                                   >> 1U)) 
                                          << 1U)) | 
                                   (1U & (IData)((vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk6__DOT__pe 
                                                  >> 5U))))));
                __Vfunc_expected_winner__27__ps = vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk6__DOT__ps;
                {
                    vlSelfRef.__VlemCall_2__expected_winner = 0;
                    if ((0x00000020U & (IData)(__Vfunc_expected_winner__27__ps))) {
                        vlSelfRef.__VlemCall_2__expected_winner = 0x0bU;
                        goto __Vlabel1;
                    }
                    if ((0x00000010U & (IData)(__Vfunc_expected_winner__27__ps))) {
                        vlSelfRef.__VlemCall_2__expected_winner = 3U;
                        goto __Vlabel1;
                    }
                    if ((8U & (IData)(__Vfunc_expected_winner__27__ps))) {
                        vlSelfRef.__VlemCall_2__expected_winner = 7U;
                        goto __Vlabel1;
                    }
                    if ((4U & (IData)(__Vfunc_expected_winner__27__ps))) {
                        vlSelfRef.__VlemCall_2__expected_winner = 9U;
                        goto __Vlabel1;
                    }
                    if ((2U & (IData)(__Vfunc_expected_winner__27__ps))) {
                        vlSelfRef.__VlemCall_2__expected_winner = 1U;
                        goto __Vlabel1;
                    }
                    if ((1U & (IData)(__Vfunc_expected_winner__27__ps))) {
                        vlSelfRef.__VlemCall_2__expected_winner = 5U;
                        goto __Vlabel1;
                    }
                    vlSelfRef.__VlemCall_2__expected_winner = 0x3fU;
                    __Vlabel1: ;
                }
                if (((0x0000003fU & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U] 
                                     >> 0x0000000aU)) 
                     == (IData)(vlSelfRef.__VlemCall_2__expected_winner))) {
                    __Vtask_s__28__sel = (0x0000003fU 
                                          & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__trap[17U] 
                                             >> 0x0000000aU));
                    __Vtask_s__28__pset_v = 1U;
                    __Vtask_s__28__pset = vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk6__DOT__ps;
                    __Vtask_s__28__gd = 6U;
                    __Vtask_s__28__src = 0U;
                    __Vtask_s__28__ext = 3U;
                    __Vtask_s__28__mtip = 5U;
                    __Vtask_s__28__msip = 5U;
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_interrupt_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 99)->__VnoInFunc_sample(vlSymsp, __Vtask_s__28__msip, (IData)(__Vtask_s__28__mtip), __Vtask_s__28__ext, __Vtask_s__28__src, (IData)(__Vtask_s__28__gd), __Vtask_s__28__pset, (IData)(__Vtask_s__28__pset_v), __Vtask_s__28__sel);
                }
            }
            if (((((vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[9U] 
                    >> 5U) & (~ (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[8U] 
                                 >> 3U))) & ((0x0144U 
                                              == (0x00000fffU 
                                                  & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[8U] 
                                                     >> 0x00000010U))) 
                                             | (0x0104U 
                                                == 
                                                (0x00000fffU 
                                                 & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[8U] 
                                                    >> 0x00000010U))))) 
                 & (IData)(((0U != (0x0000f800U & vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[8U])) 
                            | (0U == (3U & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[8U] 
                                            >> 4U))))))) {
                vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk9__DOT__k = 0U;
                while (VL_GTS_III(32, 6U, vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk9__DOT__k)) {
                    vlSelfRef.__VlemCall_3__pend_vec = 0;
                    vlSelfRef.__VlemCall_3__pend_vec 
                        = ((((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[76U])) 
                             << 0x0000003dU) | (((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[75U])) 
                                                 << 0x0000001dU) 
                                                | ((QData)((IData)(vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st[74U])) 
                                                   >> 3U))) 
                           | ((QData)((IData)((1U & 
                                               ((IData)(vlSymsp->TOP.ariane_testharness__DOT__irqs) 
                                                >> 1U)))) 
                              << 9U));
                    if ((1U & (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.st
                                 [(((IData)(0x00000983U) 
                                    + ((5U >= (7U & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk9__DOT__k))
                                        ? vlSelfRef.__PVT__SRC_CODE
                                       [(7U & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk9__DOT__k)]
                                        : 0U)) >> 5U)] 
                                 >> (0x0000001fU & 
                                     ((IData)(0x00000983U) 
                                      + ((5U >= (7U 
                                                 & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk9__DOT__k))
                                          ? vlSelfRef.__PVT__SRC_CODE
                                         [(7U & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk9__DOT__k)]
                                          : 0U)))) 
                                & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr
                                   [(((IData)(0x00000083U) 
                                      + ((5U >= (7U 
                                                 & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk9__DOT__k))
                                          ? vlSelfRef.__PVT__SRC_CODE
                                         [(7U & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk9__DOT__k)]
                                          : 0U)) >> 5U)] 
                                   >> (0x0000001fU 
                                       & ((IData)(0x00000083U) 
                                          + ((5U >= 
                                              (7U & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk9__DOT__k))
                                              ? vlSelfRef.__PVT__SRC_CODE
                                             [(7U & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk9__DOT__k)]
                                              : 0U))))) 
                               & ((0x0104U == (0x00000fffU 
                                               & (vlSymsp->TOP.ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__csr[8U] 
                                                  >> 0x00000010U))) 
                                  | (IData)((vlSelfRef.__VlemCall_3__pend_vec 
                                             >> ((5U 
                                                  >= 
                                                  (7U 
                                                   & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk9__DOT__k))
                                                  ? vlSelfRef.__PVT__SRC_CODE
                                                 [(7U 
                                                   & vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk9__DOT__k)]
                                                  : 0U))))))) {
                        __Vtask_s__31__sel = 0U;
                        __Vtask_s__31__pset_v = 0U;
                        __Vtask_s__31__pset = 0U;
                        __Vtask_s__31__gd = 5U;
                        __Vtask_s__31__src = vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk9__DOT__k;
                        __Vtask_s__31__ext = 3U;
                        __Vtask_s__31__mtip = 5U;
                        __Vtask_s__31__msip = 5U;
                        VL_NULL_CHECK(vlSelfRef.__PVT__cg_interrupt_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/interrupt_cov.sv", 99)->__VnoInFunc_sample(vlSymsp, __Vtask_s__31__msip, (IData)(__Vtask_s__31__mtip), __Vtask_s__31__ext, __Vtask_s__31__src, (IData)(__Vtask_s__31__gd), __Vtask_s__31__pset, (IData)(__Vtask_s__31__pset_v), __Vtask_s__31__sel);
                    }
                    vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk9__DOT__k 
                        = ((IData)(1U) + vlSelfRef.__PVT__unnamedblk2__DOT__unnamedblk9__DOT__k);
                }
            }
        }
    } else {
        vlSelfRef.__PVT__cls_q[0U] = 4U;
        vlSelfRef.__PVT__hold[0U] = 0U;
        vlSelfRef.__PVT__hold_done[0U] = 0U;
        vlSelfRef.__PVT__taken_wait[0U] = 0U;
        vlSelfRef.__PVT__clr_cnt[0U] = 0U;
        vlSelfRef.__PVT__cls_q[1U] = 4U;
        vlSelfRef.__PVT__hold[1U] = 0U;
        vlSelfRef.__PVT__hold_done[1U] = 0U;
        vlSelfRef.__PVT__taken_wait[1U] = 0U;
        vlSelfRef.__PVT__clr_cnt[1U] = 0U;
        vlSelfRef.__PVT__cls_q[2U] = 4U;
        vlSelfRef.__PVT__hold[2U] = 0U;
        vlSelfRef.__PVT__hold_done[2U] = 0U;
        vlSelfRef.__PVT__taken_wait[2U] = 0U;
        vlSelfRef.__PVT__clr_cnt[2U] = 0U;
        vlSelfRef.__PVT__cls_q[3U] = 4U;
        vlSelfRef.__PVT__hold[3U] = 0U;
        vlSelfRef.__PVT__hold_done[3U] = 0U;
        vlSelfRef.__PVT__taken_wait[3U] = 0U;
        vlSelfRef.__PVT__clr_cnt[3U] = 0U;
        vlSelfRef.__PVT__cls_q[4U] = 4U;
        vlSelfRef.__PVT__hold[4U] = 0U;
        vlSelfRef.__PVT__hold_done[4U] = 0U;
        vlSelfRef.__PVT__taken_wait[4U] = 0U;
        vlSelfRef.__PVT__clr_cnt[4U] = 0U;
        vlSelfRef.__PVT__cls_q[5U] = 4U;
        vlSelfRef.__PVT__hold[5U] = 0U;
        vlSelfRef.__PVT__hold_done[5U] = 0U;
        vlSelfRef.__PVT__taken_wait[5U] = 0U;
        vlSelfRef.__PVT__clr_cnt[5U] = 0U;
    }
}
