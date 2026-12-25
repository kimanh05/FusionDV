"""False-credit regressions: each case passed the R6 run-level gate and must not validate the bin now."""
import json
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

import cva6_campaign_wt as wt
import cva6_fp_ref as ref
import cva6_oracle as oracle

TOHOST = 0x80001000
PC = 0x80000000


def spike_row(pc, op, tail="", priv=3):
    return f"core   0: 0x{pc:016x} (0x{op:08x}) insn\ncore   0: {priv} 0x{pc:016x} (0x{op:08x}){tail}\n"


def rvfi_row(pc, op, tail="", priv=3):
    return f"core   0: 0x{pc:016x} (0x{op:08x}) DASM({op:08x})\n{priv} 0x{pc:016x} (0x{op:08x}){tail}\n"


def commit_row(pc, op, mn="I_ADDI", rd=0, fflags=0, opa=0, vaddr=0, result=0, rm=0):
    return (f"R 0 {pc:016x} {op:08x} 1 0 {mn} {rd} 0 0 1 {opa:016x} {0:016x} {0:016x} {vaddr:016x} "
            f"{result:016x} 1 0 {fflags:02x} {rm} 3\n")


class Run:
    """Build a matching DUT and Spike run, then let a test corrupt one side."""

    def __init__(self):
        self.spike, self.rvfi, self.commit, self.pc = "", "", "", PC

    def add(self, op, spike_tail="", rvfi_tail=None, **commit):
        self.spike += spike_row(self.pc, op, spike_tail)
        self.rvfi += rvfi_row(self.pc, op, spike_tail if rvfi_tail is None else rvfi_tail)
        self.commit += commit_row(self.pc, op, **commit)
        self.pc += 4
        return self

    def finish(self):
        tail = f" mem 0x{TOHOST:016x} 0x0000000000000001"
        return self.add(0x01df3023, tail)

    def classes(self):
        return oracle.evaluate(self.rvfi, self.spike, self.commit, TOHOST)["classes"]


def verdict(bin_id, needs, classes, count=1, baseline=None):
    return oracle.unmet(bin_id, {bin_id: needs}, classes, count, baseline or {})


