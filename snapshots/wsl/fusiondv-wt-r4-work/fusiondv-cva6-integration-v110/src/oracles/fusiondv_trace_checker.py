#!/usr/bin/env python3
"""Read a real Spike --log-commits trace and check RV64 DIV/REM goals.

This analyzes observed ISS retirement events only. It does NOT measure RTL
functional coverage or compare a DUT against Spike. No synthetic probabilities.
"""
from __future__ import annotations

import argparse
from collections import Counter
import hashlib
import json
from pathlib import Path
import re

MASK = (1 << 64) - 1
INT_MIN = 1 << 63
NEG_ONE = MASK
INSTRUCTION = re.compile(r"^core\s+0:\s+0x([0-9a-fA-F]+)\s+\(0x([0-9a-fA-F]+)\)\s+(.*)$")
COMMIT = re.compile(r"^core\s+0:\s+\d+\s+0x([0-9a-fA-F]+)\s+\(0x([0-9a-fA-F]+)\)(.*)$")
REG_WRITE = re.compile(r"\bx(\d+)\s+(0x[0-9a-fA-F]+)\b")
OP = {4: 'div', 5: 'divu', 6: 'rem', 7: 'remu'}
GOALS = {
    'DIV_OVERFLOW': 'signed DIV with INT_MIN / -1',
    'DIV_BY_ZERO_NONZERO': 'signed DIV with nonzero dividend and zero divisor',
    'REM_OVERFLOW': 'signed REM with INT_MIN % -1',
    'REM_BY_ZERO_NEGATIVE': 'signed REM with negative dividend and zero divisor',
}


def sx64(x: int) -> int:
    return x - (1 << 64) if x & INT_MIN else x


def arithmetic_result(op: str, aval: int, bval: int) -> int:
    a, b = sx64(aval), sx64(bval)
    if op == 'div':
        if b == 0:
            return MASK
        if a == -INT_MIN and b == -1:
            return INT_MIN
        q = abs(a) // abs(b)
        return (-q if (a < 0) != (b < 0) else q) & MASK
    if op == 'rem':
        if b == 0:
            return aval
        if a == -INT_MIN and b == -1:
            return 0
        q = abs(a) // abs(b)
        q = -q if (a < 0) != (b < 0) else q
        return (a - q * b) & MASK
    if op == 'divu':
        return MASK if bval == 0 else aval // bval
    if op == 'remu':
        return aval if bval == 0 else aval % bval
    raise ValueError('unsupported opcode')


def decode_rv64_div_rem(word: int):
    if (word & 0x7f) != 0x33 or ((word >> 25) & 0x7f) != 1:
        return None
    funct3 = (word >> 12) & 7
    if funct3 not in OP:
        return None
    return {
        'op': OP[funct3],
        'rd': (word >> 7) & 31,
        'rs1': (word >> 15) & 31,
        'rs2': (word >> 20) & 31,
    }


def goal_matches(op: str, a: int, b: int) -> list[str]:
    matched = []
    if op == 'div':
        if a == INT_MIN and b == NEG_ONE:
            matched.append('DIV_OVERFLOW')
        if a != 0 and b == 0:
            matched.append('DIV_BY_ZERO_NONZERO')
    if op == 'rem':
        if a == INT_MIN and b == NEG_ONE:
            matched.append('REM_OVERFLOW')
        if sx64(a) < 0 and b == 0:
            matched.append('REM_BY_ZERO_NEGATIVE')
    return matched


