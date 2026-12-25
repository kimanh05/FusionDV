// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Variane_testharness.h for the primary calling header

#ifndef VERILATED_VARIANE_TESTHARNESS_D_EXT_COV__03A__03ACG_D_EXT_FMA__VCLPKG_H_
#define VERILATED_VARIANE_TESTHARNESS_D_EXT_COV__03A__03ACG_D_EXT_FMA__VCLPKG_H_  // guard

#include "verilated.h"
#include "verilated_cov.h"
#include "verilated_covergroup.h"
#include "Variane_testharness_std.h"


class Variane_testharness__Syms;

class alignas(VL_CACHE_LINE_BYTES) Variane_testharness_d_ext_cov__03a__03acg_d_ext_fma__Vclpkg final {
  public:

    // DESIGN SPECIFIC STATE
    IData/*31:0*/ __PVT____Vint;

    // INTERNAL VARIABLES
    Variane_testharness__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Variane_testharness_d_ext_cov__03a__03acg_d_ext_fma__Vclpkg();
    ~Variane_testharness_d_ext_cov__03a__03acg_d_ext_fma__Vclpkg();
    void ctor(Variane_testharness__Syms* symsp, const char* namep);
    void dtor();
    VL_UNCOPYABLE(Variane_testharness_d_ext_cov__03a__03acg_d_ext_fma__Vclpkg);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
    void __vlCoverInsert(uint32_t* countp, bool enable, bool localCounter, const char* filenamep, int lineno, int column,
        const char* hierp, const char* pagep, const char* commentp, const char* linescovp,
        const char* fsmVarp, const char* fsmFromp, const char* fsmTop, const char* fsmTagp);
    void __VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn);
};


class Variane_testharness__Syms;

class Variane_testharness_d_ext_cov__03a__03acg_d_ext_fma : public virtual VlClass {
  public:

    // DESIGN SPECIFIC STATE
    CData/*2:0*/ __PVT__rm;
    CData/*0:0*/ __PVT__disc;
    SData/*8:0*/ __PVT__mn;
    Variane_testharness_vl_covergroup_options_t__struct__0 __PVT__option;
    Variane_testharness_vl_covergroup_type_options_t__struct__0 __PVT__type_option;
    VlCoverpointT<1> __PVT____Vcp_cp_d_fma_opcode;
    VlCoverpointT<1> __PVT____Vcp_cp_rounding_mode;
    VlCoverpointT<1> __PVT____Vcp_cp_fused_discriminator;

    // INTERNAL METHODS
    virtual const char* typeName() const { return "d_ext_cov::cg_d_ext_fma"; }
    VlClass* clone() const { return new Variane_testharness_d_ext_cov__03a__03acg_d_ext_fma(*this); }
    void __VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn);
    void __VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, SData/*8:0*/ mn, CData/*2:0*/ rm, CData/*0:0*/ disc);
    void __VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name);
    void __VnoInFunc_start(Variane_testharness__Syms* __restrict vlSymsp) {}
    void __VnoInFunc_stop(Variane_testharness__Syms* __restrict vlSymsp) {}
  private:
    void _ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp);
  public:
    Variane_testharness_d_ext_cov__03a__03acg_d_ext_fma() = default;
    void init(Variane_testharness__Syms* __restrict vlSymsp);
    ~Variane_testharness_d_ext_cov__03a__03acg_d_ext_fma() {}
};


#endif  // guard