class ClassTests(unittest.TestCase):
    def test_clean_run_passes_every_compared_class(self):
        classes = Run().add(0x00100093, " x1  0x0000000000000001", result=1).finish().classes()
        self.assertEqual(classes[oracle.COMMIT_FLOW]["status"], oracle.PASS)
        self.assertEqual(classes[oracle.GPR_RESULT]["status"], oracle.PASS)
        self.assertEqual(classes[oracle.STORE_MEM]["status"], oracle.PASS)
        self.assertEqual(classes[oracle.TRAP]["status"], oracle.VACUOUS)

    def test_store_data_mismatch_withholds_store_bin_only(self):
        run = Run().add(0x00113023, " mem 0x0000000080000100 0x00000000000000aa",
                        " mem 0x0000000080000100 0x00000000000000ab").finish()
        classes = run.classes()
        self.assertEqual(classes[oracle.STORE_MEM]["status"], oracle.FAIL)
        self.assertEqual(verdict("cg.store", [oracle.COMMIT_FLOW, oracle.STORE_MEM], classes), [oracle.STORE_MEM])
        self.assertEqual(verdict("cg.flow", [oracle.COMMIT_FLOW], classes), [])

    def test_store_address_mismatch_is_a_failure(self):
        run = Run().add(0x00113023, " mem 0x0000000080000100 0x00000000000000aa",
                        " mem 0x0000000080000108 0x00000000000000aa").finish()
        self.assertEqual(run.classes()[oracle.STORE_MEM]["status"], oracle.FAIL)

    def test_store_width_masks_tracer_rs2_but_not_real_bytes(self):
        same = Run().add(0x00110023, " mem 0x0000000080000100 0x00000000000000aa",
                         " mem 0x0000000080000100 0x12345678000000aa").finish()
        self.assertEqual(same.classes()[oracle.STORE_MEM]["status"], oracle.PASS)
        wrong = Run().add(0x00110023, " mem 0x0000000080000100 0x00000000000000aa",
                          " mem 0x0000000080000100 0x12345678000000ab").finish()
        self.assertEqual(wrong.classes()[oracle.STORE_MEM]["status"], oracle.FAIL)

    def test_amo_memory_effect_needs_a_readback(self):
        amo = 0x0020a2af  # amoadd.w x5, x2, (x1)
        tail = " x5  0x0000000000000000 mem 0x0000000080000100 mem 0x0000000080000100 0x0000000000000002"
        unread = Run().add(amo, tail, " x5  0x0000000000000000 mem 0x0000000080000100",
                           mn="I_AMOADD_W", vaddr=0x80000100).finish()
        classes = unread.classes()
        self.assertEqual(classes[oracle.STORE_MEM]["status"], oracle.PARTIAL)
        self.assertEqual(verdict("cg.amo", [oracle.STORE_MEM], classes), [oracle.STORE_MEM])
        read = Run().add(amo, tail, " x5  0x0000000000000000 mem 0x0000000080000100",
                         mn="I_AMOADD_W", vaddr=0x80000100)
        read.add(0x0000a303, " x6  0x0000000000000002 mem 0x0000000080000100", mn="I_LW", vaddr=0x80000100).finish()
        self.assertEqual(read.classes()[oracle.STORE_MEM]["status"], oracle.PASS)

    def test_load_address_mismatch_is_seen_for_fp_loads(self):
        run = Run().add(0x0000a007, " f0  0x0000000000000000 mem 0x0000000080000100", " f0  0x0000000000000000",
                        mn="I_FLW", vaddr=0x80000108).finish()
        self.assertEqual(run.classes()[oracle.LOAD_MEM]["status"], oracle.FAIL)

    def test_fflags_mismatch_withholds_flag_bin_despite_equal_result(self):
        tail = " c1_fflags 0x0000000000000001 f14 0xffffffff4f800000"
        run = Run().add(0xd018f753, tail, " f14 0xffffffff4f800000", mn="I_FCVT_S_WU", fflags=0).finish()
        classes = run.classes()
        self.assertEqual(classes[oracle.FPR_RESULT]["status"], oracle.PASS, "R6 compared only this")
        self.assertEqual(classes[oracle.FFLAGS]["status"], oracle.FAIL)
        self.assertEqual(verdict("cg.flag", [oracle.FPR_RESULT, oracle.FFLAGS], classes), [oracle.FFLAGS])

    def test_fflags_extra_flag_on_dut_is_a_failure(self):
        run = Run().add(0xd018f753, " f14 0xffffffff4f800000", mn="I_FCVT_S_WU", fflags=4).finish()
        self.assertEqual(run.classes()[oracle.FFLAGS]["status"], oracle.FAIL)

    def test_csr_write_effect_mismatch_withholds_csr_bin(self):
        run = Run()
        run.spike += spike_row(run.pc, 0x30001073, " c768_mstatus 0x0000000a00002000")
        run.rvfi += rvfi_row(run.pc, 0x30001073)
        run.commit += (commit_row(run.pc, 0x30001073, mn="I_CSRRW") +
                       f"C {run.pc:016x} 300 CK_WRITE 0 0000000000000000 0000000000003000\nP 300 0000000a00003000\n")
        run.pc += 4
        classes = run.finish().classes()
        self.assertEqual(classes[oracle.GPR_RESULT]["status"], oracle.VACUOUS)
        self.assertEqual(classes[oracle.CSR_STATE]["status"], oracle.FAIL)
        self.assertEqual(verdict("cg.csr", [oracle.CSR_STATE], classes), [oracle.CSR_STATE])

    def test_mstatus_sd_is_derived_and_not_a_mismatch(self):
        run = Run()
        run.spike += spike_row(run.pc, 0x30001073, " c768_mstatus 0x8000000a00006000")
        run.rvfi += rvfi_row(run.pc, 0x30001073)
        run.commit += (commit_row(run.pc, 0x30001073, mn="I_CSRRW") +
                       f"C {run.pc:016x} 300 CK_WRITE 0 0000000000000000 0000000000006000\nP 300 0000000a00006000\n")
        run.pc += 4
        self.assertEqual(run.finish().classes()[oracle.CSR_STATE]["status"], oracle.PASS)

    def csr_write(self, op, tail, addr, wval, post=""):
        run = Run()
        run.spike += spike_row(run.pc, op, tail)
        run.rvfi += rvfi_row(run.pc, op)
        run.commit += (commit_row(run.pc, op, mn="I_CSRRW") +
                       f"C {run.pc:016x} {addr:03x} CK_WRITE 0 {0:016x} {wval:016x}\n{post}")
        run.pc += 4
        return run.finish().classes()[oracle.CSR_STATE]

    def test_unlogged_csr_write_is_not_a_pass(self):
        self.assertEqual(self.csr_write(0x7c001073, "", 0x7c0, 1)["status"], oracle.UNAVAILABLE)

    def test_counter_write_compares_the_intended_value(self):
        self.assertEqual(self.csr_write(0xb0001073, " c2816_mcycle 0x0000000000000005", 0xb00, 5)["status"], oracle.PASS)
        self.assertEqual(self.csr_write(0xb0001073, " c2816_mcycle 0x0000000000000005", 0xb00, 6)["status"], oracle.FAIL)

    def test_write_ignored_by_both_sides_is_compared(self):
        locked = self.csr_write(0x3b001073, "", 0x3b0, 5, "P 3b0 0000000000000000\n")
        self.assertEqual(locked["status"], oracle.PASS)
        changed = self.csr_write(0x3b001073, "", 0x3b0, 5, "P 3b0 0000000000000005\n")
        self.assertEqual(changed["status"], oracle.UNAVAILABLE)

    def test_write_to_spike_constant_zero_csr_is_not_counted(self):
        self.assertEqual(self.csr_write(0xb0301073, "", 0xb03, 1)["status"], oracle.VACUOUS)

    def test_truncated_commit_log_cannot_pass(self):
        run = Run().add(0x00000013).add(0x00000013, " c1_fflags 0x0000000000000001").finish()
        run.commit = run.commit.split("\n", 1)[0] + "\n"
        classes = run.classes()
        for name in (oracle.FFLAGS, oracle.CSR_STATE, oracle.TRAP, oracle.LOAD_MEM):
            self.assertNotIn(classes[name]["status"], oracle.SATISFIED, name)

    def test_alignment_break_taints_every_commit_log_class(self):
        run = Run().add(0x00000013).finish()
        run.commit = run.commit.replace(f"{PC + 4:016x}", f"{PC + 8:016x}")
        classes = run.classes()
        for name in (oracle.LOAD_MEM, oracle.CSR_STATE, oracle.TRAP, oracle.TRAP_TVAL, oracle.INTERRUPT):
            self.assertNotIn(classes[name]["status"], oracle.SATISFIED, name)

    def test_trap_after_the_window_is_not_ignored(self):
        run = Run().finish()
        run.commit += commit_row(run.pc, 0x0000006f, mn="I_JAL")
        run.commit += f"T {run.pc + 4:016x} {11:016x} {0:016x} 0 0\n" + commit_row(run.pc + 8, 0x13)
        classes = run.classes()
        self.assertEqual(classes[oracle.TRAP]["status"], oracle.UNAVAILABLE)
        self.assertEqual(verdict("cg.trap", [oracle.TRAP], classes), [oracle.TRAP])

    def test_counter_read_has_no_reference_but_other_reads_compare(self):
        cycle = Run().add(0xb0002573, " x10 0x0000000000000010", " x10 0x0000000000000099", mn="I_CSRRS").finish()
        self.assertEqual(cycle.classes()[oracle.GPR_RESULT]["status"], oracle.VACUOUS)
        mepc = Run().add(0x34102573, " x10 0x0000000000000010", " x10 0x0000000000000099", mn="I_CSRRS").finish()
        self.assertEqual(mepc.classes()[oracle.GPR_RESULT]["status"], oracle.FAIL)

    def test_misa_read_masks_only_the_b_bit(self):
        same = Run().add(0x30102573, " x10 0x0000000000000001", " x10 0x0000000000000003", mn="I_CSRRS").finish()
        self.assertEqual(same.classes()[oracle.GPR_RESULT]["status"], oracle.PASS)
        wrong = Run().add(0x30102573, " x10 0x0000000000000001", " x10 0x0000000000000005", mn="I_CSRRS").finish()
        self.assertEqual(wrong.classes()[oracle.GPR_RESULT]["status"], oracle.FAIL)

    def test_sticky_flag_hides_an_arithmetic_op_but_not_a_conversion(self):
        first = " c1_fflags 0x0000000000000001 f14 0xffffffff4f800000"
        fdiv = 0x18a5f753
        arithmetic = Run().add(0xd018f753, first, " f14 0xffffffff4f800000", mn="I_FCVT_S_WU", fflags=1, opa=0xffffffff)
        arithmetic.add(fdiv, " c1_fflags 0x0000000000000001 f14 0xffffffff4f800000", " f14 0xffffffff4f800000",
                       mn="I_FDIV_S", fflags=1).finish()
        self.assertEqual(arithmetic.classes()[oracle.FFLAGS]["status"], oracle.PARTIAL)
        conversion = Run().add(0xd018f753, first, " f14 0xffffffff4f800000", mn="I_FCVT_S_WU", fflags=1, opa=0xffffffff)
        conversion.add(0xd018f753, first, " f14 0xffffffff4f800000", mn="I_FCVT_S_WU", fflags=1, opa=0xffffffff).finish()
        self.assertEqual(conversion.classes()[oracle.FFLAGS]["status"], oracle.PASS)
        wrong = Run().add(0xd018f753, first, " f14 0xffffffff4f800000", mn="I_FCVT_S_WU", fflags=1, opa=0xffffffff)
        wrong.add(0xd018f753, first, " f14 0xffffffff4f800000", mn="I_FCVT_S_WU", fflags=1, opa=0x1).finish()
        self.assertEqual(wrong.classes()[oracle.FFLAGS]["status"], oracle.FAIL)

    def test_dut_flag_without_a_spike_raise_is_a_failure_even_when_accrued(self):
        run = Run().add(0xd018f753, " c1_fflags 0x0000000000000001", mn="I_FCVT_S_WU", fflags=1, opa=0xffffffff)
        run.add(0x18a5f753, "", mn="I_FDIV_S", fflags=1).finish()
        self.assertEqual(run.classes()[oracle.FFLAGS]["status"], oracle.FAIL)

    def test_spike_raise_missing_on_the_dut_is_a_failure_even_when_accrued(self):
        run = Run().add(0xd018f753, " c1_fflags 0x0000000000000001", mn="I_FCVT_S_WU", fflags=1, opa=0xffffffff)
        run.add(0x18a5f753, " c1_fflags 0x0000000000000001", mn="I_FDIV_S", fflags=0).finish()
        self.assertEqual(run.classes()[oracle.FFLAGS]["status"], oracle.FAIL)

    def test_amo_overwritten_before_the_read_is_not_compared(self):
        amo = 0x0020a2af
        tail = " x5  0x0000000000000000 mem 0x0000000080000100 mem 0x0000000080000100 0x0000000000000002"
        run = Run().add(amo, tail, " x5  0x0000000000000000 mem 0x0000000080000100", mn="I_AMOADD_W", vaddr=0x80000100)
        run.add(0x0020a023, " mem 0x0000000080000100 0x0000000000000009", mn="I_SW")
        run.add(0x0000a303, " x6  0x0000000000000009 mem 0x0000000080000100", mn="I_LW", vaddr=0x80000100).finish()
        self.assertEqual(run.classes()[oracle.STORE_MEM]["status"], oracle.PARTIAL)

    def test_amo_read_into_x0_is_not_compared(self):
        amo = 0x0020a2af
        tail = " x5  0x0000000000000000 mem 0x0000000080000100 mem 0x0000000080000100 0x0000000000000002"
        run = Run().add(amo, tail, " x5  0x0000000000000000 mem 0x0000000080000100", mn="I_AMOADD_W", vaddr=0x80000100)
        run.add(0x0000a003, " mem 0x0000000080000100", mn="I_LW", vaddr=0x80000100).finish()
        self.assertEqual(run.classes()[oracle.STORE_MEM]["status"], oracle.PARTIAL)

    def test_narrow_read_does_not_prove_a_wider_amo(self):
        amo = 0x0020b2af  # amoadd.d
        tail = " x5  0x0000000000000000 mem 0x0000000080000100 mem 0x0000000080000100 0x0000000000000002"
        run = Run().add(amo, tail, " x5  0x0000000000000000 mem 0x0000000080000100", mn="I_AMOADD_D", vaddr=0x80000100)
        run.add(0x0000a303, " x6  0x0000000000000002 mem 0x0000000080000100", mn="I_LW", vaddr=0x80000100).finish()
        self.assertEqual(run.classes()[oracle.STORE_MEM]["status"], oracle.PARTIAL)

    def test_store_mismatch_survives_a_json_round_trip(self):
        run = Run().add(0x00113023, " mem 0x0000000080000100 0x00000000000000aa",
                        " mem 0x0000000080000100 0x00000000000000ab").finish()
        classes = run.classes()
        self.assertEqual(json.loads(json.dumps(classes)), classes)

    def test_trap_cause_mismatch_withholds_trap_bin(self):
        first = Run().add(0x00000013)
        pc = first.pc
        first.spike += (f"core   0: 0x{pc:016x} (0xffffffff) insn\n"
                        f"core   0: exception trap_illegal_instruction, epc 0x{pc:016x}\n"
                        f"core   0:           tval 0x0000000000000000\n")
        first.rvfi += rvfi_row(pc, 0xffffffff)
        first.commit += f"T {pc:016x} {5:016x} {0:016x} 0 0\n"
        first.pc += 4
        classes = first.finish().classes()
        self.assertEqual(classes[oracle.TRAP]["status"], oracle.FAIL)
        self.assertEqual(verdict("cg.trap", [oracle.TRAP], classes), [oracle.TRAP])

    def test_dut_only_trap_is_a_failure(self):
        run = Run().add(0x00000013)
        run.commit += f"T {run.pc:016x} {2:016x} {0:016x} 0 0\n"
        self.assertEqual(run.finish().classes()[oracle.TRAP]["status"], oracle.FAIL)

    def test_trapped_row_is_aligned_and_tval_is_separate(self):
        run = Run().add(0x00000013)
        pc = run.pc
        run.spike += (f"core   0: 0x{pc:016x} (0x00000073) ecall\n"
                      f"core   0: exception trap_machine_ecall, epc 0x{pc:016x}\n")
        run.rvfi += rvfi_row(pc, 0x00000073)
        run.commit += f"T {pc:016x} {11:016x} {0x73:016x} 0 0\n"
        run.pc += 4
        classes = run.finish().classes()
        self.assertEqual(classes[oracle.COMMIT_FLOW]["status"], oracle.PASS)
        self.assertEqual(classes[oracle.TRAP]["status"], oracle.PASS)
        self.assertEqual(classes[oracle.TRAP_TVAL]["status"], oracle.FAIL)
        self.assertEqual(verdict("cg.cause", [oracle.TRAP], classes), [])
        self.assertEqual(verdict("cg_exception.cp_tval_contract_scenario.ECALL_0", [oracle.TRAP], classes),
                         [oracle.TRAP_TVAL])

    def test_matching_interrupt_passes(self):
        run = Run().add(0x00000013)
        run.spike += f"core   0: exception interrupt #7, epc 0x{run.pc:016x}\n"
        run.commit += f"T {run.pc:016x} {(1 << 63) | 7:016x} {0:016x} 0 0\n"
        self.assertEqual(run.finish().classes()[oracle.INTERRUPT]["status"], oracle.PASS)

    def test_interrupt_code_mismatch_and_dut_only_interrupt_fail(self):
        wrong = Run().add(0x00000013)
        wrong.spike += f"core   0: exception interrupt #3, epc 0x{wrong.pc:016x}\n"
        wrong.commit += f"T {wrong.pc:016x} {(1 << 63) | 7:016x} {0:016x} 0 0\n"
        self.assertEqual(wrong.finish().classes()[oracle.INTERRUPT]["status"], oracle.FAIL)
        extra = Run().add(0x00000013)
        extra.commit += f"T {extra.pc:016x} {(1 << 63) | 7:016x} {0:016x} 0 0\n"
        classes = extra.finish().classes()
        self.assertEqual(classes[oracle.INTERRUPT]["status"], oracle.FAIL)
        self.assertEqual(verdict("cg.irq", [oracle.INTERRUPT], classes), [oracle.INTERRUPT])

    def test_interrupt_with_nonzero_tval_fails_the_tval_class(self):
        run = Run().add(0x00000013)
        run.spike += f"core   0: exception interrupt #7, epc 0x{run.pc:016x}\n"
        run.commit += f"T {run.pc:016x} {(1 << 63) | 7:016x} {0x10000393:016x} 0 0\n"
        classes = run.finish().classes()
        self.assertEqual(classes[oracle.INTERRUPT]["status"], oracle.PASS)
        self.assertEqual(classes[oracle.TRAP_TVAL]["status"], oracle.FAIL)

    def test_no_take_bin_needs_a_compared_pending_read(self):
        bin_id = "cg_interrupt.cross_irq_source_scenario.MSIP_x_source_enable0_no_take"
        table = {bin_id: [oracle.COMMIT_FLOW, oracle.MIP_READ]}
        classes = Run().finish().classes()
        self.assertEqual(oracle.unmet(bin_id, table, classes, 1, {}), [oracle.MIP_READ])
        run = Run()
        run.spike += spike_row(run.pc, 0x34402573, " x10 0x0000000000000008")
        run.rvfi += rvfi_row(run.pc, 0x34402573, " x10 0x0000000000000008")
        run.commit += (commit_row(run.pc, 0x34402573, mn="I_CSRRS", rd=10) +
                       f"C {run.pc:016x} 344 CK_READ 0 {8:016x} {8:016x}\n")
        run.pc += 4
        classes = run.finish().classes()
        self.assertEqual(oracle.unmet(bin_id, table, classes, 1, {}), [])
        other = "cg_interrupt.cross_irq_source_scenario.MTIP_x_source_enable0_no_take"
        self.assertEqual(oracle.unmet(other, {other: [oracle.MIP_READ]}, classes, 1, {}), [oracle.MIP_READ])

    def test_microarchitectural_bin_is_never_validated_by_spike(self):
        classes = Run().finish().classes()
        self.assertEqual(verdict("cg.ua", [oracle.COMMIT_FLOW, oracle.MICROARCH], classes), [oracle.MICROARCH])

    def test_unclassified_bin_fails_closed(self):
        classes = Run().finish().classes()
        self.assertEqual(oracle.unmet("cg.new", {}, classes, 1, {}), ["NO_ORACLE_CLASS"])

    def test_hit_only_in_boot_window_is_withheld(self):
        classes = Run().finish().classes()
        self.assertEqual(verdict("cg.boot", [oracle.COMMIT_FLOW], classes, 1, {"cg.boot": 1}),
                         ["OUTSIDE_COMPARE_WINDOW"])
        self.assertEqual(verdict("cg.boot", [oracle.COMMIT_FLOW], classes, 2, {"cg.boot": 1}), [])

    def test_tval_bin_is_detected_by_name(self):
        self.assertIn(oracle.TRAP_TVAL, oracle.required_classes("cg_trap_context.cp_context_field.xtval",
                                                                {"cg_trap_context.cp_context_field.xtval": []}))


