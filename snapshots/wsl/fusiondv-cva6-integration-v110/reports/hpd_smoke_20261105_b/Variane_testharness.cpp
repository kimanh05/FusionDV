// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Model implementation (design independent parts)

#include "Variane_testharness__pch.h"

//============================================================
// Constructors

Variane_testharness::Variane_testharness(VerilatedContext* _vcontextp__, const char* _vcname__)
    : VerilatedModel{*_vcontextp__}
    , vlSymsp{new Variane_testharness__Syms(contextp(), _vcname__, this)}
    , m_evalLoop{*this, /*convergeLimit:*/ 10000}
    , clk_i{vlSymsp->TOP.clk_i}
    , rst_ni{vlSymsp->TOP.rst_ni}
    , rtc_i{vlSymsp->TOP.rtc_i}
    , exit_o{vlSymsp->TOP.exit_o}
    , __PVT__std{vlSymsp->TOP.__PVT__std}
    , __PVT____024unit{vlSymsp->TOP.__PVT____024unit}
    , __PVT__cva6_cov_pkg{vlSymsp->TOP.__PVT__cva6_cov_pkg}
    , __PVT__ariane_testharness__DOT__slave__BRA__1__KET__{vlSymsp->TOP.__PVT__ariane_testharness__DOT__slave__BRA__1__KET__}
    , __PVT__ariane_testharness__DOT__slave__BRA__0__KET__{vlSymsp->TOP.__PVT__ariane_testharness__DOT__slave__BRA__0__KET__}
    , __PVT__ariane_testharness__DOT__master__BRA__9__KET__{vlSymsp->TOP.__PVT__ariane_testharness__DOT__master__BRA__9__KET__}
    , __PVT__ariane_testharness__DOT__master__BRA__8__KET__{vlSymsp->TOP.__PVT__ariane_testharness__DOT__master__BRA__8__KET__}
    , __PVT__ariane_testharness__DOT__master__BRA__7__KET__{vlSymsp->TOP.__PVT__ariane_testharness__DOT__master__BRA__7__KET__}
    , __PVT__ariane_testharness__DOT__master__BRA__6__KET__{vlSymsp->TOP.__PVT__ariane_testharness__DOT__master__BRA__6__KET__}
    , __PVT__ariane_testharness__DOT__master__BRA__5__KET__{vlSymsp->TOP.__PVT__ariane_testharness__DOT__master__BRA__5__KET__}
    , __PVT__ariane_testharness__DOT__master__BRA__4__KET__{vlSymsp->TOP.__PVT__ariane_testharness__DOT__master__BRA__4__KET__}
    , __PVT__ariane_testharness__DOT__master__BRA__3__KET__{vlSymsp->TOP.__PVT__ariane_testharness__DOT__master__BRA__3__KET__}
    , __PVT__ariane_testharness__DOT__master__BRA__2__KET__{vlSymsp->TOP.__PVT__ariane_testharness__DOT__master__BRA__2__KET__}
    , __PVT__ariane_testharness__DOT__master__BRA__1__KET__{vlSymsp->TOP.__PVT__ariane_testharness__DOT__master__BRA__1__KET__}
    , __PVT__ariane_testharness__DOT__master__BRA__0__KET__{vlSymsp->TOP.__PVT__ariane_testharness__DOT__master__BRA__0__KET__}
    , __PVT__ariane_testharness__DOT__dram{vlSymsp->TOP.__PVT__ariane_testharness__DOT__dram}
    , __PVT__ariane_testharness__DOT__dram_delayed{vlSymsp->TOP.__PVT__ariane_testharness__DOT__dram_delayed}
    , __PVT__ariane_testharness__DOT__i_uart_bus{vlSymsp->TOP.__PVT__ariane_testharness__DOT__i_uart_bus}
    , __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif{vlSymsp->TOP.__PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif}
    , __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_core_config_cov{vlSymsp->TOP.__PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_core_config_cov}
    , __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_reset_boot_cov{vlSymsp->TOP.__PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_reset_boot_cov}
    , __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_superscalar_cov{vlSymsp->TOP.__PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_superscalar_cov}
    , __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_rv64i_cov{vlSymsp->TOP.__PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_rv64i_cov}
    , __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_rv64i_mem_cov{vlSymsp->TOP.__PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_rv64i_mem_cov}
    , __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_rv64i_ctrl_cov{vlSymsp->TOP.__PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_rv64i_ctrl_cov}
    , __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_fence_cov{vlSymsp->TOP.__PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_fence_cov}
    , __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_m_ext_cov{vlSymsp->TOP.__PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_m_ext_cov}
    , __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_atomic_cov{vlSymsp->TOP.__PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_atomic_cov}
    , __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_f_ext_cov{vlSymsp->TOP.__PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_f_ext_cov}
    , __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_d_ext_cov{vlSymsp->TOP.__PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_d_ext_cov}
    , __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_fp_ctrl_cov{vlSymsp->TOP.__PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_fp_ctrl_cov}
    , __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_compressed_cov{vlSymsp->TOP.__PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_compressed_cov}
    , __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_extra_isa_cov{vlSymsp->TOP.__PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_extra_isa_cov}
    , __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_csr_cov{vlSymsp->TOP.__PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_csr_cov}
    , __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_privilege_cov{vlSymsp->TOP.__PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_privilege_cov}
    , __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_trap_cov{vlSymsp->TOP.__PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_trap_cov}
    , __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_wfi_cov{vlSymsp->TOP.__PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_wfi_cov}
    , __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_memory_map_cov{vlSymsp->TOP.__PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_memory_map_cov}
    , __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_pmp_cov{vlSymsp->TOP.__PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_pmp_cov}
    , __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_sv39_cov{vlSymsp->TOP.__PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_sv39_cov}
    , __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_exception_cov{vlSymsp->TOP.__PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_exception_cov}
    , __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_interrupt_cov{vlSymsp->TOP.__PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_interrupt_cov}
    , __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_fence_t_cov{vlSymsp->TOP.__PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_fence_t_cov}
    , __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_perf_cov{vlSymsp->TOP.__PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_perf_cov}
    , __PVT__ariane_testharness__DOT__i_ariane_peripherals__DOT__reg_bus{vlSymsp->TOP.__PVT__ariane_testharness__DOT__i_ariane_peripherals__DOT__reg_bus}
    , std__03a__03asemaphore__Vclpkg{vlSymsp->TOP.std__03a__03asemaphore__Vclpkg}
    , std__03a__03aprocess__Vclpkg{vlSymsp->TOP.std__03a__03aprocess__Vclpkg}
    , core_config_cov__03a__03acg_core_config__Vclpkg{vlSymsp->TOP.core_config_cov__03a__03acg_core_config__Vclpkg}
    , core_config_cov__03a__03acg_pa_width__Vclpkg{vlSymsp->TOP.core_config_cov__03a__03acg_pa_width__Vclpkg}
    , core_config_cov__03a__03acg_rv64_width__Vclpkg{vlSymsp->TOP.core_config_cov__03a__03acg_rv64_width__Vclpkg}
    , reset_boot_cov__03a__03acg_reset_boot__Vclpkg{vlSymsp->TOP.reset_boot_cov__03a__03acg_reset_boot__Vclpkg}
    , superscalar_cov__03a__03acg_superscalar__Vclpkg{vlSymsp->TOP.superscalar_cov__03a__03acg_superscalar__Vclpkg}
    , rv64i_cov__03a__03acg_rv64i_alu__Vclpkg{vlSymsp->TOP.rv64i_cov__03a__03acg_rv64i_alu__Vclpkg}
    , rv64i_mem_cov__03a__03acg_rv64i_mem__Vclpkg{vlSymsp->TOP.rv64i_mem_cov__03a__03acg_rv64i_mem__Vclpkg}
    , rv64i_ctrl_cov__03a__03acg_rv64i_ctrl__Vclpkg{vlSymsp->TOP.rv64i_ctrl_cov__03a__03acg_rv64i_ctrl__Vclpkg}
    , fence_cov__03a__03acg_fence__Vclpkg{vlSymsp->TOP.fence_cov__03a__03acg_fence__Vclpkg}
    , m_ext_cov__03a__03acg_m_ext__Vclpkg{vlSymsp->TOP.m_ext_cov__03a__03acg_m_ext__Vclpkg}
    , atomic_cov__03a__03acg_atomic__Vclpkg{vlSymsp->TOP.atomic_cov__03a__03acg_atomic__Vclpkg}
    , atomic_cov__03a__03acg_atomic_permission__Vclpkg{vlSymsp->TOP.atomic_cov__03a__03acg_atomic_permission__Vclpkg}
    , f_ext_cov__03a__03acg_f_ext_mem__Vclpkg{vlSymsp->TOP.f_ext_cov__03a__03acg_f_ext_mem__Vclpkg}
    , f_ext_cov__03a__03acg_f_ext_arith__Vclpkg{vlSymsp->TOP.f_ext_cov__03a__03acg_f_ext_arith__Vclpkg}
    , f_ext_cov__03a__03acg_f_ext_fma__Vclpkg{vlSymsp->TOP.f_ext_cov__03a__03acg_f_ext_fma__Vclpkg}
    , f_ext_cov__03a__03acg_f_ext_misc__Vclpkg{vlSymsp->TOP.f_ext_cov__03a__03acg_f_ext_misc__Vclpkg}
    , f_ext_cov__03a__03acg_f_ext_conv__Vclpkg{vlSymsp->TOP.f_ext_cov__03a__03acg_f_ext_conv__Vclpkg}
    , d_ext_cov__03a__03acg_d_ext_mem__Vclpkg{vlSymsp->TOP.d_ext_cov__03a__03acg_d_ext_mem__Vclpkg}
    , d_ext_cov__03a__03acg_d_ext_arith__Vclpkg{vlSymsp->TOP.d_ext_cov__03a__03acg_d_ext_arith__Vclpkg}
    , d_ext_cov__03a__03acg_d_ext_fma__Vclpkg{vlSymsp->TOP.d_ext_cov__03a__03acg_d_ext_fma__Vclpkg}
    , d_ext_cov__03a__03acg_d_ext_misc__Vclpkg{vlSymsp->TOP.d_ext_cov__03a__03acg_d_ext_misc__Vclpkg}
    , d_ext_cov__03a__03acg_d_ext_conv__Vclpkg{vlSymsp->TOP.d_ext_cov__03a__03acg_d_ext_conv__Vclpkg}
    , fp_ctrl_cov__03a__03acg_fp_ctrl__Vclpkg{vlSymsp->TOP.fp_ctrl_cov__03a__03acg_fp_ctrl__Vclpkg}
    , compressed_cov__03a__03acg_compressed__Vclpkg{vlSymsp->TOP.compressed_cov__03a__03acg_compressed__Vclpkg}
    , extra_isa_cov__03a__03acg_extra_isa__Vclpkg{vlSymsp->TOP.extra_isa_cov__03a__03acg_extra_isa__Vclpkg}
    , csr_cov__03a__03acg_csr__Vclpkg{vlSymsp->TOP.csr_cov__03a__03acg_csr__Vclpkg}
    , privilege_cov__03a__03acg_privilege__Vclpkg{vlSymsp->TOP.privilege_cov__03a__03acg_privilege__Vclpkg}
    , trap_cov__03a__03acg_trap_vector__Vclpkg{vlSymsp->TOP.trap_cov__03a__03acg_trap_vector__Vclpkg}
    , trap_cov__03a__03acg_trap_context__Vclpkg{vlSymsp->TOP.trap_cov__03a__03acg_trap_context__Vclpkg}
    , wfi_cov__03a__03acg_wfi__Vclpkg{vlSymsp->TOP.wfi_cov__03a__03acg_wfi__Vclpkg}
    , memory_map_cov__03a__03acg_memory_map__Vclpkg{vlSymsp->TOP.memory_map_cov__03a__03acg_memory_map__Vclpkg}
    , pmp_cov__03a__03acg_pmp__Vclpkg{vlSymsp->TOP.pmp_cov__03a__03acg_pmp__Vclpkg}
    , sv39_cov__03a__03acg_sv39__Vclpkg{vlSymsp->TOP.sv39_cov__03a__03acg_sv39__Vclpkg}
    , exception_cov__03a__03acg_exception__Vclpkg{vlSymsp->TOP.exception_cov__03a__03acg_exception__Vclpkg}
    , interrupt_cov__03a__03acg_interrupt__Vclpkg{vlSymsp->TOP.interrupt_cov__03a__03acg_interrupt__Vclpkg}
    , fence_t_cov__03a__03acg_fence_t__Vclpkg{vlSymsp->TOP.fence_t_cov__03a__03acg_fence_t__Vclpkg}
    , perf_cov__03a__03acg_perf__Vclpkg{vlSymsp->TOP.perf_cov__03a__03acg_perf__Vclpkg}
    , rootp{&(vlSymsp->TOP)}
{
    // Register model with the context
    contextp()->addModel(this);
}

