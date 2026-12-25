// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Primary model header
//
// This header should be included by all source files instantiating the design.
// The class here is then constructed to instantiate the design.
// See the Verilator manual for examples.

#ifndef VERILATED_VARIANE_TESTHARNESS_H_
#define VERILATED_VARIANE_TESTHARNESS_H_  // guard

#include "verilated.h"
#include "verilated_cov.h"
#include "verilated_covergroup.h"
#include "svdpi.h"

class Variane_testharness__Syms;
class Variane_testharness___024root;
class Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40;
class Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40;
class Variane_testharness_REG_BUS__A20_D20;
class Variane_testharness___024unit;
class Variane_testharness_atomic_cov;
class Variane_testharness_atomic_cov__03a__03acg_atomic__Vclpkg;
class Variane_testharness_atomic_cov__03a__03acg_atomic_permission__Vclpkg;
class Variane_testharness_compressed_cov;
class Variane_testharness_compressed_cov__03a__03acg_compressed__Vclpkg;
class Variane_testharness_core_config_cov;
class Variane_testharness_core_config_cov__03a__03acg_core_config__Vclpkg;
class Variane_testharness_core_config_cov__03a__03acg_pa_width__Vclpkg;
class Variane_testharness_core_config_cov__03a__03acg_rv64_width__Vclpkg;
class Variane_testharness_csr_cov;
class Variane_testharness_csr_cov__03a__03acg_csr__Vclpkg;
class Variane_testharness_cva6_cov_if;
class Variane_testharness_cva6_cov_pkg;
class Variane_testharness_d_ext_cov;
class Variane_testharness_d_ext_cov__03a__03acg_d_ext_arith__Vclpkg;
class Variane_testharness_d_ext_cov__03a__03acg_d_ext_conv__Vclpkg;
class Variane_testharness_d_ext_cov__03a__03acg_d_ext_fma__Vclpkg;
class Variane_testharness_d_ext_cov__03a__03acg_d_ext_mem__Vclpkg;
class Variane_testharness_d_ext_cov__03a__03acg_d_ext_misc__Vclpkg;
class Variane_testharness_exception_cov;
class Variane_testharness_exception_cov__03a__03acg_exception__Vclpkg;
class Variane_testharness_extra_isa_cov;
class Variane_testharness_extra_isa_cov__03a__03acg_extra_isa__Vclpkg;
class Variane_testharness_f_ext_cov;
class Variane_testharness_f_ext_cov__03a__03acg_f_ext_arith__Vclpkg;
class Variane_testharness_f_ext_cov__03a__03acg_f_ext_conv__Vclpkg;
class Variane_testharness_f_ext_cov__03a__03acg_f_ext_fma__Vclpkg;
class Variane_testharness_f_ext_cov__03a__03acg_f_ext_mem__Vclpkg;
class Variane_testharness_f_ext_cov__03a__03acg_f_ext_misc__Vclpkg;
class Variane_testharness_fence_cov;
class Variane_testharness_fence_cov__03a__03acg_fence__Vclpkg;
class Variane_testharness_fence_t_cov;
class Variane_testharness_fence_t_cov__03a__03acg_fence_t__Vclpkg;
class Variane_testharness_fp_ctrl_cov;
class Variane_testharness_fp_ctrl_cov__03a__03acg_fp_ctrl__Vclpkg;
class Variane_testharness_interrupt_cov;
class Variane_testharness_interrupt_cov__03a__03acg_interrupt__Vclpkg;
class Variane_testharness_m_ext_cov;
class Variane_testharness_m_ext_cov__03a__03acg_m_ext__Vclpkg;
class Variane_testharness_memory_map_cov;
class Variane_testharness_memory_map_cov__03a__03acg_memory_map__Vclpkg;
class Variane_testharness_perf_cov;
class Variane_testharness_perf_cov__03a__03acg_perf__Vclpkg;
class Variane_testharness_pmp_cov;
class Variane_testharness_pmp_cov__03a__03acg_pmp__Vclpkg;
class Variane_testharness_privilege_cov;
class Variane_testharness_privilege_cov__03a__03acg_privilege__Vclpkg;
class Variane_testharness_reset_boot_cov;
class Variane_testharness_reset_boot_cov__03a__03acg_reset_boot__Vclpkg;
class Variane_testharness_rv64i_cov;
class Variane_testharness_rv64i_cov__03a__03acg_rv64i_alu__Vclpkg;
class Variane_testharness_rv64i_ctrl_cov;
class Variane_testharness_rv64i_ctrl_cov__03a__03acg_rv64i_ctrl__Vclpkg;
class Variane_testharness_rv64i_mem_cov;
class Variane_testharness_rv64i_mem_cov__03a__03acg_rv64i_mem__Vclpkg;
class Variane_testharness_std;
class Variane_testharness_std__03a__03aprocess__Vclpkg;
class Variane_testharness_std__03a__03asemaphore__Vclpkg;
class Variane_testharness_superscalar_cov;
class Variane_testharness_superscalar_cov__03a__03acg_superscalar__Vclpkg;
class Variane_testharness_sv39_cov;
class Variane_testharness_sv39_cov__03a__03acg_sv39__Vclpkg;
class Variane_testharness_trap_cov;
class Variane_testharness_trap_cov__03a__03acg_trap_context__Vclpkg;
class Variane_testharness_trap_cov__03a__03acg_trap_vector__Vclpkg;
class Variane_testharness_uart_bus;
class Variane_testharness_wfi_cov;
class Variane_testharness_wfi_cov__03a__03acg_wfi__Vclpkg;