class MutationGapTests(unittest.TestCase):
    """Each test separates the shipped oracle from one surviving mutant of the second mutation run."""
    IRQ = 1 << 63

    def irq(self, run, code, epc):
        run.spike += f"core   0: exception interrupt #{code}, epc 0x{epc:016x}\n"

    def dut_irq(self, run, code, epc, tval=0):
        run.commit += f"T {epc:016x} {self.IRQ | code:016x} {tval:016x} 0 0\n"

    def mip_read(self, run, value):
        run.spike += spike_row(run.pc, 0x34402573, f" x10 0x{value:016x}")
        run.rvfi += rvfi_row(run.pc, 0x34402573, f" x10 0x{value:016x}")
        run.commit += (commit_row(run.pc, 0x34402573, mn="I_CSRRS", rd=10) +
                       f"C {run.pc:016x} 344 CK_READ 0 {value:016x} {value:016x}\n")
        run.pc += 4
        return run

    def test_both_sides_raise_but_different_new_flags(self):
        # r7_flags_no_newbits: presence agrees, the raised bits do not.
        tail = " c1_fflags 0x0000000000000001 f14 0x00000000ffffffff"
        run = Run().add(0x18a5f753, tail, " f14 0x00000000ffffffff", mn="I_FDIV_S", fflags=0x8).finish()
        self.assertEqual(run.classes()[oracle.FFLAGS]["status"], oracle.FAIL)

    def test_masked_conversion_flags_read_the_unboxed_operand(self):
        # r7_conv_unbox: an unboxed S operand is NaN, so NV is the exact flag, not the flags of raw zero.
        first = " c1_fflags 0x0000000000000001 f14 0xffffffff4f800000"
        run = Run().add(0xd018f753, first, " f14 0xffffffff4f800000", mn="I_FCVT_S_WU", fflags=1, opa=0xffffffff)
        run.add(0xc0007553, " c1_fflags 0x0000000000000011 x10 0x000000007fffffff", mn="I_FCVT_W_S",
                fflags=0x10, opa=0).finish()
        self.assertEqual(run.classes()[oracle.FFLAGS]["status"], oracle.PASS)

    def test_csr_read_after_the_window_does_not_taint(self):
        # r7_tail_csr_read: only traps and CSR writes after tohost hide events.
        run = Run().finish()
        run.commit += commit_row(run.pc, 0x34402573, mn="I_CSRRS") + f"C {run.pc:016x} 344 CK_READ 0 {0:016x} {0:016x}\n"
        classes = run.classes()
        self.assertEqual(classes[oracle.TRAP]["status"], oracle.VACUOUS)
        self.assertEqual(classes[oracle.CSR_STATE]["status"], oracle.VACUOUS)

    def test_counter_swap_is_still_a_compared_write_back(self):
        # r7_csr_read_any: csrrw rd, mcycle, rs1 is not a read-only CSR access.
        run = Run().add(0xb0029573, " x10 0x0000000000000010", " x10 0x0000000000000099", mn="I_CSRRW", rd=10).finish()
        self.assertEqual(run.classes()[oracle.GPR_RESULT]["status"], oracle.FAIL)

    def test_interrupt_epc_mismatch_fails(self):
        # r7_irq_skip_epc
        run = Run().add(0x00000013)
        self.irq(run, 7, run.pc)
        self.dut_irq(run, 7, run.pc + 4)
        self.assertEqual(run.finish().classes()[oracle.INTERRUPT]["status"], oracle.FAIL)

    def test_interrupt_taken_at_a_different_instruction_fails(self):
        # r7_irq_skip_index: same code and epc, but taken after a different number of commits.
        epc = PC + 0x100
        run = Run().add(0x00000013)
        self.irq(run, 7, epc)
        run.add(0x00000013)
        self.dut_irq(run, 7, epc)
        self.assertEqual(run.finish().classes()[oracle.INTERRUPT]["status"], oracle.FAIL)

    def test_pending0_bin_still_needs_a_compared_read(self):
        # r7_mip_always
        bin_id = "cg_interrupt.cross_irq_source_scenario.MEIP_x_pending0_no_take"
        classes = Run().finish().classes()
        self.assertEqual(oracle.unmet(bin_id, {bin_id: [oracle.MIP_READ]}, classes, 1, {}), [oracle.MIP_READ])

    def test_pending0_bin_accepts_a_read_with_the_bit_clear(self):
        # r7_mip_pending0
        bin_id = "cg_interrupt.cross_irq_source_scenario.MEIP_x_pending0_no_take"
        classes = self.mip_read(Run(), 0).finish().classes()
        self.assertEqual(oracle.unmet(bin_id, {bin_id: [oracle.MIP_READ]}, classes, 1, {}), [])

    def test_compared_taken_interrupt_shows_its_source_pending(self):
        # r7_mip_taken
        bin_id = "cg_interrupt.cp_irq_source.MSIP"
        run = Run().add(0x00000013)
        self.irq(run, 3, run.pc)
        self.dut_irq(run, 3, run.pc)
        classes = run.finish().classes()
        self.assertEqual(classes[oracle.INTERRUPT]["status"], oracle.PASS)
        self.assertEqual(oracle.unmet(bin_id, {bin_id: [oracle.MIP_READ]}, classes, 1, {}), [])
        other = "cg_interrupt.cp_irq_source.MTIP"
        self.assertEqual(oracle.unmet(other, {other: [oracle.MIP_READ]}, classes, 1, {}), [oracle.MIP_READ])

    def test_missing_commit_log_is_unavailable_even_without_spike_rows(self):
        # ccl_empty_stream_fallthrough
        classes = oracle.compare_commit_log([], dict(rows=[], traps=[], irqs=[], end=None))
        self.assertTrue(all(value["status"] == oracle.UNAVAILABLE for value in classes.values()))

    def test_trace_and_commit_log_classes_do_not_overlap(self):
        # ev_trace_load_wins is equivalent only while this holds.
        run = Run().finish()
        trace = oracle.compare_trace_classes(oracle.parse_trace(run.rvfi, TOHOST), oracle.parse_trace(run.spike, TOHOST))
        commit = oracle.compare_commit_log(oracle.parse_commit_log(run.commit), oracle.parse_trace(run.spike, TOHOST))
        self.assertEqual(set(trace) & set(commit), set())


