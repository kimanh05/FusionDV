// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Variane_testharness.h for the primary calling header

#ifndef VERILATED_VARIANE_TESTHARNESS_F_EXT_COV__03A__03ACG_F_EXT_ARITH__VCLPKG_H_
#define VERILATED_VARIANE_TESTHARNESS_F_EXT_COV__03A__03ACG_F_EXT_ARITH__VCLPKG_H_  // guard

#include "verilated.h"
#include "verilated_cov.h"
#include "verilated_covergroup.h"
#include "Variane_testharness_std.h"


class Variane_testharness__Syms;

class alignas(VL_CACHE_LINE_BYTES) Variane_testharness_f_ext_cov__03a__03acg_f_ext_arith__Vclpkg final {
  public:

    // DESIGN SPECIFIC STATE
    IData/*31:0*/ __PVT____Vint;

    // INTERNAL VARIABLES
    Variane_testharness__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Variane_testharness_f_ext_cov__03a__03acg_f_ext_arith__Vclpkg();
    ~Variane_testharness_f_ext_cov__03a__03acg_f_ext_arith__Vclpkg();
    void ctor(Variane_testharness__Syms* symsp, const char* namep);
    void dtor();
    VL_UNCOPYABLE(Variane_testharness_f_ext_cov__03a__03acg_f_ext_arith__Vclpkg);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
    void __vlCoverInsert(uint32_t* countp, bool enable, bool localCounter, const char* filenamep, int lineno, int column,
        const char* hierp, const char* pagep, const char* commentp, const char* linescovp,
        const char* fsmVarp, const char* fsmFromp, const char* fsmTop, const char* fsmTagp);
    void __VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn);
};


class Variane_testharness__Syms;

class Variane_testharness_f_ext_cov__03a__03acg_f_ext_arith : public virtual VlClass {
  public:

    // DESIGN SPECIFIC STATE
    CData/*2:0*/ __PVT__rm;
    CData/*3:0*/ __PVT__cls;
    CData/*0:0*/ __PVT__cls_v;
    CData/*4:0*/ __PVT__ff;
    SData/*8:0*/ __PVT__mn;
    Variane_testharness_vl_covergroup_options_t__struct__0 __PVT__option;
    Variane_testharness_vl_covergroup_type_options_t__struct__0 __PVT__type_option;
    VlCoverpointT<1> __PVT____Vcp_cp_f_arith_opcode;
    VlCoverpointT<1> __PVT____Vcp_cp_rounding_mode;
    VlCoverpointT<1> __PVT____Vcp_cp_f32_value_class;
    VlCoverpointT<1> __PVT____Vcp_cp_fflag;

    // INTERNAL METHODS
    virtual const char* typeName() const { return "f_ext_cov::cg_f_ext_arith"; }
    VlClass* clone() const { return new Variane_testharness_f_ext_cov__03a__03acg_f_ext_arith(*this); }
    void __VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn);
    void __VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, SData/*8:0*/ mn, CData/*2:0*/ rm, CData/*3:0*/ cls, CData/*0:0*/ cls_v, CData/*4:0*/ ff);
    void __VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name);
    void __VnoInFunc_start(Variane_testharness__Syms* __restrict vlSymsp) {}
    void __VnoInFunc_stop(Variane_testharness__Syms* __restrict vlSymsp) {}
  private:
    void _ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp);
  public:
    Variane_testharness_f_ext_cov__03a__03acg_f_ext_arith() = default;
    void init(Variane_testharness__Syms* __restrict vlSymsp);
    ~Variane_testharness_f_ext_cov__03a__03acg_f_ext_arith() {}
};


#endif  // guard