Variane_testharness::Variane_testharness(const char* _vcname__)
    : Variane_testharness(Verilated::threadContextp(), _vcname__)
{
}

//============================================================
// Destructor

Variane_testharness::~Variane_testharness() {
    delete vlSymsp;
}

//============================================================
// Evaluation function

#ifdef VL_DEBUG
void Variane_testharness___024root___eval_debug_assertions(Variane_testharness___024root* vlSelf);
#endif  // VL_DEBUG
VL_ATTR_COLD void Variane_testharness___024root___eval_static(Variane_testharness___024root* vlSelf);
VL_ATTR_COLD void Variane_testharness___024root___eval_initial(Variane_testharness___024root* vlSelf);
VL_ATTR_COLD bool Variane_testharness___024root___eval_stl(Variane_testharness___024root* vlSelf, CData/*0:0*/ firstIteration);
void Variane_testharness___024root___eval_sample(Variane_testharness___024root* vlSelf);
bool Variane_testharness___024root___eval_ico(Variane_testharness___024root* vlSelf, CData/*0:0*/ firstIteration);
bool Variane_testharness___024root___eval_act(Variane_testharness___024root* vlSelf);
bool Variane_testharness___024root___eval_inact(Variane_testharness___024root* vlSelf);
bool Variane_testharness___024root___eval_nba(Variane_testharness___024root* vlSelf);
bool Variane_testharness___024root___eval_obs(Variane_testharness___024root* vlSelf);
bool Variane_testharness___024root___eval_react(Variane_testharness___024root* vlSelf);
void Variane_testharness___024root___eval_postponed(Variane_testharness___024root* vlSelf);
VL_ATTR_COLD void Variane_testharness___024root___eval_final(Variane_testharness___024root* vlSelf);
VL_ATTR_COLD void Variane_testharness___024root___eval_dump_triggers__stl(Variane_testharness___024root* vlSelf);
VL_ATTR_COLD void Variane_testharness___024root___eval_dump_triggers__ico(Variane_testharness___024root* vlSelf);
VL_ATTR_COLD void Variane_testharness___024root___eval_dump_triggers__act(Variane_testharness___024root* vlSelf);
VL_ATTR_COLD void Variane_testharness___024root___eval_dump_triggers__nba(Variane_testharness___024root* vlSelf);
VL_ATTR_COLD void Variane_testharness___024root___eval_dump_triggers__obs(Variane_testharness___024root* vlSelf);
VL_ATTR_COLD void Variane_testharness___024root___eval_dump_triggers__react(Variane_testharness___024root* vlSelf);