class RunGateTests(unittest.TestCase):
    clean = dict(deviation_summary_counts=[0], deviation_ids=[], deviation_lines=[], deviation_parse_issues=[])

    def classes(self):
        return Run().finish().classes()

    def test_clean_run_has_no_blocker(self):
        self.assertEqual(oracle.run_blockers(True, True, self.classes(), self.clean), [])

    def test_completion_failures_block(self):
        self.assertIn("DUT_NOT_COMPLETED", oracle.run_blockers(False, True, self.classes(), self.clean))
        self.assertIn("SPIKE_NOT_COMPLETED", oracle.run_blockers(True, False, self.classes(), self.clean))
        self.assertIn("NO_TRACE", oracle.run_blockers(True, True, None, self.clean))

    def test_commit_divergence_and_wrong_tohost_block(self):
        run = Run().finish()
        run.rvfi = run.rvfi.replace("0x0000000080000000", "0x0000000080000004", 2)
        self.assertIn("COMMIT_FLOW_MISMATCH", oracle.run_blockers(True, True, run.classes(), self.clean))
        tohost = Run().add(0x00000013)
        tohost.spike += spike_row(tohost.pc, 0x01df3023, f" mem 0x{TOHOST:016x} 0x0000000000000003")
        tohost.rvfi += rvfi_row(tohost.pc, 0x01df3023, f" mem 0x{TOHOST:016x} 0x0000000000000003")
        tohost.commit += commit_row(tohost.pc, 0x01df3023)
        self.assertIn("COMMIT_FLOW_MISMATCH", oracle.run_blockers(True, True, tohost.classes(), self.clean))

    def test_missing_monitor_summary_is_not_clean(self):
        self.assertIn("MONITOR_UNREADABLE", oracle.run_blockers(True, True, self.classes(), dict(
            self.clean, deviation_summary_counts=[])))

    def test_tval_deviation_is_scoped_but_other_deviations_block(self):
        tval = dict(self.clean, deviation_ids=["DEV_074_ECALL_TVAL"], deviation_lines=["[CVA6_COV][DEVIATION] x"])
        self.assertEqual(oracle.run_blockers(True, True, self.classes(), tval), [])
        other = dict(self.clean, deviation_ids=["DEV_060_LR_PMP_CHECKED_AS_WRITE"])
        self.assertIn("DEVIATION_REVIEW", oracle.run_blockers(True, True, self.classes(), other))

    def test_out_path_cannot_poison_the_monitor(self):
        with tempfile.TemporaryDirectory() as temp:
            out = Path(temp) / "r7-dev-1-error-assert"
            out.mkdir()
            (out / "dut.log").write_text(f"*** SUCCESS *** {out}/program.elf\n"
                                         "[CVA6_COV][DEVIATION] summary (   scenario mode): 0 event(s)\n")
            result = wt.evaluate_round(out, TOHOST, True, True)
            self.assertEqual(result["deviation"]["deviation_review"], "NO_MATCH_IN_LOG_NOT_ISA_PROOF")


