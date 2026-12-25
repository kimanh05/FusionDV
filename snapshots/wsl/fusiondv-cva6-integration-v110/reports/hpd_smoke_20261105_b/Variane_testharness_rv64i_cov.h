// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Variane_testharness.h for the primary calling header

#ifndef VERILATED_VARIANE_TESTHARNESS_RV64I_COV_H_
#define VERILATED_VARIANE_TESTHARNESS_RV64I_COV_H_  // guard

#include "verilated.h"
#include "verilated_cov.h"
#include "verilated_covergroup.h"
class Variane_testharness_rv64i_cov__03a__03acg_rv64i_alu;


class Variane_testharness__Syms;

class alignas(VL_CACHE_LINE_BYTES) Variane_testharness_rv64i_cov final {
  public:

    // DESIGN SPECIFIC STATE
    CData/*2:0*/ __VlemCall_8__int_cls;
    CData/*0:0*/ __VlemCall_7__is_rtype;
    CData/*2:0*/ __VlemCall_6__int_cls;
    CData/*0:0*/ __VlemCall_5__is_rv64i_alu;
    CData/*0:0*/ __VlemCall_1__is_rtype;
    CData/*0:0*/ __VlemCall_0__is_rv64i_alu;
    CData/*0:0*/ __PVT__unnamedblk1__DOT__unnamedblk2__DOT__src_ok;
    IData/*31:0*/ __VlemCond_4;
    IData/*31:0*/ __VlemCond_3;
    IData/*31:0*/ __PVT__unnamedblk1__DOT__i;
    IData/*31:0*/ __PVT__unnamedblk1__DOT__unnamedblk2__DOT__sh;
    QData/*63:0*/ __VlemCall_2__c_imm;
    VlWide<18>/*547:0*/ __PVT__unnamedblk1__DOT__unnamedblk2__DOT__r;
    VlClassRef<Variane_testharness_rv64i_cov__03a__03acg_rv64i_alu> __PVT__cg_rv64i_alu_i;

    // INTERNAL VARIABLES
    Variane_testharness__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Variane_testharness_rv64i_cov();
    ~Variane_testharness_rv64i_cov();
    void ctor(Variane_testharness__Syms* symsp, const char* namep);
    void dtor();
    VL_UNCOPYABLE(Variane_testharness_rv64i_cov);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
    void __vlCoverInsert(uint32_t* countp, bool enable, bool localCounter, const char* filenamep, int lineno, int column,
        const char* hierp, const char* pagep, const char* commentp, const char* linescovp,
        const char* fsmVarp, const char* fsmFromp, const char* fsmTop, const char* fsmTagp);
};


#endif  // guard
