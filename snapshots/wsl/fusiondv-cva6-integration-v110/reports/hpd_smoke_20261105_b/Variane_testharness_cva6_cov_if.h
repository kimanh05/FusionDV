// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Variane_testharness.h for the primary calling header

#ifndef VERILATED_VARIANE_TESTHARNESS_CVA6_COV_IF_H_
#define VERILATED_VARIANE_TESTHARNESS_CVA6_COV_IF_H_  // guard

#include "verilated.h"
#include "verilated_cov.h"
#include "verilated_covergroup.h"


class Variane_testharness__Syms;

class alignas(VL_CACHE_LINE_BYTES) Variane_testharness_cva6_cov_if final {
  public:

    // DESIGN SPECIFIC STATE
    CData/*0:0*/ clk;
    CData/*0:0*/ rst_n;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_21;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_22;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_23;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_154;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_171;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_190;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_191;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_430;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_607;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_714;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_715;
    CData/*1:0*/ __VdfgRegularize_h6e95ff9d_0_1188;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2558;
    CData/*1:0*/ __VdfgRegularize_h6e95ff9d_0_2773;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2774;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2779;
    CData/*7:0*/ __VdfgRegularize_h6e95ff9d_0_2786;
    SData/*9:0*/ __VdfgRegularize_h6e95ff9d_0_1187;
    VlWide<8>/*234:0*/ __VdfgRegularize_h6e95ff9d_0_258;
    VlWide<35>/*1095:0*/ ret;
    VlWide<89>/*2821:0*/ st;
    QData/*63:0*/ __VdfgRegularize_h6e95ff9d_0_81;
    QData/*63:0*/ __VdfgRegularize_h6e95ff9d_0_1179;
    QData/*63:0*/ __VdfgRegularize_h6e95ff9d_0_1918;

    // INTERNAL VARIABLES
    Variane_testharness__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Variane_testharness_cva6_cov_if();
    ~Variane_testharness_cva6_cov_if();
    void ctor(Variane_testharness__Syms* symsp, const char* namep);
    void dtor();
    VL_UNCOPYABLE(Variane_testharness_cva6_cov_if);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
    void __vlCoverInsert(uint32_t* countp, bool enable, bool localCounter, const char* filenamep, int lineno, int column,
        const char* hierp, const char* pagep, const char* commentp, const char* linescovp,
        const char* fsmVarp, const char* fsmFromp, const char* fsmTop, const char* fsmTagp);
};


#endif  // guard
