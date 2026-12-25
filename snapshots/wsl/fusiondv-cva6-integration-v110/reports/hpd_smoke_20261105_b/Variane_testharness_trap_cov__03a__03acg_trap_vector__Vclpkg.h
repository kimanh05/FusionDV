// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Variane_testharness.h for the primary calling header

#ifndef VERILATED_VARIANE_TESTHARNESS_TRAP_COV__03A__03ACG_TRAP_VECTOR__VCLPKG_H_
#define VERILATED_VARIANE_TESTHARNESS_TRAP_COV__03A__03ACG_TRAP_VECTOR__VCLPKG_H_  // guard

#include "verilated.h"
#include "verilated_cov.h"
#include "verilated_covergroup.h"
#include "Variane_testharness_std.h"


class Variane_testharness__Syms;

class alignas(VL_CACHE_LINE_BYTES) Variane_testharness_trap_cov__03a__03acg_trap_vector__Vclpkg final {
  public:

    // DESIGN SPECIFIC STATE
    IData/*31:0*/ __PVT____Vint;

    // INTERNAL VARIABLES
    Variane_testharness__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Variane_testharness_trap_cov__03a__03acg_trap_vector__Vclpkg();
    ~Variane_testharness_trap_cov__03a__03acg_trap_vector__Vclpkg();
    void ctor(Variane_testharness__Syms* symsp, const char* namep);
    void dtor();
    VL_UNCOPYABLE(Variane_testharness_trap_cov__03a__03acg_trap_vector__Vclpkg);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
    void __vlCoverInsert(uint32_t* countp, bool enable, bool localCounter, const char* filenamep, int lineno, int column,
        const char* hierp, const char* pagep, const char* commentp, const char* linescovp,
        const char* fsmVarp, const char* fsmFromp, const char* fsmTop, const char* fsmTagp);
    void __VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn);
};


class Variane_testharness__Syms;

class Variane_testharness_trap_cov__03a__03acg_trap_vector : public virtual VlClass {
  public:

    // DESIGN SPECIFIC STATE
    CData/*0:0*/ __PVT__to_s;
    CData/*0:0*/ __PVT__is_irq;
    CData/*0:0*/ __PVT__is_vect;
    CData/*5:0*/ __PVT__code;
    CData/*1:0*/ __PVT__tc;
    Variane_testharness_vl_covergroup_options_t__struct__0 __PVT__option;
    Variane_testharness_vl_covergroup_type_options_t__struct__0 __PVT__type_option;
    VlCoverpointT<1> __PVT____Vcp_cp_vector_csr;
    VlCoverpointT<1> __PVT____Vcp_cp_trap_kind;
    VlCoverpointT<1> __PVT____Vcp_cp_vector_mode;
    VlCoverpointT<1> __PVT____Vcp_cp_cause;
    VlCoverpointT<1> __PVT____Vcp_cp_target_check;
    VlCoverCross __PVT____Vcx_cross_vector_mode_csr_kind;
    VlCoverCross __PVT____Vcx_cross_vectored_csr_cause;
    VlCoverCross __PVT____Vcx_cross_mode_target_check;

    // INTERNAL METHODS
    virtual const char* typeName() const { return "trap_cov::cg_trap_vector"; }
    VlClass* clone() const { return new Variane_testharness_trap_cov__03a__03acg_trap_vector(*this); }
    void __VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn);
    void __VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, CData/*0:0*/ to_s, CData/*0:0*/ is_irq, CData/*0:0*/ is_vect, CData/*5:0*/ code, CData/*1:0*/ tc);
    void __VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name);
    void __VnoInFunc_start(Variane_testharness__Syms* __restrict vlSymsp) {}
    void __VnoInFunc_stop(Variane_testharness__Syms* __restrict vlSymsp) {}
  private:
    void _ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp);
  public:
    Variane_testharness_trap_cov__03a__03acg_trap_vector() = default;
    void init(Variane_testharness__Syms* __restrict vlSymsp);
    ~Variane_testharness_trap_cov__03a__03acg_trap_vector() {}
};


#endif  // guard