void Variane_testharness::eval_step() {
    VL_DEBUG_IF(VL_DBG_MSGF("+++++TOP Evaluate Variane_testharness::eval_step\n"); );
    m_evalLoop.eval();
}

void Variane_testharness::evalBegin() {
#ifdef VL_DEBUG
    // Debug assertions
    Variane_testharness___024root___eval_debug_assertions(&(vlSymsp->TOP));
#endif  // VL_DEBUG
    vlSymsp->__Vm_deleter.deleteAll();
}

void Variane_testharness::evalEnd() {
    // Evaluate cleanup
    Verilated::endOfEval(vlSymsp->__Vm_evalMsgQp);
}

void Variane_testharness::evalStatic() {
    Variane_testharness___024root___eval_static(&(vlSymsp->TOP));
}

void Variane_testharness::evalInitial() {
    Variane_testharness___024root___eval_initial(&(vlSymsp->TOP));
}

bool Variane_testharness::evalStl(bool firstIteration) {
    return Variane_testharness___024root___eval_stl(&(vlSymsp->TOP), firstIteration);
}

void Variane_testharness::evalSample() {
    Variane_testharness___024root___eval_sample(&(vlSymsp->TOP));
}

bool Variane_testharness::evalIco(bool firstIteration) {
    return Variane_testharness___024root___eval_ico(&(vlSymsp->TOP), firstIteration);
}

