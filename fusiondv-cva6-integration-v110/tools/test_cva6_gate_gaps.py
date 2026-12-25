"""Tests that close the mutation gaps. Every test passes on the unmutated R7 work copy."""
import hashlib, json, os, shutil, tempfile, types, unittest
from pathlib import Path
from types import SimpleNamespace
from unittest.mock import patch

import cva6_campaign_wt as wt
import cva6_execution_runner_v114 as runner
import cva6_generators_v116 as generators
import cva6_oracle as oracle
import cva6_wt_directed_fp as directed
import cva6_wt_planner as planner
from test_cva6_oracle import Run, TOHOST, PC, commit_row, rvfi_row, spike_row, verdict
import test_cva6_agent_stimulus as stimulus

UINT_MAX = stimulus.UINT_MAX
A = "0x0000000080000100"
CLEAN = dict(deviation_summary_counts=[0], deviation_ids=[], deviation_lines=[], deviation_parse_issues=[])


def status(run, name):
    return run.classes()[name]["status"]


def csr(run, op, tail, addr, value, wval=0, mn="I_CSRRW"):
    run.spike += spike_row(run.pc, op, tail)
    run.rvfi += rvfi_row(run.pc, op)
    run.commit += (commit_row(run.pc, op, mn=mn) +
                   f"C {run.pc:016x} {addr:03x} CK_WRITE 0 {0:016x} {wval:016x}\nP {addr:03x} {value:016x}\n")
    run.pc += 4
    return run


def trap(run, name, cause, tval=None, dut_tval=0, dut_epc=None, dut_cause=None, dut=True, op=0x00000073):
    pc = run.pc
    run.spike += f"core   0: 0x{pc:016x} (0x{op:08x}) insn\ncore   0: exception {name}, epc 0x{pc:016x}\n"
    if tval is not None:
        run.spike += f"core   0:           tval 0x{tval:016x}\n"
    run.rvfi += rvfi_row(pc, op)
    if dut:
        run.commit += f"T {dut_epc or pc:016x} {cause if dut_cause is None else dut_cause:016x} {dut_tval:016x} 0 0\n"
    run.pc += 4
    return run


class Flow(unittest.TestCase):
    def test_pc(self):
        run = Run().add(0x13)
        run.spike += spike_row(run.pc, 0x13)
        run.rvfi += rvfi_row(run.pc + 8, 0x13)
        run.commit += commit_row(run.pc, 0x13)
        run.pc += 4
        self.assertEqual(status(run.finish(), oracle.COMMIT_FLOW), oracle.FAIL)

    def test_opcode(self):
        run = Run()
        run.spike += spike_row(run.pc, 0x13)
        run.rvfi += rvfi_row(run.pc, 0x00100013)
        run.commit += commit_row(run.pc, 0x13)
        run.pc += 4
        self.assertEqual(status(run.finish(), oracle.COMMIT_FLOW), oracle.FAIL)

    def test_privilege(self):
        run = Run()
        run.spike += spike_row(run.pc, 0x13)
        run.rvfi += rvfi_row(run.pc, 0x13, priv=1)
        run.commit += commit_row(run.pc, 0x13)
        run.pc += 4
        self.assertEqual(status(run.finish(), oracle.COMMIT_FLOW), oracle.FAIL)

    def test_one_sided_tohost(self):
        run = Run().add(0x13)
        run.spike += spike_row(run.pc, 0x01df3023, f" mem 0x{TOHOST:016x} 0x0000000000000001")
        run.rvfi += rvfi_row(run.pc, 0x01df3023, f" mem 0x{TOHOST:016x} 0x0000000000000003")
        run.commit += commit_row(run.pc, 0x01df3023)
        self.assertIn("COMMIT_FLOW_MISMATCH", oracle.run_blockers(True, True, run.classes(), CLEAN))

    def test_commits_after_tohost_are_outside_the_window(self):
        run = Run().finish()
        run.rvfi += rvfi_row(run.pc, 0x13)
        self.assertEqual(status(run, oracle.COMMIT_FLOW), oracle.PASS)

    def test_x0_write_is_not_a_result(self):
        run = Run().add(0x13, "", " x0  0x0000000000000005").finish()
        self.assertEqual(status(run, oracle.GPR_RESULT), oracle.VACUOUS)

    def test_compressed_opcode_upper_bits(self):
        text = "core   0: 3 0x0000000080000000 (0x12344501)\n"
        self.assertEqual(oracle.parse_trace(text, TOHOST)["rows"][0]["opcode"], 0x4501)

    def test_preboot_trap_is_outside_the_window(self):
        text = "core   0: exception trap_illegal_instruction, epc 0x0000000000001000\n"
        self.assertEqual(oracle.parse_trace(text + spike_row(PC, 0x13), TOHOST)["traps"], [])


