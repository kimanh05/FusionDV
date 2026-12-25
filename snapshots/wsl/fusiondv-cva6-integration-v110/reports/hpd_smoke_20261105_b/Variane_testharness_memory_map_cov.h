// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Variane_testharness.h for the primary calling header

#ifndef VERILATED_VARIANE_TESTHARNESS_MEMORY_MAP_COV_H_
#define VERILATED_VARIANE_TESTHARNESS_MEMORY_MAP_COV_H_  // guard

#include "verilated.h"
#include "verilated_cov.h"
#include "verilated_covergroup.h"
class Variane_testharness_memory_map_cov__03a__03acg_memory_map;


class Variane_testharness__Syms;

class alignas(VL_CACHE_LINE_BYTES) Variane_testharness_memory_map_cov final {
  public:

    // DESIGN SPECIFIC STATE
    IData/*31:0*/ __PVT__since_bus_err;
    IData/*31:0*/ __PVT__unnamedblk5__DOT__i;
    VlClassRef<Variane_testharness_memory_map_cov__03a__03acg_memory_map> __PVT__cg_memory_map_i;

    // INTERNAL VARIABLES
    Variane_testharness__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Variane_testharness_memory_map_cov();
    ~Variane_testharness_memory_map_cov();
    void ctor(Variane_testharness__Syms* symsp, const char* namep);
    void dtor();
    VL_UNCOPYABLE(Variane_testharness_memory_map_cov);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
    void __vlCoverInsert(uint32_t* countp, bool enable, bool localCounter, const char* filenamep, int lineno, int column,
        const char* hierp, const char* pagep, const char* commentp, const char* linescovp,
        const char* fsmVarp, const char* fsmFromp, const char* fsmTop, const char* fsmTagp);
};


#endif  // guard
