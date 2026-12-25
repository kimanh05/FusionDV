// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Variane_testharness.h for the primary calling header

#ifndef VERILATED_VARIANE_TESTHARNESS_CORE_CONFIG_COV_H_
#define VERILATED_VARIANE_TESTHARNESS_CORE_CONFIG_COV_H_  // guard

#include "verilated.h"
#include "verilated_cov.h"
#include "verilated_covergroup.h"
class Variane_testharness_core_config_cov__03a__03acg_core_config;
class Variane_testharness_core_config_cov__03a__03acg_pa_width;
class Variane_testharness_core_config_cov__03a__03acg_rv64_width;


class Variane_testharness__Syms;

class alignas(VL_CACHE_LINE_BYTES) Variane_testharness_core_config_cov final {
  public:

    // DESIGN SPECIFIC STATE
    CData/*1:0*/ __PVT__unnamedblk3__DOT__unnamedblk5__DOT__rb;
    IData/*31:0*/ __PVT__unnamedblk1__DOT__i;
    IData/*31:0*/ __PVT__unnamedblk3__DOT__k;
    VlWide<18>/*547:0*/ __PVT__unnamedblk1__DOT__unnamedblk2__DOT__r;
    QData/*63:0*/ __PVT__unnamedblk3__DOT__unnamedblk4__DOT__w;
    VlUnpacked<QData/*63:0*/, 16> __PVT__pmpaddr_last_wr;
    VlUnpacked<CData/*0:0*/, 16> __PVT__pmpaddr_wr_vld;
    VlClassRef<Variane_testharness_core_config_cov__03a__03acg_core_config> __PVT__cg_core_config_i;
    VlClassRef<Variane_testharness_core_config_cov__03a__03acg_pa_width> __PVT__cg_pa_width_i;
    VlClassRef<Variane_testharness_core_config_cov__03a__03acg_rv64_width> __PVT__cg_rv64_width_i;

    // INTERNAL VARIABLES
    Variane_testharness__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Variane_testharness_core_config_cov();
    ~Variane_testharness_core_config_cov();
    void ctor(Variane_testharness__Syms* symsp, const char* namep);
    void dtor();
    VL_UNCOPYABLE(Variane_testharness_core_config_cov);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
    void __vlCoverInsert(uint32_t* countp, bool enable, bool localCounter, const char* filenamep, int lineno, int column,
        const char* hierp, const char* pagep, const char* commentp, const char* linescovp,
        const char* fsmVarp, const char* fsmFromp, const char* fsmTop, const char* fsmTagp);
};


#endif  // guard
