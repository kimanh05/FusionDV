// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Variane_testharness.h for the primary calling header

#ifndef VERILATED_VARIANE_TESTHARNESS_FP_CTRL_COV__03A__03ACG_FP_CTRL__VCLPKG_H_
#define VERILATED_VARIANE_TESTHARNESS_FP_CTRL_COV__03A__03ACG_FP_CTRL__VCLPKG_H_  // guard

#include "verilated.h"
#include "verilated_cov.h"
#include "verilated_covergroup.h"
#include "Variane_testharness_std.h"


class Variane_testharness__Syms;

class alignas(VL_CACHE_LINE_BYTES) Variane_testharness_fp_ctrl_cov__03a__03acg_fp_ctrl__Vclpkg final {
  public:

    // DESIGN SPECIFIC STATE
    IData/*31:0*/ __PVT____Vint;

    // INTERNAL VARIABLES
    Variane_testharness__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Variane_testharness_fp_ctrl_cov__03a__03acg_fp_ctrl__Vclpkg();
    ~Variane_testharness_fp_ctrl_cov__03a__03acg_fp_ctrl__Vclpkg();
    void ctor(Variane_testharness__Syms* symsp, const char* namep);
    void dtor();
    VL_UNCOPYABLE(Variane_testharness_fp_ctrl_cov__03a__03acg_fp_ctrl__Vclpkg);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
    void __vlCoverInsert(uint32_t* countp, bool enable, bool localCounter, const char* filenamep, int lineno, int column,
        const char* hierp, const char* pagep, const char* commentp, const char* linescovp,
        const char* fsmVarp, const char* fsmFromp, const char* fsmTop, const char* fsmTagp);
    void __VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn);
};


class Variane_testharness__Syms;

class Variane_testharness_fp_ctrl_cov__03a__03acg_fp_ctrl : public virtual VlClass {
  public:

    // DESIGN SPECIFIC STATE
    CData/*1:0*/ __PVT__fs;
    CData/*0:0*/ __PVT__fs_v;
    CData/*0:0*/ __PVT__csr_v;
    CData/*2:0*/ __PVT__al;
    CData/*2:0*/ __PVT__rm;
    CData/*0:0*/ __PVT__rm_v;
    CData/*4:0*/ __PVT__ff;
    CData/*0:0*/ __PVT__ff_v;
    CData/*0:0*/ __PVT__ft_v;
    CData/*0:0*/ __PVT__off_illegal;
    SData/*11:0*/ __PVT__csr;
    IData/*31:0*/ __PVT__ftc;
    Variane_testharness_vl_covergroup_options_t__struct__0 __PVT__option;
    Variane_testharness_vl_covergroup_type_options_t__struct__0 __PVT__type_option;
    VlCoverpointT<1> __PVT____Vcp_cp_fs_state;
    VlCoverpointT<1> __PVT____Vcp_cp_fp_csr;
    VlCoverpointT<1> __PVT____Vcp_cp_alias_direction;
    VlCoverpointT<1> __PVT____Vcp_cp_rm;
    VlCoverpointT<1> __PVT____Vcp_cp_fflags;
    VlCoverpointT<1> __PVT____Vcp_cp_ftran_pattern;
    VlCoverpointT<1> __PVT____Vcp_cp_fs_off_access;

    // INTERNAL METHODS
    virtual const char* typeName() const { return "fp_ctrl_cov::cg_fp_ctrl"; }
    VlClass* clone() const { return new Variane_testharness_fp_ctrl_cov__03a__03acg_fp_ctrl(*this); }
    void __VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn);
    void __VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, CData/*1:0*/ fs, CData/*0:0*/ fs_v, SData/*11:0*/ csr, CData/*0:0*/ csr_v, CData/*2:0*/ al, CData/*2:0*/ rm, CData/*0:0*/ rm_v, CData/*4:0*/ ff, CData/*0:0*/ ff_v, IData/*31:0*/ ftc, CData/*0:0*/ ft_v, CData/*0:0*/ off_illegal);
    void __VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name);
    void __VnoInFunc_start(Variane_testharness__Syms* __restrict vlSymsp) {}
    void __VnoInFunc_stop(Variane_testharness__Syms* __restrict vlSymsp) {}
  private:
    void _ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp);
  public:
    Variane_testharness_fp_ctrl_cov__03a__03acg_fp_ctrl() = default;
    void init(Variane_testharness__Syms* __restrict vlSymsp);
    ~Variane_testharness_fp_ctrl_cov__03a__03acg_fp_ctrl() {}
};


#endif  // guard
