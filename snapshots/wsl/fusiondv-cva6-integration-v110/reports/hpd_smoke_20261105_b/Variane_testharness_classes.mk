# Verilated -*- Makefile -*-
# DESCRIPTION: Verilator output: Make include file with class lists
#
# This file lists generated Verilated files, for including in higher level makefiles.
# See Variane_testharness.mk for the caller.

### Switches...
# C11 constructs required?  0/1 (always on now)
VM_C11 = 1
# Timing enabled?  0/1
VM_TIMING = 0
# Coverage output mode?  0/1 (from --coverage)
VM_COVERAGE = 1
# Parallel builds?  0/1 (from --output-split)
VM_PARALLEL_BUILDS = 1
# Tracing output mode?  0/1 (from --trace-fst/--trace-saif/--trace-vcd)
VM_TRACE = 0
# Tracing output mode in FST format?  0/1 (from --trace-fst)
VM_TRACE_FST = 0
# Tracing output mode in SAIF format?  0/1 (from --trace-saif)
VM_TRACE_SAIF = 0
# Tracing output mode in VCD format?  0/1 (from --trace-vcd)
VM_TRACE_VCD = 0
# VPI enabled?  0/1 (from --vpi)
VM_VPI = 1

### Object file lists...
# Generated module classes, fast-path, compile with highest optimization
VM_CLASSES_FAST += \
  Variane_testharness \
  Variane_testharness___024root__0 \
  Variane_testharness___024root__1 \
  Variane_testharness___024root__2 \
  Variane_testharness___024root__3 \
  Variane_testharness___024root__4 \
  Variane_testharness___024root__5 \
  Variane_testharness___024root__6 \
  Variane_testharness___024root__7 \
  Variane_testharness___024root__8 \
  Variane_testharness___024root__9 \
  Variane_testharness___024root__10 \
  Variane_testharness___024root__11 \
  Variane_testharness___024root__12 \
  Variane_testharness___024root__13 \
  Variane_testharness___024root__14 \
  Variane_testharness___024root__15 \
  Variane_testharness___024unit__0 \
  Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40__0 \
  Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40__0 \
  Variane_testharness_REG_BUS__A20_D20__0 \
  Variane_testharness_core_config_cov__0 \
  Variane_testharness_reset_boot_cov__0 \
  Variane_testharness_superscalar_cov__0 \
  Variane_testharness_rv64i_cov__0 \
  Variane_testharness_rv64i_mem_cov__0 \
  Variane_testharness_rv64i_ctrl_cov__0 \
  Variane_testharness_fence_cov__0 \
  Variane_testharness_m_ext_cov__0 \
  Variane_testharness_atomic_cov__0 \
  Variane_testharness_f_ext_cov__0 \
  Variane_testharness_d_ext_cov__0 \
  Variane_testharness_fp_ctrl_cov__0 \
  Variane_testharness_compressed_cov__0 \
  Variane_testharness_extra_isa_cov__0 \
  Variane_testharness_csr_cov__0 \
  Variane_testharness_privilege_cov__0 \
  Variane_testharness_trap_cov__0 \
  Variane_testharness_wfi_cov__0 \
  Variane_testharness_memory_map_cov__0 \
  Variane_testharness_pmp_cov__0 \
  Variane_testharness_sv39_cov__0 \
  Variane_testharness_exception_cov__0 \
  Variane_testharness_interrupt_cov__0 \
  Variane_testharness_fence_t_cov__0 \
  Variane_testharness_perf_cov__0 \
  Variane_testharness_cva6_cov_if__0 \
  Variane_testharness_std__03a__03asemaphore__Vclpkg__0 \
  Variane_testharness_std__03a__03aprocess__Vclpkg__0 \
  Variane_testharness_core_config_cov__03a__03acg_core_config__Vclpkg__0 \
  Variane_testharness_core_config_cov__03a__03acg_pa_width__Vclpkg__0 \
  Variane_testharness_core_config_cov__03a__03acg_rv64_width__Vclpkg__0 \
  Variane_testharness_reset_boot_cov__03a__03acg_reset_boot__Vclpkg__0 \
  Variane_testharness_superscalar_cov__03a__03acg_superscalar__Vclpkg__0 \
  Variane_testharness_rv64i_cov__03a__03acg_rv64i_alu__Vclpkg__0 \
  Variane_testharness_rv64i_mem_cov__03a__03acg_rv64i_mem__Vclpkg__0 \
  Variane_testharness_rv64i_ctrl_cov__03a__03acg_rv64i_ctrl__Vclpkg__0 \
  Variane_testharness_fence_cov__03a__03acg_fence__Vclpkg__0 \
  Variane_testharness_m_ext_cov__03a__03acg_m_ext__Vclpkg__0 \
  Variane_testharness_atomic_cov__03a__03acg_atomic__Vclpkg__0 \
  Variane_testharness_atomic_cov__03a__03acg_atomic_permission__Vclpkg__0 \
  Variane_testharness_f_ext_cov__03a__03acg_f_ext_mem__Vclpkg__0 \
  Variane_testharness_f_ext_cov__03a__03acg_f_ext_arith__Vclpkg__0 \
  Variane_testharness_f_ext_cov__03a__03acg_f_ext_fma__Vclpkg__0 \
  Variane_testharness_f_ext_cov__03a__03acg_f_ext_misc__Vclpkg__0 \
  Variane_testharness_f_ext_cov__03a__03acg_f_ext_conv__Vclpkg__0 \
  Variane_testharness_d_ext_cov__03a__03acg_d_ext_mem__Vclpkg__0 \
  Variane_testharness_d_ext_cov__03a__03acg_d_ext_arith__Vclpkg__0 \
  Variane_testharness_d_ext_cov__03a__03acg_d_ext_fma__Vclpkg__0 \
  Variane_testharness_d_ext_cov__03a__03acg_d_ext_misc__Vclpkg__0 \
  Variane_testharness_d_ext_cov__03a__03acg_d_ext_conv__Vclpkg__0 \
  Variane_testharness_fp_ctrl_cov__03a__03acg_fp_ctrl__Vclpkg__0 \
  Variane_testharness_compressed_cov__03a__03acg_compressed__Vclpkg__0 \
  Variane_testharness_extra_isa_cov__03a__03acg_extra_isa__Vclpkg__0 \
  Variane_testharness_csr_cov__03a__03acg_csr__Vclpkg__0 \
  Variane_testharness_privilege_cov__03a__03acg_privilege__Vclpkg__0 \
  Variane_testharness_trap_cov__03a__03acg_trap_vector__Vclpkg__0 \
  Variane_testharness_trap_cov__03a__03acg_trap_context__Vclpkg__0 \
  Variane_testharness_wfi_cov__03a__03acg_wfi__Vclpkg__0 \
  Variane_testharness_memory_map_cov__03a__03acg_memory_map__Vclpkg__0 \
  Variane_testharness_pmp_cov__03a__03acg_pmp__Vclpkg__0 \
  Variane_testharness_sv39_cov__03a__03acg_sv39__Vclpkg__0 \
  Variane_testharness_exception_cov__03a__03acg_exception__Vclpkg__0 \
  Variane_testharness_interrupt_cov__03a__03acg_interrupt__Vclpkg__0 \
  Variane_testharness_fence_t_cov__03a__03acg_fence_t__Vclpkg__0 \
  Variane_testharness_perf_cov__03a__03acg_perf__Vclpkg__0 \

