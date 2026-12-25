import tempfile
import unittest
from pathlib import Path
from fusiondv_trace_checker import analyze, arithmetic_result, decode_rv64_div_rem, MASK, INT_MIN


def enc(funct3, rd, rs1, rs2):
    return (1 << 25) | (rs2 << 20) | (rs1 << 15) | (funct3 << 12) | (rd << 7) | 0x33


def line(pc, word, name='div'):
    return f'core   0: 0x{pc:016x} (0x{word:08x}) {name} a2, t0, t1\n'


def commit(pc, word, rd, value):
    return f'core   0: 3 0x{pc:016x} (0x{word:08x}) x{rd}  0x{value:016x}\n'


def raw_reg(pc, rd, value):
    return line(pc, 0x13, 'addi') + commit(pc, 0x13, rd, value)


class TraceTests(unittest.TestCase):
    def run_analysis(self, content):
        with tempfile.TemporaryDirectory() as d:
            p = Path(d)/'trace.log'
            p.write_text(content)
            return analyze(p)

    def test_div_by_zero_matching(self):
        w = enc(4, 12, 5, 6)
        r = self.run_analysis(raw_reg(0x100,5,7) + raw_reg(0x104,6,0) + line(0x108,w) + commit(0x108,w,12,MASK))
        self.assertEqual(r['goals']['DIV_BY_ZERO_NONZERO']['iss_goal_condition'], 'HIT')
        self.assertEqual(r['goals']['DIV_BY_ZERO_NONZERO']['oracle_pass_count'], 1)
        self.assertEqual(r['oracle_failure_count'], 0)

    def test_div_by_zero_zero_dividend_not_match(self):
        w = enc(4, 12, 0, 0)
        r = self.run_analysis(line(0x108,w) + commit(0x108,w,12,MASK))
        self.assertEqual(r['goals']['DIV_BY_ZERO_NONZERO']['iss_goal_condition'], 'MISS')

    def test_div_overflow(self):
        w = enc(4, 7, 5, 6)
        r = self.run_analysis(raw_reg(0x100,5,INT_MIN) + raw_reg(0x104,6,MASK) + line(0x108,w) + commit(0x108,w,7,INT_MIN))
        self.assertEqual(r['goals']['DIV_OVERFLOW']['iss_goal_condition'], 'HIT')
        self.assertEqual(r['goals']['DIV_OVERFLOW']['oracle_pass_count'], 1)

    def test_bad_result_detected(self):
        w = enc(4, 7, 5, 6)
        r = self.run_analysis(raw_reg(0x100,5,INT_MIN) + raw_reg(0x104,6,MASK) + line(0x108,w) + commit(0x108,w,7,123))
        self.assertEqual(r['oracle_failure_count'], 1)
        self.assertEqual(r['goals']['DIV_OVERFLOW']['oracle_pass_count'], 0)

    def test_rd_zero_cannot_check_result(self):
        w = enc(4, 0, 5, 6)
        r = self.run_analysis(raw_reg(0x100,5,7) + raw_reg(0x104,6,0) + line(0x108,w) + f'core   0: 3 0x{0x108:016x} (0x{w:08x})\n')
        self.assertEqual(r['goals']['DIV_BY_ZERO_NONZERO']['iss_goal_condition'], 'HIT')
        self.assertEqual(r['goals']['DIV_BY_ZERO_NONZERO']['oracle_pass_count'], 0)

    def test_signed_div_truncates_to_zero(self):
        self.assertEqual(arithmetic_result('div', (-7) & MASK, 3), (-2) & MASK)
        self.assertEqual(arithmetic_result('rem', (-7) & MASK, 3), (-1) & MASK)

    def test_div_r_type_decoder(self):
        self.assertEqual(decode_rv64_div_rem(enc(4,7,5,6))['op'], 'div')
        self.assertIsNone(decode_rv64_div_rem(0x13))

if __name__ == '__main__':
    unittest.main()
