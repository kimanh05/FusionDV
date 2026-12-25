"""Independent IEEE 754-2008 reference for the RISC-V F/D operations triaged here (exact rational arithmetic).

RISC-V conventions: canonical NaN result (0x7fc00000 / 0x7ff8000000000000), NaN-boxing (a single operand whose upper
32 bits are not all ones is the canonical NaN), tininess detected after rounding, flags {NV, DZ, OF, UF, NX} =
bits {4, 3, 2, 1, 0}. Written for this triage only; it does not use Spike, the DUT or cva6_fp_ref.py.
"""
from fractions import Fraction
from math import isqrt

NV, DZ, OF, UF, NX = 16, 8, 4, 2, 1
RM = {0: "rne", 1: "rtz", 2: "rdn", 3: "rup", 4: "rmm"}
FMT = {32: dict(e=8, m=23), 64: dict(e=11, m=52)}
CANON = {32: 0x7FC00000, 64: 0x7FF8000000000000}


def unbox32(raw64):
    return raw64 & 0xFFFFFFFF if (raw64 >> 32) == 0xFFFFFFFF else CANON[32]


def classify(bits, w):
    e, m = FMT[w]["e"], FMT[w]["m"]
    sign = bits >> (w - 1) & 1
    exp = bits >> m & ((1 << e) - 1)
    frac = bits & ((1 << m) - 1)
    if exp == (1 << e) - 1:
        if frac == 0:
            return sign, "inf", None
        return sign, "snan" if not frac >> (m - 1) & 1 else "qnan", None
    if exp == 0:
        if frac == 0:
            return sign, "zero", Fraction(0)
        return sign, "sub", Fraction(frac, 1 << (m + (1 << (e - 1)) - 2))
    bias = (1 << (e - 1)) - 1
    value = Fraction((1 << m) | frac) * Fraction(2) ** (exp - bias - m)
    return sign, "norm", value


def pack(sign, w, exp_field, frac):
    m = FMT[w]["m"]
    return sign << (w - 1) | exp_field << m | frac


def inf(sign, w):
    return pack(sign, w, (1 << FMT[w]["e"]) - 1, 0)


def maxf(sign, w):
    e, m = FMT[w]["e"], FMT[w]["m"]
    return pack(sign, w, (1 << e) - 2, (1 << m) - 1)


def floor_log2(x):
    """floor(log2(x)) for a positive Fraction."""
    e = x.numerator.bit_length() - x.denominator.bit_length()
    if Fraction(2) ** e > x:
        e -= 1
    return e


def round_up(rm, sign, lsb, above_half, exact_half, inexact):
    if rm == 0:
        return above_half or (exact_half and lsb)
    if rm == 1:
        return False
    if rm == 2:
        return inexact and sign == 1
    if rm == 3:
        return inexact and sign == 0
    if rm == 4:
        return above_half or exact_half
    raise ValueError(f"bad rounding mode {rm}")


def _round_at(i0, sticky, shift, rm, sign):
    """Drop `shift` (>= 1) low bits of i0 (+ sticky epsilon below them). Returns (integer, inexact)."""
    keep = i0 >> shift
    rest = i0 & ((1 << shift) - 1)
    half = 1 << (shift - 1)
    above = rest > half or (rest == half and sticky)
    tie = rest == half and not sticky
    inexact = rest != 0 or sticky
    return keep + round_up(rm, sign, keep & 1, above, tie, inexact), inexact


def round_scaled(sign, i0, exp2, sticky, w, rm):
    """Round v = (i0 + eps) * 2**exp2 (0 <= eps < 1, eps > 0 iff sticky) to format w. Returns (bits, flags)."""
    e_bits, m = FMT[w]["e"], FMT[w]["m"]
    bias = (1 << (e_bits - 1)) - 1
    emin, emax = 1 - bias, bias
    e = i0.bit_length() - 1 + exp2
    flags = 0
    # Tininess after rounding: round to p bits with an unbounded exponent and compare with 2**emin.
    shift_u = (e - m) - exp2
    if shift_u < 1:
        raise ValueError("not enough precision bits")
    iu, _ = _round_at(i0, sticky, shift_u, rm, sign)
    tiny = iu * Fraction(2) ** (e - m) < Fraction(2) ** emin
    e_eff = max(e, emin)
    shift = (e_eff - m) - exp2
    i, inexact = _round_at(i0, sticky, shift, rm, sign)
    q = e_eff - m  # value = i * 2**q
    if i >> (m + 1):  # carry out of the significand
        i >>= 1
        q += 1
    if inexact:
        flags |= NX
        if tiny:
            flags |= UF
    value_exp = i.bit_length() - 1 + q if i else None
    if value_exp is not None and value_exp > emax:
        flags |= OF | NX
        if rm in (0, 4) or (rm == 2 and sign) or (rm == 3 and not sign):
            return inf(sign, w), flags
        return maxf(sign, w), flags
    if i == 0:
        return pack(sign, w, 0, 0), flags
    if i >> m:  # normal
        return pack(sign, w, q + m + bias, i - (1 << m)), flags
    return pack(sign, w, 0, i), flags  # subnormal (q == emin - m)


