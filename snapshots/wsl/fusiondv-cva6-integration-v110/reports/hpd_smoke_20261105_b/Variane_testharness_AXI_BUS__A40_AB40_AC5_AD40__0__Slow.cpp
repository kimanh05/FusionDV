// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

VL_ATTR_COLD void Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___ctor_var_reset(Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+          Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___ctor_var_reset\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    const uint64_t __VscopeHash = VL_MURMUR64_HASH(vlSelf->vlNamep);
    vlSelf->aw_id = VL_SCOPED_RAND_RESET_I(5, __VscopeHash, 9509741160879617630ull);
    vlSelf->aw_addr = VL_SCOPED_RAND_RESET_Q(64, __VscopeHash, 12137323606626064423ull);
    vlSelf->aw_len = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 16300021278433169453ull);
    vlSelf->aw_ready = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 191578932042233452ull);
    vlSelf->w_data = VL_SCOPED_RAND_RESET_Q(64, __VscopeHash, 1356167372520825866ull);
    vlSelf->w_strb = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 10345301724960173782ull);
    vlSelf->w_last = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 12763562448185919174ull);
    vlSelf->w_valid = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 1598689714110194787ull);
    vlSelf->w_ready = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 6191156139041826059ull);
    vlSelf->b_id = VL_SCOPED_RAND_RESET_I(5, __VscopeHash, 424535470273131788ull);
    vlSelf->b_valid = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 1040118903267060698ull);
    vlSelf->ar_id = VL_SCOPED_RAND_RESET_I(5, __VscopeHash, 15502001169105851052ull);
    vlSelf->ar_addr = VL_SCOPED_RAND_RESET_Q(64, __VscopeHash, 11238140989117108765ull);
    vlSelf->ar_len = VL_SCOPED_RAND_RESET_I(8, __VscopeHash, 4902451535118909898ull);
    vlSelf->ar_ready = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 6480720733453627862ull);
    vlSelf->r_id = VL_SCOPED_RAND_RESET_I(5, __VscopeHash, 1076267822237918504ull);
    vlSelf->r_last = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 7946493877769508034ull);
    vlSelf->r_user = VL_SCOPED_RAND_RESET_Q(64, __VscopeHash, 10504074843033470163ull);
    vlSelf->r_valid = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 8716220725288817265ull);
    vlSelf->r_ready = VL_SCOPED_RAND_RESET_I(1, __VscopeHash, 5812217113783743825ull);
    vlSelf->__VdfgRegularize_h6e95ff9d_0_339 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_340 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_341 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_344 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_345 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_411 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_496 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_587 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_597 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_598 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_599 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_1024 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_1025 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_1121 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_1138 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_1145 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_1152 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_1153 = 0;
    VL_ZERO_RESET_W(2310, vlSelf->__VdfgRegularize_h6e95ff9d_0_1348);
    vlSelf->__VdfgRegularize_h6e95ff9d_0_1982 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2037 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2042 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2043 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2050 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2051 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2058 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2102 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2110 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2112 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2114 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2116 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2593 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2594 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2596 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2597 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2604 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2606 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2626 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2627 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2628 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2629 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2630 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2631 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2636 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2637 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2638 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2639 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2656 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2663 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2667 = 0;
    vlSelf->__VdfgRegularize_h6e95ff9d_0_2668 = 0;
    VL_ZERO_RESET_W(2310, vlSelf->__VdfgRegularize_h6e95ff9d_0_3436);
}

VL_ATTR_COLD void Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___configure_coverage(Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* vlSelf, bool first) {
    VL_DEBUG_IF(VL_DBG_MSGF("+          Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40___configure_coverage\n"); );
    Variane_testharness__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    (void)first;  // Prevent unused variable warning
}
