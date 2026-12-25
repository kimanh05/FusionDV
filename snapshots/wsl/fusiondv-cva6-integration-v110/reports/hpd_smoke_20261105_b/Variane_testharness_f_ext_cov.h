// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Variane_testharness.h for the primary calling header

#ifndef VERILATED_VARIANE_TESTHARNESS_F_EXT_COV_H_
#define VERILATED_VARIANE_TESTHARNESS_F_EXT_COV_H_  // guard

#include "verilated.h"
#include "verilated_cov.h"
#include "verilated_covergroup.h"
class Variane_testharness_f_ext_cov__03a__03acg_f_ext_arith;
class Variane_testharness_f_ext_cov__03a__03acg_f_ext_conv;
class Variane_testharness_f_ext_cov__03a__03acg_f_ext_fma;
class Variane_testharness_f_ext_cov__03a__03acg_f_ext_mem;
class Variane_testharness_f_ext_cov__03a__03acg_f_ext_misc;


class Variane_testharness__Syms;

class alignas(VL_CACHE_LINE_BYTES) Variane_testharness_f_ext_cov final {
  public:

    // DESIGN SPECIFIC STATE
    CData/*0:0*/ __VlemCall_1__is_dp_mn;
    CData/*0:0*/ __VlemCall_0__is_fp_mn;
    IData/*31:0*/ __PVT__unnamedblk5__DOT__i;
    VlClassRef<Variane_testharness_f_ext_cov__03a__03acg_f_ext_mem> __PVT__cg_f_ext_mem_i;
    VlClassRef<Variane_testharness_f_ext_cov__03a__03acg_f_ext_arith> __PVT__cg_f_ext_arith_i;
    VlClassRef<Variane_testharness_f_ext_cov__03a__03acg_f_ext_fma> __PVT__cg_f_ext_fma_i;
    VlClassRef<Variane_testharness_f_ext_cov__03a__03acg_f_ext_misc> __PVT__cg_f_ext_misc_i;
    VlClassRef<Variane_testharness_f_ext_cov__03a__03acg_f_ext_conv> __PVT__cg_f_ext_conv_i;

    // INTERNAL VARIABLES
    Variane_testharness__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Variane_testharness_f_ext_cov();
    ~Variane_testharness_f_ext_cov();
    void ctor(Variane_testharness__Syms* symsp, const char* namep);
    void dtor();
    VL_UNCOPYABLE(Variane_testharness_f_ext_cov);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
    void __vlCoverInsert(uint32_t* countp, bool enable, bool localCounter, const char* filenamep, int lineno, int column,
        const char* hierp, const char* pagep, const char* commentp, const char* linescovp,
        const char* fsmVarp, const char* fsmFromp, const char* fsmTop, const char* fsmTagp);
};


#endif  // guard
