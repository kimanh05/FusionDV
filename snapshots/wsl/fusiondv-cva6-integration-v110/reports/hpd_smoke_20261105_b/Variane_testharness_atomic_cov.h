// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Variane_testharness.h for the primary calling header

#ifndef VERILATED_VARIANE_TESTHARNESS_ATOMIC_COV_H_
#define VERILATED_VARIANE_TESTHARNESS_ATOMIC_COV_H_  // guard

#include "verilated.h"
#include "verilated_cov.h"
#include "verilated_covergroup.h"
class Variane_testharness_atomic_cov__03a__03acg_atomic;
class Variane_testharness_atomic_cov__03a__03acg_atomic_permission;


class Variane_testharness__Syms;

class alignas(VL_CACHE_LINE_BYTES) Variane_testharness_atomic_cov final {
  public:

    // DESIGN SPECIFIC STATE
    CData/*0:0*/ __VlemCall_1__is_atomic;
    CData/*0:0*/ __VlemCall_0__is_atomic;
    IData/*31:0*/ __PVT__unnamedblk1__DOT__i;
    VlClassRef<Variane_testharness_atomic_cov__03a__03acg_atomic> __PVT__cg_atomic_i;
    VlClassRef<Variane_testharness_atomic_cov__03a__03acg_atomic_permission> __PVT__cg_atomic_permission_i;

    // INTERNAL VARIABLES
    Variane_testharness__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Variane_testharness_atomic_cov();
    ~Variane_testharness_atomic_cov();
    void ctor(Variane_testharness__Syms* symsp, const char* namep);
    void dtor();
    VL_UNCOPYABLE(Variane_testharness_atomic_cov);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
    void __vlCoverInsert(uint32_t* countp, bool enable, bool localCounter, const char* filenamep, int lineno, int column,
        const char* hierp, const char* pagep, const char* commentp, const char* linescovp,
        const char* fsmVarp, const char* fsmFromp, const char* fsmTop, const char* fsmTagp);
};


#endif  // guard