// This class is the main interface to the Verilated model
class alignas(VL_CACHE_LINE_BYTES) Variane_testharness VL_NOT_FINAL : public VerilatedModel {
    friend class Variane_testharness__Syms;
  private:
    // Symbol table holding complete model state (owned by this class)
    Variane_testharness__Syms* const vlSymsp;
    // Evaluation loop
    VerilatedEvalLoop m_evalLoop;

  public:

    // CONSTEXPR CAPABILITIES
    // Verilated with --trace?
    static constexpr bool traceCapable = false;

    // PORTS
    // The application code writes and reads these signals to
    // propagate new values into/out from the Verilated model.
    VL_IN8(&clk_i,0,0);
    VL_IN8(&rst_ni,0,0);
    VL_IN8(&rtc_i,0,0);
    VL_OUT(&exit_o,31,0);

    // CELLS
    // Public to allow access to /* verilator public */ items.
    // Otherwise the application code can consider these internals.
    Variane_testharness_std* const __PVT__std;
    Variane_testharness___024unit* const __PVT____024unit;
    Variane_testharness_cva6_cov_pkg* const __PVT__cva6_cov_pkg;
    Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40* const __PVT__ariane_testharness__DOT__slave__BRA__1__KET__;
    Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40* const __PVT__ariane_testharness__DOT__slave__BRA__0__KET__;
    Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* const __PVT__ariane_testharness__DOT__master__BRA__9__KET__;
    Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* const __PVT__ariane_testharness__DOT__master__BRA__8__KET__;
    Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* const __PVT__ariane_testharness__DOT__master__BRA__7__KET__;
    Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* const __PVT__ariane_testharness__DOT__master__BRA__6__KET__;
    Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* const __PVT__ariane_testharness__DOT__master__BRA__5__KET__;
    Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* const __PVT__ariane_testharness__DOT__master__BRA__4__KET__;
    Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* const __PVT__ariane_testharness__DOT__master__BRA__3__KET__;
    Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* const __PVT__ariane_testharness__DOT__master__BRA__2__KET__;
    Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* const __PVT__ariane_testharness__DOT__master__BRA__1__KET__;
    Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* const __PVT__ariane_testharness__DOT__master__BRA__0__KET__;
    Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* const __PVT__ariane_testharness__DOT__dram;
    Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40* const __PVT__ariane_testharness__DOT__dram_delayed;
    Variane_testharness_uart_bus* const __PVT__ariane_testharness__DOT__i_uart_bus;
    Variane_testharness_cva6_cov_if* const __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__cif;
    Variane_testharness_core_config_cov* const __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_core_config_cov;
    Variane_testharness_reset_boot_cov* const __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_reset_boot_cov;
    Variane_testharness_superscalar_cov* const __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_superscalar_cov;
    Variane_testharness_rv64i_cov* const __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_rv64i_cov;
    Variane_testharness_rv64i_mem_cov* const __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_rv64i_mem_cov;
    Variane_testharness_rv64i_ctrl_cov* const __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_rv64i_ctrl_cov;
    Variane_testharness_fence_cov* const __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_fence_cov;
    Variane_testharness_m_ext_cov* const __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_m_ext_cov;
    Variane_testharness_atomic_cov* const __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_atomic_cov;
    Variane_testharness_f_ext_cov* const __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_f_ext_cov;
    Variane_testharness_d_ext_cov* const __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_d_ext_cov;
    Variane_testharness_fp_ctrl_cov* const __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_fp_ctrl_cov;
    Variane_testharness_compressed_cov* const __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_compressed_cov;
    Variane_testharness_extra_isa_cov* const __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_extra_isa_cov;
    Variane_testharness_csr_cov* const __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_csr_cov;
    Variane_testharness_privilege_cov* const __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_privilege_cov;
    Variane_testharness_trap_cov* const __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_trap_cov;
    Variane_testharness_wfi_cov* const __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_wfi_cov;
    Variane_testharness_memory_map_cov* const __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_memory_map_cov;
    Variane_testharness_pmp_cov* const __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_pmp_cov;
    Variane_testharness_sv39_cov* const __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_sv39_cov;
    Variane_testharness_exception_cov* const __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_exception_cov;
    Variane_testharness_interrupt_cov* const __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_interrupt_cov;
    Variane_testharness_fence_t_cov* const __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_fence_t_cov;
    Variane_testharness_perf_cov* const __PVT__ariane_testharness__DOT__i_ariane__DOT__i_cva6__DOT__u_cva6_cov__DOT__u_perf_cov;
    Variane_testharness_REG_BUS__A20_D20* const __PVT__ariane_testharness__DOT__i_ariane_peripherals__DOT__reg_bus;
    Variane_testharness_std__03a__03asemaphore__Vclpkg* const std__03a__03asemaphore__Vclpkg;
    Variane_testharness_std__03a__03aprocess__Vclpkg* const std__03a__03aprocess__Vclpkg;
    Variane_testharness_core_config_cov__03a__03acg_core_config__Vclpkg* const core_config_cov__03a__03acg_core_config__Vclpkg;
    Variane_testharness_core_config_cov__03a__03acg_pa_width__Vclpkg* const core_config_cov__03a__03acg_pa_width__Vclpkg;
    Variane_testharness_core_config_cov__03a__03acg_rv64_width__Vclpkg* const core_config_cov__03a__03acg_rv64_width__Vclpkg;
    Variane_testharness_reset_boot_cov__03a__03acg_reset_boot__Vclpkg* const reset_boot_cov__03a__03acg_reset_boot__Vclpkg;
    Variane_testharness_superscalar_cov__03a__03acg_superscalar__Vclpkg* const superscalar_cov__03a__03acg_superscalar__Vclpkg;
    Variane_testharness_rv64i_cov__03a__03acg_rv64i_alu__Vclpkg* const rv64i_cov__03a__03acg_rv64i_alu__Vclpkg;
    Variane_testharness_rv64i_mem_cov__03a__03acg_rv64i_mem__Vclpkg* const rv64i_mem_cov__03a__03acg_rv64i_mem__Vclpkg;
    Variane_testharness_rv64i_ctrl_cov__03a__03acg_rv64i_ctrl__Vclpkg* const rv64i_ctrl_cov__03a__03acg_rv64i_ctrl__Vclpkg;
    Variane_testharness_fence_cov__03a__03acg_fence__Vclpkg* const fence_cov__03a__03acg_fence__Vclpkg;
    Variane_testharness_m_ext_cov__03a__03acg_m_ext__Vclpkg* const m_ext_cov__03a__03acg_m_ext__Vclpkg;
    Variane_testharness_atomic_cov__03a__03acg_atomic__Vclpkg* const atomic_cov__03a__03acg_atomic__Vclpkg;
    Variane_testharness_atomic_cov__03a__03acg_atomic_permission__Vclpkg* const atomic_cov__03a__03acg_atomic_permission__Vclpkg;
    Variane_testharness_f_ext_cov__03a__03acg_f_ext_mem__Vclpkg* const f_ext_cov__03a__03acg_f_ext_mem__Vclpkg;
    Variane_testharness_f_ext_cov__03a__03acg_f_ext_arith__Vclpkg* const f_ext_cov__03a__03acg_f_ext_arith__Vclpkg;
    Variane_testharness_f_ext_cov__03a__03acg_f_ext_fma__Vclpkg* const f_ext_cov__03a__03acg_f_ext_fma__Vclpkg;
    Variane_testharness_f_ext_cov__03a__03acg_f_ext_misc__Vclpkg* const f_ext_cov__03a__03acg_f_ext_misc__Vclpkg;
    Variane_testharness_f_ext_cov__03a__03acg_f_ext_conv__Vclpkg* const f_ext_cov__03a__03acg_f_ext_conv__Vclpkg;
    Variane_testharness_d_ext_cov__03a__03acg_d_ext_mem__Vclpkg* const d_ext_cov__03a__03acg_d_ext_mem__Vclpkg;
    Variane_testharness_d_ext_cov__03a__03acg_d_ext_arith__Vclpkg* const d_ext_cov__03a__03acg_d_ext_arith__Vclpkg;
    Variane_testharness_d_ext_cov__03a__03acg_d_ext_fma__Vclpkg* const d_ext_cov__03a__03acg_d_ext_fma__Vclpkg;
    Variane_testharness_d_ext_cov__03a__03acg_d_ext_misc__Vclpkg* const d_ext_cov__03a__03acg_d_ext_misc__Vclpkg;
    Variane_testharness_d_ext_cov__03a__03acg_d_ext_conv__Vclpkg* const d_ext_cov__03a__03acg_d_ext_conv__Vclpkg;
    Variane_testharness_fp_ctrl_cov__03a__03acg_fp_ctrl__Vclpkg* const fp_ctrl_cov__03a__03acg_fp_ctrl__Vclpkg;
    Variane_testharness_compressed_cov__03a__03acg_compressed__Vclpkg* const compressed_cov__03a__03acg_compressed__Vclpkg;
    Variane_testharness_extra_isa_cov__03a__03acg_extra_isa__Vclpkg* const extra_isa_cov__03a__03acg_extra_isa__Vclpkg;
    Variane_testharness_csr_cov__03a__03acg_csr__Vclpkg* const csr_cov__03a__03acg_csr__Vclpkg;
    Variane_testharness_privilege_cov__03a__03acg_privilege__Vclpkg* const privilege_cov__03a__03acg_privilege__Vclpkg;
    Variane_testharness_trap_cov__03a__03acg_trap_vector__Vclpkg* const trap_cov__03a__03acg_trap_vector__Vclpkg;
    Variane_testharness_trap_cov__03a__03acg_trap_context__Vclpkg* const trap_cov__03a__03acg_trap_context__Vclpkg;
    Variane_testharness_wfi_cov__03a__03acg_wfi__Vclpkg* const wfi_cov__03a__03acg_wfi__Vclpkg;
    Variane_testharness_memory_map_cov__03a__03acg_memory_map__Vclpkg* const memory_map_cov__03a__03acg_memory_map__Vclpkg;
    Variane_testharness_pmp_cov__03a__03acg_pmp__Vclpkg* const pmp_cov__03a__03acg_pmp__Vclpkg;
    Variane_testharness_sv39_cov__03a__03acg_sv39__Vclpkg* const sv39_cov__03a__03acg_sv39__Vclpkg;
    Variane_testharness_exception_cov__03a__03acg_exception__Vclpkg* const exception_cov__03a__03acg_exception__Vclpkg;
    Variane_testharness_interrupt_cov__03a__03acg_interrupt__Vclpkg* const interrupt_cov__03a__03acg_interrupt__Vclpkg;
    Variane_testharness_fence_t_cov__03a__03acg_fence_t__Vclpkg* const fence_t_cov__03a__03acg_fence_t__Vclpkg;
    Variane_testharness_perf_cov__03a__03acg_perf__Vclpkg* const perf_cov__03a__03acg_perf__Vclpkg;

