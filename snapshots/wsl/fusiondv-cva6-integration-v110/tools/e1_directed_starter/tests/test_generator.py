import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from e1_directed.generator import generate, signed, MASK64


class GeneratorTests(unittest.TestCase):
    def test_signed_values(self):
        self.assertEqual(signed(0x80, 8), -128)
        self.assertEqual(signed(0x7f, 8), 127)
        self.assertEqual(signed(0xffff, 16), -1)
        self.assertEqual(signed(MASK64, 64), -1)

    def test_deterministic(self):
        a = generate(['csr', 'memory', 'illegal'], 15, 12345)
        b = generate(['csr', 'memory', 'illegal'], 15, 12345)
        self.assertEqual(a, b)
        self.assertEqual(len(a), 45)
        self.assertEqual(len(set(x.name for x in a)), 45)
        for case in a:
            self.assertIn('tohost: .dword 0', case.asm)
            self.assertIn('fail:', case.asm)
            self.assertIn('pass:', case.asm)

    def test_csr_ops(self):
        cases = generate(['csr'], 12, 1)
        for op in ('csrrw', 'csrrs', 'csrrc', 'csrrwi', 'csrrsi', 'csrrci'):
            self.assertTrue(any(x.params['op'] == op for x in cases))
            self.assertTrue(any(f'{op} t3, mscratch' in x.asm for x in cases))

    def test_atomic_math_and_widths(self):
        cases = generate(['atomic'], 40, 99)
        self.assertEqual(len(cases), 40)
        self.assertTrue(any(x.params['op'] == 'lrsc' for x in cases))
        self.assertTrue(any(x.params['bits'] == 32 for x in cases))
        self.assertTrue(any(x.params['bits'] == 64 for x in cases))
        for c in cases:
            p = c.params
            bits = p['bits']
            mask = (1 << bits) - 1
            a, b = int(p['before'], 16), int(p['operand'], 16)
            expected = int(p['expected'], 16)
            self.assertEqual(a & mask, a)
            self.assertEqual(b & mask, b)
            self.assertEqual(expected & mask, expected)
            if p['op'] == 'amoadd':
                self.assertEqual(expected, (a + b) & mask)
            if p['op'] == 'amoxor':
                self.assertEqual(expected, a ^ b)
            if p['op'] == 'amomin':
                self.assertEqual(expected, min(signed(a, bits), signed(b, bits)) & mask)
            if p['op'] == 'amomaxu':
                self.assertEqual(expected, max(a, b))
            self.assertIn('bne t3, t4, fail', c.asm)

    def test_branch_expected_semantics(self):
        cases = generate(['branch'], 60, 98)
        for c in cases:
            p = c.params
            a, b = p['lhs'], p['rhs']
            op = p['op']
            expect = {
                'beq': a == b, 'bne': a != b,
                'blt': a < b, 'bge': a >= b,
                'bltu': (a & MASK64) < (b & MASK64),
                'bgeu': (a & MASK64) >= (b & MASK64)
            }[op]
            self.assertEqual(p['expected_taken'], expect)

    def test_memory_alignment(self):
        for c in generate(['memory'], 64, 5):
            bits = c.params['bits']
            offset = c.params['offset']
            self.assertEqual(offset % (bits // 8), 0)
            self.assertLessEqual(offset + bits // 8, 128)
            self.assertIn('bne t2, t3, fail', c.asm)


if __name__ == '__main__':
    unittest.main()