bool Variane_testharness::evalAct() {
    return Variane_testharness___024root___eval_act(&(vlSymsp->TOP));
}

bool Variane_testharness::evalInact() {
    return Variane_testharness___024root___eval_inact(&(vlSymsp->TOP));
}

bool Variane_testharness::evalNba() {
    return Variane_testharness___024root___eval_nba(&(vlSymsp->TOP));
}

bool Variane_testharness::evalObs() {
    return Variane_testharness___024root___eval_obs(&(vlSymsp->TOP));
}

bool Variane_testharness::evalReact() {
    return Variane_testharness___024root___eval_react(&(vlSymsp->TOP));
}

void Variane_testharness::evalPostponed() {
    Variane_testharness___024root___eval_postponed(&(vlSymsp->TOP));
}

void Variane_testharness::evalFinal() {
    Variane_testharness___024root___eval_final(&(vlSymsp->TOP));
}

VL_ATTR_COLD void Variane_testharness::dumpTriggersStl() {
    Variane_testharness___024root___eval_dump_triggers__stl(&(vlSymsp->TOP));
}

VL_ATTR_COLD void Variane_testharness::dumpTriggersIco() {
    Variane_testharness___024root___eval_dump_triggers__ico(&(vlSymsp->TOP));
}

VL_ATTR_COLD void Variane_testharness::dumpTriggersAct() {
    Variane_testharness___024root___eval_dump_triggers__act(&(vlSymsp->TOP));
}