    // Root instance pointer to allow access to model internals,
    // including inlined /* verilator public_flat_* */ items.
    Variane_testharness___024root* const rootp;

    // CONSTRUCTORS
    /// Construct the model; called by application code
    /// If contextp is null, then the model will use the default global context
    /// If name is "", then makes a wrapper with a
    /// single model invisible with respect to DPI scope names.
    explicit Variane_testharness(VerilatedContext* contextp, const char* name = "TOP");
    explicit Variane_testharness(const char* name = "TOP");
    /// Destroy the model; called (often implicitly) by application code
    virtual ~Variane_testharness();
  private:
    VL_UNCOPYABLE(Variane_testharness);  ///< Copying not allowed

  public:
    // API METHODS
    /// Evaluate the model.  Application must call when inputs change.
    void eval() { eval_step(); }
    /// Evaluate when calling multiple units/models per time step.
    void eval_step();
    /// Evaluate at end of a timestep for tracing, when using eval_step().
    /// Application must call after all eval() and before time changes.
    void eval_end_step() {}
    /// Simulation complete, run final blocks.  Application must call on completion.
    void final();
    /// Are there scheduled events to handle?
    bool eventsPending();
    /// Returns time at next time slot. Aborts if !eventsPending()
    uint64_t nextTimeSlot();
    /// Trace signals in the model; called by application code
    void trace(VerilatedTraceBaseC* tfp, int levels, int options = 0) { contextp()->trace(tfp, levels, options); }
    /// Retrieve name of this model instance (as passed to constructor).
    const char* name() const;

