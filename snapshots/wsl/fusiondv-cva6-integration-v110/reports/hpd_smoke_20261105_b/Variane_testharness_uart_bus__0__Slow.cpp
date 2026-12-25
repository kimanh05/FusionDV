// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

VL_ATTR_COLD void Variane_testharness_uart_bus___ctor_var_reset(Variane_testharness_uart_bus* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+        Variane_testharness_uart_bus___ctor_var_reset\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    const uint64_t __VscopeHash = VL_MURMUR64_HASH(vlSelf->vlNamep);
    vlSelf->rx = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 7329251852453572689ull);
    vlSelf->tx = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 16692943634734642928ull);
    vlSelf->rx_en = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 5733717060503103583ull);
}

VL_ATTR_COLD void Variane_testharness_uart_bus___configure_coverage(Variane_testharness_uart_bus* vlSelf, bool first) {
    VL_DEBUG_IF(VL_DBG_MSGF("+        Variane_testharness_uart_bus___configure_coverage\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    (void)first;  // Prevent unused variable warning
}
