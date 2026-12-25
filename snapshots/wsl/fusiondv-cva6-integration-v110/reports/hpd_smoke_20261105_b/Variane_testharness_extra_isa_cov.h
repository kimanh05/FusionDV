// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Variane_testharness.h for the primary calling header

#ifndef VERILATED_VARIANE_TESTHARNESS_EXTRA_ISA_COV_H_
#define VERILATED_VARIANE_TESTHARNESS_EXTRA_ISA_COV_H_  // guard

#include "verilated.h"
#include "verilated_cov.h"
#include "verilated_covergroup.h"
class Variane_testharness_extra_isa_cov__03a__03acg_extra_isa;


class Variane_testharness__Syms;

class alignas(VL_CACHE_LINE_BYTES) Variane_testharness_extra_isa_cov final {
  public:

    // DESIGN SPECIFIC STATE
    CData/*2:0*/ __VlemCall_3__bitpat;
    CData/*2:0*/ __VlemCall_2__int_cls;
    CData/*2:0*/ __VlemCall_1__bitpat;
    CData/*2:0*/ __VlemCall_0__int_cls;
    CData/*3:0*/ __PVT__unnamedblk1__DOT__unnamedblk2__DOT__eo;
    CData/*0:0*/ __PVT__unnamedblk1__DOT__unnamedblk2__DOT__zba;
    CData/*0:0*/ __PVT__unnamedblk1__DOT__unnamedblk2__DOT__zbb;
    CData/*0:0*/ __PVT__unnamedblk1__DOT__unnamedblk2__DOT__zbsc;
    CData/*0:0*/ __PVT__unnamedblk1__DOT__unnamedblk2__DOT__two_src;
    IData/*31:0*/ __PVT__unnamedblk1__DOT__i;
    VlWide<18>/*547:0*/ __PVT__unnamedblk1__DOT__unnamedblk2__DOT__r;
    VlClassRef<Variane_testharness_extra_isa_cov__03a__03acg_extra_isa> __PVT__cg_extra_isa_i;

    // INTERNAL VARIABLES
    Variane_testharness__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Variane_testharness_extra_isa_cov();
    ~Variane_testharness_extra_isa_cov();
    void ctor(Variane_testharness__Syms* symsp, const char* namep);
    void dtor();
    VL_UNCOPYABLE(Variane_testharness_extra_isa_cov);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
    void __vlCoverInsert(uint32_t* countp, bool enable, bool localCounter, const char* filenamep, int lineno, int column,
        const char* hierp, const char* pagep, const char* commentp, const char* linescovp,
        const char* fsmVarp, const char* fsmFromp, const char* fsmTop, const char* fsmTagp);
};


#endif  // guard
