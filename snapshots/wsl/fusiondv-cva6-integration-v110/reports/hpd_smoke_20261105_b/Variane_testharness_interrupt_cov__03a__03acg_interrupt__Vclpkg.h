// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Variane_testharness.h for the primary calling header

#ifndef VERILATED_VARIANE_TESTHARNESS_INTERRUPT_COV__03A__03ACG_INTERRUPT__VCLPKG_H_
#define VERILATED_VARIANE_TESTHARNESS_INTERRUPT_COV__03A__03ACG_INTERRUPT__VCLPKG_H_  // guard

#include "verilated.h"
#include "verilated_cov.h"
#include "verilated_covergroup.h"
#include "Variane_testharness_std.h"


class Variane_testharness__Syms;

class alignas(VL_CACHE_LINE_BYTES) Variane_testharness_interrupt_cov__03a__03acg_interrupt__Vclpkg final {
  public:

    // DESIGN SPECIFIC STATE
    IData/*31:0*/ __PVT____Vint;

    // INTERNAL VARIABLES
    Variane_testharness__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Variane_testharness_interrupt_cov__03a__03acg_interrupt__Vclpkg();
    ~Variane_testharness_interrupt_cov__03a__03acg_interrupt__Vclpkg();
    void ctor(Variane_testharness__Syms* symsp, const char* namep);
    void dtor();
    VL_UNCOPYABLE(Variane_testharness_interrupt_cov__03a__03acg_interrupt__Vclpkg);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
    void __vlCoverInsert(uint32_t* countp, bool enable, bool localCounter, const char* filenamep, int lineno, int column,
        const char* hierp, const char* pagep, const char* commentp, const char* linescovp,
        const char* fsmVarp, const char* fsmFromp, const char* fsmTop, const char* fsmTagp);
    void __VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn);
};


class Variane_testharness__Syms;

class Variane_testharness_interrupt_cov__03a__03acg_interrupt : public virtual VlClass {
  public:

    // DESIGN SPECIFIC STATE
    CData/*2:0*/ __PVT__msip;
    CData/*2:0*/ __PVT__mtip;
    CData/*1:0*/ __PVT__ext;
    CData/*2:0*/ __PVT__gd;
    CData/*5:0*/ __PVT__pset;
    CData/*0:0*/ __PVT__pset_v;
    CData/*5:0*/ __PVT__sel;
    IData/*31:0*/ __PVT__src;
    Variane_testharness_vl_covergroup_options_t__struct__0 __PVT__option;
    Variane_testharness_vl_covergroup_type_options_t__struct__0 __PVT__type_option;
    VlCoverpointT<1> __PVT____Vcp_cp_msip_eligibility_scenario;
    VlCoverpointT<1> __PVT____Vcp_cp_mtip_eligibility_scenario;
    VlCoverpointT<1> __PVT____Vcp_cp_external_irq_scenario;
    VlCoverpointT<1> __PVT____Vcp_cp_irq_gating_delegation_scenario;
    VlCoverpointT<1> __PVT____Vcp_cp_irq_source;
    VlCoverpointT<1> __PVT____Vcp_cp_priority_pending_set;
    VlCoverpointT<1> __PVT____Vcp_cp_selected_irq;
    VlCoverCross __PVT____Vcx_cross_irq_source_scenario;

    // INTERNAL METHODS
    virtual const char* typeName() const { return "interrupt_cov::cg_interrupt"; }
    VlClass* clone() const { return new Variane_testharness_interrupt_cov__03a__03acg_interrupt(*this); }
    void __VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn);
    void __VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, CData/*2:0*/ msip, CData/*2:0*/ mtip, CData/*1:0*/ ext, IData/*31:0*/ src, CData/*2:0*/ gd, CData/*5:0*/ pset, CData/*0:0*/ pset_v, CData/*5:0*/ sel);
    void __VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name);
    void __VnoInFunc_start(Variane_testharness__Syms* __restrict vlSymsp) {}
    void __VnoInFunc_stop(Variane_testharness__Syms* __restrict vlSymsp) {}
  private:
    void _ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp);
  public:
    Variane_testharness_interrupt_cov__03a__03acg_interrupt() = default;
    void init(Variane_testharness__Syms* __restrict vlSymsp);
    ~Variane_testharness_interrupt_cov__03a__03acg_interrupt() {}
};


#endif  // guard
