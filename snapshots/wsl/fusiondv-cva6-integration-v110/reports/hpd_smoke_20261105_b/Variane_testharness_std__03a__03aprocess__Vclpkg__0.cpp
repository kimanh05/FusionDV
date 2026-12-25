// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_std__03a__03aprocess__Vclpkg::__VnoInFunc_self(VlProcessRef vlProcess, Variane_testharness__Syms* __restrict vlSymsp, VlClassRef<Variane_testharness_std__03a__03aprocess> &self__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_std__03a__03aprocess__Vclpkg::__VnoInFunc_self\n"); );
    // Body
    VlProcess::currentp(vlProcess.get());
    VlClassRef<Variane_testharness_std__03a__03aprocess> p;
    p = VL_NEW(Variane_testharness_std__03a__03aprocess, vlSymsp);
    self__Vfuncrtn = p;
}

void Variane_testharness_std__03a__03aprocess__Vclpkg::__VnoInFunc_killQueue(Variane_testharness__Syms* __restrict vlSymsp, VlQueue<VlClassRef<Variane_testharness_std__03a__03aprocess>> &processQueue) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_std__03a__03aprocess__Vclpkg::__VnoInFunc_killQueue\n"); );
}

void Variane_testharness_std__03a__03aprocess::__VnoInFunc_set_status(Variane_testharness__Syms* __restrict vlSymsp, IData/*31:0*/ s) {
    VL_DEBUG_IF(VL_DBG_MSGF("+          Variane_testharness_std__03a__03aprocess::__VnoInFunc_set_status\n"); );
}

void Variane_testharness_std__03a__03aprocess::__VnoInFunc_status(Variane_testharness__Syms* __restrict vlSymsp, IData/*31:0*/ &status__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+          Variane_testharness_std__03a__03aprocess::__VnoInFunc_status\n"); );
    // Body
    status__Vfuncrtn = 1U;
}

void Variane_testharness_std__03a__03aprocess::__VnoInFunc_kill(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+          Variane_testharness_std__03a__03aprocess::__VnoInFunc_kill\n"); );
    // Body
    this->__VnoInFunc_set_status(vlSymsp, 4U);
}

void Variane_testharness_std__03a__03aprocess::__VnoInFunc_suspend(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+          Variane_testharness_std__03a__03aprocess::__VnoInFunc_suspend\n"); );
    // Body
    VL_WRITEF_NX("[%0t] %%Error: verilated_std.sv:183: Assertion failed in %m: std::process::suspend() not supported\n",3, 'M',vlSymsp->name(),"std.process.suspend", 'T',-12
                 , '#',64,VL_TIME_UNITED_Q(1));
    VL_STOP_MT("/home/kiman/riscv-tools/tools/verilator-v5.052/share/verilator/include/verilated_std.sv", 183, "");
}

void Variane_testharness_std__03a__03aprocess::__VnoInFunc_resume(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+          Variane_testharness_std__03a__03aprocess::__VnoInFunc_resume\n"); );
    // Body
    this->__VnoInFunc_set_status(vlSymsp, 1U);
}

void Variane_testharness_std__03a__03aprocess::__VnoInFunc_get_randstate(Variane_testharness__Syms* __restrict vlSymsp, std::string &get_randstate__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+          Variane_testharness_std__03a__03aprocess::__VnoInFunc_get_randstate\n"); );
    // Body
    std::string s;
    s = VL_CVT_PACK_STR_NI(
// $c expression at /home/kiman/riscv-tools/tools/verilator-v5.052/share/verilator/include/verilated_std.sv:235:26
0
    );

// $c statement at /home/kiman/riscv-tools/tools/verilator-v5.052/share/verilator/include/verilated_std.sv:237:7
    s = this->m_process->randstate();
    get_randstate__Vfuncrtn = s;
}

void Variane_testharness_std__03a__03aprocess::__VnoInFunc_set_randstate(Variane_testharness__Syms* __restrict vlSymsp, std::string s) {
    VL_DEBUG_IF(VL_DBG_MSGF("+          Variane_testharness_std__03a__03aprocess::__VnoInFunc_set_randstate\n"); );
    // Body

// $c statement at /home/kiman/riscv-tools/tools/verilator-v5.052/share/verilator/include/verilated_std.sv:242:7
    this->m_process->randstate(s);
}

void Variane_testharness_std__03a__03aprocess::init(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+          Variane_testharness_std__03a__03aprocess::new\n"); );
    // Body
    _ctor_var_reset(vlSymsp);
}

void Variane_testharness_std__03a__03aprocess::_ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+          Variane_testharness_std__03a__03aprocess::_ctor_var_reset\n"); );
    // Body
    (void)vlSymsp;  // Prevent unused variable warning
}
