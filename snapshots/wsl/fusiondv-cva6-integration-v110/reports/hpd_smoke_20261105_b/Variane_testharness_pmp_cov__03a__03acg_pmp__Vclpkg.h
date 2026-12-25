// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Variane_testharness.h for the primary calling header

#ifndef VERILATED_VARIANE_TESTHARNESS_PMP_COV__03A__03ACG_PMP__VCLPKG_H_
#define VERILATED_VARIANE_TESTHARNESS_PMP_COV__03A__03ACG_PMP__VCLPKG_H_  // guard

#include "verilated.h"
#include "verilated_cov.h"
#include "verilated_covergroup.h"
#include "Variane_testharness_std.h"


class Variane_testharness__Syms;

class alignas(VL_CACHE_LINE_BYTES) Variane_testharness_pmp_cov__03a__03acg_pmp__Vclpkg final {
  public:

    // DESIGN SPECIFIC STATE
    IData/*31:0*/ __PVT____Vint;

    // INTERNAL VARIABLES
    Variane_testharness__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Variane_testharness_pmp_cov__03a__03acg_pmp__Vclpkg();
    ~Variane_testharness_pmp_cov__03a__03acg_pmp__Vclpkg();
    void ctor(Variane_testharness__Syms* symsp, const char* namep);
    void dtor();
    VL_UNCOPYABLE(Variane_testharness_pmp_cov__03a__03acg_pmp__Vclpkg);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
    void __vlCoverInsert(uint32_t* countp, bool enable, bool localCounter, const char* filenamep, int lineno, int column,
        const char* hierp, const char* pagep, const char* commentp, const char* linescovp,
        const char* fsmVarp, const char* fsmFromp, const char* fsmTop, const char* fsmTagp);
    void __VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn);
};


class Variane_testharness__Syms;

class Variane_testharness_pmp_cov__03a__03acg_pmp : public virtual VlClass {
  public:

    // DESIGN SPECIFIC STATE
    CData/*0:0*/ __PVT__ent_v;
    CData/*0:0*/ __PVT__cfg_v;
    CData/*0:0*/ __PVT__ar_v;
    CData/*1:0*/ __PVT__mode;
    CData/*0:0*/ __PVT__mode_v;
    CData/*0:0*/ __PVT__nsz_v;
    CData/*1:0*/ __PVT__na4;
    CData/*0:0*/ __PVT__na4_v;
    CData/*1:0*/ __PVT__b0;
    CData/*1:0*/ __PVT__hb;
    CData/*3:0*/ __PVT__ps;
    CData/*2:0*/ __PVT__pl;
    CData/*2:0*/ __PVT__fc;
    CData/*1:0*/ __PVT__sf;
    IData/*31:0*/ __PVT__ent;
    IData/*31:0*/ __PVT__cfgr;
    IData/*31:0*/ __PVT__ar;
    IData/*31:0*/ __PVT__nsz;
    Variane_testharness_vl_covergroup_options_t__struct__0 __PVT__option;
    Variane_testharness_vl_covergroup_type_options_t__struct__0 __PVT__type_option;
    VlCoverpointT<1> __PVT____Vcp_cp_pmp_entry;
    VlCoverpointT<1> __PVT____Vcp_cp_cfg_register;
    VlCoverpointT<1> __PVT____Vcp_cp_addr_register;
    VlCoverpointT<1> __PVT____Vcp_cp_pmp_mode;
    VlCoverpointT<1> __PVT____Vcp_cp_napot_size;
    VlCoverpointT<1> __PVT____Vcp_cp_na4_attempt_outcome;
    VlCoverpointT<1> __PVT____Vcp_cp_bit0_readback;
    VlCoverpointT<1> __PVT____Vcp_cp_highbit_discard;
    VlCoverpointT<1> __PVT____Vcp_cp_pmp_permission_scenario;
    VlCoverpointT<1> __PVT____Vcp_cp_pmp_priority_lock_scenario;
    VlCoverpointT<1> __PVT____Vcp_cp_fault_combination;
    VlCoverpointT<1> __PVT____Vcp_cp_selected_fault;

    // INTERNAL METHODS
    virtual const char* typeName() const { return "pmp_cov::cg_pmp"; }
    VlClass* clone() const { return new Variane_testharness_pmp_cov__03a__03acg_pmp(*this); }
    void __VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn);
    void __VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, IData/*31:0*/ ent, CData/*0:0*/ ent_v, IData/*31:0*/ cfgr, CData/*0:0*/ cfg_v, IData/*31:0*/ ar, CData/*0:0*/ ar_v, CData/*1:0*/ mode, CData/*0:0*/ mode_v, IData/*31:0*/ nsz, CData/*0:0*/ nsz_v, CData/*1:0*/ na4, CData/*0:0*/ na4_v, CData/*1:0*/ b0, CData/*1:0*/ hb, CData/*3:0*/ ps, CData/*2:0*/ pl, CData/*2:0*/ fc, CData/*1:0*/ sf);
    void __VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name);
    void __VnoInFunc_start(Variane_testharness__Syms* __restrict vlSymsp) {}
    void __VnoInFunc_stop(Variane_testharness__Syms* __restrict vlSymsp) {}
  private:
    void _ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp);
  public:
    Variane_testharness_pmp_cov__03a__03acg_pmp() = default;
    void init(Variane_testharness__Syms* __restrict vlSymsp);
    ~Variane_testharness_pmp_cov__03a__03acg_pmp() {}
};


#endif  // guard
