// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Variane_testharness.h for the primary calling header

#ifndef VERILATED_VARIANE_TESTHARNESS_EXCEPTION_COV_H_
#define VERILATED_VARIANE_TESTHARNESS_EXCEPTION_COV_H_  // guard

#include "verilated.h"
#include "verilated_cov.h"
#include "verilated_covergroup.h"
class Variane_testharness_exception_cov__03a__03acg_exception;


class Variane_testharness__Syms;

class alignas(VL_CACHE_LINE_BYTES) Variane_testharness_exception_cov final {
  public:

    // DESIGN SPECIFIC STATE
    CData/*0:0*/ __VlemCall_19__is_mem;
    CData/*0:0*/ __VlemCall_18__is_mem;
    CData/*0:0*/ __VlemCall_17__is_mem;
    CData/*0:0*/ __VlemCall_16__is_mem;
    CData/*0:0*/ __VlemCall_15__is_mem;
    CData/*0:0*/ __VlemCall_13__is_atomic;
    CData/*3:0*/ __VlemCond_12;
    CData/*0:0*/ __VlemCall_11__is_sc;
    CData/*0:0*/ __VlemCall_10__is_any_store;
    CData/*0:0*/ __VlemCall_9__is_amo_rmw;
    CData/*0:0*/ __VlemCall_8__is_sc;
    CData/*0:0*/ __VlemCall_7__is_any_store;
    CData/*0:0*/ __VlemCall_6__is_lr;
    CData/*0:0*/ __VlemCall_5__is_fp_load;
    CData/*0:0*/ __VlemCall_4__is_load_mn;
    CData/*0:0*/ __VlemCall_3__is_lr;
    CData/*0:0*/ __VlemCall_1__is_atomic;
    CData/*0:0*/ __VlemCall_0__is_mem;
    CData/*0:0*/ __PVT__post_v;
    CData/*0:0*/ __PVT__sfx_v;
    CData/*0:0*/ __PVT__sfx_hit;
    CData/*0:0*/ __PVT__unnamedblk1__DOT__to_s;
    CData/*2:0*/ __PVT__unnamedblk1__DOT__tc;
    CData/*2:0*/ __PVT__unnamedblk2__DOT__unnamedblk3__DOT__le;
    CData/*3:0*/ __PVT__unnamedblk2__DOT__unnamedblk4__DOT__se;
    CData/*7:0*/ __PVT__unnamedblk2__DOT__unnamedblk5__DOT__hook;
    CData/*0:0*/ __PVT__unnamedblk2__DOT__unnamedblk5__DOT__mis;
    CData/*0:0*/ __PVT__unnamedblk2__DOT__unnamedblk5__DOT__page;
    CData/*0:0*/ __PVT__unnamedblk2__DOT__unnamedblk5__DOT__acc;
    CData/*5:0*/ __PVT__unnamedblk2__DOT__unnamedblk5__DOT__unnamedblk6__DOT__exp;
    SData/*8:0*/ __PVT__unnamedblk2__DOT__m;
    IData/*31:0*/ __VlemCall_14__mem_size_log2;
    IData/*31:0*/ __PVT__sfx_cnt;
    IData/*31:0*/ __PVT__unnamedblk2__DOT__unnamedblk4__DOT__ci;
    IData/*31:0*/ __PVT__unnamedblk2__DOT__unnamedblk5__DOT__sz;
    QData/*63:0*/ __VlemCond_2;
    VlWide<22>/*690:0*/ __PVT__pt;
    QData/*52:0*/ __PVT__sfx_gran;
    QData/*63:0*/ __PVT__unnamedblk1__DOT__tv;
    QData/*63:0*/ __PVT__unnamedblk1__DOT__enc;
    QData/*63:0*/ __PVT__unnamedblk1__DOT__va;
    VlWide<22>/*690:0*/ __PVT__unnamedblk2__DOT__t;
    std::string __Vtask_dev_note__17__msg;
    std::string __Vtask_dev_note__18__msg;
    std::string __Vtask_dev_note__19__msg;
    std::string __Vtask_dev_note__30__msg;
    VlClassRef<Variane_testharness_exception_cov__03a__03acg_exception> __PVT__cg_exception_i;

    // INTERNAL VARIABLES
    Variane_testharness__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Variane_testharness_exception_cov();
    ~Variane_testharness_exception_cov();
    void ctor(Variane_testharness__Syms* symsp, const char* namep);
    void dtor();
    VL_UNCOPYABLE(Variane_testharness_exception_cov);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
    void __vlCoverInsert(uint32_t* countp, bool enable, bool localCounter, const char* filenamep, int lineno, int column,
        const char* hierp, const char* pagep, const char* commentp, const char* linescovp,
        const char* fsmVarp, const char* fsmFromp, const char* fsmTop, const char* fsmTagp);
};


#endif  // guard