class Results(unittest.TestCase):
    def test_gpr_value(self):
        run = Run().add(0x00100093, " x1  0x0000000000000001", " x1  0x0000000000000002").finish()
        self.assertEqual(status(run, oracle.GPR_RESULT), oracle.FAIL)
        self.assertEqual(verdict("b", [oracle.GPR_RESULT], run.classes()), [oracle.GPR_RESULT])

    def test_fpr_value(self):
        run = Run().add(0xd018f753, " f14 0xffffffff4f800000", " f14 0xffffffff4f7fffff", mn="I_FCVT_S_WU").finish()
        self.assertEqual(status(run, oracle.FPR_RESULT), oracle.FAIL)

    def test_one_sided_register_write(self):
        self.assertEqual(status(Run().add(0x13, "", " x1  0x0000000000000001").finish(), oracle.GPR_RESULT), oracle.FAIL)
        self.assertEqual(status(Run().add(0x13, " x1  0x0000000000000001", "").finish(), oracle.GPR_RESULT), oracle.FAIL)

    def test_one_sided_store(self):
        self.assertEqual(status(Run().add(0x00113023, f" mem {A} 0x00000000000000aa", "").finish(), oracle.STORE_MEM), oracle.FAIL)
        self.assertEqual(status(Run().add(0x00113023, "", f" mem {A} 0x00000000000000aa").finish(), oracle.STORE_MEM), oracle.FAIL)

    def check_width(self, op):
        same = Run().add(op, f" mem {A} 0x000000003f800000", f" mem {A} 0xffffffff3f800000").finish()
        self.assertEqual(status(same, oracle.STORE_MEM), oracle.PASS)
        wrong = Run().add(op, f" mem {A} 0x000000003f800000", f" mem {A} 0xffffffff3f800001").finish()
        self.assertEqual(status(wrong, oracle.STORE_MEM), oracle.FAIL)

    def test_store_width_fsw(self):
        self.check_width(0x0020a027)

    def test_store_width_c_sw(self):
        self.check_width(0xc10c)

    def test_store_width_c_swsp(self):
        self.check_width(0xc006)

    def test_load_address_is_not_the_result_column(self):
        run = Run().add(0x0000a303, f" x6  0x0000000000000002 mem {A}", mn="I_LW", vaddr=0x80000100, result=2).finish()
        self.assertEqual(status(run, oracle.LOAD_MEM), oracle.PASS)


class Flags(unittest.TestCase):
    OP = dict(mn="I_FCVT_S_WU")

    def test_sticky_accumulation(self):
        run = Run().add(0xd018f753, " c1_fflags 0x0000000000000001 f14 0xffffffff4f800000", " f14 0xffffffff4f800000", fflags=1, **self.OP)
        run.add(0x10a5f753, " c1_fflags 0x0000000000000003 f14 0xffffffff4f800000", " f14 0xffffffff4f800000",
                fflags=2, mn="I_FMUL_S")
        classes = run.finish().classes()
        self.assertEqual(classes[oracle.FFLAGS]["mismatches"], 0)
        self.assertEqual(classes[oracle.FFLAGS]["status"], oracle.PARTIAL)

    def test_csr_write_is_not_an_fp_flag_event(self):
        run = csr(Run(), 0x00109073, " c1_fflags 0x0000000000000001", 1, 1, 1)
        self.assertEqual(status(run.finish(), oracle.FFLAGS), oracle.VACUOUS)

    def test_no_fp_op_is_vacuous(self):
        self.assertEqual(status(Run().add(0x13).finish(), oracle.FFLAGS), oracle.VACUOUS)


