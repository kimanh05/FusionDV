// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Variane_testharness.h for the primary calling header

#ifndef VERILATED_VARIANE_TESTHARNESS_SV39_COV__03A__03ACG_SV39__VCLPKG_H_
#define VERILATED_VARIANE_TESTHARNESS_SV39_COV__03A__03ACG_SV39__VCLPKG_H_  // guard

#include "verilated.h"
#include "verilated_cov.h"
#include "verilated_covergroup.h"
#include "Variane_testharness_std.h"


class Variane_testharness__Syms;

class alignas(VL_CACHE_LINE_BYTES) Variane_testharness_sv39_cov__03a__03acg_sv39__Vclpkg final {
  public:

    // DESIGN SPECIFIC STATE
    IData/*31:0*/ __PVT____Vint;

    // INTERNAL VARIABLES
    Variane_testharness__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Variane_testharness_sv39_cov__03a__03acg_sv39__Vclpkg();
    ~Variane_testharness_sv39_cov__03a__03acg_sv39__Vclpkg();
    void ctor(Variane_testharness__Syms* symsp, const char* namep);
    void dtor();
    VL_UNCOPYABLE(Variane_testharness_sv39_cov__03a__03acg_sv39__Vclpkg);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
    void __vlCoverInsert(uint32_t* countp, bool enable, bool localCounter, const char* filenamep, int lineno, int column,
        const char* hierp, const char* pagep, const char* commentp, const char* linescovp,
        const char* fsmVarp, const char* fsmFromp, const char* fsmTop, const char* fsmTagp);
    void __VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn);
};


class Variane_testharness__Syms;

class Variane_testharness_sv39_cov__03a__03acg_sv39 : public virtual VlClass {
  public:

    // DESIGN SPECIFIC STATE
    CData/*3:0*/ __PVT__mode;
    CData/*0:0*/ __PVT__satp_v;
    CData/*2:0*/ __PVT__sw;
    CData/*2:0*/ __PVT__ts;
    CData/*1:0*/ __PVT__xa;
    CData/*2:0*/ __PVT__ad;
    CData/*1:0*/ __PVT__wu;
    CData/*3:0*/ __PVT__pp;
    CData/*2:0*/ __PVT__sf;
    CData/*1:0*/ __PVT__mv;
    CData/*2:0*/ __PVT__tv;
    IData/*31:0*/ __PVT__ppnc;
    IData/*31:0*/ __PVT__asidc;
    Variane_testharness_vl_covergroup_options_t__struct__0 __PVT__option;
    Variane_testharness_vl_covergroup_type_options_t__struct__0 __PVT__type_option;
    VlCoverpointT<1> __PVT____Vcp_cp_satp_mode;
    VlCoverpointT<1> __PVT____Vcp_cp_ppn_pattern;
    VlCoverpointT<1> __PVT____Vcp_cp_asid_pattern;
    VlCoverpointT<1> __PVT____Vcp_cp_satp_write_scenario;
    VlCoverpointT<1> __PVT____Vcp_cp_sv39_translation_scenario;
    VlCoverpointT<1> __PVT____Vcp_cp_translation_access_type;
    VlCoverpointT<1> __PVT____Vcp_cp_ad_access_scenario;
    VlCoverpointT<1> __PVT____Vcp_cp_walker_update;
    VlCoverpointT<1> __PVT____Vcp_cp_pte_permission_scenario;
    VlCoverpointT<1> __PVT____Vcp_cp_sfence_scope;
    VlCoverpointT<1> __PVT____Vcp_cp_mapping_visibility;
    VlCoverpointT<1> __PVT____Vcp_cp_tvm_vmop_scenario;

    // INTERNAL METHODS
    virtual const char* typeName() const { return "sv39_cov::cg_sv39"; }
    VlClass* clone() const { return new Variane_testharness_sv39_cov__03a__03acg_sv39(*this); }
    void __VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn);
    void __VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, CData/*3:0*/ mode, IData/*31:0*/ ppnc, IData/*31:0*/ asidc, CData/*0:0*/ satp_v, CData/*2:0*/ sw, CData/*2:0*/ ts, CData/*1:0*/ xa, CData/*2:0*/ ad, CData/*1:0*/ wu, CData/*3:0*/ pp, CData/*2:0*/ sf, CData/*1:0*/ mv, CData/*2:0*/ tv);
    void __VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name);
    void __VnoInFunc_start(Variane_testharness__Syms* __restrict vlSymsp) {}
    void __VnoInFunc_stop(Variane_testharness__Syms* __restrict vlSymsp) {}
  private:
    void _ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp);
  public:
    Variane_testharness_sv39_cov__03a__03acg_sv39() = default;
    void init(Variane_testharness__Syms* __restrict vlSymsp);
    ~Variane_testharness_sv39_cov__03a__03acg_sv39() {}
};


#endif  // guard
