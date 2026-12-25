// =============================================================================
// cva6_cov_bind.sv
// Binds the coverage tap into every instance of module `cva6`
// (pulp-platform/cva6 pulp-v1.0.0, core/cva6.sv). Port expressions are
// resolved in the scope of `cva6`.
//
// Matrix "WHERE" path  ->  pulp-v1.0.0 path used here (CORE = cva6 instance)
//   CORE.commit_stage_i.*                -> commit_stage_i / commit_*_id_commit nets
//   CORE.csr_regfile_i.*_q               -> csr_regfile_i.*_q (identical names)
//   CORE.issue_stage_i.i_scoreboard.*    -> issue_stage_i.i_scoreboard.* (identical)
//   CORE.ex_stage_i.lsu_i.i_load_unit    -> ex_stage_i.lsu_i.i_load_unit (identical)
//   CORE.controller_i (fence.t FSM)      -> controller_i.fence_t_state_q ...
//   PTW / DTLB                           -> `CVA6_COV_MMU (sv39 generate branch)
// =============================================================================
// MMU instance path: gen_mmu_sv39 for cv64a6_imafdc_sv39 (RVH=0). For an H
// config use +define+CVA6_COV_MMU=ex_stage_i.lsu_i.gen_mmu_sv39x4.i_cva6_mmu
`ifndef CVA6_COV_MMU
  `define CVA6_COV_MMU ex_stage_i.lsu_i.gen_mmu_sv39.i_cva6_mmu
