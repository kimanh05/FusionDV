// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Variane_testharness.h for the primary calling header

#ifndef VERILATED_VARIANE_TESTHARNESS_CSR_COV_H_
#define VERILATED_VARIANE_TESTHARNESS_CSR_COV_H_  // guard

#include "verilated.h"
#include "verilated_cov.h"
#include "verilated_covergroup.h"
class Variane_testharness_csr_cov__03a__03acg_csr;


class Variane_testharness__Syms;

class alignas(VL_CACHE_LINE_BYTES) Variane_testharness_csr_cov final {
  public:

    // DESIGN SPECIFIC STATE
    CData/*0:0*/ __VlemCall_5__is_fp_mn;
    CData/*0:0*/ __VlemCall_4__is_mem;
    CData/*0:0*/ __VlemCall_3__is_fp_mn;
    CData/*0:0*/ __VlemCall_2__is_mem;
    CData/*1:0*/ __VlemCall_1__csr_class;
    CData/*1:0*/ __VlemCall_0__csr_class;
    CData/*0:0*/ __PVT__icache_touched;
    CData/*0:0*/ __PVT__dcache_touched;
    CData/*0:0*/ __PVT__irq_pe_q;
    CData/*1:0*/ __PVT__unnamedblk1__DOT__cak;
    CData/*0:0*/ __PVT__unnamedblk1__DOT__cval;
    CData/*0:0*/ __PVT__unnamedblk1__DOT__irq_pe;
    CData/*0:0*/ __PVT__unnamedblk1__DOT__unnamedblk2__DOT__touched;
    IData/*31:0*/ __PVT__unnamedblk1__DOT__unnamedblk3__DOT__i;
    VlWide<10>/*293:0*/ __PVT__unnamedblk1__DOT__c;
    QData/*63:0*/ __PVT__unnamedblk1__DOT__ms;
    VlWide<18>/*547:0*/ __PVT__unnamedblk1__DOT__unnamedblk3__DOT__unnamedblk4__DOT__r;
    VlClassRef<Variane_testharness_csr_cov__03a__03acg_csr> __PVT__cg_csr_i;

    // INTERNAL VARIABLES
    Variane_testharness__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Variane_testharness_csr_cov();
    ~Variane_testharness_csr_cov();
    void ctor(Variane_testharness__Syms* symsp, const char* namep);
    void dtor();
    VL_UNCOPYABLE(Variane_testharness_csr_cov);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
    void __vlCoverInsert(uint32_t* countp, bool enable, bool localCounter, const char* filenamep, int lineno, int column,
        const char* hierp, const char* pagep, const char* commentp, const char* linescovp,
        const char* fsmVarp, const char* fsmFromp, const char* fsmTop, const char* fsmTagp);
};


#endif  // guard
