// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Variane_testharness.h for the primary calling header

#ifndef VERILATED_VARIANE_TESTHARNESS_AXI_BUS__A40_AB40_AC4_AD40_H_
#define VERILATED_VARIANE_TESTHARNESS_AXI_BUS__A40_AB40_AC4_AD40_H_  // guard

#include "verilated.h"
#include "verilated_cov.h"
#include "verilated_covergroup.h"


class Variane_testharness__Syms;

class alignas(VL_CACHE_LINE_BYTES) Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40 final {
  public:

    // DESIGN SPECIFIC STATE
    CData/*0:0*/ aw_ready;
    CData/*0:0*/ w_ready;
    CData/*0:0*/ ar_ready;
    CData/*1:0*/ __VdfgRegularize_h6e95ff9d_0_501;
    CData/*2:0*/ __VdfgRegularize_h6e95ff9d_0_936;
    CData/*2:0*/ __VdfgRegularize_h6e95ff9d_0_937;
    CData/*2:0*/ __VdfgRegularize_h6e95ff9d_0_938;
    CData/*2:0*/ __VdfgRegularize_h6e95ff9d_0_939;
    CData/*2:0*/ __VdfgRegularize_h6e95ff9d_0_940;
    CData/*2:0*/ __VdfgRegularize_h6e95ff9d_0_941;
    CData/*2:0*/ __VdfgRegularize_h6e95ff9d_0_942;
    CData/*2:0*/ __VdfgRegularize_h6e95ff9d_0_943;
    CData/*2:0*/ __VdfgRegularize_h6e95ff9d_0_944;
    CData/*2:0*/ __VdfgRegularize_h6e95ff9d_0_945;
    CData/*2:0*/ __VdfgRegularize_h6e95ff9d_0_946;
    CData/*2:0*/ __VdfgRegularize_h6e95ff9d_0_947;
    CData/*2:0*/ __VdfgRegularize_h6e95ff9d_0_948;
    CData/*2:0*/ __VdfgRegularize_h6e95ff9d_0_949;
    CData/*2:0*/ __VdfgRegularize_h6e95ff9d_0_950;
    CData/*2:0*/ __VdfgRegularize_h6e95ff9d_0_951;
    CData/*3:0*/ __VdfgRegularize_h6e95ff9d_0_2062;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2574;
    CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2575;
    CData/*3:0*/ __VdfgRegularize_h6e95ff9d_0_2618;
    CData/*3:0*/ __VdfgRegularize_h6e95ff9d_0_2620;
    IData/*31:0*/ __VdfgRegularize_h6e95ff9d_0_53;
    VlWide<10>/*305:0*/ __VdfgRegularize_h6e95ff9d_0_1026;
    VlWide<30>/*940:0*/ __VdfgRegularize_h6e95ff9d_0_1365;
    VlWide<6>/*167:0*/ __VdfgRegularize_h6e95ff9d_0_2611;

    // INTERNAL VARIABLES
    Variane_testharness__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40();
    ~Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40();
    void ctor(Variane_testharness__Syms* symsp, const char* namep);
    void dtor();
    VL_UNCOPYABLE(Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
    void __vlCoverInsert(uint32_t* countp, bool enable, bool localCounter, const char* filenamep, int lineno, int column,
        const char* hierp, const char* pagep, const char* commentp, const char* linescovp,
        const char* fsmVarp, const char* fsmFromp, const char* fsmTop, const char* fsmTagp);
};


#endif  // guard
