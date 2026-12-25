// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

// Parameter definitions for Variane_testharness_cva6_cov_pkg
constexpr VlUnpacked<QData/*63:0*/, 11> Variane_testharness_cva6_cov_pkg::__PVT__REG_BASE;
constexpr VlUnpacked<QData/*63:0*/, 11> Variane_testharness_cva6_cov_pkg::__PVT__REG_SIZE;
constexpr VlUnpacked<QData/*63:0*/, 11> Variane_testharness_cva6_cov_pkg::__PVT__REG_MID;


void Variane_testharness_cva6_cov_pkg___ctor_var_reset(Variane_testharness_cva6_cov_pkg* vlSelf);

Variane_testharness_cva6_cov_pkg::Variane_testharness_cva6_cov_pkg() = default;
Variane_testharness_cva6_cov_pkg::~Variane_testharness_cva6_cov_pkg() = default;

void Variane_testharness_cva6_cov_pkg::ctor(Variane_testharness__Syms* symsp, const char* namep) {
    vlSymsp = symsp;
    vlNamep = strdup(Verilated::catName(vlSymsp->name(), namep));
    // Reset structure values
    Variane_testharness_cva6_cov_pkg___ctor_var_reset(this);
}

void Variane_testharness_cva6_cov_pkg___configure_coverage(Variane_testharness_cva6_cov_pkg* vlSelf, bool first);

void Variane_testharness_cva6_cov_pkg::__Vconfigure(bool first) {
    (void)first;  // Prevent unused variable warning
    Variane_testharness_cva6_cov_pkg___configure_coverage(this, first);
}

void Variane_testharness_cva6_cov_pkg::dtor() {
    VL_DO_DANGLING(std::free(const_cast<char*>(vlNamep)), vlNamep);
}

// Coverage
void Variane_testharness_cva6_cov_pkg::__vlCoverInsert(uint32_t* countp, bool enable, bool localCounter, const char* filenamep, int lineno, int column,
    const char* hierp, const char* pagep, const char* commentp, const char* linescovp,
    const char* fsmVarp, const char* fsmFromp, const char* fsmTop, const char* fsmTagp) {
    uint32_t* count32p = countp;
    static uint32_t fake_zero_count = 0;
    std::string fullhier = std::string{vlNamep} + hierp;
    if (!fullhier.empty() && fullhier[0] == '.') fullhier = fullhier.substr(1);
    if (!enable && !localCounter) count32p = &fake_zero_count;
    *count32p = 0;
    VL_COVER_INSERT(vlSymsp->_vm_contextp__->coveragep(), vlNamep, count32p,  "filename",filenamep,  "lineno",lineno,  "column",column,
        "hier",fullhier.c_str(),  "page",pagep,  "comment",commentp,  (linescovp[0] ? "linescov" : ""), linescovp,  (fsmVarp[0] ? "fsm_var" : ""), fsmVarp,  (fsmFromp[0] ? "fsm_from" : ""), fsmFromp,  (fsmTop[0] ? "fsm_to" : ""), fsmTop,  (fsmTagp[0] ? "fsm_tag" : ""), fsmTagp);
}
