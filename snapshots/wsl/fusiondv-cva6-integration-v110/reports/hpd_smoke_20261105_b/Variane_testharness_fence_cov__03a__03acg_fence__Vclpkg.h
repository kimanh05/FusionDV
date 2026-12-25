// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Variane_testharness.h for the primary calling header

#ifndef VERILATED_VARIANE_TESTHARNESS_FENCE_COV__03A__03ACG_FENCE__VCLPKG_H_
#define VERILATED_VARIANE_TESTHARNESS_FENCE_COV__03A__03ACG_FENCE__VCLPKG_H_  // guard

#include "verilated.h"
#include "verilated_cov.h"
#include "verilated_covergroup.h"
#include "Variane_testharness_std.h"


class Variane_testharness__Syms;

class alignas(VL_CACHE_LINE_BYTES) Variane_testharness_fence_cov__03a__03acg_fence__Vclpkg final {
  public:

    // DESIGN SPECIFIC STATE
    IData/*31:0*/ __PVT____Vint;

    // INTERNAL VARIABLES
    Variane_testharness__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Variane_testharness_fence_cov__03a__03acg_fence__Vclpkg();
    ~Variane_testharness_fence_cov__03a__03acg_fence__Vclpkg();
    void ctor(Variane_testharness__Syms* symsp, const char* namep);
    void dtor();
    VL_UNCOPYABLE(Variane_testharness_fence_cov__03a__03acg_fence__Vclpkg);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
    void __vlCoverInsert(uint32_t* countp, bool enable, bool localCounter, const char* filenamep, int lineno, int column,
        const char* hierp, const char* pagep, const char* commentp, const char* linescovp,
        const char* fsmVarp, const char* fsmFromp, const char* fsmTop, const char* fsmTagp);
    void __VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn);
};


class Variane_testharness__Syms;

class Variane_testharness_fence_cov__03a__03acg_fence : public virtual VlClass {
  public:

    // DESIGN SPECIFIC STATE
    CData/*0:0*/ __PVT__is_fence;
    CData/*3:0*/ __PVT__pred;
    CData/*3:0*/ __PVT__succ;
    IData/*31:0*/ __PVT__vis;
    Variane_testharness_vl_covergroup_options_t__struct__0 __PVT__option;
    Variane_testharness_vl_covergroup_type_options_t__struct__0 __PVT__type_option;
    VlCoverpointT<1> __PVT____Vcp_cp_fence_pred_set;
    VlCoverpointT<1> __PVT____Vcp_cp_fence_succ_set;
    VlCoverpointT<1> __PVT____Vcp_cp_fencei_visibility;

    // INTERNAL METHODS
    virtual const char* typeName() const { return "fence_cov::cg_fence"; }
    VlClass* clone() const { return new Variane_testharness_fence_cov__03a__03acg_fence(*this); }
    void __VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn);
    void __VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, CData/*0:0*/ is_fence, CData/*3:0*/ pred, CData/*3:0*/ succ, IData/*31:0*/ vis);
    void __VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name);
    void __VnoInFunc_start(Variane_testharness__Syms* __restrict vlSymsp) {}
    void __VnoInFunc_stop(Variane_testharness__Syms* __restrict vlSymsp) {}
  private:
    void _ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp);
  public:
    Variane_testharness_fence_cov__03a__03acg_fence() = default;
    void init(Variane_testharness__Syms* __restrict vlSymsp);
    ~Variane_testharness_fence_cov__03a__03acg_fence() {}
};


#endif  // guard
