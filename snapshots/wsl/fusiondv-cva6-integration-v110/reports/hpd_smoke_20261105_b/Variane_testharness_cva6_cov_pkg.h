// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Variane_testharness.h for the primary calling header

#ifndef VERILATED_VARIANE_TESTHARNESS_CVA6_COV_PKG_H_
#define VERILATED_VARIANE_TESTHARNESS_CVA6_COV_PKG_H_  // guard

#include "verilated.h"
#include "verilated_cov.h"
#include "verilated_covergroup.h"


class Variane_testharness__Syms;

class alignas(VL_CACHE_LINE_BYTES) Variane_testharness_cva6_cov_pkg final {
  public:

    // DESIGN SPECIFIC STATE
    CData/*7:0*/ __PVT__tb_fault_setup_mask;
    CData/*0:0*/ dev_summary_done;
    VlWide<5>/*159:0*/ __VcaseTableOut65;
    VlUnpacked<IData/*31:0*/, 11> dev_cnt;

    // INTERNAL VARIABLES
    Variane_testharness__Syms* vlSymsp;
    const char* vlNamep;

    // PARAMETERS
    static constexpr VlUnpacked<QData/*63:0*/, 11> __PVT__REG_BASE = {{
        0x0000000080000000ULL, 0x0000000008000000ULL,
        0x0000000010020000ULL, 0x000000000c000000ULL,
        0x0000000002000000ULL, 0x0000000002010000ULL,
        0x0000000000110000ULL, 0x0000000000100000ULL,
        0x0000000000001000ULL, 0x0000000000010000ULL,
        0ULL
    }};
    static constexpr VlUnpacked<QData/*63:0*/, 11> __PVT__REG_SIZE = {{
        0x0000000010000000ULL, 0x0000000000010000ULL,
        0x0000000000001000ULL, 0x0000000004000000ULL,
        0x0000000000010000ULL, 0x0000000000001000ULL,
        0x0000000000001000ULL, 0x0000000000001000ULL,
        0x0000000000001000ULL, 0x0000000000010000ULL,
        0x0000000000001000ULL
    }};
    static constexpr VlUnpacked<QData/*63:0*/, 11> __PVT__REG_MID = {{
        0x0000000008000000ULL, 0x0000000000008000ULL,
        0x0000000000000800ULL, 0x0000000002000000ULL,
        0x0000000000008000ULL, 0x0000000000000800ULL,
        0x0000000000000800ULL, 0x0000000000000800ULL,
        0x0000000000000800ULL, 0x0000000000008000ULL,
        0x0000000000000800ULL
    }};

    // CONSTRUCTORS
    Variane_testharness_cva6_cov_pkg();
    ~Variane_testharness_cva6_cov_pkg();
    void ctor(Variane_testharness__Syms* symsp, const char* namep);
    void dtor();
    VL_UNCOPYABLE(Variane_testharness_cva6_cov_pkg);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
    void __vlCoverInsert(uint32_t* countp, bool enable, bool localCounter, const char* filenamep, int lineno, int column,
        const char* hierp, const char* pagep, const char* commentp, const char* linescovp,
        const char* fsmVarp, const char* fsmFromp, const char* fsmTop, const char* fsmTagp);
};


#endif  // guard
