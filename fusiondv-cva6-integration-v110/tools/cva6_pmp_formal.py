"""Bounded, combinational PMP RTL properties and independent RVFI checks."""
import re
from dataclasses import dataclass

TOP = "pmp_formal"
SCOPE = "RTL_PMP_MODULE_ONLY; locked M-mode NAPOT; full-core BMC not checked"
RTL = (
    "vendor/pulp-platform/common_cells/src/cf_math_pkg.sv",
    "vendor/pulp-platform/common_cells/src/lzc.sv",
    "core/pmp/src/pmp_entry.sv",
    "core/pmp/src/pmp.sv",
)
SHIM = """// Only types consumed by pmp.sv and pmp_entry.sv.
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
"""


@dataclass(frozen=True)
class PmpAllow:
    store: bool
    category = "pmp-permissions"
    top = TOP
    scope = SCOPE
    rtl = RTL

    @property
    def target(self):
        suffix = "W_allow_store" if self.store else "R_allow_load"
        return "cg_pmp.cp_pmp_permission_scenario." + suffix

    @property
    def cfg(self):
        return 0x9B if self.store else 0x99

    @property
    def predicate(self):
        return "Locked NAPOT entry permits " + ("SD" if self.store else "LD") + " in M-mode"

    def harness(self, low, high):
        access = 2 if self.store else 1
        return SHIM + f"""
module {TOP}(input logic [63:0] base, input logic [11:0] offset);
  riscv::pmpcfg_t [15:0] conf, deny_conf;
  logic [15:0][53:0] region;
  logic allow, allow_without_permissions;
  always_comb begin
    conf = '0;
    region = '0;
    conf[0] = 8'h{self.cfg:x};
    // 8-byte NAPOT, so the encoded address has zero trailing ones.
    region[0] = base[55:2];
    deny_conf = conf;
    deny_conf[0] = 8'h98;
    assume (base >= 64'h{low:x} && base <= 64'h{high:x});
    assume (base[2:0] == 0 && offset > 0 && offset < 2048);
    cover (allow && !allow_without_permissions);
  end
  pmp #(.PLEN(56), .PMP_LEN(54), .NR_ENTRIES(8)) dut(
    .addr_i(base[55:0]), .access_type_i(3'd{access}),
    .priv_lvl_i(riscv::PRIV_LVL_M), .conf_addr_i(region),
    .conf_i(conf), .allow_o(allow)
  );
  pmp #(.PLEN(56), .PMP_LEN(54), .NR_ENTRIES(8)) denied(
    .addr_i(base[55:0]), .access_type_i(3'd{access}),
    .priv_lvl_i(riscv::PRIV_LVL_M), .conf_addr_i(region),
    .conf_i(deny_conf), .allow_o(allow_without_permissions)
  );
endmodule
"""

    def check(self, signals, addr, value):
        if not 0x80000100 <= addr <= 0x80000178 or addr % 8 or not 0 < value < 2048:
            raise ValueError("PMP witness operands outside the ISA domain")
        required = {"allow": 1, "allow_without_permissions": 0, "dut.addr_i": addr, "dut.access_type_i": 2 if self.store else 1,
                    "dut.priv_lvl_i": 3, "dut.conf_addr_i": addr >> 2, "dut.conf_i": self.cfg}
        if any(signals.get(f"{TOP}.{name}") != expected for name, expected in required.items()):
            raise ValueError("PMP witness does not match RTL permission inputs and output")

    def testcase(self, addr, value):
        return dict(target=self.target, scope=self.scope, addr=addr, value=value,
                    pmpaddr0=addr >> 2, pmpcfg0=self.cfg)

    def assembly(self, addr, value):
        operation = "sd t2, 0(t0)\n" if self.store else ""
        initial = 0 if self.store else value
        return f""".option norvc
.section .text.init
.globl _start
_start:
 li t0, {addr}
 li t1, {addr >> 2}
 csrw pmpaddr0, t1
 li t1, {self.cfg}
 csrw pmpcfg0, t1
 li t2, {value}
 {operation} ld t3, 0(t0)
 bne t2, t3, fail
 li t4, 1
 j finish
fail:
 li t4, 3
finish:
 la t5, tohost
 sd t4, 0(t5)
 fence
1: j 1b
.org {addr - 0x80000000}
.dword {initial}
.section .tohost,"aw",@progbits
.balign 8
.globl tohost
tohost: .dword 0
.globl fromhost
fromhost: .dword 0
"""

    def replay(self, trace, testcase):
        addr, value = testcase["addr"], testcase["value"]
        if (testcase != self.testcase(addr, value) or addr % 8
                or not 0x80000100 <= addr <= 0x80000178 or not 0 < value < 2048):
            raise ValueError("PMP replay witness mismatch")
        steps = [(0x3B031073, 6, addr >> 2), (0x3A031073, 6, self.cfg)]
        if self.store:
            steps.append((0x0072B023, 7, value))
        steps.append((0x0002BE03, 5, addr))
        regs, index = {}, 0
        for line in trace.splitlines():
            row = re.match(r"3 0x([0-9a-f]+) \(0x([0-9a-f]+)\)(.*)", line)
            if not row or not 0x80000000 <= int(row[1], 16) < 0x80000100:
                continue
            inst = int(row[2], 16)
            writes = {int(reg): int(data, 16) for reg, data in
                      re.findall(r"x\s*(\d+) 0x([0-9a-f]+)", row[3])}
            expected, reg, operand = steps[index]
            if inst == expected:
                if regs.get(reg) != operand or (inst == 0x0072B023 and regs.get(5) != addr):
                    raise ValueError("PMP RVFI operand mismatch")
                index += 1
                if index == len(steps):
                    if writes.get(28) != value:
                        raise ValueError("PMP RVFI load value mismatch")
                    return dict(status="RVFI_PMP_CONFIG_ADDRESS_AND_VALUE_MATCH", **testcase)
            regs.update(writes)
        raise ValueError("PMP RVFI configuration or access missing")