def analyze(path: Path, max_examples: int = 8) -> dict:
    if not path.is_file() or path.stat().st_size == 0:
        raise FileNotFoundError(f'Missing or empty Spike trace: {path}')

    regs: dict[int, int] = {0: 0}
    instructions = 0
    divrem_committed = Counter()
    oracle_checked = 0
    oracle_failures = 0
    unknown_operands = 0
    goal_counts = Counter()
    verified_goal_counts = Counter()
    goal_examples = {key: [] for key in GOALS}
    anomalies = []
    pending = None

    with path.open('r', encoding='utf-8', errors='replace') as f:
        for line in f:
            mi = INSTRUCTION.match(line)
            if mi:
                instructions += 1
                word = int(mi.group(2), 16)
                decoded = decode_rv64_div_rem(word)
                pending = None
                if decoded:
                    rs1, rs2 = decoded['rs1'], decoded['rs2']
                    pending = {
                        **decoded,
                        'pc': int(mi.group(1), 16),
                        'word': word,
                        'a': regs.get(rs1),
                        'b': regs.get(rs2),
                    }
                continue

            mc = COMMIT.match(line)
            if not mc:
                continue
            pc = int(mc.group(1), 16)
            wr = REG_WRITE.search(mc.group(3))
            written_reg = int(wr.group(1)) if wr else None
            value = int(wr.group(2), 16) & MASK if wr else None

            if pending and pc == pending['pc']:
                op, a, b, rd = (pending[k] for k in ('op', 'a', 'b', 'rd'))
                divrem_committed[op] += 1
                if a is None or b is None:
                    unknown_operands += 1
                else:
                    expected = arithmetic_result(op, a, b)
                    matches = goal_matches(op, a, b)
                    # x0 is architecturally hardwired to zero. Its result is
                    # intentionally unobservable, so no result check is claimed.
                    can_verify = rd != 0 and written_reg == rd and value is not None
                    passes = can_verify and value == expected
                    if can_verify:
                        oracle_checked += 1
                        if not passes:
                            oracle_failures += 1
                            if len(anomalies) < max_examples:
                                anomalies.append({
                                    'pc': f'0x{pc:016x}', 'op': op,
                                    'expected': f'0x{expected:016x}',
                                    'observed': f'0x{value:016x}',
                                })
                    for key in matches:
                        goal_counts[key] += 1
                        if passes:
                            verified_goal_counts[key] += 1
                        if len(goal_examples[key]) < max_examples:
                            goal_examples[key].append({
                                'pc': f'0x{pc:016x}', 'op': op,
                                'rs1': f'x{pending["rs1"]}',
                                'rs1_value': f'0x{a:016x}',
                                'rs2': f'x{pending["rs2"]}',
                                'rs2_value': f'0x{b:016x}',
                                'rd': f'x{rd}',
                                'observed_rd': f'0x{value:016x}' if value is not None and written_reg == rd else None,
                                'expected_rd': f'0x{expected:016x}',
                                'oracle_check': 'PASS' if passes else 'FAIL' if can_verify else 'NOT_OBSERVABLE',
                            })
                pending = None

            if written_reg is not None and written_reg != 0:
                regs[written_reg] = value

    goals_result = {}
    for key, definition in GOALS.items():
        hits = goal_counts[key]
        verified = verified_goal_counts[key]
        goals_result[key] = {
            'definition': definition,
            'iss_goal_condition': 'HIT' if hits > 0 else 'MISS',
            'matching_retired_instructions': hits,
            'oracle_pass_count': verified,
            'examples': goal_examples[key],
        }

    # Explicitly distinguish the verification performed here from actual
    # DUT coverage/scoreboarding, and distinguish all DIV/REM from target bins.
    return {
        'status': 'TRACE_ANALYZED',
        'execution_mode': 'SPIKE_ISS',
        'trace_file': str(path),
        'trace_sha256': hashlib.sha256(path.read_bytes()).hexdigest(),
        'instruction_log_lines': instructions,
        'retired_div_rem_counts': dict(divrem_committed),
        'oracle_checked_instructions': oracle_checked,
        'oracle_failure_count': oracle_failures,
        'unknown_operand_events': unknown_operands,
        'goals': goals_result,
        'oracle_failures_examples': anomalies,
        'dut_coverage_measured': False,
        'note': 'These are user-defined ISS trace conditions, not RTL functional-coverage bins or DUT correctness.',
    }


def main():
    p = argparse.ArgumentParser(description='FusionDV Spike RV64 DIV/REM trace analyzer')
    p.add_argument('--trace', type=Path, required=True)
    p.add_argument('--output', type=Path)
    p.add_argument('--summary', action='store_true', help='Print compact summary instead of full JSON')
    args = p.parse_args()
    try:
        result = analyze(args.trace.expanduser())
        output = json.dumps(result, indent=2, ensure_ascii=False)
        if args.output:
            args.output.expanduser().parent.mkdir(parents=True, exist_ok=True)
            args.output.expanduser().write_text(output + '\n', encoding='utf-8')
        if args.summary:
            print('=== FUSIONDV REAL SPIKE TRACE CHECK ===')
            print('Instruction log entries:', result['instruction_log_lines'])
            print('Retired DIV/REM:', result['retired_div_rem_counts'])
            print('Independent ISA results checked:', result['oracle_checked_instructions'])
            print('ISA result mismatches:', result['oracle_failure_count'])
            print('Unknown operand events:', result['unknown_operand_events'])
            for name, entry in result['goals'].items():
                print(f"{name}: {entry['iss_goal_condition']} | events={entry['matching_retired_instructions']} | oracle_pass={entry['oracle_pass_count']}")
            if args.output:
                print('Saved JSON:', args.output)
            print('NOTE: This is ISS-level trace checking; NO DUT coverage measured.')
        else:
            print(output)
        return 0
    except Exception as exc:
        print(json.dumps({'status': 'ERROR', 'error': f'{type(exc).__name__}: {exc}'}))
        return 1


if __name__ == '__main__':
    raise SystemExit(main())
