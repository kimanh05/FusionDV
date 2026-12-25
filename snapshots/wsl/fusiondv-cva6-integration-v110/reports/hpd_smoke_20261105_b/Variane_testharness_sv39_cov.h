// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Variane_testharness.h for the primary calling header

#ifndef VERILATED_VARIANE_TESTHARNESS_SV39_COV_H_
#define VERILATED_VARIANE_TESTHARNESS_SV39_COV_H_  // guard

#include "verilated.h"
#include "verilated_cov.h"
#include "verilated_covergroup.h"
class Variane_testharness_sv39_cov__03a__03acg_sv39;


class Variane_testharness__Syms;

class alignas(VL_CACHE_LINE_BYTES) Variane_testharness_sv39_cov final {
  public:

    // DESIGN SPECIFIC STATE
    CData/*0:0*/ __VlemCall_4__is_mem;
    CData/*0:0*/ __VlemCall_3__noncanon;
    CData/*0:0*/ __VlemCall_2__is_mem;
    CData/*0:0*/ __PVT__first_cycle;
    CData/*0:0*/ __PVT__sw_pend;
    CData/*0:0*/ __PVT__pend_mis_v;
    CData/*2:0*/ __PVT__pend_mis;
    CData/*0:0*/ __PVT__pend_ad_v;
    CData/*2:0*/ __PVT__pend_ad;
    CData/*0:0*/ __PVT__pend_bad_v;
    CData/*0:0*/ __PVT__pend_bad_w1r0;
    CData/*0:0*/ __PVT__ptw_wrote;
    CData/*0:0*/ __PVT__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__da;
    CData/*0:0*/ __PVT__unnamedblk1__DOT__unnamedblk2__DOT__unnamedblk3__DOT__dp;
    CData/*0:0*/ __PVT__unnamedblk1__DOT__unnamedblk4__DOT__wr;
    IData/*31:0*/ __VlemCall_1__walk_code;
    IData/*31:0*/ __VlemCall_0__walk_code;
    IData/*31:0*/ __PVT__sfence_epoch;
    IData/*26:0*/ __PVT__pend_vpn;
    IData/*26:0*/ __PVT__unnamedblk1__DOT__unnamedblk6__DOT__vpn;
    IData/*26:0*/ __PVT__unnamedblk1__DOT__tlb_update_t_wrap__DOT__vpn;
    IData/*26:0*/ __PVT__unnamedblk1__DOT__unnamedblk8__DOT__vpn;
    IData/*31:0*/ __PVT__unnamedblk1__DOT__unnamedblk9__DOT__i;
    IData/*26:0*/ __PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__unnamedblk11__DOT__vpn;
    QData/*63:0*/ __PVT__sw_pre;
    QData/*63:0*/ __PVT__sw_wv;
    VlWide<10>/*293:0*/ __PVT__unnamedblk1__DOT__c;
    QData/*63:0*/ __PVT__unnamedblk1__DOT__unnamedblk2__DOT__post;
    QData/*63:0*/ __PVT__unnamedblk1__DOT__unnamedblk5__DOT__wv;
    QData/*63:0*/ __PVT__unnamedblk1__DOT__unnamedblk6__DOT__p;
    VlWide<4>/*119:0*/ __PVT__unnamedblk1__DOT__unnamedblk6__DOT__unnamedblk7__DOT__e;
    VlWide<4>/*109:0*/ __PVT__unnamedblk1__DOT__tlb_update_t_wrap__DOT__u;
    VlWide<18>/*547:0*/ __PVT__unnamedblk1__DOT__unnamedblk9__DOT__unnamedblk10__DOT__r;
    VlWide<18>/*547:0*/ __PVT__unnamedblk1__DOT__unnamedblk12__DOT__r;
    VlAssocArray<IData/*26:0*/, CData/*0:0*/> __PVT__vpn_bad;
    VlAssocArray<IData/*26:0*/, CData/*0:0*/> __PVT__vpn_w1r0;
    VlAssocArray<IData/*26:0*/, CData/*2:0*/> __PVT__ad_fault;
    VlAssocArray<QData/*55:0*/, IData/*26:0*/> __PVT__pa2vpn;
    VlAssocArray<IData/*26:0*/, IData/*31:0*/> __PVT__mod_epoch;
    VlAssocArray<IData/*26:0*/, VlWide<4>/*119:0*/> __PVT__vpn_map;
    VlAssocArray<IData/*26:0*/, QData/*63:0*/> __PVT__mod_pte;
    std::string __Vtask_dev_note__110__msg;
    VlClassRef<Variane_testharness_sv39_cov__03a__03acg_sv39> __PVT__cg_sv39_i;

    // INTERNAL VARIABLES
    Variane_testharness__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Variane_testharness_sv39_cov();
    ~Variane_testharness_sv39_cov();
    void ctor(Variane_testharness__Syms* symsp, const char* namep);
    void dtor();
    VL_UNCOPYABLE(Variane_testharness_sv39_cov);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
    void __vlCoverInsert(uint32_t* countp, bool enable, bool localCounter, const char* filenamep, int lineno, int column,
        const char* hierp, const char* pagep, const char* commentp, const char* linescovp,
        const char* fsmVarp, const char* fsmFromp, const char* fsmTop, const char* fsmTagp);
};


#endif  // guard
