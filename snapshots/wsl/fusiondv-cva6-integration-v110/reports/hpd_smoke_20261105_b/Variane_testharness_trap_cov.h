// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Variane_testharness.h for the primary calling header

#ifndef VERILATED_VARIANE_TESTHARNESS_TRAP_COV_H_
#define VERILATED_VARIANE_TESTHARNESS_TRAP_COV_H_  // guard

#include "verilated.h"
#include "verilated_cov.h"
#include "verilated_covergroup.h"
class Variane_testharness_trap_cov__03a__03acg_trap_context;
class Variane_testharness_trap_cov__03a__03acg_trap_vector;


class Variane_testharness__Syms;

class alignas(VL_CACHE_LINE_BYTES) Variane_testharness_trap_cov final {
  public:

    // DESIGN SPECIFIC STATE
    CData/*2:0*/ __VlemCall_1__tval_class;
    CData/*2:0*/ __VlemCall_0__tval_class;
    CData/*0:0*/ __PVT__ctx_v;
    CData/*0:0*/ __PVT__vec_v;
    CData/*0:0*/ __PVT__vec_to_s;
    CData/*0:0*/ __PVT__vec_vect;
    CData/*1:0*/ __PVT__unnamedblk1__DOT__tc;
    CData/*0:0*/ __PVT__unnamedblk2__DOT__to_s;
    CData/*2:0*/ __PVT__unnamedblk2__DOT__unnamedblk3__DOT__ds;
    IData/*31:0*/ __VlemCall_2__walk_code;
    VlWide<22>/*690:0*/ __PVT__pt;
    QData/*63:0*/ __PVT__exp_pc;
    QData/*63:0*/ __PVT__exp_rtl;
    QData/*63:0*/ __PVT__unnamedblk1__DOT__hpc;
    QData/*63:0*/ __PVT__unnamedblk2__DOT__epc;
    QData/*63:0*/ __PVT__unnamedblk2__DOT__cause;
    QData/*63:0*/ __PVT__unnamedblk2__DOT__tval;
    QData/*63:0*/ __PVT__unnamedblk4__DOT__tvec;
    std::string __Vtask_dev_note__2__msg;
    VlClassRef<Variane_testharness_trap_cov__03a__03acg_trap_vector> __PVT__cg_trap_vector_i;
    VlClassRef<Variane_testharness_trap_cov__03a__03acg_trap_context> __PVT__cg_trap_context_i;

    // INTERNAL VARIABLES
    Variane_testharness__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Variane_testharness_trap_cov();
    ~Variane_testharness_trap_cov();
    void ctor(Variane_testharness__Syms* symsp, const char* namep);
    void dtor();
    VL_UNCOPYABLE(Variane_testharness_trap_cov);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
    void __vlCoverInsert(uint32_t* countp, bool enable, bool localCounter, const char* filenamep, int lineno, int column,
        const char* hierp, const char* pagep, const char* commentp, const char* linescovp,
        const char* fsmVarp, const char* fsmFromp, const char* fsmTop, const char* fsmTagp);
};


#endif  // guard