class CreditTests(unittest.TestCase):
    def tables(self):
        table = {"cg.flow": [oracle.COMMIT_FLOW], "cg.flag": [oracle.COMMIT_FLOW, oracle.FFLAGS]}
        return patch.object(wt, "oracle_tables", return_value=(table, {}))

    def test_withheld_bin_stays_observed(self):
        classes = {oracle.COMMIT_FLOW: dict(status=oracle.PASS), oracle.FFLAGS: dict(status=oracle.FAIL)}
        scope, obs, val = {"cg.flow", "cg.flag"}, set(), set()
        with self.tables():
            new_obs, new_val, withheld = wt.credit_bins(scope, obs, val, {"cg.flow": 1, "cg.flag": 1}, True, classes)
        self.assertEqual(new_obs, ["cg.flag", "cg.flow"])
        self.assertEqual(new_val, ["cg.flow"])
        self.assertEqual(withheld, {"cg.flag": [oracle.FFLAGS]})
        self.assertEqual(val, {"cg.flow"})

    def test_withheld_run_validates_nothing(self):
        classes = {oracle.COMMIT_FLOW: dict(status=oracle.PASS)}
        with self.tables():
            self.assertEqual(wt.credit_bins({"cg.flow"}, set(), set(), {"cg.flow": 1}, False, classes),
                             (["cg.flow"], [], {}))

    def test_validated_bin_is_not_counted_twice(self):
        classes = {oracle.COMMIT_FLOW: dict(status=oracle.PASS)}
        with self.tables():
            self.assertEqual(wt.credit_bins({"cg.flow"}, {"cg.flow"}, {"cg.flow"}, {"cg.flow": 1}, True, classes),
                             ([], [], {}))

    def test_shipped_table_classifies_every_applicable_bin(self):
        table, baseline = wt.oracle_tables()
        _, scope, _, _ = wt.checkpoint(False)
        self.assertEqual(scope - set(table), set())
        self.assertLessEqual(set(baseline), set(wt.checkpoint(False)[0]))