class Commit(unittest.TestCase):
    def test_empty_commit_log_is_unavailable(self):
        run = Run().add(0x13).finish()
        run.commit = ""
        for name in (oracle.LOAD_MEM, oracle.FFLAGS, oracle.CSR_STATE, oracle.TRAP, oracle.TRAP_TVAL, oracle.INTERRUPT):
            self.assertEqual(status(run, name), oracle.UNAVAILABLE)

    def test_commit_log_alignment_break_is_reported(self):
        run = Run().add(0x13)
        run.commit += commit_row(0x80001000, 0x13)
        run.add(0x13).finish()
        self.assertEqual(status(run, oracle.FFLAGS), oracle.FAIL)

    def test_no_interrupt_is_vacuous_and_satisfies(self):
        classes = Run().add(0x13).finish().classes()
        self.assertEqual(classes[oracle.INTERRUPT]["status"], oracle.VACUOUS)
        self.assertEqual(verdict("b", [oracle.TRAP, oracle.INTERRUPT], classes), [])

    def test_trap_after_last_row_is_still_read(self):
        run = Run().add(0x13).finish()
        run.commit += f"T {run.pc:016x} {2:016x} {0:016x} 0 0\n"
        self.assertEqual(status(run, oracle.TRAP), oracle.FAIL)

    def test_records_past_the_first_extra_commit_cannot_pass(self):
        run = Run().add(0x13).finish()
        run.commit += commit_row(run.pc, 0x13) + f"T {run.pc:016x} {2:016x} {0:016x} 0 0\n"
        self.assertEqual(status(run, oracle.TRAP), oracle.UNAVAILABLE)

    def test_trap_at_end_of_rows(self):
        run = Run().add(0x13)
        trap(run, "trap_machine_ecall", 11)
        self.assertEqual(status(run, oracle.TRAP), oracle.PASS)