def round_fraction(sign, x, w, rm):
    """Round an exact positive Fraction."""
    m = FMT[w]["m"]
    emin = 2 - (1 << (FMT[w]["e"] - 1))
    exp2 = min(floor_log2(x), emin) - m - 3
    scaled = x / Fraction(2) ** exp2
    i0 = scaled.numerator // scaled.denominator
    return round_scaled(sign, i0, exp2, scaled != i0, w, rm)


def operands(w, raws):
    return [unbox32(r) if w == 32 else r for r in raws]


def nan_result(w, flags, *classes):
    return CANON[w], flags | (NV if "snan" in classes else 0)


def fdiv(w, a_raw, b_raw, rm):
    a, b = operands(w, (a_raw, b_raw))
    sa, ca, va = classify(a, w)
    sb, cb, vb = classify(b, w)
    s = sa ^ sb
    if ca in ("snan", "qnan") or cb in ("snan", "qnan"):
        return nan_result(w, 0, ca, cb)
    if ca == "inf" and cb == "inf":
        return CANON[w], NV
    if ca == "zero" and cb == "zero":
        return CANON[w], NV
    if ca == "inf":
        return inf(s, w), 0
    if cb == "inf":
        return pack(s, w, 0, 0), 0
    if cb == "zero":
        return inf(s, w), DZ
    if ca == "zero":
        return pack(s, w, 0, 0), 0
    return round_fraction(s, va / vb, w, rm)


def fsqrt(w, a_raw, rm):
    (a,) = operands(w, (a_raw,))
    sa, ca, va = classify(a, w)
    if ca in ("snan", "qnan"):
        return nan_result(w, 0, ca)
    if ca == "zero":
        return a, 0
    if sa:
        return CANON[w], NV
    if ca == "inf":
        return a, 0
    m = FMT[w]["m"]
    emin = 2 - (1 << (FMT[w]["e"] - 1))
    exp2 = min(floor_log2(va) // 2, emin) - m - 4
    y = va / Fraction(2) ** (2 * exp2)
    i0 = isqrt(y.numerator // y.denominator)
    sticky = not (y.denominator == 1 and i0 * i0 == y.numerator)
    return round_scaled(0, i0, exp2, sticky, w, rm)


def fcvt_fp(w_to, w_from, a_raw, rm):
    """fcvt.d.s (w_to=64, w_from=32) and fcvt.s.d (32, 64)."""
    (a,) = operands(w_from, (a_raw,))
    sa, ca, va = classify(a, w_from)
    if ca in ("snan", "qnan"):
        return nan_result(w_to, 0, ca)
    if ca == "inf":
        return inf(sa, w_to), 0
    if ca == "zero":
        return pack(sa, w_to, 0, 0), 0
    return round_fraction(sa, va, w_to, rm)


def box(w, bits):
    return (0xFFFFFFFF00000000 | bits) if w == 32 else bits


def self_test():
    # 1/3 single RNE = 0x3eaaaaab, RTZ = 0x3eaaaaaa, NX
    one, three = 0xFFFFFFFF3F800000, 0xFFFFFFFF40400000
    assert fdiv(32, one, three, 0) == (0x3EAAAAAB, NX)
    assert fdiv(32, one, three, 1) == (0x3EAAAAAA, NX)
    assert fdiv(32, one, three, 3) == (0x3EAAAAAB, NX) and fdiv(32, one, three, 2) == (0x3EAAAAAA, NX)
    assert fdiv(32, 0xFFFFFFFF00000000, 0xFFFFFFFF00000000, 0) == (0x7FC00000, NV)  # 0/0: NV only
    assert fdiv(32, one, 0xFFFFFFFF00000000, 0) == (0x7F800000, DZ)
    big, tiny = 0xFFFFFFFF7F7FFFFF, 0xFFFFFFFF00800000  # MAX / MIN_NORMAL overflows
    assert fdiv(32, big, tiny, 1) == (0x7F7FFFFF, OF | NX)
    assert fdiv(32, big, tiny, 0) == (0x7F800000, OF | NX)
    assert fdiv(32, big | 0x80000000, tiny, 2) == (0xFF800000, OF | NX)
    assert fsqrt(32, 0xFFFFFFFF40800000, 0) == (0x40000000, 0)  # sqrt(4) = 2 exact
    assert fsqrt(64, 0x4000000000000000, 0) == (0x3FF6A09E667F3BCD, NX)  # sqrt(2) RNE
    assert fsqrt(32, 0x40800000, 0) == (0x7FC00000, 0)  # not NaN-boxed -> canonical NaN (qNaN input, no NV)
    assert fcvt_fp(64, 32, 0xFFFFFFFF7F800000, 0) == (0x7FF0000000000000, 0)  # fcvt.d.s(+inf): exact, no flags
    assert fcvt_fp(32, 64, 0x3FF0000000000001, 0) == (0x3F800000, NX)
    # smallest subnormal / 2 -> tiny, inexact: RNE ties to even 0 with UF|NX
    assert fdiv(32, 0xFFFFFFFF00000001, 0xFFFFFFFF40000000, 0) == (0x00000000, UF | NX)
    return True


if __name__ == "__main__":
    print("self test", self_test())
