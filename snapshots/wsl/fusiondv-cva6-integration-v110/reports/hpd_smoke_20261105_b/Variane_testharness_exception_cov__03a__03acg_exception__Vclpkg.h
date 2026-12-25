// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Variane_testharness.h for the primary calling header

#ifndef VERILATED_VARIANE_TESTHARNESS_EXCEPTION_COV__03A__03ACG_EXCEPTION__VCLPKG_H_
#define VERILATED_VARIANE_TESTHARNESS_EXCEPTION_COV__03A__03ACG_EXCEPTION__VCLPKG_H_  // guard

#include "verilated.h"
#include "verilated_cov.h"
#include "verilated_covergroup.h"
#include "Variane_testharness_std.h"


class Variane_testharness__Syms;

class alignas(VL_CACHE_LINE_BYTES) Variane_testharness_exception_cov__03a__03acg_exception__Vclpkg final {
  public:

    // DESIGN SPECIFIC STATE
    IData/*31:0*/ __PVT____Vint;

    // INTERNAL VARIABLES
    Variane_testharness__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Variane_testharness_exception_cov__03a__03acg_exception__Vclpkg();
    ~Variane_testharness_exception_cov__03a__03acg_exception__Vclpkg();
    void ctor(Variane_testharness__Syms* symsp, const char* namep);
    void dtor();
    VL_UNCOPYABLE(Variane_testharness_exception_cov__03a__03acg_exception__Vclpkg);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
    void __vlCoverInsert(uint32_t* countp, bool enable, bool localCounter, const char* filenamep, int lineno, int column,
        const char* hierp, const char* pagep, const char* commentp, const char* linescovp,
        const char* fsmVarp, const char* fsmFromp, const char* fsmTop, const char* fsmTagp);
    void __VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn);
};


class Variane_testharness__Syms;

class Variane_testharness_exception_cov__03a__03acg_exception : public virtual VlClass {
  public:

    // DESIGN SPECIFIC STATE
    CData/*5:0*/ __PVT__icause;
    CData/*0:0*/ __PVT__ie_v;
    CData/*2:0*/ __PVT__le;
    CData/*3:0*/ __PVT__se;
    CData/*0:0*/ __PVT__sidefx;
    CData/*1:0*/ __PVT__esrc;
    CData/*5:0*/ __PVT__ecause;
    CData/*1:0*/ __PVT__etgt;
    CData/*0:0*/ __PVT__ec_v;
    CData/*2:0*/ __PVT__tc;
    CData/*2:0*/ __PVT__pr;
    Variane_testharness_vl_covergroup_options_t__struct__0 __PVT__option;
    Variane_testharness_vl_covergroup_type_options_t__struct__0 __PVT__type_option;
    VlCoverpointT<1> __PVT____Vcp_cp_instruction_exception_cause;
    VlCoverpointT<1> __PVT____Vcp_cp_load_exception_scenario;
    VlCoverpointT<1> __PVT____Vcp_cp_store_exception_scenario;
    VlCoverpointT<1> __PVT____Vcp_cp_mem_side_effect;
    VlCoverpointT<1> __PVT____Vcp_cp_ecall_source;
    VlCoverpointT<1> __PVT____Vcp_cp_cause;
    VlCoverpointT<1> __PVT____Vcp_cp_target_priv;
    VlCoverpointT<1> __PVT____Vcp_cp_tval_contract_scenario;
    VlCoverpointT<1> __PVT____Vcp_cp_priority_scenario;
    VlCoverCross __PVT____Vcx_cross_ecall_source_target;

    // INTERNAL METHODS
    virtual const char* typeName() const { return "exception_cov::cg_exception"; }
    VlClass* clone() const { return new Variane_testharness_exception_cov__03a__03acg_exception(*this); }
    void __VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn);
    void __VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, CData/*5:0*/ icause, CData/*0:0*/ ie_v, CData/*2:0*/ le, CData/*3:0*/ se, CData/*0:0*/ sidefx, CData/*1:0*/ esrc, CData/*5:0*/ ecause, CData/*1:0*/ etgt, CData/*0:0*/ ec_v, CData/*2:0*/ tc, CData/*2:0*/ pr);
    void __VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name);
    void __VnoInFunc_start(Variane_testharness__Syms* __restrict vlSymsp) {}
    void __VnoInFunc_stop(Variane_testharness__Syms* __restrict vlSymsp) {}
  private:
    void _ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp);
  public:
    Variane_testharness_exception_cov__03a__03acg_exception() = default;
    void init(Variane_testharness__Syms* __restrict vlSymsp);
    ~Variane_testharness_exception_cov__03a__03acg_exception() {}
};


#endif  // guard