class Csr(unittest.TestCase):
    def state(self, op, tail, addr, value):
        return status(csr(Run(), op, tail, addr, value).finish(), oracle.CSR_STATE)

    def test_frm(self):
        self.assertEqual(self.state(0x00209073, " c2_frm 0x0000000000000002", 2, 3), oracle.FAIL)

    def test_fflags(self):
        self.assertEqual(self.state(0x00109073, " c1_fflags 0x0000000000000002", 1, 3), oracle.FAIL)

    def test_fcsr_joins_two_fields(self):
        tail = " c1_fflags 0x0000000000000001 c2_frm 0x0000000000000002"
        self.assertEqual(self.state(0x00309073, tail, 3, (2 << 5) | 1), oracle.PASS)
        self.assertEqual(self.state(0x00309073, tail, 3, (3 << 5) | 1), oracle.FAIL)
        self.assertEqual(self.state(0x00309073, tail, 3, (2 << 5) | 3), oracle.FAIL)

    def test_mcounteren(self):
        self.assertEqual(self.state(0x30609073, " c774_mcounteren 0x0000000000000005", 0x306, 7), oracle.FAIL)

    def test_mip_software_and_hardware_bits(self):
        self.assertEqual(self.state(0x34409073, " c836_mip 0x0000000000000002", 0x344, 0), oracle.FAIL)
        self.assertEqual(self.state(0x34409073, " c836_mip 0x0000000000000002", 0x344, 0x82), oracle.PASS)

    def test_aliases(self):
        self.assertEqual(self.state(0x10001073, " c768_mstatus 0x8000000a00006000", 0x100, 0xa00006000), oracle.PASS)
        self.assertEqual(self.state(0x10401073, " c772_mie 0x0000000000000020", 0x104, 0x22), oracle.FAIL)
        self.assertEqual(self.state(0x14401073, " c836_mip 0x0000000000000002", 0x144, 0), oracle.FAIL)

    def test_unmasked_csr_is_compared_whole(self):
        self.assertEqual(self.state(0x30509073, " c773_mtvec 0x0000000080000100", 0x305, 0x80000104), oracle.FAIL)

    def test_p_row_without_reference_is_uncompared(self):
        self.assertEqual(self.state(0x34009073, "", 0x340, 5), oracle.UNAVAILABLE)

    def test_reference_is_not_kept_across_instructions(self):
        run = csr(Run(), 0x34009073, " c832_mscratch 0x0000000000000005", 0x340, 5)
        csr(run, 0x34009073, "", 0x340, 5)
        self.assertEqual(status(run.finish(), oracle.CSR_STATE), oracle.PARTIAL)

    def c_row(self, kind, illegal):
        run = Run()
        run.spike += spike_row(run.pc, 0x32301073)
        run.rvfi += rvfi_row(run.pc, 0x32301073)
        run.commit += commit_row(run.pc, 0x32301073, mn="I_CSRRW") + f"C {run.pc:016x} 323 {kind} {illegal} {0:016x} {1:016x}\n"
        run.pc += 4
        return status(run.finish(), oracle.CSR_STATE)

    def test_csr_read_needs_no_state_compare(self):
        self.assertEqual(self.c_row("CK_READ", 0), oracle.VACUOUS)

    def test_illegal_csr_access_changes_nothing(self):
        self.assertEqual(self.c_row("CK_WRITE", 1), oracle.VACUOUS)


class Traps(unittest.TestCase):
    def test_nonzero_tval_is_read_from_spike(self):
        ok = trap(Run().add(0x13), "trap_load_access_fault", 5, tval=0x123, dut_tval=0x123, op=0x0000a303).finish()
        self.assertEqual(status(ok, oracle.TRAP_TVAL), oracle.PASS)
        bad = trap(Run().add(0x13), "trap_load_access_fault", 5, tval=0x123, dut_tval=0, op=0x0000a303).finish()
        self.assertEqual(status(bad, oracle.TRAP_TVAL), oracle.FAIL)

    def test_omitted_tval_means_zero(self):
        self.assertEqual(status(trap(Run().add(0x13), "trap_machine_ecall", 11).finish(), oracle.TRAP_TVAL), oracle.PASS)

    def test_epc(self):
        run = trap(Run().add(0x13), "trap_machine_ecall", 11, dut_epc=0x80000100).finish()
        self.assertEqual(status(run, oracle.TRAP), oracle.FAIL)

    def test_spike_only_trap(self):
        self.assertEqual(status(trap(Run().add(0x13), "trap_machine_ecall", 11, dut=False).finish(), oracle.TRAP), oracle.FAIL)

    def test_alignment_needs_the_trapping_pc(self):
        run = Run().add(0x13)
        pc = run.pc
        run.spike += f"core   0: 0x{pc:016x} (0x00000073) ecall\ncore   0: exception trap_machine_ecall, epc 0x{pc:016x}\n"
        run.rvfi += rvfi_row(pc + 0x40, 0x00000073)
        run.commit += f"T {pc:016x} {11:016x} {0:016x} 0 0\n"
        run.pc += 4
        self.assertEqual(status(run.finish(), oracle.COMMIT_FLOW), oracle.FAIL)

    def test_alignment_keeps_a_retried_instruction(self):
        run = Run().add(0x13)
        pc = run.pc
        run.spike += f"core   0: 0x{pc:016x} (0x00000073) ecall\ncore   0: exception trap_machine_ecall, epc 0x{pc:016x}\n"
        run.commit += f"T {pc:016x} {11:016x} {0:016x} 0 0\n"
        run.add(0x00000013)  # Spike now commits at the same pc, the DUT logged one row.
        self.assertEqual(status(run.finish(), oracle.COMMIT_FLOW), oracle.PASS)


