// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Variane_testharness.h for the primary calling header

#ifndef VERILATED_VARIANE_TESTHARNESS_INTERRUPT_COV_H_
#define VERILATED_VARIANE_TESTHARNESS_INTERRUPT_COV_H_  // guard

#include "verilated.h"
#include "verilated_cov.h"
#include "verilated_covergroup.h"
class Variane_testharness_interrupt_cov__03a__03acg_interrupt;


class Variane_testharness__Syms;

class alignas(VL_CACHE_LINE_BYTES) Variane_testharness_interrupt_cov final {
  public:

    // DESIGN SPECIFIC STATE
    CData/*5:0*/ __VlemCall_2__expected_winner;
    CData/*0:0*/ __PVT__unnamedblk2__DOT__trap_irq;
    CData/*2:0*/ __PVT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__c;
    CData/*0:0*/ __PVT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__took;
    CData/*2:0*/ __PVT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__unnamedblk5__DOT__g;
    CData/*2:0*/ __PVT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__unnamedblk5__DOT__m;
    CData/*5:0*/ __PVT__unnamedblk2__DOT__unnamedblk6__DOT__ps;
    CData/*0:0*/ __PVT__unnamedblk2__DOT__unnamedblk6__DOT__unnamedblk8__DOT__to_s;
    IData/*31:0*/ __PVT__unnamedblk2__DOT__unnamedblk3__DOT__k;
    IData/*31:0*/ __PVT__unnamedblk2__DOT__unnamedblk6__DOT__k;
    IData/*31:0*/ __PVT__unnamedblk2__DOT__unnamedblk9__DOT__k;
    QData/*63:0*/ __VlemCall_3__pend_vec;
    QData/*63:0*/ __VlemCall_1__pend_vec;
    QData/*63:0*/ __VlemCall_0__pend_vec;
    QData/*63:0*/ __PVT__unnamedblk2__DOT__unnamedblk6__DOT__pe;
    VlUnpacked<CData/*2:0*/, 6> __PVT__cls_q;
    VlUnpacked<IData/*31:0*/, 6> __PVT__hold;
    VlUnpacked<CData/*0:0*/, 6> __PVT__hold_done;
    VlUnpacked<CData/*0:0*/, 6> __PVT__taken_wait;
    VlUnpacked<IData/*31:0*/, 6> __PVT__clr_cnt;
    VlClassRef<Variane_testharness_interrupt_cov__03a__03acg_interrupt> __PVT__cg_interrupt_i;

    // INTERNAL VARIABLES
    Variane_testharness__Syms* vlSymsp;
    const char* vlNamep;

    // PARAMETERS
    static constexpr VlUnpacked<CData/*5:0*/, 6> __PVT__SRC_CODE = {{
        1U, 3U, 5U, 7U, 9U, 0x0bU
    }};

    // CONSTRUCTORS
    Variane_testharness_interrupt_cov();
    ~Variane_testharness_interrupt_cov();
    void ctor(Variane_testharness__Syms* symsp, const char* namep);
    void dtor();
    VL_UNCOPYABLE(Variane_testharness_interrupt_cov);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
    void __vlCoverInsert(uint32_t* countp, bool enable, bool localCounter, const char* filenamep, int lineno, int column,
        const char* hierp, const char* pagep, const char* commentp, const char* linescovp,
        const char* fsmVarp, const char* fsmFromp, const char* fsmTop, const char* fsmTagp);
};


#endif  // guard
