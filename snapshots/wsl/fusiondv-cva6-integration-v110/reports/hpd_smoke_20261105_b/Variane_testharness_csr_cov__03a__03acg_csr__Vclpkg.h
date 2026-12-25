// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Variane_testharness.h for the primary calling header

#ifndef VERILATED_VARIANE_TESTHARNESS_CSR_COV__03A__03ACG_CSR__VCLPKG_H_
#define VERILATED_VARIANE_TESTHARNESS_CSR_COV__03A__03ACG_CSR__VCLPKG_H_  // guard

#include "verilated.h"
#include "verilated_cov.h"
#include "verilated_covergroup.h"
#include "Variane_testharness_std.h"


class Variane_testharness__Syms;

class alignas(VL_CACHE_LINE_BYTES) Variane_testharness_csr_cov__03a__03acg_csr__Vclpkg final {
  public:

    // DESIGN SPECIFIC STATE
    IData/*31:0*/ __PVT____Vint;

    // INTERNAL VARIABLES
    Variane_testharness__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Variane_testharness_csr_cov__03a__03acg_csr__Vclpkg();
    ~Variane_testharness_csr_cov__03a__03acg_csr__Vclpkg();
    void ctor(Variane_testharness__Syms* symsp, const char* namep);
    void dtor();
    VL_UNCOPYABLE(Variane_testharness_csr_cov__03a__03acg_csr__Vclpkg);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
    void __vlCoverInsert(uint32_t* countp, bool enable, bool localCounter, const char* filenamep, int lineno, int column,
        const char* hierp, const char* pagep, const char* commentp, const char* linescovp,
        const char* fsmVarp, const char* fsmFromp, const char* fsmTop, const char* fsmTagp);
    void __VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn);
};


class Variane_testharness__Syms;

class Variane_testharness_csr_cov__03a__03acg_csr : public virtual VlClass {
  public:

    // DESIGN SPECIFIC STATE
    CData/*0:0*/ __PVT__csr_v;
    CData/*1:0*/ __PVT__cls;
    CData/*3:0*/ __PVT__fld;
    CData/*1:0*/ __PVT__fval;
    CData/*2:0*/ __PVT__dep;
    CData/*1:0*/ __PVT__cak;
    CData/*0:0*/ __PVT__cval;
    VlWide<10>/*293:0*/ __PVT__c;
    Variane_testharness_vl_covergroup_options_t__struct__0 __PVT__option;
    Variane_testharness_vl_covergroup_type_options_t__struct__0 __PVT__type_option;
    VlCoverpointT<1> __PVT____Vcp_cp_csr_op;
    VlCoverpointT<1> __PVT____Vcp_cp_access_class;
    VlCoverpointT<1> __PVT____Vcp_cp_zero_semantic;
    VlCoverpointT<1> __PVT____Vcp_cp_csr_addr_class;
    VlCoverpointT<1> __PVT____Vcp_cp_priv;
    VlCoverpointT<1> __PVT____Vcp_cp_access_kind;
    VlCoverpointT<1> __PVT____Vcp_cp_outcome;
    VlCoverpointT<1> __PVT____Vcp_cp_status_field;
    VlCoverpointT<1> __PVT____Vcp_cp_field_value;
    VlCoverpointT<1> __PVT____Vcp_cp_dependent_operation;
    VlCoverpointT<1> __PVT____Vcp_cp_id_csr;
    VlCoverpointT<1> __PVT____Vcp_cp_cache_csr;
    VlCoverpointT<1> __PVT____Vcp_cp_cache_access_kind;
    VlCoverpointT<1> __PVT____Vcp_cp_cache_value;
    VlCoverCross __PVT____Vcx_cross_csr_legality;
    VlCoverCross __PVT____Vcx_cross_status_field_value;
    VlCoverCross __PVT____Vcx_cross_cache_csr_access_kind;
    VlCoverCross __PVT____Vcx_cross_cache_csr_value;

    // INTERNAL METHODS
    virtual const char* typeName() const { return "csr_cov::cg_csr"; }
    VlClass* clone() const { return new Variane_testharness_csr_cov__03a__03acg_csr(*this); }
    void __VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn);
    void __VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, VlWide<10>/*293:0*/ c, CData/*0:0*/ csr_v, CData/*1:0*/ cls, CData/*3:0*/ fld, CData/*1:0*/ fval, CData/*2:0*/ dep, CData/*1:0*/ cak, CData/*0:0*/ cval);
    void __VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name);
    void __VnoInFunc_start(Variane_testharness__Syms* __restrict vlSymsp) {}
    void __VnoInFunc_stop(Variane_testharness__Syms* __restrict vlSymsp) {}
  private:
    void _ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp);
  public:
    Variane_testharness_csr_cov__03a__03acg_csr() = default;
    void init(Variane_testharness__Syms* __restrict vlSymsp);
    ~Variane_testharness_csr_cov__03a__03acg_csr() {}
};


#endif  // guard
