// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Variane_testharness.h for the primary calling header

#ifndef VERILATED_VARIANE_TESTHARNESS_TRAP_COV__03A__03ACG_TRAP_CONTEXT__VCLPKG_H_
#define VERILATED_VARIANE_TESTHARNESS_TRAP_COV__03A__03ACG_TRAP_CONTEXT__VCLPKG_H_  // guard

#include "verilated.h"
#include "verilated_cov.h"
#include "verilated_covergroup.h"
#include "Variane_testharness_std.h"


class Variane_testharness__Syms;

class alignas(VL_CACHE_LINE_BYTES) Variane_testharness_trap_cov__03a__03acg_trap_context__Vclpkg final {
  public:

    // DESIGN SPECIFIC STATE
    IData/*31:0*/ __PVT____Vint;

    // INTERNAL VARIABLES
    Variane_testharness__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Variane_testharness_trap_cov__03a__03acg_trap_context__Vclpkg();
    ~Variane_testharness_trap_cov__03a__03acg_trap_context__Vclpkg();
    void ctor(Variane_testharness__Syms* symsp, const char* namep);
    void dtor();
    VL_UNCOPYABLE(Variane_testharness_trap_cov__03a__03acg_trap_context__Vclpkg);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
    void __vlCoverInsert(uint32_t* countp, bool enable, bool localCounter, const char* filenamep, int lineno, int column,
        const char* hierp, const char* pagep, const char* commentp, const char* linescovp,
        const char* fsmVarp, const char* fsmFromp, const char* fsmTop, const char* fsmTagp);
    void __VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn);
};


class Variane_testharness__Syms;

class Variane_testharness_trap_cov__03a__03acg_trap_context : public virtual VlClass {
  public:

    // DESIGN SPECIFIC STATE
    CData/*1:0*/ __PVT__tp;
    CData/*1:0*/ __PVT__fld;
    CData/*0:0*/ __PVT__fld_v;
    CData/*2:0*/ __PVT__tvc;
    CData/*0:0*/ __PVT__tvc_v;
    CData/*0:0*/ __PVT__scr_is_s;
    CData/*0:0*/ __PVT__scr_v;
    CData/*2:0*/ __PVT__ds;
    IData/*31:0*/ __PVT__scr;
    Variane_testharness_vl_covergroup_options_t__struct__0 __PVT__option;
    Variane_testharness_vl_covergroup_type_options_t__struct__0 __PVT__type_option;
    VlCoverpointT<1> __PVT____Vcp_cp_target_priv;
    VlCoverpointT<1> __PVT____Vcp_cp_context_field;
    VlCoverpointT<1> __PVT____Vcp_cp_tval_payload_class;
    VlCoverpointT<1> __PVT____Vcp_cp_scratch_pattern;
    VlCoverpointT<1> __PVT____Vcp_cp_scratch_csr;
    VlCoverpointT<1> __PVT____Vcp_cp_delegation_scenario;
    VlCoverCross __PVT____Vcx_cross_target_priv_context_field;
    VlCoverCross __PVT____Vcx_cross_scratch_csr_pattern;

    // INTERNAL METHODS
    virtual const char* typeName() const { return "trap_cov::cg_trap_context"; }
    VlClass* clone() const { return new Variane_testharness_trap_cov__03a__03acg_trap_context(*this); }
    void __VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn);
    void __VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, CData/*1:0*/ tp, CData/*1:0*/ fld, CData/*0:0*/ fld_v, CData/*2:0*/ tvc, CData/*0:0*/ tvc_v, IData/*31:0*/ scr, CData/*0:0*/ scr_is_s, CData/*0:0*/ scr_v, CData/*2:0*/ ds);
    void __VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name);
    void __VnoInFunc_start(Variane_testharness__Syms* __restrict vlSymsp) {}
    void __VnoInFunc_stop(Variane_testharness__Syms* __restrict vlSymsp) {}
  private:
    void _ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp);
  public:
    Variane_testharness_trap_cov__03a__03acg_trap_context() = default;
    void init(Variane_testharness__Syms* __restrict vlSymsp);
    ~Variane_testharness_trap_cov__03a__03acg_trap_context() {}
};


#endif  // guard
