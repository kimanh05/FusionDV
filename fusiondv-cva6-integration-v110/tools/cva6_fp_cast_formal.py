"""Bounded FPnew I2F witness for the native signed-word minimum cross."""
import re
from dataclasses import dataclass

FPU = "vendor/openhwgroup/cvfpu/src/"
CELLS = "vendor/pulp-platform/common_cells/"
MIN_WORD = 0xFFFFFFFF80000000
MIN_WORD_AS_DOUBLE = 0xC1E0000000000000


@dataclass(frozen=True)
class FpCastMinWord:
    target = "cg_d_ext_conv.cross_conv_opcode_boundary.FCVT_D_W_x_min_in_range"
    top = "fp_cast_formal"
    category = "fp-integer-cast"
    scope = "RTL_FPNEW_CAST_MODULE_ONLY; combinational signed W to D; CPU replay checks actual FP pipeline"
    predicate = "Signed FCVT.D.W with input INT32_MIN produces exact FP64 -2147483648 and fflags=0"
    march = "rv64imafd_zicsr"
    include = CELLS + "include"
    rtl = (CELLS + "src/cf_math_pkg.sv", CELLS + "src/lzc.sv",
           FPU + "fpnew_pkg.sv", FPU + "fpnew_classifier.sv",
           FPU + "fpnew_rounding.sv", FPU + "fpnew_cast_multi.sv")

    def search_domain(self):
        return MIN_WORD, MIN_WORD + 7

    def harness(self, low, high):
        return f"""module {self.top}(input logic [63:0] base, input logic [11:0] offset);
  logic [63:0] result;
  fpnew_pkg::status_t status;
  logic valid;
  always_comb begin
    assume (base >= 64'h{low:x} && base <= 64'h{high:x} && offset == 12'd1);
    cover (base == 64'h{MIN_WORD:x} && valid
           && result == 64'h{MIN_WORD_AS_DOUBLE:x} && status == '0);
  end
  fpnew_cast_multi #(.FpFmtConfig(6'b110000), .IntFmtConfig(4'b0011)) dut (
    .clk_i(1'b0), .rst_ni(1'b1), .operands_i(base), .is_boxed_i('1),
    .rnd_mode_i(fpnew_pkg::RNE), .op_i(fpnew_pkg::I2F), .op_mod_i(1'b0),
    .src_fmt_i(fpnew_pkg::FP64), .dst_fmt_i(fpnew_pkg::FP64),
    .int_fmt_i(fpnew_pkg::INT32), .tag_i(1'b0), .mask_i(1'b1), .aux_i(1'b0),
    .in_valid_i(1'b1), .in_ready_o(), .flush_i(1'b0),
    .result_o(result), .status_o(status), .extension_bit_o(), .tag_o(), .mask_o(), .aux_o(),
    .out_valid_o(valid), .out_ready_i(1'b1), .busy_o()
  );
endmodule
"""

    def check(self, signals, operand, offset):
        required = dict(result=MIN_WORD_AS_DOUBLE, status=0, valid=1)
        if (operand != MIN_WORD or offset != 1
                or any(signals.get(f"{self.top}.{name}") != value
                       for name, value in required.items())):
            raise ValueError("FP cast witness failed operand, result or flags contract")

    def testcase(self, operand, offset):
        return dict(target=self.target, scope=self.scope, operand=operand,
                    result=MIN_WORD_AS_DOUBLE, fflags=0)

    def assembly(self, operand, offset):
        return f""".option norvc
.section .text.init
.globl _start
_start:
 li t0, 0x6000
 csrs mstatus, t0
 csrw fcsr, zero
 li t0, {operand:#x}
 fcvt.d.w ft0, t0
 fmv.x.d t1, ft0
 li t2, {MIN_WORD_AS_DOUBLE:#x}
 bne t1, t2, fail
 csrr t3, fflags
 bnez t3, fail
 li t4, 1
 j finish
fail:
 li t4, 3
finish:
 la t5, tohost
 sd t4, 0(t5)
 fence
1: j 1b
.section .tohost,"aw",@progbits
.balign 8
.globl tohost
tohost: .dword 0
.globl fromhost
fromhost: .dword 0
"""

    def replay(self, trace, testcase):
        if testcase != self.testcase(MIN_WORD, 1):
            raise ValueError("FP cast testcase disagrees with witness")
        regs = {}
        for line in trace.splitlines():
            row = re.match(r"3 0x([0-9a-f]+) \(0x([0-9a-f]+)\)(.*)", line)
            if not row or int(row[1], 16) < 0x80000000:
                continue
            writes = {(kind, int(reg)): int(value, 16) for kind, reg, value in
                      re.findall(r"([xf])\s*(\d+) 0x([0-9a-f]+)", row[3])}
            if int(row[2], 16) == 0xD2028053:
                if regs.get(("x", 5)) != MIN_WORD or writes.get(("f", 0)) != MIN_WORD_AS_DOUBLE:
                    raise ValueError("FP cast RVFI operand or FPR result mismatch")
                return dict(status="RVFI_FP_CAST_OPERAND_AND_RESULT_MATCH", **testcase)
            regs.update(writes)
        raise ValueError("FCVT.D.W did not retire")