class Blockers(unittest.TestCase):
    def classes(self):
        return Run().finish().classes()

    def test_scoped_tval_ids(self):
        for name in ("DEV_074_EBREAK_TVAL", "DEV_074_IRQ_TVAL"):
            self.assertEqual(oracle.run_blockers(True, True, self.classes(), dict(CLEAN, deviation_ids=[name])), [])

    def test_only_listed_tval_ids_are_scoped(self):
        self.assertIn("DEVIATION_REVIEW", oracle.run_blockers(True, True, self.classes(), dict(CLEAN, deviation_ids=["DEV_099_MTVAL_WRITE"])))

    def test_vacuous_flow_is_not_a_pass(self):
        classes = dict(self.classes())
        classes[oracle.COMMIT_FLOW] = dict(status=oracle.VACUOUS)
        self.assertIn("COMMIT_FLOW_MISMATCH", oracle.run_blockers(True, True, classes, CLEAN))

    def test_parse_issue(self):
        self.assertIn("MONITOR_UNREADABLE", oracle.run_blockers(True, True, self.classes(), dict(CLEAN, deviation_parse_issues=["x"])))

    def test_diagnostic(self):
        self.assertIn("DIAGNOSTIC_IN_LOG", oracle.run_blockers(True, True, self.classes(), dict(CLEAN, deviation_lines=["Assertion failed"])))


class Unmet(unittest.TestCase):
    def test_fp_operand_box_is_met_by_the_sampler(self):
        self.assertEqual(oracle.unmet("b", {"b": [oracle.FP_OPERAND_BOX]}, {}, 1, {}), [])

    def test_absent_class_is_unmet(self):
        self.assertEqual(oracle.unmet("b", {"b": [oracle.FFLAGS]}, {}, 1, {}), [oracle.FFLAGS])

    def test_class_without_status_is_unmet(self):
        self.assertEqual(oracle.unmet("b", {"b": [oracle.FFLAGS]}, {oracle.FFLAGS: {}}, 1, {}), [oracle.FFLAGS])

    def test_vacuous_satisfies(self):
        self.assertEqual(oracle.unmet("b", {"b": [oracle.TRAP]}, {oracle.TRAP: dict(status=oracle.VACUOUS)}, 1, {}), [])


class Credit(unittest.TestCase):
    classes = {oracle.COMMIT_FLOW: dict(status=oracle.PASS)}

    def tables(self, baseline=None):
        return patch.object(wt, "oracle_tables", return_value=({"a": [oracle.COMMIT_FLOW], "out": [oracle.COMMIT_FLOW]}, baseline or {}))

    def test_out_of_scope_hit_earns_nothing(self):
        obs, val = set(), set()
        with self.tables():
            self.assertEqual(wt.credit_bins({"a"}, obs, val, {"a": 1, "out": 1}, True, self.classes), (["a"], ["a"], {}))
        self.assertEqual((obs, val), ({"a"}, {"a"}))

    def test_boot_baseline_reaches_credit_bins(self):
        with self.tables({"a": 3}):
            self.assertEqual(wt.credit_bins({"a"}, set(), set(), {"a": 3}, True, self.classes),
                             (["a"], [], {"a": ["OUTSIDE_COMPARE_WINDOW"]}))
        with self.tables({"a": 3}):
            self.assertEqual(wt.credit_bins({"a"}, set(), set(), {"a": 4}, True, self.classes)[1], ["a"])