    // Abstract methods from VerilatedModel
    const char* hierName() const override final;
    const char* modelName() const override final;
    unsigned threads() const override final;
    /// Prepare for cloning the model at the process level (e.g. fork in Linux)
    /// Release necessary resources. Called before cloning.
    void prepareClone() const;
    /// Re-init after cloning the model at the process level (e.g. fork in Linux)
    /// Re-allocate necessary resources. Called after cloning.
    void atClone() const;
  private:

    // Internal functions - the model's evaluation entry points
    void evalBegin() override final;
    void evalEnd() override final;
    void evalStatic() override final;
    void evalInitial() override final;
    bool evalStl(bool firstIteration) override final;
    void evalSample() override final;
    bool evalIco(bool firstIteration) override final;
    bool evalAct() override final;
    bool evalInact() override final;
    bool evalNba() override final;
    bool evalObs() override final;
    bool evalReact() override final;
    void evalPostponed() override final;
    void evalFinal() override final;
    void dumpTriggersStl() override final;
    void dumpTriggersIco() override final;
    void dumpTriggersAct() override final;
    void dumpTriggersNba() override final;
    void dumpTriggersObs() override final;
    void dumpTriggersReact() override final;

    // Internal functions - trace registration
    void traceBaseModel(VerilatedTraceBaseC* tfp, int levels, int options);
};

#endif  // guard
