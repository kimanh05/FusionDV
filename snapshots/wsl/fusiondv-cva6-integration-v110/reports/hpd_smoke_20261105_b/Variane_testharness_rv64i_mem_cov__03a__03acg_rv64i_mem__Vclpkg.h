// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Variane_testharness.h for the primary calling header

#ifndef VERILATED_VARIANE_TESTHARNESS_RV64I_MEM_COV__03A__03ACG_RV64I_MEM__VCLPKG_H_
#define VERILATED_VARIANE_TESTHARNESS_RV64I_MEM_COV__03A__03ACG_RV64I_MEM__VCLPKG_H_  // guard

#include "verilated.h"
#include "verilated_cov.h"
#include "verilated_covergroup.h"
#include "Variane_testharness_std.h"


class Variane_testharness__Syms;

class alignas(VL_CACHE_LINE_BYTES) Variane_testharness_rv64i_mem_cov__03a__03acg_rv64i_mem__Vclpkg final {
  public:

    // DESIGN SPECIFIC STATE
    IData/*31:0*/ __PVT____Vint;

    // INTERNAL VARIABLES
    Variane_testharness__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Variane_testharness_rv64i_mem_cov__03a__03acg_rv64i_mem__Vclpkg();
    ~Variane_testharness_rv64i_mem_cov__03a__03acg_rv64i_mem__Vclpkg();
    void ctor(Variane_testharness__Syms* symsp, const char* namep);
    void dtor();
    VL_UNCOPYABLE(Variane_testharness_rv64i_mem_cov__03a__03acg_rv64i_mem__Vclpkg);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
    void __vlCoverInsert(uint32_t* countp, bool enable, bool localCounter, const char* filenamep, int lineno, int column,
        const char* hierp, const char* pagep, const char* commentp, const char* linescovp,
        const char* fsmVarp, const char* fsmFromp, const char* fsmTop, const char* fsmTagp);
    void __VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn);
};


class Variane_testharness__Syms;

class Variane_testharness_rv64i_mem_cov__03a__03acg_rv64i_mem : public virtual VlClass {
  public:

    // DESIGN SPECIFIC STATE
    CData/*0:0*/ __PVT__is_ld;
    CData/*0:0*/ __PVT__is_st;
    CData/*0:0*/ __PVT__msb;
    CData/*4:0*/ __PVT__so;
    SData/*8:0*/ __PVT__mn;
    Variane_testharness_vl_covergroup_options_t__struct__0 __PVT__option;
    Variane_testharness_vl_covergroup_type_options_t__struct__0 __PVT__type_option;
    VlCoverpointT<1> __PVT____Vcp_cp_load_opcode;
    VlCoverpointT<1> __PVT____Vcp_cp_load_data_class;
    VlCoverpointT<1> __PVT____Vcp_cp_addr_offset_class;
    VlCoverpointT<1> __PVT____Vcp_cp_store_opcode;
    VlCoverpointT<1> __PVT____Vcp_cp_store_byte_lane;

    // INTERNAL METHODS
    virtual const char* typeName() const { return "rv64i_mem_cov::cg_rv64i_mem"; }
    VlClass* clone() const { return new Variane_testharness_rv64i_mem_cov__03a__03acg_rv64i_mem(*this); }
    void __VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn);
    void __VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, SData/*8:0*/ mn, CData/*0:0*/ is_ld, CData/*0:0*/ is_st, CData/*0:0*/ msb, CData/*4:0*/ so);
    void __VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name);
    void __VnoInFunc_start(Variane_testharness__Syms* __restrict vlSymsp) {}
    void __VnoInFunc_stop(Variane_testharness__Syms* __restrict vlSymsp) {}
  private:
    void _ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp);
  public:
    Variane_testharness_rv64i_mem_cov__03a__03acg_rv64i_mem() = default;
    void init(Variane_testharness__Syms* __restrict vlSymsp);
    ~Variane_testharness_rv64i_mem_cov__03a__03acg_rv64i_mem() {}
};


#endif  // guard
