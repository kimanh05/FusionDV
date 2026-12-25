// Only types consumed by pmp.sv and pmp_entry.sv.
package config_pkg;
  typedef logic cva6_cfg_t;
  localparam cva6_cfg_t cva6_cfg_empty = 0;
endpackage
package riscv;
  typedef enum logic [1:0] {PRIV_LVL_U=0, PRIV_LVL_S=1, PRIV_LVL_M=3} priv_lvl_t;
  typedef struct packed {logic x,w,r;} pmp_access_t;
  typedef enum logic [1:0] {OFF,TOR,NA4,NAPOT} pmp_addr_mode_t;
  typedef struct packed {
    logic locked;
    logic [1:0] reserved;
    pmp_addr_mode_t addr_mode;
    pmp_access_t access_type;
  } pmpcfg_t;
endpackage

module pmp_formal(input logic [63:0] base, input logic [11:0] offset);
  riscv::pmpcfg_t [15:0] conf, deny_conf;
  logic [15:0][53:0] region;
  logic allow, allow_without_permissions;
  always_comb begin
    conf = '0;
    region = '0;
    conf[0] = 8'h99;
    // 8-byte NAPOT, so the encoded address has zero trailing ones.
    region[0] = base[55:2];
    deny_conf = conf;
    deny_conf[0] = 8'h98;
    assume (base >= 64'h80000110 && base <= 64'h8000011f);
    assume (base[2:0] == 0 && offset > 0 && offset < 2048);
    cover (allow && !allow_without_permissions);
  end
  pmp #(.PLEN(56), .PMP_LEN(54), .NR_ENTRIES(8)) dut(
    .addr_i(base[55:0]), .access_type_i(3'd1),
    .priv_lvl_i(riscv::PRIV_LVL_M), .conf_addr_i(region),
    .conf_i(conf), .allow_o(allow)
  );
  pmp #(.PLEN(56), .PMP_LEN(54), .NR_ENTRIES(8)) denied(
    .addr_i(base[55:0]), .access_type_i(3'd1),
    .priv_lvl_i(riscv::PRIV_LVL_M), .conf_addr_i(region),
    .conf_i(deny_conf), .allow_o(allow_without_permissions)
  );
endmodule
