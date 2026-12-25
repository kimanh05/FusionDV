"""Exact RISC-V FP conversion reference in integer arithmetic, independent of Spike and softfloat."""
from fractions import Fraction

FORMATS = {"S": (8, 23), "D": (11, 52)}
RM = {"RNE": 0, "RTZ": 1, "RDN": 2, "RUP": 3, "RMM": 4}
RM_NAME = {value: key for key, value in RM.items()}
NV, NX = 0x10, 0x01
INT_RANGE = {"W": (-(1 << 31), (1 << 31) - 1, 32), "WU": (0, (1 << 32) - 1, 32),
             "L": (-(1 << 63), (1 << 63) - 1, 64), "LU": (0, (1 << 64) - 1, 64)}


def round_up(rm, negative, odd, half_cmp, inexact):
    """Decide the magnitude increment. half_cmp compares the remainder with one half."""
    if rm == "RNE":
        return half_cmp > 0 or (half_cmp == 0 and odd)
    if rm == "RTZ":
        return False
    if rm == "RDN":
        return negative and inexact
    if rm == "RUP":
        return not negative and inexact
    if rm == "RMM":
        return half_cmp >= 0
    raise ValueError(f"Unknown rounding mode {rm}")


def int_to_float(value, fmt, rm):
    """Return (bits, fflags) of a signed or unsigned integer converted to S or D."""
    exp_bits, frac_bits = FORMATS[fmt]
    if value == 0:
        return 0, 0
    negative = value < 0
    magnitude = abs(value)
    exponent = magnitude.bit_length() - 1
    shift = exponent - frac_bits
    if shift <= 0:
        kept, remainder, half_cmp = magnitude << -shift, 0, -1
    else:
        kept = magnitude >> shift
        remainder = magnitude & ((1 << shift) - 1)
        half = 1 << (shift - 1)
        half_cmp = (remainder > half) - (remainder < half)
    inexact = remainder != 0
    if round_up(rm, negative, bool(kept & 1), half_cmp, inexact):
        kept += 1
        if kept == 1 << (frac_bits + 1):
            kept >>= 1
            exponent += 1
    biased = exponent + (1 << (exp_bits - 1)) - 1
    bits = (int(negative) << (exp_bits + frac_bits)) | (biased << frac_bits) | (kept & ((1 << frac_bits) - 1))
    return bits, NX if inexact else 0


def decode(bits, fmt):
    """Return ('nan'|'inf'|'num', sign, Fraction)."""
    exp_bits, frac_bits = FORMATS[fmt]
    sign = (bits >> (exp_bits + frac_bits)) & 1
    exponent = (bits >> frac_bits) & ((1 << exp_bits) - 1)
    fraction = bits & ((1 << frac_bits) - 1)
    if exponent == (1 << exp_bits) - 1:
        return ("nan" if fraction else "inf"), sign, None
    bias = (1 << (exp_bits - 1)) - 1
    if exponent:
        value = Fraction(fraction | (1 << frac_bits)) * Fraction(2) ** (exponent - bias - frac_bits)
    else:
        value = Fraction(fraction) * Fraction(2) ** (1 - bias - frac_bits)
    return "num", sign, -value if sign else value


def unbox(raw):
    """Read a 64-bit FP register as a 32-bit operand: anything not NaN-boxed is the canonical NaN."""
    return raw & 0xffffffff if raw >> 32 == 0xffffffff else 0x7fc00000


def float_to_int(bits, fmt, target, rm):
    """Return (rd 64-bit value, fflags) of FCVT.<target>.<fmt>. W results sign-extend per RV64."""
    low, high, width = INT_RANGE[target]
    kind, sign, value = decode(bits, fmt)
    if kind == "nan" or (kind == "inf" and not sign):
        result, flags = high, NV
    elif kind == "inf":
        result, flags = low, NV
    else:
        whole = value.__floor__()
        rest = value - whole
        negative = value < 0
        magnitude = abs(value)
        base = magnitude.__floor__()
        remainder = magnitude - base
        half_cmp = (remainder > Fraction(1, 2)) - (remainder < Fraction(1, 2))
        inexact = rest != 0
        rounded = base + (1 if round_up(rm, negative, bool(base & 1), half_cmp, inexact) else 0)
        signed = -rounded if negative else rounded
        if signed < low or signed > high:
            result, flags = (high if not negative else low), NV
        else:
            result, flags = signed, NX if inexact else 0
    encoded = result & ((1 << 64) - 1)
    if width == 32:
        encoded = (result & 0xffffffff)
        if encoded >> 31:
            encoded |= 0xffffffff00000000
    return encoded, flags