class ReferenceTests(unittest.TestCase):
    def test_uint_max_to_single_in_all_rounding_modes(self):
        expected = dict(RNE=0x4f800000, RTZ=0x4f7fffff, RDN=0x4f7fffff, RUP=0x4f800000, RMM=0x4f800000)
        for rm, bits in expected.items():
            self.assertEqual(ref.int_to_float(0xffffffff, "S", rm), (bits, ref.NX))

    def test_unboxed_operand_reads_as_canonical_nan(self):
        self.assertEqual(ref.unbox(0x40b0000000000000), 0x7fc00000)
        self.assertEqual(ref.unbox(0xffffffff3fc00000), 0x3fc00000)
        self.assertEqual(ref.float_to_int(ref.unbox(0x40b0000000000000), "S", "W", "RNE"), (0x7fffffff, ref.NV))

    def test_float_to_int_rounding_and_saturation(self):
        self.assertEqual(ref.float_to_int(0x3fc00000, "S", "W", "RNE"), (2, ref.NX))
        self.assertEqual(ref.float_to_int(0x3fc00000, "S", "W", "RTZ"), (1, ref.NX))
        self.assertEqual(ref.float_to_int(0xbe800000, "S", "WU", "RTZ"), (0, ref.NX))
        self.assertEqual(ref.float_to_int(0xbe800000, "S", "WU", "RDN"), (0, ref.NV))
        self.assertEqual(ref.float_to_int(0x7f800000, "S", "W", "RNE"), (0x7fffffff, ref.NV))
        self.assertEqual(ref.float_to_int(0xff800000, "S", "W", "RNE"), (0xffffffff80000000, ref.NV))


if __name__ == "__main__":
    unittest.main()
