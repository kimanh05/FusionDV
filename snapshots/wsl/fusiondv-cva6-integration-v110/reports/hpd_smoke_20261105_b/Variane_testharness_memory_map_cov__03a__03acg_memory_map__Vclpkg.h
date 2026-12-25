// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Variane_testharness.h for the primary calling header

#ifndef VERILATED_VARIANE_TESTHARNESS_MEMORY_MAP_COV__03A__03ACG_MEMORY_MAP__VCLPKG_H_
#define VERILATED_VARIANE_TESTHARNESS_MEMORY_MAP_COV__03A__03ACG_MEMORY_MAP__VCLPKG_H_  // guard

#include "verilated.h"
#include "verilated_cov.h"
#include "verilated_covergroup.h"
#include "Variane_testharness_std.h"


class Variane_testharness__Syms;

class alignas(VL_CACHE_LINE_BYTES) Variane_testharness_memory_map_cov__03a__03acg_memory_map__Vclpkg final {
  public:

    // DESIGN SPECIFIC STATE
    IData/*31:0*/ __PVT____Vint;

    // INTERNAL VARIABLES
    Variane_testharness__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Variane_testharness_memory_map_cov__03a__03acg_memory_map__Vclpkg();
    ~Variane_testharness_memory_map_cov__03a__03acg_memory_map__Vclpkg();
    void ctor(Variane_testharness__Syms* symsp, const char* namep);
    void dtor();
    VL_UNCOPYABLE(Variane_testharness_memory_map_cov__03a__03acg_memory_map__Vclpkg);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
    void __vlCoverInsert(uint32_t* countp, bool enable, bool localCounter, const char* filenamep, int lineno, int column,
        const char* hierp, const char* pagep, const char* commentp, const char* linescovp,
        const char* fsmVarp, const char* fsmFromp, const char* fsmTop, const char* fsmTagp);
    void __VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn);
};


class Variane_testharness__Syms;

class Variane_testharness_memory_map_cov__03a__03acg_memory_map : public virtual VlClass {
  public:

    // DESIGN SPECIFIC STATE
    CData/*0:0*/ __PVT__bnd_v;
    CData/*2:0*/ __PVT__acc;
    CData/*0:0*/ __PVT__fault;
    CData/*3:0*/ __PVT__rg;
    CData/*1:0*/ __PVT__bc;
    CData/*0:0*/ __PVT__win_v;
    CData/*2:0*/ __PVT__sp;
    CData/*0:0*/ __PVT__buserr;
    CData/*0:0*/ __PVT__bus_v;
    IData/*31:0*/ __PVT__bcode;
    Variane_testharness_vl_covergroup_options_t__struct__0 __PVT__option;
    Variane_testharness_vl_covergroup_type_options_t__struct__0 __PVT__type_option;
    VlCoverpointT<1> __PVT____Vcp_cp_boundary_address;
    VlCoverpointT<1> __PVT____Vcp_cp_access_type;
    VlCoverpointT<1> __PVT____Vcp_cp_outcome;
    VlCoverpointT<1> __PVT____Vcp_cp_region;
    VlCoverpointT<1> __PVT____Vcp_cp_region_window;
    VlCoverpointT<1> __PVT____Vcp_cp_boundary_class;
    VlCoverpointT<1> __PVT____Vcp_cp_special_region_scenario;
    VlCoverpointT<1> __PVT____Vcp_cp_bus_response;
    VlCoverCross __PVT____Vcx_cross_boundary_access;
    VlCoverCross __PVT____Vcx_cross_window_boundary_access;

    // INTERNAL METHODS
    virtual const char* typeName() const { return "memory_map_cov::cg_memory_map"; }
    VlClass* clone() const { return new Variane_testharness_memory_map_cov__03a__03acg_memory_map(*this); }
    void __VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn);
    void __VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, IData/*31:0*/ bcode, CData/*0:0*/ bnd_v, CData/*2:0*/ acc, CData/*0:0*/ fault, CData/*3:0*/ rg, CData/*1:0*/ bc, CData/*0:0*/ win_v, CData/*2:0*/ sp, CData/*0:0*/ buserr, CData/*0:0*/ bus_v);
    void __VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name);
    void __VnoInFunc_start(Variane_testharness__Syms* __restrict vlSymsp) {}
    void __VnoInFunc_stop(Variane_testharness__Syms* __restrict vlSymsp) {}
  private:
    void _ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp);
  public:
    Variane_testharness_memory_map_cov__03a__03acg_memory_map() = default;
    void init(Variane_testharness__Syms* __restrict vlSymsp);
    ~Variane_testharness_memory_map_cov__03a__03acg_memory_map() {}
};


#endif  // guard
