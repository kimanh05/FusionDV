// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Variane_testharness.h for the primary calling header

#ifndef VERILATED_VARIANE_TESTHARNESS_COMPRESSED_COV__03A__03ACG_COMPRESSED__VCLPKG_H_
#define VERILATED_VARIANE_TESTHARNESS_COMPRESSED_COV__03A__03ACG_COMPRESSED__VCLPKG_H_  // guard

#include "verilated.h"
#include "verilated_cov.h"
#include "verilated_covergroup.h"
#include "Variane_testharness_std.h"


class Variane_testharness__Syms;

class alignas(VL_CACHE_LINE_BYTES) Variane_testharness_compressed_cov__03a__03acg_compressed__Vclpkg final {
  public:

    // DESIGN SPECIFIC STATE
    IData/*31:0*/ __PVT____Vint;

    // INTERNAL VARIABLES
    Variane_testharness__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Variane_testharness_compressed_cov__03a__03acg_compressed__Vclpkg();
    ~Variane_testharness_compressed_cov__03a__03acg_compressed__Vclpkg();
    void ctor(Variane_testharness__Syms* symsp, const char* namep);
    void dtor();
    VL_UNCOPYABLE(Variane_testharness_compressed_cov__03a__03acg_compressed__Vclpkg);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
    void __vlCoverInsert(uint32_t* countp, bool enable, bool localCounter, const char* filenamep, int lineno, int column,
        const char* hierp, const char* pagep, const char* commentp, const char* linescovp,
        const char* fsmVarp, const char* fsmFromp, const char* fsmTop, const char* fsmTagp);
    void __VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn);
};


class Variane_testharness__Syms;

class Variane_testharness_compressed_cov__03a__03acg_compressed : public virtual VlClass {
  public:

    // DESIGN SPECIFIC STATE
    CData/*6:0*/ __PVT__c;
    CData/*1:0*/ __PVT__ic;
    CData/*0:0*/ __PVT__ic_v;
    CData/*1:0*/ __PVT__rc;
    CData/*0:0*/ __PVT__taken;
    CData/*1:0*/ __PVT__trans;
    CData/*0:0*/ __PVT__trans_v;
    CData/*0:0*/ __PVT__pc1;
    Variane_testharness_vl_covergroup_options_t__struct__0 __PVT__option;
    Variane_testharness_vl_covergroup_type_options_t__struct__0 __PVT__type_option;
    VlCoverpointT<1> __PVT____Vcp_cp_c_mem_opcode;
    VlCoverpointT<1> __PVT____Vcp_cp_c_form;
    VlCoverpointT<1> __PVT____Vcp_cp_c_alu_opcode;
    VlCoverpointT<1> __PVT____Vcp_cp_c_imm_class;
    VlCoverpointT<1> __PVT____Vcp_cp_c_reg_class;
    VlCoverpointT<1> __PVT____Vcp_cp_c_ctrl_opcode;
    VlCoverpointT<1> __PVT____Vcp_cp_branch_outcome;
    VlCoverpointT<1> __PVT____Vcp_cp_instr_len_transition;
    VlCoverpointT<1> __PVT____Vcp_cp_halfword_pc;
    VlCoverCross __PVT____Vcx_cross_c_alu_imm;
    VlCoverCross __PVT____Vcx_cross_c_alu_reg;

    // INTERNAL METHODS
    virtual const char* typeName() const { return "compressed_cov::cg_compressed"; }
    VlClass* clone() const { return new Variane_testharness_compressed_cov__03a__03acg_compressed(*this); }
    void __VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn);
    void __VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, CData/*6:0*/ c, CData/*1:0*/ ic, CData/*0:0*/ ic_v, CData/*1:0*/ rc, CData/*0:0*/ taken, CData/*1:0*/ trans, CData/*0:0*/ trans_v, CData/*0:0*/ pc1);
    void __VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name);
    void __VnoInFunc_start(Variane_testharness__Syms* __restrict vlSymsp) {}
    void __VnoInFunc_stop(Variane_testharness__Syms* __restrict vlSymsp) {}
  private:
    void _ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp);
  public:
    Variane_testharness_compressed_cov__03a__03acg_compressed() = default;
    void init(Variane_testharness__Syms* __restrict vlSymsp);
    ~Variane_testharness_compressed_cov__03a__03acg_compressed() {}
};


#endif  // guard
