// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Variane_testharness.h for the primary calling header

#ifndef VERILATED_VARIANE_TESTHARNESS_FENCE_COV_H_
#define VERILATED_VARIANE_TESTHARNESS_FENCE_COV_H_  // guard

#include "verilated.h"
#include "verilated_cov.h"
#include "verilated_covergroup.h"
#include "Variane_testharness_fence_cov.h"
class Variane_testharness_fence_cov__03a__03acg_fence;


class Variane_testharness__Syms;
struct Variane_testharness_smc_t__struct__0 {
    CData/*0:0*/ __PVT__vld;
    QData/*63:0*/ __PVT__addr8;
    QData/*63:0*/ __PVT__data;
    CData/*7:0*/ __PVT__be;
    IData/*31:0*/ __PVT__epoch;

    bool operator==(const Variane_testharness_smc_t__struct__0& rhs) const {
        return __PVT__vld == rhs.__PVT__vld
            && __PVT__addr8 == rhs.__PVT__addr8
            && __PVT__data == rhs.__PVT__data
            && __PVT__be == rhs.__PVT__be
            && __PVT__epoch == rhs.__PVT__epoch;
    }
    bool operator!=(const Variane_testharness_smc_t__struct__0& rhs) const {
        return !(*this == rhs);
    }

    bool operator<(const Variane_testharness_smc_t__struct__0& rhs) const {
        if (__PVT__vld < rhs.__PVT__vld) return true;
        if (rhs.__PVT__vld < __PVT__vld) return false;
        if (__PVT__addr8 < rhs.__PVT__addr8) return true;
        if (rhs.__PVT__addr8 < __PVT__addr8) return false;
        if (__PVT__data < rhs.__PVT__data) return true;
        if (rhs.__PVT__data < __PVT__data) return false;
        if (__PVT__be < rhs.__PVT__be) return true;
        if (rhs.__PVT__be < __PVT__be) return false;
        if (__PVT__epoch < rhs.__PVT__epoch) return true;
        if (rhs.__PVT__epoch < __PVT__epoch) return false;
        return false;
    }
};
template <>
struct VlIsCustomStruct<Variane_testharness_smc_t__struct__0> : public std::true_type {};

class alignas(VL_CACHE_LINE_BYTES) Variane_testharness_fence_cov final {
  public:

    // DESIGN SPECIFIC STATE
    CData/*0:0*/ __VlemCall_2__is_store_mn;
    IData/*31:0*/ __VlemCall_3__mem_size_log2;
    IData/*31:0*/ __VlemCond_1;
    IData/*31:0*/ __VlemCall_0__check_smc;
    IData/*31:0*/ __PVT__smc_wp;
    IData/*31:0*/ __PVT__fencei_epoch;
    IData/*31:0*/ __PVT__unnamedblk6__DOT__i;
    IData/*31:0*/ __PVT__unnamedblk6__DOT__unnamedblk7__DOT__unnamedblk8__DOT__vis;
    IData/*31:0*/ __PVT__unnamedblk6__DOT__unnamedblk7__DOT__unnamedblk8__DOT__unnamedblk9__DOT__sz;
    IData/*31:0*/ __PVT__unnamedblk6__DOT__unnamedblk7__DOT__unnamedblk8__DOT__unnamedblk9__DOT__lane;
    IData/*31:0*/ __PVT__unnamedblk6__DOT__unnamedblk7__DOT__unnamedblk8__DOT__unnamedblk9__DOT__unnamedblk10__DOT__b;
    VlWide<18>/*547:0*/ __PVT__unnamedblk6__DOT__unnamedblk7__DOT__r;
    VlUnpacked<Variane_testharness_smc_t__struct__0, 16> __PVT__smc;
    VlClassRef<Variane_testharness_fence_cov__03a__03acg_fence> __PVT__cg_fence_i;

    // INTERNAL VARIABLES
    Variane_testharness__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Variane_testharness_fence_cov();
    ~Variane_testharness_fence_cov();
    void ctor(Variane_testharness__Syms* symsp, const char* namep);
    void dtor();
    VL_UNCOPYABLE(Variane_testharness_fence_cov);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
    void __vlCoverInsert(uint32_t* countp, bool enable, bool localCounter, const char* filenamep, int lineno, int column,
        const char* hierp, const char* pagep, const char* commentp, const char* linescovp,
        const char* fsmVarp, const char* fsmFromp, const char* fsmTop, const char* fsmTagp);
};


#endif  // guard
