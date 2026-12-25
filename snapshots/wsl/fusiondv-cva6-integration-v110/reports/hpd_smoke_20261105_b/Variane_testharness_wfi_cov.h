// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Variane_testharness.h for the primary calling header

#ifndef VERILATED_VARIANE_TESTHARNESS_WFI_COV_H_
#define VERILATED_VARIANE_TESTHARNESS_WFI_COV_H_  // guard

#include "verilated.h"
#include "verilated_cov.h"
#include "verilated_covergroup.h"
class Variane_testharness_wfi_cov__03a__03acg_wfi;


class Variane_testharness__Syms;

class alignas(VL_CACHE_LINE_BYTES) Variane_testharness_wfi_cov final {
  public:

    // DESIGN SPECIFIC STATE
    CData/*0:0*/ __PVT__unnamedblk1__DOT__ev;
    CData/*0:0*/ __PVT__unnamedblk1__DOT__retired;
    CData/*0:0*/ __PVT__unnamedblk1__DOT__illegal;
    CData/*0:0*/ __PVT__unnamedblk1__DOT__pend;
    CData/*1:0*/ __PVT__unnamedblk1__DOT__p;
    CData/*2:0*/ __PVT__unnamedblk1__DOT__ws;
    CData/*1:0*/ __PVT__unnamedblk1__DOT__ts;
    CData/*2:0*/ __PVT__unnamedblk1__DOT__tw;
    VlWide<18>/*547:0*/ __PVT__unnamedblk1__DOT__r;
    VlClassRef<Variane_testharness_wfi_cov__03a__03acg_wfi> __PVT__cg_wfi_i;

    // INTERNAL VARIABLES
    Variane_testharness__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Variane_testharness_wfi_cov();
    ~Variane_testharness_wfi_cov();
    void ctor(Variane_testharness__Syms* symsp, const char* namep);
    void dtor();
    VL_UNCOPYABLE(Variane_testharness_wfi_cov);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
    void __vlCoverInsert(uint32_t* countp, bool enable, bool localCounter, const char* filenamep, int lineno, int column,
        const char* hierp, const char* pagep, const char* commentp, const char* linescovp,
        const char* fsmVarp, const char* fsmFromp, const char* fsmTop, const char* fsmTagp);
};


#endif  // guard
