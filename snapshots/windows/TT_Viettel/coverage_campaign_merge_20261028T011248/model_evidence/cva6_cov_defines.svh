// =============================================================================
// cva6_cov_defines.svh - shared macros for the CVA6 coverage collectors
// =============================================================================
`ifndef CVA6_COV_DEFINES_SVH
`define CVA6_COV_DEFINES_SVH

// Bins declared by the matrix that the target RTL (pulp-v1.0.0) can never reach.
// Default: ignore_bins (excluded from the score, still visible in the report
// under their name). +define+CVA6_COV_KEEP_NA turns them into real bins.
`ifdef CVA6_COV_KEEP_NA
  `define CVA6_COV_NA_BINS   bins
  `define CVA6_COV_NA_WEIGHT 1
`else
  `define CVA6_COV_NA_BINS   ignore_bins
  `define CVA6_COV_NA_WEIGHT 0
`endif

// Standard covergroup options
`define CVA6_CG_OPTS(NAME) \
    option.per_instance = 1; \
    option.name         = NAME; \
    option.comment      = NAME;

// Sampling clock edge used by every collector
`define CVA6_COV_EDGE @(posedge cif.clk)

`endif
