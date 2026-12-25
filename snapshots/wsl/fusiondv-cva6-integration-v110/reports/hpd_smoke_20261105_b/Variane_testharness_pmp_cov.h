// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Variane_testharness.h for the primary calling header

#ifndef VERILATED_VARIANE_TESTHARNESS_PMP_COV_H_
#define VERILATED_VARIANE_TESTHARNESS_PMP_COV_H_  // guard

#include "verilated.h"
#include "verilated_cov.h"
#include "verilated_covergroup.h"
class Variane_testharness_pmp_cov__03a__03acg_pmp;


class Variane_testharness__Syms;

class alignas(VL_CACHE_LINE_BYTES) Variane_testharness_pmp_cov final {
  public:

    // DESIGN SPECIFIC STATE
    CData/*0:0*/ __VlemCall_3__is_mem;
    CData/*0:0*/ __VlemCall_2__is_mem;
    CData/*0:0*/ __PVT__wr_cfg_v;
    VlWide<4>/*127:0*/ __PVT__pre_cfg;
    CData/*0:0*/ __PVT__wr_addr_v;
    CData/*0:0*/ __PVT__rb_v;
    CData/*7:0*/ __PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__nv;
    CData/*7:0*/ __PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__pv;
    CData/*7:0*/ __PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__qv;
    IData/*31:0*/ __VlemCall_1__napot_lg;
    IData/*31:0*/ __VlemCall_0__napot_lg;
    IData/*31:0*/ __PVT__wr_cfg_base;
    IData/*31:0*/ __PVT__wr_addr_k;
    IData/*31:0*/ __PVT__rb_k;
    IData/*31:0*/ __PVT__unnamedblk5__DOT__unnamedblk6__DOT__e;
    IData/*31:0*/ __PVT__unnamedblk5__DOT__unnamedblk6__DOT__unnamedblk7__DOT__k;
    IData/*31:0*/ __PVT__unnamedblk5__DOT__unnamedblk8__DOT__k;
    IData/*31:0*/ __PVT__unnamedblk5__DOT__unnamedblk9__DOT__base;
    IData/*31:0*/ __PVT__unnamedblk5__DOT__unnamedblk9__DOT__unnamedblk10__DOT__e;
    IData/*31:0*/ __PVT__unnamedblk5__DOT__unnamedblk11__DOT__k;
    IData/*31:0*/ __PVT__unnamedblk5__DOT__unnamedblk12__DOT__i;
    QData/*63:0*/ __PVT__wr_cfg_val;
    QData/*63:0*/ __PVT__wr_addr_val;
    VlWide<27>/*863:0*/ __PVT__pre_addr;
    QData/*63:0*/ __PVT__rb_w;
    VlWide<10>/*293:0*/ __PVT__unnamedblk5__DOT__c;
    VlWide<18>/*547:0*/ __PVT__unnamedblk5__DOT__unnamedblk12__DOT__unnamedblk13__DOT__r;
    std::string __Vtask_dev_note__71__msg;
    std::string __Vtask_dev_note__130__msg;
    std::string __Vtask_dev_note__179__msg;
    std::string __Vtask_dev_note__238__msg;
    VlClassRef<Variane_testharness_pmp_cov__03a__03acg_pmp> __PVT__cg_pmp_i;

    // INTERNAL VARIABLES
    Variane_testharness__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Variane_testharness_pmp_cov();
    ~Variane_testharness_pmp_cov();
    void ctor(Variane_testharness__Syms* symsp, const char* namep);
    void dtor();
    VL_UNCOPYABLE(Variane_testharness_pmp_cov);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
    void __vlCoverInsert(uint32_t* countp, bool enable, bool localCounter, const char* filenamep, int lineno, int column,
        const char* hierp, const char* pagep, const char* commentp, const char* linescovp,
        const char* fsmVarp, const char* fsmFromp, const char* fsmTop, const char* fsmTagp);
};


#endif  // guard