VL_ATTR_COLD void Variane_testharness::dumpTriggersNba() {
    Variane_testharness___024root___eval_dump_triggers__nba(&(vlSymsp->TOP));
}

VL_ATTR_COLD void Variane_testharness::dumpTriggersObs() {
    Variane_testharness___024root___eval_dump_triggers__obs(&(vlSymsp->TOP));
}

VL_ATTR_COLD void Variane_testharness::dumpTriggersReact() {
    Variane_testharness___024root___eval_dump_triggers__react(&(vlSymsp->TOP));
}

//============================================================
// Events and timing
bool Variane_testharness::eventsPending() { return false; }

uint64_t Variane_testharness::nextTimeSlot() {
    VL_FATAL_MT(__FILE__, __LINE__, "", "No delays in the design");
    return 0;
}

//============================================================
// Utilities

const char* Variane_testharness::name() const {
    return vlSymsp->name();
}

//============================================================
// Invoke final blocks

VL_ATTR_COLD void Variane_testharness::final() {
    contextp()->executingFinal(true);
    evalFinal();
    contextp()->executingFinal(false);
}

//============================================================
// Implementations of abstract methods from VerilatedModel

const char* Variane_testharness::hierName() const { return vlSymsp->name(); }
const char* Variane_testharness::modelName() const { return "Variane_testharness"; }
unsigned Variane_testharness::threads() const { return 1; }
void Variane_testharness::prepareClone() const { contextp()->prepareClone(); }
void Variane_testharness::atClone() const {
    contextp()->threadPoolpOnClone();
}
