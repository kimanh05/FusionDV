import importlib.util
import pathlib
import unittest

WORKER_FILE = pathlib.Path(__file__).resolve().parents[1] / "fusiondv_iss_worker.py"
spec = importlib.util.spec_from_file_location("fusiondv_iss_worker", WORKER_FILE)
worker = importlib.util.module_from_spec(spec)
spec.loader.exec_module(worker)

DIV_TRACE = """core   0: 0x0000000080000000 (0x00100293) li      t0, 1
core   0: 3 0x0000000080000000 (0x00100293) x5  0x0000000000000001
core   0: 0x0000000080000004 (0x03f29293) slli    t0, t0, 63
core   0: 3 0x0000000080000004 (0x03f29293) x5  0x8000000000000000
core   0: 0x0000000080000008 (0xfff00313) li      t1, -1
core   0: 3 0x0000000080000008 (0xfff00313) x6  0xffffffffffffffff
core   0: 0x000000008000000c (0x0262c3b3) div     t2, t0, t1
core   0: 3 0x000000008000000c (0x0262c3b3) x7  0x8000000000000000
core   0: 0x0000000080000010 (0x00539663) bne     t2, t0, pc + 12
core   0: 3 0x0000000080000010 (0x00539663)
"""

LW_ADD_TRACE = """core   0: 0x0000000080000000 (0x00000013) li      t1, 7
core   0: 3 0x0000000080000000 (0x00000013) x6  0x0000000000000007
core   0: 0x0000000080000004 (0x00000013) lw      t0, 0(t3)
core   0: 3 0x0000000080000004 (0x00000013) x5  0x0000000012345678
core   0: 0x0000000080000008 (0x00000013) add     t2, t0, t1
core   0: 3 0x0000000080000008 (0x00000013) x7  0x000000001234567f
"""

LW_INDEP_TRACE = LW_ADD_TRACE.replace("add     t2, t0, t1", "add     t2, t1, t1").replace("0x000000001234567f", "0x000000000000000e")

ADD_BEQ_TRACE = """core   0: 0x0000000080000000 (0x00000013) add     t0, t1, t2
core   0: 3 0x0000000080000000 (0x00000013) x5  0x000000000000002a
core   0: 0x0000000080000004 (0x00000013) beq     t0, t3, pc + 12
core   0: 3 0x0000000080000004 (0x00000013)
core   0: 0x0000000080000010 (0x00000013) li      t6, 11
core   0: 3 0x0000000080000010 (0x00000013) x31 0x000000000000000b
"""


class WorkerTest(unittest.TestCase):
    def test_div_overflow(self):
        self.assertEqual(worker.semantics("div", worker.MIN, worker.MASK), worker.MIN)
        self.assertEqual(worker.semantics("rem", worker.MIN, worker.MASK), 0)

    def test_divide_by_zero(self):
        self.assertEqual(worker.semantics("div", 1234, 0), worker.MASK)
        self.assertEqual(worker.semantics("rem", -12345, 0), worker.unsigned(-12345))

    def test_integer_rounding_not_float(self):
        self.assertEqual(worker.semantics("div", -7, 3), worker.unsigned(-2))
        self.assertEqual(worker.semantics("rem", -7, 3), worker.unsigned(-1))
        self.assertEqual(worker.semantics("div", 7, -3), worker.unsigned(-2))

    def test_signed_compare(self):
        self.assertEqual(worker.semantics("slt", worker.MIN, worker.MIN - 1), 1)
        self.assertEqual(worker.semantics("sltu", worker.MASK, 0), 0)

    def test_div_trace_real_format(self):
        result = worker.check_trace("DIV_OVERFLOW", DIV_TRACE)
        self.assertEqual(result["status"], "HIT")
        self.assertEqual(result["rd"], "0x8000000000000000")

    def test_div_trace_negative_control(self):
        t = DIV_TRACE.replace("0xffffffffffffffff", "0x0000000000000003").replace("0x8000000000000000\ncore   0: 0x0000000080000010", "0xd555555555555556\ncore   0: 0x0000000080000010")
        r = worker.check_trace("DIV_OVERFLOW", t)
        self.assertEqual(r["status"], "MISS")

    def test_lw_add_trace(self):
        self.assertEqual(worker.check_trace("LW_ADD_RAW", LW_ADD_TRACE)["status"], "HIT")
        self.assertEqual(worker.check_trace("LW_ADD_RAW", LW_INDEP_TRACE)["status"], "MISS")

    def test_branch_trace(self):
        self.assertEqual(worker.check_trace("ADD_BEQ_TAKEN_RAW", ADD_BEQ_TRACE)["status"], "HIT")

    def test_generation(self):
        for kind in worker.KINDS:
            for mode in ("targeted", "explore"):
                source = worker.generate_assembly(kind, mode, 42)
                self.assertIn("tohost", source)
                self.assertIn("_start:", source)
                self.assertIn(".option norvc", source)
        self.assertIn("lw t0, 0(t3)\n    add t2, t0, t1", worker.generate_assembly("LW_ADD_RAW", "targeted", 1))


if __name__ == "__main__":
    unittest.main()
