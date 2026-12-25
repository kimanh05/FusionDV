// Coverage collector filelist for pulp-platform/cva6 pulp-v1.0.0
// Compile AFTER core/Flist.cva6 (cva6_config_pkg/riscv_pkg/ariane_pkg visible).
// 16-entry PMP target (COV-057): TARGET_CFG=../../src/cov/config/cv64a6_imafdc_sv39_pmp16
// (resolves to core/include/../../src/cov/config/..._config_pkg.sv; see README), e.g.
//   vcs -sverilog -f core/Flist.cva6 -f src/cov/cva6_cov.f -cm line+cond+fsm+tgl ...
+incdir+${CVA6_REPO_DIR}/src/cov
${CVA6_REPO_DIR}/src/cov/cva6_cov_pkg.sv
${CVA6_REPO_DIR}/src/cov/cva6_cov_if.sv
${CVA6_REPO_DIR}/src/cov/core_config_cov.sv
${CVA6_REPO_DIR}/src/cov/reset_boot_cov.sv
${CVA6_REPO_DIR}/src/cov/superscalar_cov.sv
${CVA6_REPO_DIR}/src/cov/rv64i_cov.sv
${CVA6_REPO_DIR}/src/cov/rv64i_mem_cov.sv
${CVA6_REPO_DIR}/src/cov/rv64i_ctrl_cov.sv
${CVA6_REPO_DIR}/src/cov/fence_cov.sv
${CVA6_REPO_DIR}/src/cov/m_ext_cov.sv
${CVA6_REPO_DIR}/src/cov/atomic_cov.sv
${CVA6_REPO_DIR}/src/cov/f_ext_cov.sv
${CVA6_REPO_DIR}/src/cov/d_ext_cov.sv
${CVA6_REPO_DIR}/src/cov/fp_ctrl_cov.sv
${CVA6_REPO_DIR}/src/cov/compressed_cov.sv
${CVA6_REPO_DIR}/src/cov/extra_isa_cov.sv
${CVA6_REPO_DIR}/src/cov/csr_cov.sv
${CVA6_REPO_DIR}/src/cov/privilege_cov.sv
${CVA6_REPO_DIR}/src/cov/trap_cov.sv
${CVA6_REPO_DIR}/src/cov/wfi_cov.sv
${CVA6_REPO_DIR}/src/cov/memory_map_cov.sv
${CVA6_REPO_DIR}/src/cov/pmp_cov.sv
${CVA6_REPO_DIR}/src/cov/sv39_cov.sv
${CVA6_REPO_DIR}/src/cov/exception_cov.sv
${CVA6_REPO_DIR}/src/cov/interrupt_cov.sv
${CVA6_REPO_DIR}/src/cov/debug_cov.sv
${CVA6_REPO_DIR}/src/cov/fence_t_cov.sv
${CVA6_REPO_DIR}/src/cov/perf_cov.sv
${CVA6_REPO_DIR}/src/cov/cva6_cov_top.sv
${CVA6_REPO_DIR}/src/cov/cva6_cov_bind.sv
