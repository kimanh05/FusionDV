// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

extern const VlWide<18>/*575:0*/ Variane_testharness__ConstPool__CONST_h523eb417_0;

void Variane_testharness_d_ext_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_d_ext_cov__0(Variane_testharness_d_ext_cov* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+              Variane_testharness_d_ext_cov___nba_sequent__TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_d_ext_cov__0\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    SData/*8:0*/ __Vfunc_is_dp_mn__5__m;
    __Vfunc_is_dp_mn__5__m = 0;
    VlWide<18>/*547:0*/ __Vtask_sample_rec__6__r;
    VL_ZERO_W(548, __Vtask_sample_rec__6__r);
    CData/*3:0*/ __Vtask_sample_rec__6____VlefCond_7;
    __Vtask_sample_rec__6____VlefCond_7 = 0;
    CData/*3:0*/ __Vtask_sample_rec__6____VlefCall_6__bnd_mask;
    __Vtask_sample_rec__6____VlefCall_6__bnd_mask = 0;
    CData/*3:0*/ __Vtask_sample_rec__6____VlefCall_5__f64_cls;
    __Vtask_sample_rec__6____VlefCall_5__f64_cls = 0;
    CData/*0:0*/ __Vtask_sample_rec__6____VlefCall_4__fma_disc_d;
    __Vtask_sample_rec__6____VlefCall_4__fma_disc_d = 0;
    CData/*3:0*/ __Vtask_sample_rec__6____VlefCall_3__f64_cls;
    __Vtask_sample_rec__6____VlefCall_3__f64_cls = 0;
    CData/*0:0*/ __Vtask_sample_rec__6____VlefCall_2__is_imm_fpr;
    __Vtask_sample_rec__6____VlefCall_2__is_imm_fpr = 0;
    CData/*0:0*/ __Vtask_sample_rec__6____VlefCall_1__is_rs2_fpr;
    __Vtask_sample_rec__6____VlefCall_1__is_rs2_fpr = 0;
    CData/*0:0*/ __Vtask_sample_rec__6____VlefCall_0__is_rs1_fpr;
    __Vtask_sample_rec__6____VlefCall_0__is_rs1_fpr = 0;
    IData/*31:0*/ __Vtask_sample_rec__6__unnamedblk1__DOT__k;
    __Vtask_sample_rec__6__unnamedblk1__DOT__k = 0;
    IData/*31:0*/ __Vtask_sample_rec__6__unnamedblk2__DOT__k;
    __Vtask_sample_rec__6__unnamedblk2__DOT__k = 0;
    CData/*0:0*/ __Vtask_sample_rec__6__unnamedblk3__DOT__is_int;
    __Vtask_sample_rec__6__unnamedblk3__DOT__is_int = 0;
    CData/*0:0*/ __Vtask_sample_rec__6__unnamedblk3__DOT__sgn;
    __Vtask_sample_rec__6__unnamedblk3__DOT__sgn = 0;
    CData/*0:0*/ __Vtask_sample_rec__6__unnamedblk3__DOT__rm_s;
    __Vtask_sample_rec__6__unnamedblk3__DOT__rm_s = 0;
    CData/*3:0*/ __Vtask_sample_rec__6__unnamedblk3__DOT__bm;
    __Vtask_sample_rec__6__unnamedblk3__DOT__bm = 0;
    IData/*31:0*/ __Vtask_sample_rec__6__unnamedblk3__DOT__unnamedblk4__DOT__k;
    __Vtask_sample_rec__6__unnamedblk3__DOT__unnamedblk4__DOT__k = 0;
    VlUnpacked<QData/*63:0*/, 3> __Vtask_sample_rec__6__src;
    for (int __Vi0 = 0; __Vi0 < 3; ++__Vi0) {
        __Vtask_sample_rec__6__src[__Vi0] = 0;
    }
    VlUnpacked<CData/*0:0*/, 3> __Vtask_sample_rec__6__sv;
    for (int __Vi0 = 0; __Vi0 < 3; ++__Vi0) {
        __Vtask_sample_rec__6__sv[__Vi0] = 0;
    }
    CData/*0:0*/ __Vfunc_is_rs1_fpr__7__Vfuncout;
    __Vfunc_is_rs1_fpr__7__Vfuncout = 0;
    CData/*7:0*/ __Vfunc_is_rs1_fpr__7__op;
    __Vfunc_is_rs1_fpr__7__op = 0;
    CData/*0:0*/ __Vfunc_is_rs2_fpr__8__Vfuncout;
    __Vfunc_is_rs2_fpr__8__Vfuncout = 0;
    CData/*7:0*/ __Vfunc_is_rs2_fpr__8__op;
    __Vfunc_is_rs2_fpr__8__op = 0;
    CData/*0:0*/ __Vfunc_is_imm_fpr__9__Vfuncout;
    __Vfunc_is_imm_fpr__9__Vfuncout = 0;
    CData/*7:0*/ __Vfunc_is_imm_fpr__9__op;
    __Vfunc_is_imm_fpr__9__op = 0;
    CData/*3:0*/ __Vfunc_f64_cls__13__Vfuncout;
    __Vfunc_f64_cls__13__Vfuncout = 0;
    QData/*63:0*/ __Vfunc_f64_cls__13__b;
    __Vfunc_f64_cls__13__b = 0;
    CData/*0:0*/ __Vfunc_f64_cls__13__s;
    __Vfunc_f64_cls__13__s = 0;
    SData/*10:0*/ __Vfunc_f64_cls__13__e;
    __Vfunc_f64_cls__13__e = 0;
    QData/*51:0*/ __Vfunc_f64_cls__13__m;
    __Vfunc_f64_cls__13__m = 0;
    CData/*0:0*/ __Vfunc_fma_disc_d__15__Vfuncout;
    __Vfunc_fma_disc_d__15__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_fma_disc_d__15__mn;
    __Vfunc_fma_disc_d__15__mn = 0;
    QData/*63:0*/ __Vfunc_fma_disc_d__15__a;
    __Vfunc_fma_disc_d__15__a = 0;
    QData/*63:0*/ __Vfunc_fma_disc_d__15__b;
    __Vfunc_fma_disc_d__15__b = 0;
    QData/*63:0*/ __Vfunc_fma_disc_d__15__c;
    __Vfunc_fma_disc_d__15__c = 0;
    QData/*63:0*/ __Vfunc_fma_disc_d__15__res;
    __Vfunc_fma_disc_d__15__res = 0;
    CData/*0:0*/ __Vfunc_fma_disc_d__15____VlefCall_3__is_nan64;
    __Vfunc_fma_disc_d__15____VlefCall_3__is_nan64 = 0;
    CData/*0:0*/ __Vfunc_fma_disc_d__15____VlefCall_2__is_nan64;
    __Vfunc_fma_disc_d__15____VlefCall_2__is_nan64 = 0;
    CData/*0:0*/ __Vfunc_fma_disc_d__15____VlefCall_1__is_nan64;
    __Vfunc_fma_disc_d__15____VlefCall_1__is_nan64 = 0;
    CData/*0:0*/ __Vfunc_fma_disc_d__15____VlefCall_0__is_nan64;
    __Vfunc_fma_disc_d__15____VlefCall_0__is_nan64 = 0;
    double __Vfunc_fma_disc_d__15__p;
    __Vfunc_fma_disc_d__15__p = 0;
    double __Vfunc_fma_disc_d__15__u;
    __Vfunc_fma_disc_d__15__u = 0;
    CData/*0:0*/ __Vfunc_is_nan64__16__Vfuncout;
    __Vfunc_is_nan64__16__Vfuncout = 0;
    QData/*63:0*/ __Vfunc_is_nan64__16__b;
    __Vfunc_is_nan64__16__b = 0;
    CData/*0:0*/ __Vfunc_is_nan64__17__Vfuncout;
    __Vfunc_is_nan64__17__Vfuncout = 0;
    QData/*63:0*/ __Vfunc_is_nan64__17__b;
    __Vfunc_is_nan64__17__b = 0;
    CData/*0:0*/ __Vfunc_is_nan64__18__Vfuncout;
    __Vfunc_is_nan64__18__Vfuncout = 0;
    QData/*63:0*/ __Vfunc_is_nan64__18__b;
    __Vfunc_is_nan64__18__b = 0;
    CData/*0:0*/ __Vfunc_is_nan64__19__Vfuncout;
    __Vfunc_is_nan64__19__Vfuncout = 0;
    QData/*63:0*/ __Vfunc_is_nan64__19__b;
    __Vfunc_is_nan64__19__b = 0;
    CData/*3:0*/ __Vfunc_f64_cls__22__Vfuncout;
    __Vfunc_f64_cls__22__Vfuncout = 0;
    QData/*63:0*/ __Vfunc_f64_cls__22__b;
    __Vfunc_f64_cls__22__b = 0;
    CData/*0:0*/ __Vfunc_f64_cls__22__s;
    __Vfunc_f64_cls__22__s = 0;
    SData/*10:0*/ __Vfunc_f64_cls__22__e;
    __Vfunc_f64_cls__22__e = 0;
    QData/*51:0*/ __Vfunc_f64_cls__22__m;
    __Vfunc_f64_cls__22__m = 0;
    CData/*3:0*/ __Vfunc_bnd_mask__24__Vfuncout;
    __Vfunc_bnd_mask__24__Vfuncout = 0;
    SData/*8:0*/ __Vfunc_bnd_mask__24__mn;
    __Vfunc_bnd_mask__24__mn = 0;
    QData/*63:0*/ __Vfunc_bnd_mask__24__src;
    __Vfunc_bnd_mask__24__src = 0;
    QData/*63:0*/ __Vfunc_bnd_mask__24__res;
    __Vfunc_bnd_mask__24__res = 0;
    CData/*4:0*/ __Vfunc_bnd_mask__24__ff;
    __Vfunc_bnd_mask__24__ff = 0;
    CData/*0:0*/ __Vfunc_bnd_mask__24____VlefCall_0__is_nan64;
    __Vfunc_bnd_mask__24____VlefCall_0__is_nan64 = 0;
    CData/*3:0*/ __Vfunc_bnd_mask__24__m;
    __Vfunc_bnd_mask__24__m = 0;
    CData/*0:0*/ __Vfunc_is_nan64__25__Vfuncout;
    __Vfunc_is_nan64__25__Vfuncout = 0;
    QData/*63:0*/ __Vfunc_is_nan64__25__b;
    __Vfunc_is_nan64__25__b = 0;
    VlWide<18>/*575:0*/ __Vtemp_1;
    IData/*31:0*/ __VExpandSel_Lsb_1;
    IData/*31:0*/ __VExpandSel_WordIdx_2;
    IData/*31:0*/ __VExpandSel_LoShift_2;
    CData/*0:0*/ __VExpandSel_Aligned_2;
    IData/*31:0*/ __VExpandSel_HiShift_2;
    IData/*31:0*/ __VExpandSel_HiMask_2;
    // Body
    if ((8U & (IData)(vlSymsp->TOP.ariane_testharness__DOT__i_rstgen_main__DOT__i_rstgen_bypass__DOT__synch_regs_q))) {
        vlSelfRef.__PVT__unnamedblk5__DOT__i = 0U;
        while ((2U > vlSelfRef.__PVT__unnamedblk5__DOT__i)) {
            __VExpandSel_Lsb_1 = ((IData)(0x000001b4U) 
                                  + (0x000007ffU & 
                                     ((IData)(0x00000224U) 
                                      * vlSelfRef.__PVT__unnamedblk5__DOT__i)));
            __Vfunc_is_dp_mn__5__m = (0x000001ffU & 
                                      (((0U == (0x0000001fU 
                                                & __VExpandSel_Lsb_1))
                                         ? 0U : (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                                 [(
                                                   ((IData)(8U) 
                                                    + __VExpandSel_Lsb_1) 
                                                   >> 5U)] 
                                                 << 
                                                 ((IData)(0x00000020U) 
                                                  - 
                                                  (0x0000001fU 
                                                   & __VExpandSel_Lsb_1)))) 
                                       | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                          [(__VExpandSel_Lsb_1 
                                            >> 5U)] 
                                          >> (0x0000001fU 
                                              & __VExpandSel_Lsb_1))));
            vlSelfRef.__VlemCall_0__is_dp_mn = 0U;
            vlSelfRef.__VlemCall_0__is_dp_mn = ((0x0082U 
                                                 <= (IData)(__Vfunc_is_dp_mn__5__m)) 
                                                & (0x00a1U 
                                                   >= (IData)(__Vfunc_is_dp_mn__5__m)));
            if (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                  [(((IData)(0x00000223U) + (0x000007ffU 
                                             & ((IData)(0x00000224U) 
                                                * vlSelfRef.__PVT__unnamedblk5__DOT__i))) 
                    >> 5U)] >> (0x0000001fU & ((IData)(0x00000223U) 
                                               + (0x000007ffU 
                                                  & ((IData)(0x00000224U) 
                                                     * vlSelfRef.__PVT__unnamedblk5__DOT__i))))) 
                 & (IData)(vlSelfRef.__VlemCall_0__is_dp_mn))) {
                if ((0x0447U >= (0x000007ffU & ((IData)(0x00000224U) 
                                                * vlSelfRef.__PVT__unnamedblk5__DOT__i)))) {
                    __VExpandSel_WordIdx_2 = (0x0000003fU 
                                              & (((IData)(0x00000224U) 
                                                  * vlSelfRef.__PVT__unnamedblk5__DOT__i) 
                                                 >> 5U));
                    __VExpandSel_LoShift_2 = (0x0000001fU 
                                              & ((IData)(0x00000224U) 
                                                 * vlSelfRef.__PVT__unnamedblk5__DOT__i));
                    __VExpandSel_Aligned_2 = (0U == __VExpandSel_LoShift_2);
                    if (__VExpandSel_Aligned_2) {
                        __VExpandSel_HiShift_2 = 0U;
                        __VExpandSel_HiMask_2 = 0U;
                    } else {
                        __VExpandSel_HiShift_2 = ((IData)(0x00000020U) 
                                                  - __VExpandSel_LoShift_2);
                        __VExpandSel_HiMask_2 = 0xffffffffU;
                    }
                    __Vtemp_1[0U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                       [((IData)(1U) 
                                         + __VExpandSel_WordIdx_2)] 
                                       << __VExpandSel_HiShift_2) 
                                      & __VExpandSel_HiMask_2) 
                                     | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [__VExpandSel_WordIdx_2] 
                                        >> __VExpandSel_LoShift_2));
                    __Vtemp_1[1U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                       [((IData)(2U) 
                                         + __VExpandSel_WordIdx_2)] 
                                       << __VExpandSel_HiShift_2) 
                                      & __VExpandSel_HiMask_2) 
                                     | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(1U) 
                                          + __VExpandSel_WordIdx_2)] 
                                        >> __VExpandSel_LoShift_2));
                    __Vtemp_1[2U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                       [((IData)(3U) 
                                         + __VExpandSel_WordIdx_2)] 
                                       << __VExpandSel_HiShift_2) 
                                      & __VExpandSel_HiMask_2) 
                                     | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(2U) 
                                          + __VExpandSel_WordIdx_2)] 
                                        >> __VExpandSel_LoShift_2));
                    __Vtemp_1[3U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                       [((IData)(4U) 
                                         + __VExpandSel_WordIdx_2)] 
                                       << __VExpandSel_HiShift_2) 
                                      & __VExpandSel_HiMask_2) 
                                     | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(3U) 
                                          + __VExpandSel_WordIdx_2)] 
                                        >> __VExpandSel_LoShift_2));
                    __Vtemp_1[4U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                       [((IData)(5U) 
                                         + __VExpandSel_WordIdx_2)] 
                                       << __VExpandSel_HiShift_2) 
                                      & __VExpandSel_HiMask_2) 
                                     | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(4U) 
                                          + __VExpandSel_WordIdx_2)] 
                                        >> __VExpandSel_LoShift_2));
                    __Vtemp_1[5U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                       [((IData)(6U) 
                                         + __VExpandSel_WordIdx_2)] 
                                       << __VExpandSel_HiShift_2) 
                                      & __VExpandSel_HiMask_2) 
                                     | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(5U) 
                                          + __VExpandSel_WordIdx_2)] 
                                        >> __VExpandSel_LoShift_2));
                    __Vtemp_1[6U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                       [((IData)(7U) 
                                         + __VExpandSel_WordIdx_2)] 
                                       << __VExpandSel_HiShift_2) 
                                      & __VExpandSel_HiMask_2) 
                                     | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(6U) 
                                          + __VExpandSel_WordIdx_2)] 
                                        >> __VExpandSel_LoShift_2));
                    __Vtemp_1[7U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                       [((IData)(8U) 
                                         + __VExpandSel_WordIdx_2)] 
                                       << __VExpandSel_HiShift_2) 
                                      & __VExpandSel_HiMask_2) 
                                     | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(7U) 
                                          + __VExpandSel_WordIdx_2)] 
                                        >> __VExpandSel_LoShift_2));
                    __Vtemp_1[8U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                       [((IData)(9U) 
                                         + __VExpandSel_WordIdx_2)] 
                                       << __VExpandSel_HiShift_2) 
                                      & __VExpandSel_HiMask_2) 
                                     | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(8U) 
                                          + __VExpandSel_WordIdx_2)] 
                                        >> __VExpandSel_LoShift_2));
                    __Vtemp_1[9U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                       [((IData)(0x0000000aU) 
                                         + __VExpandSel_WordIdx_2)] 
                                       << __VExpandSel_HiShift_2) 
                                      & __VExpandSel_HiMask_2) 
                                     | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(9U) 
                                          + __VExpandSel_WordIdx_2)] 
                                        >> __VExpandSel_LoShift_2));
                    __Vtemp_1[10U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(0x0000000bU) 
                                          + __VExpandSel_WordIdx_2)] 
                                        << __VExpandSel_HiShift_2) 
                                       & __VExpandSel_HiMask_2) 
                                      | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                         [((IData)(0x0000000aU) 
                                           + __VExpandSel_WordIdx_2)] 
                                         >> __VExpandSel_LoShift_2));
                    __Vtemp_1[11U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(0x0000000cU) 
                                          + __VExpandSel_WordIdx_2)] 
                                        << __VExpandSel_HiShift_2) 
                                       & __VExpandSel_HiMask_2) 
                                      | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                         [((IData)(0x0000000bU) 
                                           + __VExpandSel_WordIdx_2)] 
                                         >> __VExpandSel_LoShift_2));
                    __Vtemp_1[12U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(0x0000000dU) 
                                          + __VExpandSel_WordIdx_2)] 
                                        << __VExpandSel_HiShift_2) 
                                       & __VExpandSel_HiMask_2) 
                                      | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                         [((IData)(0x0000000cU) 
                                           + __VExpandSel_WordIdx_2)] 
                                         >> __VExpandSel_LoShift_2));
                    __Vtemp_1[13U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(0x0000000eU) 
                                          + __VExpandSel_WordIdx_2)] 
                                        << __VExpandSel_HiShift_2) 
                                       & __VExpandSel_HiMask_2) 
                                      | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                         [((IData)(0x0000000dU) 
                                           + __VExpandSel_WordIdx_2)] 
                                         >> __VExpandSel_LoShift_2));
                    __Vtemp_1[14U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(0x0000000fU) 
                                          + __VExpandSel_WordIdx_2)] 
                                        << __VExpandSel_HiShift_2) 
                                       & __VExpandSel_HiMask_2) 
                                      | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                         [((IData)(0x0000000eU) 
                                           + __VExpandSel_WordIdx_2)] 
                                         >> __VExpandSel_LoShift_2));
                    __Vtemp_1[15U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(0x00000010U) 
                                          + __VExpandSel_WordIdx_2)] 
                                        << __VExpandSel_HiShift_2) 
                                       & __VExpandSel_HiMask_2) 
                                      | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                         [((IData)(0x0000000fU) 
                                           + __VExpandSel_WordIdx_2)] 
                                         >> __VExpandSel_LoShift_2));
                    __Vtemp_1[16U] = (((vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                        [((IData)(0x00000011U) 
                                          + __VExpandSel_WordIdx_2)] 
                                        << __VExpandSel_HiShift_2) 
                                       & __VExpandSel_HiMask_2) 
                                      | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                         [((IData)(0x00000010U) 
                                           + __VExpandSel_WordIdx_2)] 
                                         >> __VExpandSel_LoShift_2));
                    __Vtemp_1[17U] = (((((0x00000011U 
                                          <= __VExpandSel_WordIdx_2)
                                          ? 0U : vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                         [((IData)(0x00000012U) 
                                           + __VExpandSel_WordIdx_2)]) 
                                        << __VExpandSel_HiShift_2) 
                                       & __VExpandSel_HiMask_2) 
                                      | (vlSymsp->TOP__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif.ret
                                         [((IData)(0x00000011U) 
                                           + __VExpandSel_WordIdx_2)] 
                                         >> __VExpandSel_LoShift_2));
                } else {
                    VL_ASSIGN_W(548, __Vtemp_1, Variane_testharness__ConstPool__CONST_h523eb417_0);
                }
                __Vtask_sample_rec__6__r[0U] = __Vtemp_1[0U];
                __Vtask_sample_rec__6__r[1U] = __Vtemp_1[1U];
                __Vtask_sample_rec__6__r[2U] = __Vtemp_1[2U];
                __Vtask_sample_rec__6__r[3U] = __Vtemp_1[3U];
                __Vtask_sample_rec__6__r[4U] = __Vtemp_1[4U];
                __Vtask_sample_rec__6__r[5U] = __Vtemp_1[5U];
                __Vtask_sample_rec__6__r[6U] = __Vtemp_1[6U];
                __Vtask_sample_rec__6__r[7U] = __Vtemp_1[7U];
                __Vtask_sample_rec__6__r[8U] = __Vtemp_1[8U];
                __Vtask_sample_rec__6__r[9U] = __Vtemp_1[9U];
                __Vtask_sample_rec__6__r[10U] = __Vtemp_1[10U];
                __Vtask_sample_rec__6__r[11U] = __Vtemp_1[11U];
                __Vtask_sample_rec__6__r[12U] = __Vtemp_1[12U];
                __Vtask_sample_rec__6__r[13U] = __Vtemp_1[13U];
                __Vtask_sample_rec__6__r[14U] = __Vtemp_1[14U];
                __Vtask_sample_rec__6__r[15U] = __Vtemp_1[15U];
                __Vtask_sample_rec__6__r[16U] = __Vtemp_1[16U];
                __Vtask_sample_rec__6__r[17U] = (0x0000000fU 
                                                 & __Vtemp_1[17U]);
                for (int __Vi0 = 0; __Vi0 < 3; ++__Vi0) {
                    __Vtask_sample_rec__6__src[__Vi0] = 0;
                }
                for (int __Vi0 = 0; __Vi0 < 3; ++__Vi0) {
                    __Vtask_sample_rec__6__sv[__Vi0] = 0;
                }
                __Vfunc_is_rs1_fpr__7__op = (0x000000ffU 
                                             & (__Vtask_sample_rec__6__r[13U] 
                                                >> 1U));
                __Vfunc_is_rs1_fpr__7__Vfuncout = 0;
                __Vfunc_is_rs1_fpr__7__Vfuncout = (
                                                   (((((((((0x6bU 
                                                            <= (IData)(__Vfunc_is_rs1_fpr__7__op)) 
                                                           && (0x72U 
                                                               >= (IData)(__Vfunc_is_rs1_fpr__7__op))) 
                                                          || (0x73U 
                                                              == (IData)(__Vfunc_is_rs1_fpr__7__op))) 
                                                         || (0x75U 
                                                             == (IData)(__Vfunc_is_rs1_fpr__7__op))) 
                                                        || (0x76U 
                                                            == (IData)(__Vfunc_is_rs1_fpr__7__op))) 
                                                       || (0x77U 
                                                           == (IData)(__Vfunc_is_rs1_fpr__7__op))) 
                                                      || (0x79U 
                                                          == (IData)(__Vfunc_is_rs1_fpr__7__op))) 
                                                     || (0x7aU 
                                                         == (IData)(__Vfunc_is_rs1_fpr__7__op))) 
                                                    || ((0x7bU 
                                                         <= (IData)(__Vfunc_is_rs1_fpr__7__op)) 
                                                        && (0x89U 
                                                            >= (IData)(__Vfunc_is_rs1_fpr__7__op)))) 
                                                   || (0xb7U 
                                                       == (IData)(__Vfunc_is_rs1_fpr__7__op)));
                __Vtask_sample_rec__6____VlefCall_0__is_rs1_fpr 
                    = __Vfunc_is_rs1_fpr__7__Vfuncout;
                __Vtask_sample_rec__6__sv[0U] = __Vtask_sample_rec__6____VlefCall_0__is_rs1_fpr;
                __Vtask_sample_rec__6__src[0U] = (((QData)((IData)(__Vtask_sample_rec__6__r[12U])) 
                                                   << 0x0000002fU) 
                                                  | (((QData)((IData)(__Vtask_sample_rec__6__r[11U])) 
                                                      << 0x0000000fU) 
                                                     | ((QData)((IData)(__Vtask_sample_rec__6__r[10U])) 
                                                        >> 0x00000011U)));
                __Vfunc_is_rs2_fpr__8__op = (0x000000ffU 
                                             & (__Vtask_sample_rec__6__r[13U] 
                                                >> 1U));
                __Vfunc_is_rs2_fpr__8__Vfuncout = 0;
                __Vfunc_is_rs2_fpr__8__Vfuncout = (
                                                   (((((((0x65U 
                                                          <= (IData)(__Vfunc_is_rs2_fpr__8__op)) 
                                                         && (0x68U 
                                                             >= (IData)(__Vfunc_is_rs2_fpr__8__op))) 
                                                        || ((0x69U 
                                                             <= (IData)(__Vfunc_is_rs2_fpr__8__op)) 
                                                            && (0x6dU 
                                                                >= (IData)(__Vfunc_is_rs2_fpr__8__op)))) 
                                                       || ((0x6fU 
                                                            <= (IData)(__Vfunc_is_rs2_fpr__8__op)) 
                                                           && (0x72U 
                                                               >= (IData)(__Vfunc_is_rs2_fpr__8__op)))) 
                                                      || (0x75U 
                                                          == (IData)(__Vfunc_is_rs2_fpr__8__op))) 
                                                     || ((0x76U 
                                                          <= (IData)(__Vfunc_is_rs2_fpr__8__op)) 
                                                         && (0x77U 
                                                             >= (IData)(__Vfunc_is_rs2_fpr__8__op)))) 
                                                    || (0x79U 
                                                        == (IData)(__Vfunc_is_rs2_fpr__8__op))) 
                                                   || ((0x7bU 
                                                        <= (IData)(__Vfunc_is_rs2_fpr__8__op)) 
                                                       && (0x89U 
                                                           >= (IData)(__Vfunc_is_rs2_fpr__8__op))));
                __Vtask_sample_rec__6____VlefCall_1__is_rs2_fpr 
                    = __Vfunc_is_rs2_fpr__8__Vfuncout;
                __Vtask_sample_rec__6__sv[1U] = __Vtask_sample_rec__6____VlefCall_1__is_rs2_fpr;
                __Vtask_sample_rec__6__src[1U] = (((QData)((IData)(__Vtask_sample_rec__6__r[10U])) 
                                                   << 0x0000002fU) 
                                                  | (((QData)((IData)(__Vtask_sample_rec__6__r[9U])) 
                                                      << 0x0000000fU) 
                                                     | ((QData)((IData)(__Vtask_sample_rec__6__r[8U])) 
                                                        >> 0x00000011U)));
                __Vfunc_is_imm_fpr__9__op = (0x000000ffU 
                                             & (__Vtask_sample_rec__6__r[13U] 
                                                >> 1U));
                __Vfunc_is_imm_fpr__9__Vfuncout = 0;
                __Vfunc_is_imm_fpr__9__Vfuncout = (
                                                   (((0x69U 
                                                      <= (IData)(__Vfunc_is_imm_fpr__9__op)) 
                                                     && (0x6aU 
                                                         >= (IData)(__Vfunc_is_imm_fpr__9__op))) 
                                                    || ((0x6fU 
                                                         <= (IData)(__Vfunc_is_imm_fpr__9__op)) 
                                                        && (0x72U 
                                                            >= (IData)(__Vfunc_is_imm_fpr__9__op)))) 
                                                   || ((0x86U 
                                                        <= (IData)(__Vfunc_is_imm_fpr__9__op)) 
                                                       && (0x89U 
                                                           >= (IData)(__Vfunc_is_imm_fpr__9__op))));
                __Vtask_sample_rec__6____VlefCall_2__is_imm_fpr 
                    = __Vfunc_is_imm_fpr__9__Vfuncout;
                __Vtask_sample_rec__6__sv[2U] = __Vtask_sample_rec__6____VlefCall_2__is_imm_fpr;
                __Vtask_sample_rec__6__src[2U] = (((QData)((IData)(__Vtask_sample_rec__6__r[8U])) 
                                                   << 0x0000002fU) 
                                                  | (((QData)((IData)(__Vtask_sample_rec__6__r[7U])) 
                                                      << 0x0000000fU) 
                                                     | ((QData)((IData)(__Vtask_sample_rec__6__r[6U])) 
                                                        >> 0x00000011U)));
                if ((0x0082U == (0x000001ffU & (__Vtask_sample_rec__6__r[13U] 
                                                >> 0x00000014U)))) {
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_d_ext_mem_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 170)->__VnoInFunc_sample(vlSymsp, 
                                                                                (0x000001ffU 
                                                                                & (__Vtask_sample_rec__6__r[13U] 
                                                                                >> 0x00000014U)), 
                                                                                (((QData)((IData)(__Vtask_sample_rec__6__r[2U])) 
                                                                                << 0x00000033U) 
                                                                                | (((QData)((IData)(__Vtask_sample_rec__6__r[1U])) 
                                                                                << 0x00000013U) 
                                                                                | ((QData)((IData)(__Vtask_sample_rec__6__r[0U])) 
                                                                                >> 0x0000000dU))));
                }
                if (((__Vtask_sample_rec__6__r[12U] 
                      >> 0x00000011U) & (0x08300000U 
                                         == (0x1ff00000U 
                                             & __Vtask_sample_rec__6__r[13U])))) {
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_d_ext_mem_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 171)->__VnoInFunc_sample(vlSymsp, 
                                                                                (0x000001ffU 
                                                                                & (__Vtask_sample_rec__6__r[13U] 
                                                                                >> 0x00000014U)), 
                                                                                (((QData)((IData)(__Vtask_sample_rec__6__r[10U])) 
                                                                                << 0x0000002fU) 
                                                                                | (((QData)((IData)(__Vtask_sample_rec__6__r[9U])) 
                                                                                << 0x0000000fU) 
                                                                                | ((QData)((IData)(__Vtask_sample_rec__6__r[8U])) 
                                                                                >> 0x00000011U))));
                }
                if (((0x0088U <= (0x000001ffU & (__Vtask_sample_rec__6__r[13U] 
                                                 >> 0x00000014U))) 
                     & (0x008cU >= (0x000001ffU & (__Vtask_sample_rec__6__r[13U] 
                                                   >> 0x00000014U))))) {
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_d_ext_arith_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 174)->__VnoInFunc_sample(vlSymsp, 
                                                                                (0x000001ffU 
                                                                                & (__Vtask_sample_rec__6__r[13U] 
                                                                                >> 0x00000014U)), 
                                                                                (7U 
                                                                                & (__Vtask_sample_rec__6__r[0U] 
                                                                                >> 3U)), 0x0aU, 0U, 
                                                                                (0x0000001fU 
                                                                                & (__Vtask_sample_rec__6__r[0U] 
                                                                                >> 6U)));
                    if ((0x00020000U & __Vtask_sample_rec__6__r[12U])) {
                        __Vtask_sample_rec__6__unnamedblk1__DOT__k = 0U;
                        __Vtask_sample_rec__6__unnamedblk1__DOT__k = 0U;
                        while (VL_GTS_III(32, 3U, __Vtask_sample_rec__6__unnamedblk1__DOT__k)) {
                            if (((2U >= (3U & __Vtask_sample_rec__6__unnamedblk1__DOT__k)) 
                                 && __Vtask_sample_rec__6__sv
                                 [(3U & __Vtask_sample_rec__6__unnamedblk1__DOT__k)])) {
                                __Vfunc_f64_cls__13__b 
                                    = ((2U >= (3U & __Vtask_sample_rec__6__unnamedblk1__DOT__k))
                                        ? __Vtask_sample_rec__6__src
                                       [(3U & __Vtask_sample_rec__6__unnamedblk1__DOT__k)]
                                        : 0ULL);
                                {
                                    __Vfunc_f64_cls__13__Vfuncout = 0;
                                    __Vfunc_f64_cls__13__s = 0;
                                    __Vfunc_f64_cls__13__e = 0;
                                    __Vfunc_f64_cls__13__m = 0;
                                    __Vfunc_f64_cls__13__s 
                                        = (1U & (IData)(
                                                        (__Vfunc_f64_cls__13__b 
                                                         >> 0x3fU)));
                                    __Vfunc_f64_cls__13__e 
                                        = (0x000007ffU 
                                           & (IData)(
                                                     (__Vfunc_f64_cls__13__b 
                                                      >> 0x34U)));
                                    __Vfunc_f64_cls__13__m 
                                        = (0x000fffffffffffffULL 
                                           & __Vfunc_f64_cls__13__b);
                                    if (((0U == (IData)(__Vfunc_f64_cls__13__e)) 
                                         & (0ULL == __Vfunc_f64_cls__13__m))) {
                                        __Vfunc_f64_cls__13__Vfuncout 
                                            = ((IData)(__Vfunc_f64_cls__13__s)
                                                ? 1U
                                                : 0U);
                                        goto __Vlabel0;
                                    }
                                    if (((0x07ffU == (IData)(__Vfunc_f64_cls__13__e)) 
                                         & (0ULL == __Vfunc_f64_cls__13__m))) {
                                        __Vfunc_f64_cls__13__Vfuncout 
                                            = ((IData)(__Vfunc_f64_cls__13__s)
                                                ? 5U
                                                : 4U);
                                        goto __Vlabel0;
                                    }
                                    if ((0x07ffU == (IData)(__Vfunc_f64_cls__13__e))) {
                                        __Vfunc_f64_cls__13__Vfuncout 
                                            = ((1U 
                                                & (IData)(
                                                          (__Vfunc_f64_cls__13__m 
                                                           >> 0x33U)))
                                                ? 6U
                                                : 7U);
                                        goto __Vlabel0;
                                    }
                                    if ((0U == (IData)(__Vfunc_f64_cls__13__e))) {
                                        __Vfunc_f64_cls__13__Vfuncout 
                                            = ((1ULL 
                                                == __Vfunc_f64_cls__13__m)
                                                ? 8U
                                                : 9U);
                                        goto __Vlabel0;
                                    }
                                    if ((0x3ff0000000000000ULL 
                                         == (0x7fffffffffffffffULL 
                                             & __Vfunc_f64_cls__13__b))) {
                                        __Vfunc_f64_cls__13__Vfuncout 
                                            = ((IData)(__Vfunc_f64_cls__13__s)
                                                ? 3U
                                                : 2U);
                                        goto __Vlabel0;
                                    }
                                    __Vfunc_f64_cls__13__Vfuncout = 0x0aU;
                                    __Vlabel0: ;
                                }
                                __Vtask_sample_rec__6____VlefCall_3__f64_cls 
                                    = __Vfunc_f64_cls__13__Vfuncout;
                                VL_NULL_CHECK(vlSelfRef.__PVT__cg_d_ext_arith_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 176)->__VnoInFunc_sample(vlSymsp, 
                                                                                (0x000001ffU 
                                                                                & (__Vtask_sample_rec__6__r[13U] 
                                                                                >> 0x00000014U)), 
                                                                                (7U 
                                                                                & (__Vtask_sample_rec__6__r[0U] 
                                                                                >> 3U)), (IData)(__Vtask_sample_rec__6____VlefCall_3__f64_cls), 1U, 
                                                                                (0x0000001fU 
                                                                                & (__Vtask_sample_rec__6__r[0U] 
                                                                                >> 6U)));
                            }
                            __Vtask_sample_rec__6__unnamedblk1__DOT__k 
                                = ((IData)(1U) + __Vtask_sample_rec__6__unnamedblk1__DOT__k);
                        }
                    }
                }
                if (((0x0084U <= (0x000001ffU & (__Vtask_sample_rec__6__r[13U] 
                                                 >> 0x00000014U))) 
                     & (0x0087U >= (0x000001ffU & (__Vtask_sample_rec__6__r[13U] 
                                                   >> 0x00000014U))))) {
                    __Vfunc_fma_disc_d__15__res = (
                                                   ((QData)((IData)(__Vtask_sample_rec__6__r[2U])) 
                                                    << 0x00000033U) 
                                                   | (((QData)((IData)(__Vtask_sample_rec__6__r[1U])) 
                                                       << 0x00000013U) 
                                                      | ((QData)((IData)(__Vtask_sample_rec__6__r[0U])) 
                                                         >> 0x0000000dU)));
                    __Vfunc_fma_disc_d__15__c = (((QData)((IData)(__Vtask_sample_rec__6__r[8U])) 
                                                  << 0x0000002fU) 
                                                 | (((QData)((IData)(__Vtask_sample_rec__6__r[7U])) 
                                                     << 0x0000000fU) 
                                                    | ((QData)((IData)(__Vtask_sample_rec__6__r[6U])) 
                                                       >> 0x00000011U)));
                    __Vfunc_fma_disc_d__15__b = (((QData)((IData)(__Vtask_sample_rec__6__r[10U])) 
                                                  << 0x0000002fU) 
                                                 | (((QData)((IData)(__Vtask_sample_rec__6__r[9U])) 
                                                     << 0x0000000fU) 
                                                    | ((QData)((IData)(__Vtask_sample_rec__6__r[8U])) 
                                                       >> 0x00000011U)));
                    __Vfunc_fma_disc_d__15__a = (((QData)((IData)(__Vtask_sample_rec__6__r[12U])) 
                                                  << 0x0000002fU) 
                                                 | (((QData)((IData)(__Vtask_sample_rec__6__r[11U])) 
                                                     << 0x0000000fU) 
                                                    | ((QData)((IData)(__Vtask_sample_rec__6__r[10U])) 
                                                       >> 0x00000011U)));
                    __Vfunc_fma_disc_d__15__mn = (0x000001ffU 
                                                  & (__Vtask_sample_rec__6__r[13U] 
                                                     >> 0x00000014U));
                    {
                        __Vfunc_fma_disc_d__15__Vfuncout = 0U;
                        __Vfunc_fma_disc_d__15__p = 0.0;
                        __Vfunc_fma_disc_d__15__u = 0.0;
                        __Vfunc_is_nan64__16__b = __Vfunc_fma_disc_d__15__a;
                        __Vfunc_is_nan64__16__Vfuncout = 0U;
                        __Vfunc_is_nan64__16__Vfuncout 
                            = (IData)(((0x7ff0000000000000ULL 
                                        == (0x7ff0000000000000ULL 
                                            & __Vfunc_is_nan64__16__b)) 
                                       & (0ULL != (0x000fffffffffffffULL 
                                                   & __Vfunc_is_nan64__16__b))));
                        __Vfunc_fma_disc_d__15____VlefCall_0__is_nan64 
                            = __Vfunc_is_nan64__16__Vfuncout;
                        __Vfunc_is_nan64__17__b = __Vfunc_fma_disc_d__15__b;
                        __Vfunc_is_nan64__17__Vfuncout = 0U;
                        __Vfunc_is_nan64__17__Vfuncout 
                            = (IData)(((0x7ff0000000000000ULL 
                                        == (0x7ff0000000000000ULL 
                                            & __Vfunc_is_nan64__17__b)) 
                                       & (0ULL != (0x000fffffffffffffULL 
                                                   & __Vfunc_is_nan64__17__b))));
                        __Vfunc_fma_disc_d__15____VlefCall_1__is_nan64 
                            = __Vfunc_is_nan64__17__Vfuncout;
                        __Vfunc_is_nan64__18__b = __Vfunc_fma_disc_d__15__c;
                        __Vfunc_is_nan64__18__Vfuncout = 0U;
                        __Vfunc_is_nan64__18__Vfuncout 
                            = (IData)(((0x7ff0000000000000ULL 
                                        == (0x7ff0000000000000ULL 
                                            & __Vfunc_is_nan64__18__b)) 
                                       & (0ULL != (0x000fffffffffffffULL 
                                                   & __Vfunc_is_nan64__18__b))));
                        __Vfunc_fma_disc_d__15____VlefCall_2__is_nan64 
                            = __Vfunc_is_nan64__18__Vfuncout;
                        __Vfunc_is_nan64__19__b = __Vfunc_fma_disc_d__15__res;
                        __Vfunc_is_nan64__19__Vfuncout = 0U;
                        __Vfunc_is_nan64__19__Vfuncout 
                            = (IData)(((0x7ff0000000000000ULL 
                                        == (0x7ff0000000000000ULL 
                                            & __Vfunc_is_nan64__19__b)) 
                                       & (0ULL != (0x000fffffffffffffULL 
                                                   & __Vfunc_is_nan64__19__b))));
                        __Vfunc_fma_disc_d__15____VlefCall_3__is_nan64 
                            = __Vfunc_is_nan64__19__Vfuncout;
                        if (((((IData)(__Vfunc_fma_disc_d__15____VlefCall_0__is_nan64) 
                               | (IData)(__Vfunc_fma_disc_d__15____VlefCall_1__is_nan64)) 
                              | (IData)(__Vfunc_fma_disc_d__15____VlefCall_2__is_nan64)) 
                             | (IData)(__Vfunc_fma_disc_d__15____VlefCall_3__is_nan64))) {
                            __Vfunc_fma_disc_d__15__Vfuncout = 0U;
                            goto __Vlabel1;
                        }
                        __Vfunc_fma_disc_d__15__p = 
                            (VL_CVT_D_Q(__Vfunc_fma_disc_d__15__a) 
                             * VL_CVT_D_Q(__Vfunc_fma_disc_d__15__b));
                        __Vfunc_fma_disc_d__15__u = 
                            ((0x0084U == (IData)(__Vfunc_fma_disc_d__15__mn))
                              ? (__Vfunc_fma_disc_d__15__p 
                                 + VL_CVT_D_Q(__Vfunc_fma_disc_d__15__c))
                              : ((0x0085U == (IData)(__Vfunc_fma_disc_d__15__mn))
                                  ? (__Vfunc_fma_disc_d__15__p 
                                     - VL_CVT_D_Q(__Vfunc_fma_disc_d__15__c))
                                  : ((0x0086U == (IData)(__Vfunc_fma_disc_d__15__mn))
                                      ? ((- __Vfunc_fma_disc_d__15__p) 
                                         + VL_CVT_D_Q(__Vfunc_fma_disc_d__15__c))
                                      : ((- __Vfunc_fma_disc_d__15__p) 
                                         - VL_CVT_D_Q(__Vfunc_fma_disc_d__15__c)))));
                        __Vfunc_fma_disc_d__15__Vfuncout 
                            = (VL_CVT_Q_D(__Vfunc_fma_disc_d__15__u) 
                               != __Vfunc_fma_disc_d__15__res);
                        __Vlabel1: ;
                    }
                    __Vtask_sample_rec__6____VlefCall_4__fma_disc_d 
                        = __Vfunc_fma_disc_d__15__Vfuncout;
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_d_ext_fma_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 180)->__VnoInFunc_sample(vlSymsp, 
                                                                                (0x000001ffU 
                                                                                & (__Vtask_sample_rec__6__r[13U] 
                                                                                >> 0x00000014U)), 
                                                                                (7U 
                                                                                & (__Vtask_sample_rec__6__r[0U] 
                                                                                >> 3U)), 
                                                                                (((__Vtask_sample_rec__6__r[12U] 
                                                                                >> 0x00000011U) 
                                                                                & (0U 
                                                                                == 
                                                                                (7U 
                                                                                & (__Vtask_sample_rec__6__r[0U] 
                                                                                >> 3U)))) 
                                                                                & (IData)(__Vtask_sample_rec__6____VlefCall_4__fma_disc_d)));
                }
                if ((((((((((0x0094U == (0x000001ffU 
                                         & (__Vtask_sample_rec__6__r[13U] 
                                            >> 0x00000014U))) 
                            | (0x0095U == (0x000001ffU 
                                           & (__Vtask_sample_rec__6__r[13U] 
                                              >> 0x00000014U)))) 
                           | (0x0096U == (0x000001ffU 
                                          & (__Vtask_sample_rec__6__r[13U] 
                                             >> 0x00000014U)))) 
                          | (0x0097U == (0x000001ffU 
                                         & (__Vtask_sample_rec__6__r[13U] 
                                            >> 0x00000014U)))) 
                         | (0x0090U == (0x000001ffU 
                                        & (__Vtask_sample_rec__6__r[13U] 
                                           >> 0x00000014U)))) 
                        | (0x0091U == (0x000001ffU 
                                       & (__Vtask_sample_rec__6__r[13U] 
                                          >> 0x00000014U)))) 
                       | (0x008dU == (0x000001ffU & 
                                      (__Vtask_sample_rec__6__r[13U] 
                                       >> 0x00000014U)))) 
                      | (0x008eU == (0x000001ffU & 
                                     (__Vtask_sample_rec__6__r[13U] 
                                      >> 0x00000014U)))) 
                     | (0x008fU == (0x000001ffU & (__Vtask_sample_rec__6__r[13U] 
                                                   >> 0x00000014U))))) {
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_d_ext_misc_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 184)->__VnoInFunc_sample(vlSymsp, 
                                                                                (0x000001ffU 
                                                                                & (__Vtask_sample_rec__6__r[13U] 
                                                                                >> 0x00000014U)), 0x0aU, 0U);
                    if ((0x00020000U & __Vtask_sample_rec__6__r[12U])) {
                        __Vtask_sample_rec__6__unnamedblk2__DOT__k = 0U;
                        __Vtask_sample_rec__6__unnamedblk2__DOT__k = 0U;
                        while (VL_GTS_III(32, 3U, __Vtask_sample_rec__6__unnamedblk2__DOT__k)) {
                            if (((2U >= (3U & __Vtask_sample_rec__6__unnamedblk2__DOT__k)) 
                                 && __Vtask_sample_rec__6__sv
                                 [(3U & __Vtask_sample_rec__6__unnamedblk2__DOT__k)])) {
                                __Vfunc_f64_cls__22__b 
                                    = ((2U >= (3U & __Vtask_sample_rec__6__unnamedblk2__DOT__k))
                                        ? __Vtask_sample_rec__6__src
                                       [(3U & __Vtask_sample_rec__6__unnamedblk2__DOT__k)]
                                        : 0ULL);
                                {
                                    __Vfunc_f64_cls__22__Vfuncout = 0;
                                    __Vfunc_f64_cls__22__s = 0;
                                    __Vfunc_f64_cls__22__e = 0;
                                    __Vfunc_f64_cls__22__m = 0;
                                    __Vfunc_f64_cls__22__s 
                                        = (1U & (IData)(
                                                        (__Vfunc_f64_cls__22__b 
                                                         >> 0x3fU)));
                                    __Vfunc_f64_cls__22__e 
                                        = (0x000007ffU 
                                           & (IData)(
                                                     (__Vfunc_f64_cls__22__b 
                                                      >> 0x34U)));
                                    __Vfunc_f64_cls__22__m 
                                        = (0x000fffffffffffffULL 
                                           & __Vfunc_f64_cls__22__b);
                                    if (((0U == (IData)(__Vfunc_f64_cls__22__e)) 
                                         & (0ULL == __Vfunc_f64_cls__22__m))) {
                                        __Vfunc_f64_cls__22__Vfuncout 
                                            = ((IData)(__Vfunc_f64_cls__22__s)
                                                ? 1U
                                                : 0U);
                                        goto __Vlabel2;
                                    }
                                    if (((0x07ffU == (IData)(__Vfunc_f64_cls__22__e)) 
                                         & (0ULL == __Vfunc_f64_cls__22__m))) {
                                        __Vfunc_f64_cls__22__Vfuncout 
                                            = ((IData)(__Vfunc_f64_cls__22__s)
                                                ? 5U
                                                : 4U);
                                        goto __Vlabel2;
                                    }
                                    if ((0x07ffU == (IData)(__Vfunc_f64_cls__22__e))) {
                                        __Vfunc_f64_cls__22__Vfuncout 
                                            = ((1U 
                                                & (IData)(
                                                          (__Vfunc_f64_cls__22__m 
                                                           >> 0x33U)))
                                                ? 6U
                                                : 7U);
                                        goto __Vlabel2;
                                    }
                                    if ((0U == (IData)(__Vfunc_f64_cls__22__e))) {
                                        __Vfunc_f64_cls__22__Vfuncout 
                                            = ((1ULL 
                                                == __Vfunc_f64_cls__22__m)
                                                ? 8U
                                                : 9U);
                                        goto __Vlabel2;
                                    }
                                    if ((0x3ff0000000000000ULL 
                                         == (0x7fffffffffffffffULL 
                                             & __Vfunc_f64_cls__22__b))) {
                                        __Vfunc_f64_cls__22__Vfuncout 
                                            = ((IData)(__Vfunc_f64_cls__22__s)
                                                ? 3U
                                                : 2U);
                                        goto __Vlabel2;
                                    }
                                    __Vfunc_f64_cls__22__Vfuncout = 0x0aU;
                                    __Vlabel2: ;
                                }
                                __Vtask_sample_rec__6____VlefCall_5__f64_cls 
                                    = __Vfunc_f64_cls__22__Vfuncout;
                                VL_NULL_CHECK(vlSelfRef.__PVT__cg_d_ext_misc_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 186)->__VnoInFunc_sample(vlSymsp, 
                                                                                (0x000001ffU 
                                                                                & (__Vtask_sample_rec__6__r[13U] 
                                                                                >> 0x00000014U)), (IData)(__Vtask_sample_rec__6____VlefCall_5__f64_cls), 1U);
                            }
                            __Vtask_sample_rec__6__unnamedblk2__DOT__k 
                                = ((IData)(1U) + __Vtask_sample_rec__6__unnamedblk2__DOT__k);
                        }
                    }
                }
                if (((((((((((((0x0098U == (0x000001ffU 
                                            & (__Vtask_sample_rec__6__r[13U] 
                                               >> 0x00000014U))) 
                               | (0x0099U == (0x000001ffU 
                                              & (__Vtask_sample_rec__6__r[13U] 
                                                 >> 0x00000014U)))) 
                              | (0x009aU == (0x000001ffU 
                                             & (__Vtask_sample_rec__6__r[13U] 
                                                >> 0x00000014U)))) 
                             | (0x009bU == (0x000001ffU 
                                            & (__Vtask_sample_rec__6__r[13U] 
                                               >> 0x00000014U)))) 
                            | (0x009cU == (0x000001ffU 
                                           & (__Vtask_sample_rec__6__r[13U] 
                                              >> 0x00000014U)))) 
                           | (0x009dU == (0x000001ffU 
                                          & (__Vtask_sample_rec__6__r[13U] 
                                             >> 0x00000014U)))) 
                          | (0x009eU == (0x000001ffU 
                                         & (__Vtask_sample_rec__6__r[13U] 
                                            >> 0x00000014U)))) 
                         | (0x009fU == (0x000001ffU 
                                        & (__Vtask_sample_rec__6__r[13U] 
                                           >> 0x00000014U)))) 
                        | (0x0092U == (0x000001ffU 
                                       & (__Vtask_sample_rec__6__r[13U] 
                                          >> 0x00000014U)))) 
                       | (0x0093U == (0x000001ffU & 
                                      (__Vtask_sample_rec__6__r[13U] 
                                       >> 0x00000014U)))) 
                      | (0x00a0U == (0x000001ffU & 
                                     (__Vtask_sample_rec__6__r[13U] 
                                      >> 0x00000014U)))) 
                     | (0x00a1U == (0x000001ffU & (__Vtask_sample_rec__6__r[13U] 
                                                   >> 0x00000014U))))) {
                    __Vtask_sample_rec__6__unnamedblk3__DOT__is_int = 0U;
                    __Vtask_sample_rec__6__unnamedblk3__DOT__sgn = 0U;
                    __Vtask_sample_rec__6__unnamedblk3__DOT__rm_s = 0U;
                    __Vtask_sample_rec__6__unnamedblk3__DOT__bm = 0;
                    __Vtask_sample_rec__6__unnamedblk3__DOT__is_int 
                        = ((((((((0x0098U == (0x000001ffU 
                                              & (__Vtask_sample_rec__6__r[13U] 
                                                 >> 0x00000014U))) 
                                 | (0x0099U == (0x000001ffU 
                                                & (__Vtask_sample_rec__6__r[13U] 
                                                   >> 0x00000014U)))) 
                                | (0x009aU == (0x000001ffU 
                                               & (__Vtask_sample_rec__6__r[13U] 
                                                  >> 0x00000014U)))) 
                               | (0x009bU == (0x000001ffU 
                                              & (__Vtask_sample_rec__6__r[13U] 
                                                 >> 0x00000014U)))) 
                              | (0x009cU == (0x000001ffU 
                                             & (__Vtask_sample_rec__6__r[13U] 
                                                >> 0x00000014U)))) 
                             | (0x009dU == (0x000001ffU 
                                            & (__Vtask_sample_rec__6__r[13U] 
                                               >> 0x00000014U)))) 
                            | (0x009eU == (0x000001ffU 
                                           & (__Vtask_sample_rec__6__r[13U] 
                                              >> 0x00000014U)))) 
                           | (0x009fU == (0x000001ffU 
                                          & (__Vtask_sample_rec__6__r[13U] 
                                             >> 0x00000014U))));
                    __Vtask_sample_rec__6__unnamedblk3__DOT__sgn 
                        = ((((0x0098U == (0x000001ffU 
                                          & (__Vtask_sample_rec__6__r[13U] 
                                             >> 0x00000014U))) 
                             | (0x009aU == (0x000001ffU 
                                            & (__Vtask_sample_rec__6__r[13U] 
                                               >> 0x00000014U)))) 
                            | (0x009cU == (0x000001ffU 
                                           & (__Vtask_sample_rec__6__r[13U] 
                                              >> 0x00000014U)))) 
                           | (0x009eU == (0x000001ffU 
                                          & (__Vtask_sample_rec__6__r[13U] 
                                             >> 0x00000014U))));
                    __Vtask_sample_rec__6__unnamedblk3__DOT__rm_s 
                        = (((((((0x0098U == (0x000001ffU 
                                             & (__Vtask_sample_rec__6__r[13U] 
                                                >> 0x00000014U))) 
                                | (0x0099U == (0x000001ffU 
                                               & (__Vtask_sample_rec__6__r[13U] 
                                                  >> 0x00000014U)))) 
                               | (0x009aU == (0x000001ffU 
                                              & (__Vtask_sample_rec__6__r[13U] 
                                                 >> 0x00000014U)))) 
                              | (0x009bU == (0x000001ffU 
                                             & (__Vtask_sample_rec__6__r[13U] 
                                                >> 0x00000014U)))) 
                             | (0x009eU == (0x000001ffU 
                                            & (__Vtask_sample_rec__6__r[13U] 
                                               >> 0x00000014U)))) 
                            | (0x009fU == (0x000001ffU 
                                           & (__Vtask_sample_rec__6__r[13U] 
                                              >> 0x00000014U)))) 
                           | (0x0092U == (0x000001ffU 
                                          & (__Vtask_sample_rec__6__r[13U] 
                                             >> 0x00000014U))));
                    if ((0x00020000U & __Vtask_sample_rec__6__r[12U])) {
                        __Vfunc_bnd_mask__24__ff = 
                            (0x0000001fU & (__Vtask_sample_rec__6__r[0U] 
                                            >> 6U));
                        __Vfunc_bnd_mask__24__res = 
                            (((QData)((IData)(__Vtask_sample_rec__6__r[2U])) 
                              << 0x00000033U) | (((QData)((IData)(__Vtask_sample_rec__6__r[1U])) 
                                                  << 0x00000013U) 
                                                 | ((QData)((IData)(__Vtask_sample_rec__6__r[0U])) 
                                                    >> 0x0000000dU)));
                        __Vfunc_bnd_mask__24__src = 
                            (((QData)((IData)(__Vtask_sample_rec__6__r[12U])) 
                              << 0x0000002fU) | (((QData)((IData)(__Vtask_sample_rec__6__r[11U])) 
                                                  << 0x0000000fU) 
                                                 | ((QData)((IData)(__Vtask_sample_rec__6__r[10U])) 
                                                    >> 0x00000011U)));
                        __Vfunc_bnd_mask__24__mn = 
                            (0x000001ffU & (__Vtask_sample_rec__6__r[13U] 
                                            >> 0x00000014U));
                        {
                            __Vfunc_bnd_mask__24__Vfuncout = 0;
                            __Vfunc_bnd_mask__24__m = 0;
                            __Vfunc_bnd_mask__24__m = 0U;
                            if (((((0x0098U == (IData)(__Vfunc_bnd_mask__24__mn)) 
                                   || (0x0099U == (IData)(__Vfunc_bnd_mask__24__mn))) 
                                  || (0x009aU == (IData)(__Vfunc_bnd_mask__24__mn))) 
                                 || (0x009bU == (IData)(__Vfunc_bnd_mask__24__mn)))) {
                                __Vfunc_is_nan64__25__b 
                                    = __Vfunc_bnd_mask__24__src;
                                __Vfunc_is_nan64__25__Vfuncout = 0U;
                                __Vfunc_is_nan64__25__Vfuncout 
                                    = (IData)(((0x7ff0000000000000ULL 
                                                == 
                                                (0x7ff0000000000000ULL 
                                                 & __Vfunc_is_nan64__25__b)) 
                                               & (0ULL 
                                                  != 
                                                  (0x000fffffffffffffULL 
                                                   & __Vfunc_is_nan64__25__b))));
                                __Vfunc_bnd_mask__24____VlefCall_0__is_nan64 
                                    = __Vfunc_is_nan64__25__Vfuncout;
                                if (__Vfunc_bnd_mask__24____VlefCall_0__is_nan64) {
                                    __Vfunc_bnd_mask__24__Vfuncout = 0U;
                                    goto __Vlabel3;
                                }
                                if ((0ULL == (0x7fffffffffffffffULL 
                                              & __Vfunc_bnd_mask__24__src))) {
                                    __Vfunc_bnd_mask__24__m 
                                        = (1U | (IData)(__Vfunc_bnd_mask__24__m));
                                    __Vfunc_bnd_mask__24__Vfuncout 
                                        = __Vfunc_bnd_mask__24__m;
                                    goto __Vlabel3;
                                }
                                if ((0x00000010U & (IData)(__Vfunc_bnd_mask__24__ff))) {
                                    __Vfunc_bnd_mask__24__m 
                                        = (8U | (IData)(__Vfunc_bnd_mask__24__m));
                                    __Vfunc_bnd_mask__24__Vfuncout 
                                        = __Vfunc_bnd_mask__24__m;
                                    goto __Vlabel3;
                                }
                                __Vfunc_bnd_mask__24__m 
                                    = ((9U & (IData)(__Vfunc_bnd_mask__24__m)) 
                                       | (((0x0098U 
                                            == (IData)(__Vfunc_bnd_mask__24__mn))
                                            ? (((0x000000007fffffffULL 
                                                 == __Vfunc_bnd_mask__24__res) 
                                                << 1U) 
                                               | (0xffffffff80000000ULL 
                                                  == __Vfunc_bnd_mask__24__res))
                                            : ((0x0099U 
                                                == (IData)(__Vfunc_bnd_mask__24__mn))
                                                ? (
                                                   ((0xffffffffffffffffULL 
                                                     == __Vfunc_bnd_mask__24__res) 
                                                    << 1U) 
                                                   | (0ULL 
                                                      == __Vfunc_bnd_mask__24__res))
                                                : (
                                                   (0x009aU 
                                                    == (IData)(__Vfunc_bnd_mask__24__mn))
                                                    ? 
                                                   (((0x7fffffffffffffffULL 
                                                      == __Vfunc_bnd_mask__24__res) 
                                                     << 1U) 
                                                    | (0x8000000000000000ULL 
                                                       == __Vfunc_bnd_mask__24__res))
                                                    : 
                                                   (((0xffffffffffffffffULL 
                                                      == __Vfunc_bnd_mask__24__res) 
                                                     << 1U) 
                                                    | (0ULL 
                                                       == __Vfunc_bnd_mask__24__res))))) 
                                          << 1U));
                            } else if ((0x009cU == (IData)(__Vfunc_bnd_mask__24__mn))) {
                                __Vfunc_bnd_mask__24__m 
                                    = ((0x0cU & (IData)(__Vfunc_bnd_mask__24__m)) 
                                       | (((0x80000000U 
                                            == (IData)(__Vfunc_bnd_mask__24__src)) 
                                           << 1U) | 
                                          (0U == (IData)(__Vfunc_bnd_mask__24__src))));
                                __Vfunc_bnd_mask__24__m 
                                    = ((0x0bU & (IData)(__Vfunc_bnd_mask__24__m)) 
                                       | ((0x7fffffffU 
                                           == (IData)(__Vfunc_bnd_mask__24__src)) 
                                          << 2U));
                            } else if ((0x009dU == (IData)(__Vfunc_bnd_mask__24__mn))) {
                                __Vfunc_bnd_mask__24__m 
                                    = ((0x0cU & (IData)(__Vfunc_bnd_mask__24__m)) 
                                       | (((0U == (IData)(__Vfunc_bnd_mask__24__src)) 
                                           << 1U) | 
                                          (0U == (IData)(__Vfunc_bnd_mask__24__src))));
                                __Vfunc_bnd_mask__24__m 
                                    = ((0x0bU & (IData)(__Vfunc_bnd_mask__24__m)) 
                                       | ((0xffffffffU 
                                           == (IData)(__Vfunc_bnd_mask__24__src)) 
                                          << 2U));
                            } else if ((0x009eU == (IData)(__Vfunc_bnd_mask__24__mn))) {
                                __Vfunc_bnd_mask__24__m 
                                    = ((8U & (IData)(__Vfunc_bnd_mask__24__m)) 
                                       | (((0x7fffffffffffffffULL 
                                            == __Vfunc_bnd_mask__24__src) 
                                           << 2U) | 
                                          (((0x8000000000000000ULL 
                                             == __Vfunc_bnd_mask__24__src) 
                                            << 1U) 
                                           | (0ULL 
                                              == __Vfunc_bnd_mask__24__src))));
                            } else if ((0x009fU == (IData)(__Vfunc_bnd_mask__24__mn))) {
                                __Vfunc_bnd_mask__24__m 
                                    = ((8U & (IData)(__Vfunc_bnd_mask__24__m)) 
                                       | (((0xffffffffffffffffULL 
                                            == __Vfunc_bnd_mask__24__src) 
                                           << 2U) | 
                                          (((0ULL == __Vfunc_bnd_mask__24__src) 
                                            << 1U) 
                                           | (0ULL 
                                              == __Vfunc_bnd_mask__24__src))));
                            }
                            __Vfunc_bnd_mask__24__Vfuncout 
                                = __Vfunc_bnd_mask__24__m;
                            __Vlabel3: ;
                        }
                        __Vtask_sample_rec__6____VlefCall_6__bnd_mask 
                            = __Vfunc_bnd_mask__24__Vfuncout;
                        __Vtask_sample_rec__6____VlefCond_7 
                            = __Vtask_sample_rec__6____VlefCall_6__bnd_mask;
                    } else {
                        __Vtask_sample_rec__6____VlefCond_7 = 0U;
                    }
                    __Vtask_sample_rec__6__unnamedblk3__DOT__bm 
                        = __Vtask_sample_rec__6____VlefCond_7;
                    VL_NULL_CHECK(vlSelfRef.__PVT__cg_d_ext_conv_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 197)->__VnoInFunc_sample(vlSymsp, 
                                                                                (0x000001ffU 
                                                                                & (__Vtask_sample_rec__6__r[13U] 
                                                                                >> 0x00000014U)), (IData)(__Vtask_sample_rec__6__unnamedblk3__DOT__sgn), __Vtask_sample_rec__6__unnamedblk3__DOT__is_int, 
                                                                                (7U 
                                                                                & (__Vtask_sample_rec__6__r[0U] 
                                                                                >> 3U)), (IData)(__Vtask_sample_rec__6__unnamedblk3__DOT__rm_s), 0U, 0U);
                    __Vtask_sample_rec__6__unnamedblk3__DOT__unnamedblk4__DOT__k = 0U;
                    __Vtask_sample_rec__6__unnamedblk3__DOT__unnamedblk4__DOT__k = 0U;
                    while (VL_GTS_III(32, 4U, __Vtask_sample_rec__6__unnamedblk3__DOT__unnamedblk4__DOT__k)) {
                        if ((1U & ((IData)(__Vtask_sample_rec__6__unnamedblk3__DOT__bm) 
                                   >> (3U & __Vtask_sample_rec__6__unnamedblk3__DOT__unnamedblk4__DOT__k)))) {
                            VL_NULL_CHECK(vlSelfRef.__PVT__cg_d_ext_conv_i, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/d_ext_cov.sv", 199)->__VnoInFunc_sample(vlSymsp, 
                                                                                (0x000001ffU 
                                                                                & (__Vtask_sample_rec__6__r[13U] 
                                                                                >> 0x00000014U)), (IData)(__Vtask_sample_rec__6__unnamedblk3__DOT__sgn), __Vtask_sample_rec__6__unnamedblk3__DOT__is_int, 
                                                                                (7U 
                                                                                & (__Vtask_sample_rec__6__r[0U] 
                                                                                >> 3U)), (IData)(__Vtask_sample_rec__6__unnamedblk3__DOT__rm_s), __Vtask_sample_rec__6__unnamedblk3__DOT__unnamedblk4__DOT__k, 1U);
                        }
                        __Vtask_sample_rec__6__unnamedblk3__DOT__unnamedblk4__DOT__k 
                            = ((IData)(1U) + __Vtask_sample_rec__6__unnamedblk3__DOT__unnamedblk4__DOT__k);
                    }
                }
            }
            vlSelfRef.__PVT__unnamedblk5__DOT__i = 
                ((IData)(1U) + vlSelfRef.__PVT__unnamedblk5__DOT__i);
        }
    }
}