@dataclass(frozen=True)
class PmpTorLoadReserved(PmpAllow):
    """Diagnostic only. WT has a known mismatch in the LR access-type path."""

    store: bool = False
    category = "pmp-tor-diagnostic"
    scope = "RTL_PMP_MODULE_ONLY; locked TOR read/write contrast; LR pipeline checked by replay"
    target = "cg_pmp.cp_pmp_permission_scenario.LR_Ronly_allow"
    cfg = 0x8900
    predicate = "TOR entry 1 covers the LR.D address, permits read and denies write"
    auto_eligible = False

    def harness(self, low, high):
        return super().harness(low, high).replace(
            "conf[0] = 8'h8900;", "conf[1] = 8'h89;"
        ).replace(
            "// 8-byte NAPOT, so the encoded address has zero trailing ones.\n    region[0] = base[55:2];",
            "region[0] = base[55:2];\n    region[1] = region[0] + 2;"
        ).replace(
            "deny_conf[0] = 8'h98;", ""
        ).replace(
            ".access_type_i(3'd1),\n    .priv_lvl_i(riscv::PRIV_LVL_M), .conf_addr_i(region),\n    .conf_i(deny_conf)",
            ".access_type_i(3'd2),\n    .priv_lvl_i(riscv::PRIV_LVL_M), .conf_addr_i(region),\n    .conf_i(deny_conf)"
        )

    def check(self, signals, addr, value):
        if not 0x80000100 <= addr <= 0x80000178 or addr % 8 or not 0 < value < 2048:
            raise ValueError("TOR witness operands outside the ISA domain")
        packed_addr = (((addr + 8) >> 2) << 54) | (addr >> 2)
        for instance, access, allow in (("dut", 1, 1), ("denied", 2, 0)):
            required = dict(addr_i=addr, access_type_i=access, priv_lvl_i=3,
                            conf_addr_i=packed_addr, conf_i=self.cfg, allow_o=allow)
            if any(signals.get(f"{TOP}.{instance}.{name}") != expected
                   for name, expected in required.items()):
                raise ValueError("TOR witness disagrees with PMP configuration or permission")

    def testcase(self, addr, value):
        return {**super().testcase(addr, value), "pmpaddr1": (addr + 8) >> 2}

    def assembly(self, addr, value):
        return super().assembly(addr, value).replace(
            " li t0,", " la t0, fail\n csrw mtvec, t0\n li t0,", 1
        ).replace(
            " csrw pmpaddr0, t1", f" csrw pmpaddr0, t1\n li t1, {(addr + 8) >> 2}\n csrw pmpaddr1, t1"
        ).replace(
            "ld t3, 0(t0)", "lr.d t3, (t0)"
        )

    def replay(self, trace, testcase):
        addr, value = testcase["addr"], testcase["value"]
        if testcase != self.testcase(addr, value):
            raise ValueError("TOR LR replay witness mismatch")
        regs, index = {}, 0
        steps = [(0x3B031073, 6, addr >> 2), (0x3B131073, 6, (addr + 8) >> 2),
                 (0x3A031073, 6, self.cfg), (0x1002BE2F, 5, addr)]
        for line in trace.splitlines():
            row = re.match(r"3 0x([0-9a-f]+) \(0x([0-9a-f]+)\)(.*)", line)
            if not row or not 0x80000000 <= int(row[1], 16) < 0x80000100:
                continue
            writes = {int(reg): int(data, 16) for reg, data in
                      re.findall(r"x\s*(\d+) 0x([0-9a-f]+)", row[3])}
            instruction, reg, expected = steps[index]
            if int(row[2], 16) == instruction:
                if regs.get(reg) != expected:
                    raise ValueError("TOR LR RVFI operand mismatch")
                index += 1
                if index == len(steps):
                    if writes.get(28) != value:
                        raise ValueError("TOR LR RVFI load value mismatch")
                    return dict(status="RVFI_TOR_LR_CONFIG_AND_VALUE_MATCH", **testcase)
            regs.update(writes)
        raise ValueError("TOR LR configuration or retired access missing")