# Generated module classes, non-fast-path, compile with low/medium optimization
VM_CLASSES_SLOW += \
  Variane_testharness__ConstPool__0__Slow \
  Variane_testharness___024root__Slow \
  Variane_testharness___024root__0__Slow \
  Variane_testharness___024root__1__Slow \
  Variane_testharness___024root__2__Slow \
  Variane_testharness___024root__3__Slow \
  Variane_testharness___024root__4__Slow \
  Variane_testharness___024root__5__Slow \
  Variane_testharness___024root__6__Slow \
  Variane_testharness___024root__7__Slow \
  Variane_testharness___024root__8__Slow \
  Variane_testharness_std__Slow \
  Variane_testharness_std__0__Slow \
  Variane_testharness___024unit__Slow \
  Variane_testharness___024unit__0__Slow \
  Variane_testharness_uart_bus__Slow \
  Variane_testharness_uart_bus__0__Slow \
  Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40__Slow \
  Variane_testharness_AXI_BUS__A40_AB40_AC4_AD40__0__Slow \
  Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40__Slow \
  Variane_testharness_AXI_BUS__A40_AB40_AC5_AD40__0__Slow \
  Variane_testharness_REG_BUS__A20_D20__Slow \
  Variane_testharness_REG_BUS__A20_D20__0__Slow \
  Variane_testharness_core_config_cov__Slow \
  Variane_testharness_core_config_cov__0__Slow \
  Variane_testharness_reset_boot_cov__Slow \
  Variane_testharness_reset_boot_cov__0__Slow \
  Variane_testharness_superscalar_cov__Slow \
  Variane_testharness_superscalar_cov__0__Slow \
  Variane_testharness_rv64i_cov__Slow \
  Variane_testharness_rv64i_cov__0__Slow \
  Variane_testharness_rv64i_mem_cov__Slow \
  Variane_testharness_rv64i_mem_cov__0__Slow \
  Variane_testharness_rv64i_ctrl_cov__Slow \
  Variane_testharness_rv64i_ctrl_cov__0__Slow \
  Variane_testharness_fence_cov__Slow \
  Variane_testharness_fence_cov__0__Slow \
  Variane_testharness_m_ext_cov__Slow \
  Variane_testharness_m_ext_cov__0__Slow \
  Variane_testharness_atomic_cov__Slow \
  Variane_testharness_atomic_cov__0__Slow \
  Variane_testharness_f_ext_cov__Slow \
  Variane_testharness_f_ext_cov__0__Slow \
  Variane_testharness_d_ext_cov__Slow \
  Variane_testharness_d_ext_cov__0__Slow \
  Variane_testharness_fp_ctrl_cov__Slow \
  Variane_testharness_fp_ctrl_cov__0__Slow \
  Variane_testharness_compressed_cov__Slow \
  Variane_testharness_compressed_cov__0__Slow \
  Variane_testharness_extra_isa_cov__Slow \
  Variane_testharness_extra_isa_cov__0__Slow \
  Variane_testharness_csr_cov__Slow \
  Variane_testharness_csr_cov__0__Slow \
  Variane_testharness_privilege_cov__Slow \
  Variane_testharness_privilege_cov__0__Slow \
  Variane_testharness_trap_cov__Slow \
  Variane_testharness_trap_cov__0__Slow \
  Variane_testharness_wfi_cov__Slow \
  Variane_testharness_wfi_cov__0__Slow \
  Variane_testharness_memory_map_cov__Slow \
  Variane_testharness_memory_map_cov__0__Slow \
  Variane_testharness_pmp_cov__Slow \
  Variane_testharness_pmp_cov__0__Slow \
  Variane_testharness_sv39_cov__Slow \
  Variane_testharness_sv39_cov__0__Slow \
  Variane_testharness_exception_cov__Slow \
  Variane_testharness_exception_cov__0__Slow \
  Variane_testharness_interrupt_cov__Slow \
  Variane_testharness_interrupt_cov__0__Slow \
  Variane_testharness_fence_t_cov__Slow \
  Variane_testharness_fence_t_cov__0__Slow \
  Variane_testharness_perf_cov__Slow \
  Variane_testharness_perf_cov__0__Slow \
  Variane_testharness_cva6_cov_if__Slow \
  Variane_testharness_cva6_cov_if__0__Slow \
  Variane_testharness_cva6_cov_pkg__Slow \
  Variane_testharness_cva6_cov_pkg__0__Slow \
  Variane_testharness_std__03a__03asemaphore__Vclpkg__Slow \
  Variane_testharness_std__03a__03asemaphore__Vclpkg__0__Slow \
  Variane_testharness_std__03a__03aprocess__Vclpkg__Slow \
  Variane_testharness_std__03a__03aprocess__Vclpkg__0__Slow \
  Variane_testharness_core_config_cov__03a__03acg_core_config__Vclpkg__Slow \
  Variane_testharness_core_config_cov__03a__03acg_core_config__Vclpkg__0__Slow \
  Variane_testharness_core_config_cov__03a__03acg_pa_width__Vclpkg__Slow \
  Variane_testharness_core_config_cov__03a__03acg_pa_width__Vclpkg__0__Slow \
  Variane_testharness_core_config_cov__03a__03acg_rv64_width__Vclpkg__Slow \
  Variane_testharness_core_config_cov__03a__03acg_rv64_width__Vclpkg__0__Slow \
  Variane_testharness_reset_boot_cov__03a__03acg_reset_boot__Vclpkg__Slow \
  Variane_testharness_reset_boot_cov__03a__03acg_reset_boot__Vclpkg__0__Slow \
  Variane_testharness_superscalar_cov__03a__03acg_superscalar__Vclpkg__Slow \
  Variane_testharness_superscalar_cov__03a__03acg_superscalar__Vclpkg__0__Slow \
  Variane_testharness_rv64i_cov__03a__03acg_rv64i_alu__Vclpkg__Slow \
  Variane_testharness_rv64i_cov__03a__03acg_rv64i_alu__Vclpkg__0__Slow \
  Variane_testharness_rv64i_mem_cov__03a__03acg_rv64i_mem__Vclpkg__Slow \
  Variane_testharness_rv64i_mem_cov__03a__03acg_rv64i_mem__Vclpkg__0__Slow \
  Variane_testharness_rv64i_ctrl_cov__03a__03acg_rv64i_ctrl__Vclpkg__Slow \
  Variane_testharness_rv64i_ctrl_cov__03a__03acg_rv64i_ctrl__Vclpkg__0__Slow \
  Variane_testharness_fence_cov__03a__03acg_fence__Vclpkg__Slow \
  Variane_testharness_fence_cov__03a__03acg_fence__Vclpkg__0__Slow \
  Variane_testharness_m_ext_cov__03a__03acg_m_ext__Vclpkg__Slow \
  Variane_testharness_m_ext_cov__03a__03acg_m_ext__Vclpkg__0__Slow \
  Variane_testharness_atomic_cov__03a__03acg_atomic__Vclpkg__Slow \
  Variane_testharness_atomic_cov__03a__03acg_atomic__Vclpkg__0__Slow \
  Variane_testharness_atomic_cov__03a__03acg_atomic_permission__Vclpkg__Slow \
  Variane_testharness_atomic_cov__03a__03acg_atomic_permission__Vclpkg__0__Slow \
  Variane_testharness_f_ext_cov__03a__03acg_f_ext_mem__Vclpkg__Slow \
  Variane_testharness_f_ext_cov__03a__03acg_f_ext_mem__Vclpkg__0__Slow \
  Variane_testharness_f_ext_cov__03a__03acg_f_ext_arith__Vclpkg__Slow \
  Variane_testharness_f_ext_cov__03a__03acg_f_ext_arith__Vclpkg__0__Slow \
  Variane_testharness_f_ext_cov__03a__03acg_f_ext_fma__Vclpkg__Slow \
  Variane_testharness_f_ext_cov__03a__03acg_f_ext_fma__Vclpkg__0__Slow \
  Variane_testharness_f_ext_cov__03a__03acg_f_ext_misc__Vclpkg__Slow \
  Variane_testharness_f_ext_cov__03a__03acg_f_ext_misc__Vclpkg__0__Slow \
  Variane_testharness_f_ext_cov__03a__03acg_f_ext_conv__Vclpkg__Slow \
  Variane_testharness_f_ext_cov__03a__03acg_f_ext_conv__Vclpkg__0__Slow \
  Variane_testharness_d_ext_cov__03a__03acg_d_ext_mem__Vclpkg__Slow \
  Variane_testharness_d_ext_cov__03a__03acg_d_ext_mem__Vclpkg__0__Slow \
  Variane_testharness_d_ext_cov__03a__03acg_d_ext_arith__Vclpkg__Slow \
  Variane_testharness_d_ext_cov__03a__03acg_d_ext_arith__Vclpkg__0__Slow \
  Variane_testharness_d_ext_cov__03a__03acg_d_ext_fma__Vclpkg__Slow \
  Variane_testharness_d_ext_cov__03a__03acg_d_ext_fma__Vclpkg__0__Slow \
  Variane_testharness_d_ext_cov__03a__03acg_d_ext_misc__Vclpkg__Slow \
  Variane_testharness_d_ext_cov__03a__03acg_d_ext_misc__Vclpkg__0__Slow \
  Variane_testharness_d_ext_cov__03a__03acg_d_ext_conv__Vclpkg__Slow \
  Variane_testharness_d_ext_cov__03a__03acg_d_ext_conv__Vclpkg__0__Slow \
  Variane_testharness_fp_ctrl_cov__03a__03acg_fp_ctrl__Vclpkg__Slow \
  Variane_testharness_fp_ctrl_cov__03a__03acg_fp_ctrl__Vclpkg__0__Slow \
  Variane_testharness_compressed_cov__03a__03acg_compressed__Vclpkg__Slow \
  Variane_testharness_compressed_cov__03a__03acg_compressed__Vclpkg__0__Slow \
  Variane_testharness_extra_isa_cov__03a__03acg_extra_isa__Vclpkg__Slow \
  Variane_testharness_extra_isa_cov__03a__03acg_extra_isa__Vclpkg__0__Slow \
  Variane_testharness_csr_cov__03a__03acg_csr__Vclpkg__Slow \
  Variane_testharness_csr_cov__03a__03acg_csr__Vclpkg__0__Slow \
  Variane_testharness_privilege_cov__03a__03acg_privilege__Vclpkg__Slow \
  Variane_testharness_privilege_cov__03a__03acg_privilege__Vclpkg__0__Slow \
  Variane_testharness_trap_cov__03a__03acg_trap_vector__Vclpkg__Slow \
  Variane_testharness_trap_cov__03a__03acg_trap_vector__Vclpkg__0__Slow \
  Variane_testharness_trap_cov__03a__03acg_trap_context__Vclpkg__Slow \
  Variane_testharness_trap_cov__03a__03acg_trap_context__Vclpkg__0__Slow \
  Variane_testharness_wfi_cov__03a__03acg_wfi__Vclpkg__Slow \
  Variane_testharness_wfi_cov__03a__03acg_wfi__Vclpkg__0__Slow \
  Variane_testharness_memory_map_cov__03a__03acg_memory_map__Vclpkg__Slow \
  Variane_testharness_memory_map_cov__03a__03acg_memory_map__Vclpkg__0__Slow \
  Variane_testharness_pmp_cov__03a__03acg_pmp__Vclpkg__Slow \
  Variane_testharness_pmp_cov__03a__03acg_pmp__Vclpkg__0__Slow \
  Variane_testharness_sv39_cov__03a__03acg_sv39__Vclpkg__Slow \
  Variane_testharness_sv39_cov__03a__03acg_sv39__Vclpkg__0__Slow \
  Variane_testharness_exception_cov__03a__03acg_exception__Vclpkg__Slow \
  Variane_testharness_exception_cov__03a__03acg_exception__Vclpkg__0__Slow \
  Variane_testharness_interrupt_cov__03a__03acg_interrupt__Vclpkg__Slow \
  Variane_testharness_interrupt_cov__03a__03acg_interrupt__Vclpkg__0__Slow \
  Variane_testharness_fence_t_cov__03a__03acg_fence_t__Vclpkg__Slow \
  Variane_testharness_fence_t_cov__03a__03acg_fence_t__Vclpkg__0__Slow \
  Variane_testharness_perf_cov__03a__03acg_perf__Vclpkg__Slow \
  Variane_testharness_perf_cov__03a__03acg_perf__Vclpkg__0__Slow \

# Generated support classes, fast-path, compile with highest optimization
VM_SUPPORT_FAST += \
  Variane_testharness__Dpi \

# Generated support classes, non-fast-path, compile with low/medium optimization
VM_SUPPORT_SLOW += \
  Variane_testharness__Syms__Slow \

# Global classes, need linked once per executable, fast-path, compile with highest optimization
VM_GLOBAL_FAST += \
  verilated \
  verilated_dpi \
  verilated_vpi \
  verilated_cov \
  verilated_covergroup \
  verilated_threads \

# Global classes, need linked once per executable, non-fast-path, compile with low/medium optimization
VM_GLOBAL_SLOW += \

# Verilated -*- Makefile -*-
