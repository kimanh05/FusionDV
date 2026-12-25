// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Variane_testharness.h for the primary calling header

#ifndef VERILATED_VARIANE_TESTHARNESS_PERF_COV_H_
#define VERILATED_VARIANE_TESTHARNESS_PERF_COV_H_  // guard

#include "verilated.h"
#include "verilated_cov.h"
#include "verilated_covergroup.h"
class Variane_testharness_perf_cov__03a__03acg_perf;


class Variane_testharness__Syms;

class alignas(VL_CACHE_LINE_BYTES) Variane_testharness_perf_cov final {
  public:

    // DESIGN SPECIFIC STATE
    CData/*0:0*/ __PVT__last_cy_v;
    CData/*0:0*/ __PVT__last_ir_v;
    CData/*0:0*/ __PVT__unnamedblk2__DOT__unnamedblk3__DOT__rd;
    CData/*0:0*/ __PVT__unnamedblk2__DOT__unnamedblk3__DOT__wr;
    CData/*0:0*/ __PVT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__cy;
    CData/*0:0*/ __PVT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__mc;
    CData/*0:0*/ __PVT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk4__DOT__sc;
    CData/*0:0*/ __PVT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk6__DOT__gate;
    IData/*31:0*/ __PVT__inh_at_cy;
    IData/*31:0*/ __PVT__inh_at_ir;
    IData/*31:0*/ __PVT__mcounteren;
    IData/*31:0*/ __PVT__scounteren;
    IData/*31:0*/ __PVT__mcountinhibit;
    IData/*31:0*/ __PVT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk5__DOT__k;
    IData/*31:0*/ __PVT__unnamedblk2__DOT__unnamedblk3__DOT__unnamedblk6__DOT__k;
    QData/*63:0*/ __PVT__last_cy;
    QData/*63:0*/ __PVT__last_ir;
    VlWide<10>/*293:0*/ __PVT__unnamedblk2__DOT__c;
    VlUnpacked<CData/*0:0*/, 32> __PVT__hpm_wr_pend;
    VlClassRef<Variane_testharness_perf_cov__03a__03acg_perf> __PVT__cg_perf_i;

    // INTERNAL VARIABLES
    Variane_testharness__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Variane_testharness_perf_cov();
    ~Variane_testharness_perf_cov();
    void ctor(Variane_testharness__Syms* symsp, const char* namep);
    void dtor();
    VL_UNCOPYABLE(Variane_testharness_perf_cov);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
    void __vlCoverInsert(uint32_t* countp, bool enable, bool localCounter, const char* filenamep, int lineno, int column,
        const char* hierp, const char* pagep, const char* commentp, const char* linescovp,
        const char* fsmVarp, const char* fsmFromp, const char* fsmTop, const char* fsmTagp);
};


#endif  // guard
