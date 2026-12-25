// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Variane_testharness.h for the primary calling header

#ifndef VERILATED_VARIANE_TESTHARNESS_FENCE_T_COV__03A__03ACG_FENCE_T__VCLPKG_H_
#define VERILATED_VARIANE_TESTHARNESS_FENCE_T_COV__03A__03ACG_FENCE_T__VCLPKG_H_  // guard

#include "verilated.h"
#include "verilated_cov.h"
#include "verilated_covergroup.h"
#include "Variane_testharness_std.h"


class Variane_testharness__Syms;

class alignas(VL_CACHE_LINE_BYTES) Variane_testharness_fence_t_cov__03a__03acg_fence_t__Vclpkg final {
  public:

    // DESIGN SPECIFIC STATE
    IData/*31:0*/ __PVT____Vint;

    // INTERNAL VARIABLES
    Variane_testharness__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Variane_testharness_fence_t_cov__03a__03acg_fence_t__Vclpkg();
    ~Variane_testharness_fence_t_cov__03a__03acg_fence_t__Vclpkg();
    void ctor(Variane_testharness__Syms* symsp, const char* namep);
    void dtor();
    VL_UNCOPYABLE(Variane_testharness_fence_t_cov__03a__03acg_fence_t__Vclpkg);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
    void __vlCoverInsert(uint32_t* countp, bool enable, bool localCounter, const char* filenamep, int lineno, int column,
        const char* hierp, const char* pagep, const char* commentp, const char* linescovp,
        const char* fsmVarp, const char* fsmFromp, const char* fsmTop, const char* fsmTagp);
    void __VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn);
};


class Variane_testharness__Syms;

class Variane_testharness_fence_t_cov__03a__03acg_fence_t : public virtual VlClass {
  public:

    // DESIGN SPECIFIC STATE
    CData/*0:0*/ __PVT__op_v;
    CData/*4:0*/ __PVT__fp;
    CData/*0:0*/ __PVT__pad_nz;
    CData/*0:0*/ __PVT__pad_v;
    CData/*1:0*/ __PVT__pa;
    CData/*1:0*/ __PVT__oe;
    CData/*0:0*/ __PVT__padc_v;
    CData/*1:0*/ __PVT__ct;
    CData/*0:0*/ __PVT__hz;
    CData/*0:0*/ __PVT__hz_v;
    CData/*1:0*/ __PVT__cr;
    IData/*31:0*/ __PVT__padc;
    Variane_testharness_vl_covergroup_options_t__struct__0 __PVT__option;
    Variane_testharness_vl_covergroup_type_options_t__struct__0 __PVT__type_option;
    VlCoverpointT<1> __PVT____Vcp_cp_opcode0b;
    VlCoverpointT<1> __PVT____Vcp_cp_field_pattern;
    VlCoverpointT<1> __PVT____Vcp_cp_pad_class;
    VlCoverpointT<1> __PVT____Vcp_cp_prefence_activity;
    VlCoverpointT<1> __PVT____Vcp_cp_observed_effect;
    VlCoverpointT<1> __PVT____Vcp_cp_pad_pattern;
    VlCoverpointT<1> __PVT____Vcp_cp_ceil_trigger;
    VlCoverpointT<1> __PVT____Vcp_cp_ceil_high_zero;
    VlCoverpointT<1> __PVT____Vcp_cp_ceil_relation;

    // INTERNAL METHODS
    virtual const char* typeName() const { return "fence_t_cov::cg_fence_t"; }
    VlClass* clone() const { return new Variane_testharness_fence_t_cov__03a__03acg_fence_t(*this); }
    void __VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn);
    void __VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, CData/*0:0*/ op_v, CData/*4:0*/ fp, CData/*0:0*/ pad_nz, CData/*0:0*/ pad_v, CData/*1:0*/ pa, CData/*1:0*/ oe, IData/*31:0*/ padc, CData/*0:0*/ padc_v, CData/*1:0*/ ct, CData/*0:0*/ hz, CData/*0:0*/ hz_v, CData/*1:0*/ cr);
    void __VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name);
    void __VnoInFunc_start(Variane_testharness__Syms* __restrict vlSymsp) {}
    void __VnoInFunc_stop(Variane_testharness__Syms* __restrict vlSymsp) {}
  private:
    void _ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp);
  public:
    Variane_testharness_fence_t_cov__03a__03acg_fence_t() = default;
    void init(Variane_testharness__Syms* __restrict vlSymsp);
    ~Variane_testharness_fence_t_cov__03a__03acg_fence_t() {}
};


#endif  // guard
