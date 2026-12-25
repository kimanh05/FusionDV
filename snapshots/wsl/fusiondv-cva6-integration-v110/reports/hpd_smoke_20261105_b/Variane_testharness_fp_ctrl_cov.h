// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Variane_testharness.h for the primary calling header

#ifndef VERILATED_VARIANE_TESTHARNESS_FP_CTRL_COV_H_
#define VERILATED_VARIANE_TESTHARNESS_FP_CTRL_COV_H_  // guard

#include "verilated.h"
#include "verilated_cov.h"
#include "verilated_covergroup.h"
class Variane_testharness_fp_ctrl_cov__03a__03acg_fp_ctrl;


class Variane_testharness__Syms;

class alignas(VL_CACHE_LINE_BYTES) Variane_testharness_fp_ctrl_cov final {
  public:

    // DESIGN SPECIFIC STATE
    CData/*0:0*/ __VlemCall_2__is_fp_mn;
    CData/*0:0*/ __VlemCall_1__is_fp_mn;
    CData/*7:0*/ __PVT__last_wr_val;
    CData/*0:0*/ __PVT__last_wr_vld;
    CData/*2:0*/ __PVT__unnamedblk1__DOT__unnamedblk2__DOT__al;
    CData/*0:0*/ __PVT__unnamedblk1__DOT__unnamedblk2__DOT__reads;
    CData/*0:0*/ __PVT__unnamedblk1__DOT__unnamedblk2__DOT__writes;
    CData/*2:0*/ __PVT__unnamedblk1__DOT__unnamedblk2__DOT__rmv;
    CData/*4:0*/ __PVT__unnamedblk1__DOT__unnamedblk2__DOT__ffv;
    SData/*11:0*/ __PVT__last_wr_csr;
    IData/*31:0*/ __VlemCall_0__walk_code;
    IData/*31:0*/ __PVT__unnamedblk1__DOT__unnamedblk3__DOT__i;
    VlWide<10>/*293:0*/ __PVT__unnamedblk1__DOT__c;
    VlWide<18>/*547:0*/ __PVT__unnamedblk1__DOT__unnamedblk3__DOT__unnamedblk4__DOT__r;
    VlClassRef<Variane_testharness_fp_ctrl_cov__03a__03acg_fp_ctrl> __PVT__cg_fp_ctrl_i;

    // INTERNAL VARIABLES
    Variane_testharness__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Variane_testharness_fp_ctrl_cov();
    ~Variane_testharness_fp_ctrl_cov();
    void ctor(Variane_testharness__Syms* symsp, const char* namep);
    void dtor();
    VL_UNCOPYABLE(Variane_testharness_fp_ctrl_cov);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
    void __vlCoverInsert(uint32_t* countp, bool enable, bool localCounter, const char* filenamep, int lineno, int column,
        const char* hierp, const char* pagep, const char* commentp, const char* linescovp,
        const char* fsmVarp, const char* fsmFromp, const char* fsmTop, const char* fsmTagp);
};


#endif  // guard
