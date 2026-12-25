// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Variane_testharness.h for the primary calling header

#ifndef VERILATED_VARIANE_TESTHARNESS_STD__03A__03APROCESS__VCLPKG_H_
#define VERILATED_VARIANE_TESTHARNESS_STD__03A__03APROCESS__VCLPKG_H_  // guard

#include "verilated.h"
#include "verilated_cov.h"
#include "verilated_covergroup.h"
class Variane_testharness_std__03a__03aprocess;


class Variane_testharness__Syms;

class alignas(VL_CACHE_LINE_BYTES) Variane_testharness_std__03a__03aprocess__Vclpkg final {
  public:

    // INTERNAL VARIABLES
    Variane_testharness__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Variane_testharness_std__03a__03aprocess__Vclpkg();
    ~Variane_testharness_std__03a__03aprocess__Vclpkg();
    void ctor(Variane_testharness__Syms* symsp, const char* namep);
    void dtor();
    VL_UNCOPYABLE(Variane_testharness_std__03a__03aprocess__Vclpkg);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
    void __vlCoverInsert(uint32_t* countp, bool enable, bool localCounter, const char* filenamep, int lineno, int column,
        const char* hierp, const char* pagep, const char* commentp, const char* linescovp,
        const char* fsmVarp, const char* fsmFromp, const char* fsmTop, const char* fsmTagp);
    void __VnoInFunc_killQueue(Variane_testharness__Syms* __restrict vlSymsp, VlQueue<VlClassRef<Variane_testharness_std__03a__03aprocess>> &processQueue);
    void __VnoInFunc_self(VlProcessRef vlProcess, Variane_testharness__Syms* __restrict vlSymsp, VlClassRef<Variane_testharness_std__03a__03aprocess> &self__Vfuncrtn);
};


class Variane_testharness__Syms;

class Variane_testharness_std__03a__03aprocess : public virtual VlClass {
  public:

    // DESIGN SPECIFIC STATE
    VlProcessRef m_process;

    // INTERNAL METHODS
    virtual const char* typeName() const { return "std::process"; }
    VlClass* clone() const { return new Variane_testharness_std__03a__03aprocess(*this); }
    void __VnoInFunc_await(Variane_testharness__Syms* __restrict vlSymsp) {}
    void __VnoInFunc_get_randstate(Variane_testharness__Syms* __restrict vlSymsp, std::string &get_randstate__Vfuncrtn);
    void __VnoInFunc_kill(Variane_testharness__Syms* __restrict vlSymsp);
    void __VnoInFunc_resume(Variane_testharness__Syms* __restrict vlSymsp);
    void __VnoInFunc_set_randstate(Variane_testharness__Syms* __restrict vlSymsp, std::string s);
    void __VnoInFunc_set_status(Variane_testharness__Syms* __restrict vlSymsp, IData/*31:0*/ s);
    void __VnoInFunc_status(Variane_testharness__Syms* __restrict vlSymsp, IData/*31:0*/ &status__Vfuncrtn);
    void __VnoInFunc_suspend(Variane_testharness__Syms* __restrict vlSymsp);
  private:
    void _ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp);
  public:
    Variane_testharness_std__03a__03aprocess() = default;
    void init(Variane_testharness__Syms* __restrict vlSymsp);
    ~Variane_testharness_std__03a__03aprocess() {}
};


#endif  // guard
