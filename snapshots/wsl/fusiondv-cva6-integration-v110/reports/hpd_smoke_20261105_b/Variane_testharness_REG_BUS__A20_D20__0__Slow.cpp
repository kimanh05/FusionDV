// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

VL_ATTR_COLD void Variane_testharness_REG_BUS__A20_D20___ctor_var_reset(Variane_testharness_REG_BUS__A20_D20* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+            Variane_testharness_REG_BUS__A20_D20___ctor_var_reset\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    const uint64_t __VscopeHash = VL_MURMUR64_HASH(vlSelf->vlNamep);
    vlSelf->clk_i = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 11908517815223722933ull);
    vlSelf->write = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 6996823270756637333ull);
}

VL_ATTR_COLD void Variane_testharness_REG_BUS__A20_D20___configure_coverage(Variane_testharness_REG_BUS__A20_D20* vlSelf, bool first) {
    VL_DEBUG_IF(VL_DBG_MSGF("+            Variane_testharness_REG_BUS__A20_D20___configure_coverage\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    (void)first;  // Prevent unused variable warning
}
