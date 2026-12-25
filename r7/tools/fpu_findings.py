#!/usr/bin/env python3
"""Collect FDIV and FSQRT disagreements between DUT and Spike, arbitrated by exact arithmetic.

Only runs with isolated FP tests are classified, because a mismatch early in a long random
test contaminates later operands. Every row keeps the raw operands so it can be replayed.
"""
import collections
import gzip
import json
import math
import sys
from fractions import Fraction as Fr
from pathlib import Path

R = Path.home() / "fusiondv-r7-wip"
sys.path[:0] = [str(R / "fusiondv-cva6-integration-v110/tools"), str(R / "r7/tools")]
import audit_verdict
import cva6_fp_ref as ref
import cva6_oracle as oracle

OPS = ("I_FSQRT_S", "I_FSQRT_D", "I_FDIV_S", "I_FDIV_D")
MASK = {"S": (1 << 32) - 1, "D": (1 << 64) - 1}


def round_fraction(value, fmt, rm):
    """Round a nonzero rational to the format. Returns (bits, inexact)."""
    exp_bits, frac_bits = ref.FORMATS[fmt]
    bias = (1 << (exp_bits - 1)) - 1
    negative, magnitude = value < 0, abs(value)
    exponent = magnitude.numerator.bit_length() - magnitude.denominator.bit_length()
    if Fr(2) ** exponent > magnitude:
        exponent -= 1
    if Fr(2) ** (exponent + 1) <= magnitude:
        exponent += 1
    exponent = max(exponent, 1 - bias)
    scaled = magnitude * Fr(2) ** (frac_bits - exponent)
    base = scaled.__floor__()
    rest = scaled - base
    half = (rest > Fr(1, 2)) - (rest < Fr(1, 2))
    if ref.round_up(rm, negative, bool(base & 1), half, rest != 0):
        base += 1
    if base >= 1 << (frac_bits + 1):
        base >>= 1
        exponent += 1
    bits = base if base >> frac_bits == 0 else ((exponent + bias) << frac_bits) | (base & ((1 << frac_bits) - 1))
    return (int(negative) << (exp_bits + frac_bits)) | bits, rest != 0


def exact_sqrt(bits, fmt, rm):
    kind, _, value = ref.decode(bits, fmt)
    if kind != "num" or value <= 0:
        return None
    frac_bits = ref.FORMATS[fmt][1]
    magnitude = value.numerator.bit_length() - value.denominator.bit_length()
    shift = 2 * (frac_bits + 64 + max(0, -magnitude // 2 + 1))  # Keep precision for subnormal inputs.
    scaled = value * (1 << shift)
    number, inexact = scaled.numerator // scaled.denominator, scaled.denominator != 1
    root = math.isqrt(number)
    exact = root * root == number and not inexact
    approx = Fr(root, 1 << (shift // 2)) + (0 if exact else Fr(1, 1 << (shift // 2 + 2)))
    return round_fraction(approx, fmt, rm)[0]


def exact_div(a, b, fmt, rm):
    kind_a, _, x = ref.decode(a, fmt)
    kind_b, _, y = ref.decode(b, fmt)
    if kind_a != "num" or kind_b != "num" or y == 0 or x == 0:
        return None
    return round_fraction(x / y, fmt, rm)[0]


def self_check():
    """The arbiter must reproduce known square roots and quotients before it can judge anything."""
    assert exact_sqrt(0x40000000, "S", "RNE") == 0x3fb504f3  # sqrt(2) in S
    assert exact_sqrt(0x4000000000000000, "D", "RNE") == 0x3ff6a09e667f3bcd
    assert exact_sqrt(0x4000000000000000, "D", "RDN") == 0x3ff6a09e667f3bcc
    assert exact_sqrt(0x00000001, "S", "RNE") == 0x1a3504f3  # smallest subnormal
    assert exact_sqrt(0x00000001, "S", "RUP") == 0x1a3504f4
    assert exact_sqrt(0x40800000, "S", "RNE") == 0x40000000  # exact: sqrt(4) = 2
    assert exact_div(0x3f800000, 0x40400000, "S", "RNE") == 0x3eaaaaab  # 1/3
    assert exact_div(0x3f800000, 0x40400000, "S", "RTZ") == 0x3eaaaaaa


def main():
    self_check()
    manifest = {e["sha"][:16]: e for e in json.loads((R / "r7/corpus/manifest.json").read_text())["elfs"]}
    rows = []
    for run in audit_verdict.load_runs(R / "r7/audit"):
        if not run.get("classes") or not any(i.startswith("FP:") for i in run["ids"]):
            continue
        directory = R / "r7/audit" / run["sha"][:16]
        tohost = int(manifest[run["sha"][:16]]["tohost"], 16)
        commit = gzip.open(directory / "cov_commit_hart_0.log.gz", "rt", errors="replace").read()
        spike = gzip.open(directory / "spike.log.gz", "rt", errors="replace").read()
        stream = [r for r in oracle.committed_stream(oracle.parse_commit_log(commit)) if r["kind"] == "R"]
        reference = oracle.parse_trace(spike, tohost)
        flags = 0
        for dut, spike_row in zip(stream, reference["rows"]):
            after = spike_row["csrs"].get(1, flags)
            if dut["mn"] in OPS:
                fmt, mask = dut["mn"][-1], MASK[dut["mn"][-1]]
                want = spike_row["writes"].get(f"f{dut['rd']}")
                boxed = fmt == "D" or (dut["opa"] >> 32 == 0xffffffff and
                                       (dut["mn"].startswith("I_FSQRT") or dut["opb"] >> 32 == 0xffffffff))
                result_differs = want is not None and want != dut["result"]
                flags_differ = (flags | dut["fflags"]) != after
                if result_differs or flags_differ:
                    rm = ref.RM_NAME.get(dut["rm"])
                    truth = None
                    if boxed and rm:
                        a, b = dut["opa"] & mask, dut["opb"] & mask
                        truth = exact_sqrt(a, fmt, rm) if dut["mn"].startswith("I_FSQRT") else exact_div(a, b, fmt, rm)
                    arbiter = ("DUT_WRONG" if truth is not None and truth != dut["result"] & mask else
                               "SPIKE_WRONG" if truth is not None and want is not None and truth != want & mask else None)
                    rows.append(dict(run=run["ids"][0], op=dut["mn"], rm=rm, opa=hex(dut["opa"]), opb=hex(dut["opb"]),
                                     dut_result=hex(dut["result"]), dut_flags=dut["fflags"],
                                     spike_result=hex(want) if want is not None else None, spike_flags=after & ~flags,
                                     boxed=boxed, exact_result=hex(truth) if truth is not None else None, arbiter=arbiter,
                                     kind="unboxed_operand" if not boxed else "result" if result_differs else "flags"))
            flags = after
    summary = collections.Counter((r["op"], r["kind"], r["arbiter"]) for r in rows)
    out = dict(summary=[dict(op=k[0], kind=k[1], arbiter=k[2], count=v) for k, v in sorted(summary.items(), key=str)], rows=rows)
    (R / "r7/audit_result/fpu_findings.json").write_text(json.dumps(out, indent=0))
    for key, count in sorted(summary.items(), key=str):
        print(count, key)


if __name__ == "__main__":
    main()