class EvaluateRound(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.out = Path(self.temp.name)
        (self.out / "dut.log").write_text("[CVA6_COV][DEVIATION] summary (   scenario mode): 0 event(s)\n")

    def write(self, *skip):
        run = Run().finish()
        for name, text in (("trace_rvfi_hart_00.dasm", run.rvfi), ("spike.log", run.spike), ("cov_commit_hart_0.log", run.commit)):
            if name not in skip:
                (self.out / name).write_text(text)

    def test_no_traces_is_withheld(self):
        result = wt.evaluate_round(self.out, TOHOST, True, True)
        self.assertEqual((result["gate"], result["blockers"]), ("WITHHELD", ["NO_TRACE"]))

    def test_missing_commit_log_is_no_trace(self):
        self.write("cov_commit_hart_0.log")
        self.assertEqual(wt.evaluate_round(self.out, TOHOST, True, True)["blockers"], ["NO_TRACE"])

    def test_state_round_needs_the_target(self):
        self.write()
        self.assertEqual(wt.evaluate_round(self.out, TOHOST, True, True, wt.STATE, False)["blockers"], ["TARGET_NOT_HIT"])


def arm_args(out, resume=False):
    return types.SimpleNamespace(
        mode="campaign", out=out, resume=resume, post_r3=True, post_r6=True, post_r2=False, rounds=1, plateau=0,
        timeout=90, seconds=300, max_cycles=30000, llm_timeout=60, agent_retries=0, agent_fallback="stop",
        provider="scripted", model="scripted", ollama_url="", agent_effort="high", top_k=8, goal="AUTO",
        wt_evidence=str(wt.RELEASE / "wt_evidence.json"), state_target=wt.TARGET,
        wt_evidence_sha256=wt.sha(wt.RELEASE / "wt_evidence.json"), conventional=None)


@unittest.skipUnless(wt.SIM.is_file(), "DUT missing")
class Replay(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.temp = tempfile.TemporaryDirectory()
        cls.root = Path(cls.temp.name)
        cls.keys = wt.checkpoint(False)[0]
        cls.elf, cls.tohost = directed.generate(cls.root / "gen", UINT_MAX, 30, runner, generators, wt.save,
                                                stimulus.plan("0xffffffff")) if (cls.root / "gen").mkdir() is None else (None, None)
        cls.args = SimpleNamespace(max_cycles=30000, timeout=60)
        cls.count = 0

    @classmethod
    def tearDownClass(cls):
        cls.temp.cleanup()

    def out(self):
        type(self).count += 1
        out = self.root / f"r{self.count}"
        out.mkdir()
        return out

    def test_spike_failure_blocks(self):
        real = runner.run_bounded

        def fake(cmd, cwd, log, timeout):
            rc, state = real(cmd, cwd, log, timeout)
            return (1, state) if "spike" in cmd[0] else (rc, state)
        with patch.object(wt.runner, "run_bounded", fake):
            result = wt.replay(self.out(), self.elf, self.tohost, self.args, self.keys, "DIRECTED_WT_FP", UINT_MAX)[0]
        self.assertIn("SPIKE_NOT_COMPLETED", result["gate_blockers"])

    def test_spike_timeout_blocks(self):
        real = runner.run_bounded

        def fake(cmd, cwd, log, timeout):
            rc, state = real(cmd, cwd, log, timeout)
            return (rc, "TIMEOUT") if "spike" in cmd[0] else (rc, state)
        with patch.object(wt.runner, "run_bounded", fake):
            result = wt.replay(self.out(), self.elf, self.tohost, self.args, self.keys, "DIRECTED_WT_FP", UINT_MAX)[0]
        self.assertIn("SPIKE_NOT_COMPLETED", result["gate_blockers"])

    def test_dut_success_marker_is_required(self):
        real = runner.run_bounded

        def fake(cmd, cwd, log, timeout):
            rc, state = real(cmd, cwd, log, timeout)
            if "spike" not in cmd[0]:
                Path(log).write_text("no marker\n")
            return rc, state
        with patch.object(wt.runner, "run_bounded", fake):
            self.assertFalse(wt.replay(self.out(), self.elf, self.tohost, self.args, self.keys, "DIRECTED_WT_FP", UINT_MAX)[0]["dut_completed"])

    def test_native_keys_are_pinned(self):
        keys = dict(self.keys)
        keys.pop(UINT_MAX)
        with self.assertRaisesRegex(ValueError, "metadata differs"):
            wt.replay(self.out(), self.elf, self.tohost, self.args, keys, "DIRECTED_WT_FP", UINT_MAX)

    def test_simulator_pin(self):
        with patch.dict(wt.REPLAY_SHA, {wt.SIM: "0" * 64}):
            with self.assertRaisesRegex(ValueError, "hash mismatch"):
                wt.replay(self.out(), self.elf, self.tohost, self.args, self.keys, "DIRECTED_WT_FP", UINT_MAX)

    def test_inputs_changing_during_replay_abort(self):
        real = runner.run_bounded
        elf = self.root / "copy.elf"
        shutil.copyfile(self.elf, elf)

        def fake(cmd, cwd, log, timeout):
            done = real(cmd, cwd, log, timeout)
            if "spike" in cmd[0]:
                with elf.open("ab") as handle:
                    handle.write(b"\0")
            return done
        with patch.object(wt.runner, "run_bounded", fake), self.assertRaisesRegex(ValueError, "inputs changed"):
            wt.replay(self.out(), elf, self.tohost, self.args, self.keys, "DIRECTED_WT_FP", UINT_MAX)

    def test_state_replay_failure_withholds(self):
        out = self.out()
        (out / "generator/generated").mkdir(parents=True)
        (out / "generator/generated/testcase.json").write_text("{}")
        with patch.object(wt.state, "property_for", side_effect=ValueError("no proof")):
            result = wt.replay(out, self.elf, self.tohost, self.args, self.keys, wt.STATE, UINT_MAX)[0]
        self.assertIn("TARGET_NOT_HIT", result["gate_blockers"])


@unittest.skipUnless(wt.SIM.is_file(), "DUT missing")
class Live(unittest.TestCase):
    def test_withheld_gate_validates_nothing_in_a_live_round(self):
        with tempfile.TemporaryDirectory() as temp, patch.object(wt.oracle, "run_blockers", return_value=["X"]):
            out = Path(temp) / "arm"
            summary = wt.trial(arm_args(out), out, agent=stimulus.Scripted(stimulus.plan("0xffffffff")))
        row = summary["rounds"][0]
        self.assertEqual((row["gate"], row["validated_delta"]), ("WITHHELD", []))
        self.assertEqual(summary["final"], [1664, 1623])


@unittest.skipUnless(wt.SIM.is_file(), "DUT missing")
class DutFailure(unittest.TestCase):
    def test_dut_failure_keeps_its_diagnosis(self):
        with tempfile.TemporaryDirectory() as temp:
            out = Path(temp) / "arm"
            with patch.object(wt.runner, "run_bounded", side_effect=self.fail_dut(wt.runner.run_bounded)):
                summary = wt.trial(arm_args(out), out, agent=stimulus.Scripted(stimulus.plan("0xffffffff")))
        row = summary["rounds"][0]
        self.assertEqual(row["status"], "DUT_FAILED")
        self.assertEqual(row["gate"], "DUT_NOT_COMPLETED")
        self.assertEqual(row["dut_returncode"], 139)
        self.assertEqual(summary["performance"]["replay_attempts"], 1)
        self.assertEqual(summary["final"], summary["baseline"])

    def test_dut_failure_round_resumes(self):
        with tempfile.TemporaryDirectory() as temp:
            out = Path(temp) / "arm"
            with patch.object(wt.runner, "run_bounded", side_effect=self.fail_dut(wt.runner.run_bounded)):
                first = wt.trial(arm_args(out), out, agent=stimulus.Scripted(stimulus.plan("0xffffffff")))
            args = arm_args(out)
            args.resume = True
            again = wt.trial(args, out, agent=stimulus.Scripted(stimulus.plan("0xffffffff")))
        self.assertEqual(again["rounds"][0]["gate"], "DUT_NOT_COMPLETED")
        self.assertEqual(again["final"], first["final"])

    @staticmethod
    def fail_dut(real):
        def run(command, cwd, log, timeout):
            if str(command[0]).endswith("Variane_native_signature"):
                log.write_text("crashed\n")
                return 139, "EXITED"
            return real(command, cwd, log, timeout)
        return run


class MonitorPaths(unittest.TestCase):
    def test_moved_run_keeps_its_verdict(self):
        with tempfile.TemporaryDirectory() as temp:
            out = Path(temp) / "new"
            out.mkdir()
            elf = "/old/error-run/round1wt_1/program.elf"
            (out / "dut.log").write_text(f"*** SUCCESS *** {elf}\n[CVA6_COV][DEVIATION] summary (   scenario mode): 0 event(s)\n")
            (out / "replay_inputs.json").write_text(json.dumps(dict(dut=["sim", "--seed", "--max", "+debug", elf])))
            verdict = wt.evaluate_round(out, TOHOST, True, True)
        self.assertFalse([line for line in verdict["deviation"]["deviation_lines"] if "error-run" in line])


class Resume(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.temp = tempfile.TemporaryDirectory()
        cls.root = Path(cls.temp.name)
        cls.good, cls.bad = cls.root / "good", cls.root / "bad"
        wt.trial(arm_args(cls.good), cls.good, agent=stimulus.Scripted(stimulus.plan("0xffffffff")))
        wt.trial(arm_args(cls.bad), cls.bad, agent=stimulus.Scripted(stimulus.plan("0xfffffffe")))
        cls.count = 0

    @classmethod
    def tearDownClass(cls):
        cls.temp.cleanup()

    def forged(self, source, change):
        type(self).count += 1
        out = self.root / f"forged{self.count}"
        shutil.copytree(source, out)
        path = out / "round1wt_1/feedback.json"
        row = json.loads(path.read_text())
        change(row, out / "round1wt_1")
        path.write_text(json.dumps(row))
        return out

    def resume(self, out):
        return wt.trial(arm_args(out, True), out, agent=stimulus.Scripted(stimulus.plan("0xffffffff")))

    def test_withheld_round_resumes(self):
        self.assertEqual(self.resume(self.forged(self.bad, lambda row, out: None))["rounds"][0]["gate"], "WITHHELD")

    def rejected(self, change, pattern, source=None):
        with self.assertRaisesRegex(ValueError, pattern):
            self.resume(self.forged(source or self.good, change))

    def test_delta(self):
        self.rejected(lambda row, out: row.update(validated_delta=[]), "coverage delta mismatch")

    def test_cumulative(self):
        self.rejected(lambda row, out: row.update(cumulative=[1, 1]), "cumulative coverage mismatch")

    def test_classes(self):
        def change(row, out):
            row["oracle"]["TRAP"]["compared"] = 7
        self.rejected(change, "gate differs")

    def test_removing_the_replay_record_does_not_restore_trust(self):
        self.rejected(lambda row, out: row.pop("tohost"), "no replay record")

    def test_dut_flag(self):
        self.rejected(lambda row, out: row.update(dut_completed=False), "no replay record")

    def test_spike_flag(self):
        self.rejected(lambda row, out: row.update(spike_returncode=1), "gate differs")

    def test_native_bins_removed(self):
        self.rejected(lambda row, out: (out / "native_bins.json").unlink(), "native coverage evidence mismatch")

    def test_evidence_outside_the_round(self):
        def change(row, out):
            other = out.parent / "outside.txt"
            other.write_text("x")
            row["evidence_sha256"]["../outside.txt"] = hashlib.sha256(b"x").hexdigest()
        self.rejected(change, "evidence mismatch")


if __name__ == "__main__":
    unittest.main()
