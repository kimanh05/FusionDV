// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Variane_testharness.h for the primary calling header

#ifndef VERILATED_VARIANE_TESTHARNESS_PRIVILEGE_COV_H_
#define VERILATED_VARIANE_TESTHARNESS_PRIVILEGE_COV_H_  // guard

#include "verilated.h"
#include "verilated_cov.h"
#include "verilated_covergroup.h"
class Variane_testharness_privilege_cov__03a__03acg_privilege;


class Variane_testharness__Syms;

class alignas(VL_CACHE_LINE_BYTES) Variane_testharness_privilege_cov final {
  public:

    // DESIGN SPECIFIC STATE
    CData/*0:0*/ __PVT__pend_v;
    CData/*0:0*/ __PVT__pend_is_xret;
    CData/*0:0*/ __PVT__pend_is_mret;
    CData/*0:0*/ __PVT__pend_mprv;
    CData/*1:0*/ __PVT__pend_pre;
    CData/*2:0*/ __PVT__unnamedblk1__DOT__ts;
    CData/*2:0*/ __PVT__unnamedblk1__DOT__xr;
    CData/*1:0*/ __PVT__unnamedblk1__DOT__post;
    CData/*0:0*/ __PVT__unnamedblk1__DOT__unnamedblk2__DOT__oblig;
    std::string __Vtask_dev_note__1__msg;
    VlClassRef<Variane_testharness_privilege_cov__03a__03acg_privilege> __PVT__cg_privilege_i;

    // INTERNAL VARIABLES
    Variane_testharness__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Variane_testharness_privilege_cov();
    ~Variane_testharness_privilege_cov();
    void ctor(Variane_testharness__Syms* symsp, const char* namep);
    void dtor();
    VL_UNCOPYABLE(Variane_testharness_privilege_cov);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
    void __vlCoverInsert(uint32_t* countp, bool enable, bool localCounter, const char* filenamep, int lineno, int column,
        const char* hierp, const char* pagep, const char* commentp, const char* linescovp,
        const char* fsmVarp, const char* fsmFromp, const char* fsmTop, const char* fsmTagp);
};


#endif  // guard