`endif
bind cva6 cva6_cov_top u_cva6_cov (
  .clk_i              ( clk_i                                   ),
  .rst_ni             ( rst_ni                                  ),
  .boot_addr_i        ( boot_addr_i                             ),
  .hart_id_i          ( hart_id_i                               ),
  .isa_code_i         ( 64'(csr_regfile_i.IsaCode)              ),
  .irq_i              ( irq_i                                   ),
  .ipi_i              ( ipi_i                                   ),
  .time_irq_i         ( time_irq_i                              ),
  .debug_req_i        ( debug_req_i                             ),
  // commit
  .commit_instr_i     ( commit_instr_id_commit                  ),
  .commit_ack_i       ( commit_ack                              ),
  .wdata_i            ( wdata_commit_id                         ),
  .we_gpr_i           ( we_gpr_commit_id                        ),
  .we_fpr_i           ( we_fpr_commit_id                        ),
  .ex_commit_i        ( ex_commit                               ),
  .csr_op_i           ( csr_op_commit_csr                       ),
  .csr_addr_i         ( csr_addr_ex_csr                         ),
  .csr_wdata_i        ( csr_wdata_commit_csr                    ),
  .csr_rdata_i        ( csr_rdata_csr_commit                    ),
  .fence_i_i          ( fence_i_commit_controller               ),
  .fence_i            ( fence_commit_controller                 ),
  .sfence_vma_i       ( sfence_vma_commit_controller            ),
  .eret_i             ( eret                                    ),
  .fence_t_i          ( fence_t_commit_controller               ),
  .no_st_pending_i    ( no_st_pending_commit                    ),
  // fence.t controller
  .ft_state_i         ( controller_i.fence_t_state_q            ),
  .ft_ceil_meas_i     ( controller_i.fence_t_ceil_o             ),
  .ft_drain_cnt_i     ( controller_i.drain_cnt                  ),
  .ft_load_pad_i      ( controller_i.load_pad_cnt               ),
  .ft_src_sel_i       ( controller_i.fence_t_src_sel_i          ),
  .cache_busy_i       ( controller_i.cache_busy_i               ),
  .flush_dcache_ack_i ( controller_i.flush_dcache_ack_i         ),
  // scoreboard issue
  .sb_decoded_i       ( issue_stage_i.i_scoreboard.decoded_instr_i       ),
  .sb_orig_instr_i    ( issue_stage_i.i_scoreboard.orig_instr_i          ),
  .sb_decoded_valid_i ( issue_stage_i.i_scoreboard.decoded_instr_valid_i ),
  .sb_decoded_ack_i   ( issue_stage_i.i_scoreboard.decoded_instr_ack_o   ),
  .sb_issue_tid_i     ( issue_stage_i.i_scoreboard.rvfi_issue_pointer_o  ),
  .flush_unissued_i   ( issue_stage_i.i_scoreboard.flush_unissued_instr_i),
  // dispatch
  .fu_data_i          ( fu_data_id_ex                           ),
  .pc_ex_i            ( pc_id_ex                                ),
  .alu_valid_i        ( alu_valid_id_ex                         ),
  .branch_valid_i     ( branch_valid_id_ex                      ),
  .lsu_valid_i        ( lsu_valid_id_ex                         ),
  .mult_valid_i       ( mult_valid_id_ex                        ),
  .fpu_valid_i        ( fpu_valid_id_ex                         ),
  .csr_valid_i        ( csr_valid_id_ex                         ),
  .resolved_branch_i  ( resolved_branch                         ),
  // CSR state
  .priv_lvl_i         ( priv_lvl                                ),
  .debug_mode_i       ( debug_mode                              ),
  .mstatus_i          ( csr_regfile_i.mstatus_q                 ),
  .satp_i             ( csr_regfile_i.satp_q                    ),
  .mtvec_i            ( csr_regfile_i.mtvec_q                   ),
  .stvec_i            ( csr_regfile_i.stvec_q                   ),
  .medeleg_i          ( csr_regfile_i.medeleg_q                 ),
  .mideleg_i          ( csr_regfile_i.mideleg_q                 ),
  .mip_i              ( csr_regfile_i.mip_q                     ),
  .mie_i              ( csr_regfile_i.mie_q                     ),
  .mepc_i             ( csr_regfile_i.mepc_q                    ),
  .mcause_i           ( csr_regfile_i.mcause_q                  ),
  .mtval_i            ( csr_regfile_i.mtval_q                   ),
  .sepc_i             ( csr_regfile_i.sepc_q                    ),
  .scause_i           ( csr_regfile_i.scause_q                  ),
  .stval_i            ( csr_regfile_i.stval_q                   ),
  .mscratch_i         ( csr_regfile_i.mscratch_q                ),
  .sscratch_i         ( csr_regfile_i.sscratch_q                ),
  .dcsr_i             ( csr_regfile_i.dcsr_q                    ),
  .dpc_i              ( csr_regfile_i.dpc_q                     ),
  .dscratch0_i        ( csr_regfile_i.dscratch0_q               ),
  .dscratch1_i        ( csr_regfile_i.dscratch1_q               ),
  .fcsr_i             ( csr_regfile_i.fcsr_q                    ),
  .icache_i           ( csr_regfile_i.icache_q                  ),
  .dcache_i           ( csr_regfile_i.dcache_q                  ),
  .cycle_i            ( csr_regfile_i.cycle_q                   ),
  .instret_i          ( csr_regfile_i.instret_q                 ),
  .mcounteren_i       ( csr_regfile_i.mcounteren_q              ),
  .scounteren_i       ( csr_regfile_i.scounteren_q              ),
  .mcountinhibit_i    ( 32'(csr_regfile_i.mcountinhibit_q)      ),
  .fence_t_pad_i      ( csr_regfile_i.fence_t_pad_q             ),
  .fence_t_ceil_i     ( csr_regfile_i.fence_t_ceil_q            ),
  .pmpcfg_i           ( csr_regfile_i.pmpcfg_q                  ),
  .pmpaddr_i          ( csr_regfile_i.pmpaddr_q                 ),
  .wfi_i              ( csr_regfile_i.wfi_q                     ),
  .en_xlat_i          ( enable_translation_csr_ex               ),
  .en_ldst_xlat_i     ( en_ld_st_translation_csr_ex             ),
  // memory side
  .amo_req_i          ( amo_req                                 ),
  .amo_resp_i         ( amo_resp                                ),
  .st_req_i           ( dcache_req_ports_ex_cache[2]            ),
  .st_rsp_i           ( dcache_req_ports_cache_ex[2]            ),
  .ptw_req_i          ( dcache_req_ports_ex_cache[0]            ),
  // AXI SLVERR/DECERR on the NoC response (NOC_TYPE_AXI4_ATOP)
  .bus_err_i          ( (noc_resp_i.r_valid & noc_resp_i.r.resp[1]) |
                        (noc_resp_i.b_valid & noc_resp_i.b.resp[1]) ),
  // MMU / PTW
  .itlb_upd_i         ( `CVA6_COV_MMU.i_ptw.itlb_update_o ),
  .dtlb_upd_i         ( `CVA6_COV_MMU.i_ptw.dtlb_update_o ),
  .ptw_error_i        ( `CVA6_COV_MMU.i_ptw.ptw_error_o   ),
  .ptw_active_i       ( `CVA6_COV_MMU.i_ptw.ptw_active_o  ),
  .ptw_instr_i        ( `CVA6_COV_MMU.i_ptw.walking_instr_o ),
  .ptw_is_store_i     ( `CVA6_COV_MMU.i_ptw.lsu_is_store_i ),
  .ptw_rvalid_i       ( `CVA6_COV_MMU.i_ptw.data_rvalid_q ),
  .ptw_acc_ex_i       ( `CVA6_COV_MMU.i_ptw.ptw_access_exception_o ),
  .ptw_lvl_i          ( `CVA6_COV_MMU.i_ptw.ptw_lvl_q     ),
  .ptw_pte_i          ( `CVA6_COV_MMU.i_ptw.pte           ),
  .ptw_pptr_i         ( `CVA6_COV_MMU.i_ptw.ptw_pptr_q    ),
  .ptw_vaddr_i        ( `CVA6_COV_MMU.i_ptw.vaddr_q       ),
  .dtlb_hit_v_i       ( `CVA6_COV_MMU.lsu_req_q & `CVA6_COV_MMU.dtlb_hit_q &
                        en_ld_st_translation_csr_ex ),
  .dtlb_pte_i         ( `CVA6_COV_MMU.dtlb_pte_q          ),
  .dtlb_vaddr_i       ( `CVA6_COV_MMU.lsu_vaddr_q         ),
  .dtlb_is_store_i    ( `CVA6_COV_MMU.lsu_is_store_q      ),
  // fetch
  .fetch_areq_i       ( icache_areq_cache_ex                    ),
  .fetch_arsp_i       ( icache_areq_ex_cache                    )
);
