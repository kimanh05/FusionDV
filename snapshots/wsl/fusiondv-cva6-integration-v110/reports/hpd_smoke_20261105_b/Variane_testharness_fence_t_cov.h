// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Variane_testharness.h for the primary calling header

#ifndef VERILATED_VARIANE_TESTHARNESS_FENCE_T_COV_H_
#define VERILATED_VARIANE_TESTHARNESS_FENCE_T_COV_H_  // guard

#include "verilated.h"
#include "verilated_cov.h"
#include "verilated_covergroup.h"
class Variane_testharness_fence_t_cov__03a__03acg_fence_t;


class Variane_testharness__Syms;

class alignas(VL_CACHE_LINE_BYTES) Variane_testharness_fence_t_cov final {
  public:

    // DESIGN SPECIFIC STATE
    CData/*2:0*/ __PVT__ft_q;
    CData/*0:0*/ __PVT__seq_v;
    CData/*0:0*/ __PVT__seq_st_wait;
    CData/*0:0*/ __PVT__seq_cache_busy;
    CData/*0:0*/ __PVT__seq_drain;
    CData/*0:0*/ __PVT__seq_flush;
    IData/*31:0*/ __VlemCall_0__walk_code;
    IData/*24:0*/ __PVT__unnamedblk1__DOT__unnamedblk2__DOT__f;
    VlWide<10>/*293:0*/ __PVT__unnamedblk1__DOT__c;
    VlWide<18>/*547:0*/ __PVT__unnamedblk1__DOT__h;
    VlAssocArray<IData/*24:0*/, CData/*0:0*/> __PVT__rand_pat;
    VlClassRef<Variane_testharness_fence_t_cov__03a__03acg_fence_t> __PVT__cg_fence_t_i;

    // INTERNAL VARIABLES
    Variane_testharness__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Variane_testharness_fence_t_cov();
    ~Variane_testharness_fence_t_cov();
    void ctor(Variane_testharness__Syms* symsp, const char* namep);
    void dtor();
    VL_UNCOPYABLE(Variane_testharness_fence_t_cov);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
    void __vlCoverInsert(uint32_t* countp, bool enable, bool localCounter, const char* filenamep, int lineno, int column,
        const char* hierp, const char* pagep, const char* commentp, const char* linescovp,
        const char* fsmVarp, const char* fsmFromp, const char* fsmTop, const char* fsmTagp);
};


#endif  // guard
