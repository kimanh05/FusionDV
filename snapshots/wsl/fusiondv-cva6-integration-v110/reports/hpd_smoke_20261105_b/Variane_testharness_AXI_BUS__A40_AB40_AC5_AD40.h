// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Variane_testharness.h for the primary calling header

#ifndef VERILATED_VARIANE_TESTHARNESS_AXI_BUS__A40_AB40_AC5_AD40_H_
#define VERILATED_VARIANE_TESTHARNESS_AXI_BUS__A40_AB40_AC5_AD40_H_  // guard

#include "verilated.h"
#include "verilated_cov.h"
#include "verilated_covergroup.h"


class Variane_testharness__Syms;

class alignas(VL_CACHE_LINE_BYTES) Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40 final {
  public:

    // DESIGN SPECIFIC STATE
    // Anonymous structures to workaround compiler member-count bugs
    struct {
        CData/*4:0*/ aw_id;
        CData/*7:0*/ aw_len;
        CData/*0:0*/ aw_ready;
        CData/*7:0*/ w_strb;
        CData/*0:0*/ w_last;
        CData/*0:0*/ w_valid;
        CData/*0:0*/ w_ready;
        CData/*4:0*/ b_id;
        CData/*0:0*/ b_valid;
        CData/*4:0*/ ar_id;
        CData/*7:0*/ ar_len;
        CData/*0:0*/ ar_ready;
        CData/*4:0*/ r_id;
        CData/*0:0*/ r_last;
        CData/*0:0*/ r_valid;
        CData/*0:0*/ r_ready;
        CData/*3:0*/ __VdfgRegularize_h6e95ff9d_0_339;
        CData/*3:0*/ __VdfgRegularize_h6e95ff9d_0_340;
        CData/*3:0*/ __VdfgRegularize_h6e95ff9d_0_341;
        CData/*2:0*/ __VdfgRegularize_h6e95ff9d_0_344;
        CData/*2:0*/ __VdfgRegularize_h6e95ff9d_0_345;
        CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_411;
        CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_496;
        CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_587;
        CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_597;
        CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_598;
        CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_599;
        CData/*1:0*/ __VdfgRegularize_h6e95ff9d_0_1024;
        CData/*1:0*/ __VdfgRegularize_h6e95ff9d_0_1025;
        CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_1121;
        CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_1138;
        CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_1145;
        CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_1152;
        CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_1153;
        CData/*2:0*/ __VdfgRegularize_h6e95ff9d_0_1982;
        CData/*7:0*/ __VdfgRegularize_h6e95ff9d_0_2037;
        CData/*7:0*/ __VdfgRegularize_h6e95ff9d_0_2043;
        CData/*7:0*/ __VdfgRegularize_h6e95ff9d_0_2051;
        CData/*2:0*/ __VdfgRegularize_h6e95ff9d_0_2110;
        CData/*1:0*/ __VdfgRegularize_h6e95ff9d_0_2112;
        CData/*2:0*/ __VdfgRegularize_h6e95ff9d_0_2114;
        CData/*1:0*/ __VdfgRegularize_h6e95ff9d_0_2116;
        CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2593;
        CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2594;
        CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2596;
        CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2597;
        CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2626;
        CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2627;
        CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2628;
        CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2629;
        CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2630;
        CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2631;
        CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2636;
        CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2637;
        CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2638;
        CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2639;
        CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2656;
        CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2663;
        CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2667;
        CData/*0:0*/ __VdfgRegularize_h6e95ff9d_0_2668;
        VlWide<73>/*2309:0*/ __VdfgRegularize_h6e95ff9d_0_1348;
        IData/*31:0*/ __VdfgRegularize_h6e95ff9d_0_2604;
        IData/*31:0*/ __VdfgRegularize_h6e95ff9d_0_2606;
        VlWide<73>/*2309:0*/ __VdfgRegularize_h6e95ff9d_0_3436;
    };
    struct {
        QData/*63:0*/ aw_addr;
        QData/*63:0*/ w_data;
        QData/*63:0*/ ar_addr;
        QData/*63:0*/ r_user;
        QData/*63:0*/ __VdfgRegularize_h6e95ff9d_0_2042;
        QData/*63:0*/ __VdfgRegularize_h6e95ff9d_0_2050;
        QData/*63:0*/ __VdfgRegularize_h6e95ff9d_0_2058;
        QData/*63:0*/ __VdfgRegularize_h6e95ff9d_0_2102;
    };

    // INTERNAL VARIABLES
    Variane_testharness__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40();
    ~Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40();
    void ctor(Variane_testharness__Syms* symsp, const char* namep);
    void dtor();
    VL_UNCOPYABLE(Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
    void __vlCoverInsert(uint32_t* countp, bool enable, bool localCounter, const char* filenamep, int lineno, int column,
        const char* hierp, const char* pagep, const char* commentp, const char* linescovp,
        const char* fsmVarp, const char* fsmFromp, const char* fsmTop, const char* fsmTagp);
};


#endif  // guard
