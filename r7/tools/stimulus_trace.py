#!/usr/bin/env python3
"""Check that each agent-authored stimulus reached the ELF and was executed by the DUT and Spike.

For every round whose plan carries a stimulus_plan:
  1. testcase.json holds the agent cases (operand, rounding, frm) for the same target;
  2. program.S loads each operand before the target instruction, in order;
  3. the ELF that DUT and Spike ran is the generated program.elf (sha in replay_inputs.json);
  4. Spike executed the instruction once per case, and the DUT RVFI trace retired the same PC and encoding,
     with the case operand written to a register since the previous case.
"""
import hashlib
import json
import re
import sys
from pathlib import Path

LI = re.compile(r"^\s*li\s+(\w+),\s*(-?0x[0-9a-fA-F]+|-?\d+)\s*$")
SPIKE = re.compile(r"^core\s+0:\s+0x([0-9a-f]+)\s+\(0x([0-9a-f]+)\)\s+(\S+)")
RVFI = re.compile(r"^\d+\s+0x([0-9a-f]+)\s+\(0x([0-9a-f]+)\)(.*)$")
WRITE = re.compile(r"\b([xf]\d+)\s+0x([0-9a-f]+)")


def width(instruction):
    source = instruction.split(".")[-1]
    return 32 if source in ("w", "wu", "s") else 64


def check_round(directory):
    plan = json.loads((directory / "plan.json").read_text())
    agent = plan.get("agent_plan") or {}
    stimulus = agent.get("stimulus_plan")
    if not stimulus:
        return None
    generated = directory / "generator/generated"
    case = json.loads((generated / "testcase.json").read_text())
    report = dict(round=directory.name, target=agent["target_id"], instruction=stimulus["instruction"],
                  cases=len(stimulus["cases"]))
    report["testcase_matches_plan"] = (
        case["source"] == "AGENT_STIMULUS" and case["target"] == agent["target_id"]
        and case["instructions"] == stimulus["instruction"] and len(case["cases"]) == len(stimulus["cases"])
        and all(int(a["operand"], 16) == int(b["operand"], 16) and a["rm"] == b["rm"] and a["frm"] == b["frm"]
                for a, b in zip(case["cases"], stimulus["cases"])))
    mask = (1 << width(stimulus["instruction"])) - 1
    operands = [int(c["operand"], 16) & mask for c in stimulus["cases"]]
    loaded, pending = [], None
    for line in (generated / "program.S").read_text().splitlines():
        match = LI.match(line)
        if match:
            pending = int(match.group(2), 0) & mask
        elif line.strip().startswith(stimulus["instruction"] + " "):
            loaded.append(pending)
    report["assembly_operands_in_order"] = loaded == operands
    replay = json.loads((directory / "replay_inputs.json").read_text())
    elf = generated / "program.elf"
    digest = hashlib.sha256(elf.read_bytes()).hexdigest()
    report["elf_sha256"] = digest
    report["replayed_elf_is_generated"] = replay["sha256"].get(str(elf.resolve())) == digest
    rows = [m for m in map(RVFI.match, (directory / "trace_rvfi_hart_00.dasm").read_text().splitlines()) if m]
    spike_log = directory / "spike.log"
    if spike_log.is_file():
        spike = [(int(m.group(1), 16), m.group(2)) for m in map(SPIKE.match, spike_log.read_text().splitlines())
                 if m and m.group(3) == stimulus["instruction"]]
        report["spike_executions"] = len(spike)
    else:  # The campaign skips Spike when the DUT run fails; match the instruction encoding instead.
        spike = None
        report["spike_executions"] = None
    executed, seen, previous = [], [], -1
    for index, row in enumerate(rows):
        key = (int(row.group(1), 16), row.group(2))
        if (key in spike) if spike is not None else is_target(int(row.group(2), 16), stimulus["instruction"]):
            values = {int(v, 16) & mask for _, v in WRITE.findall(" ".join(r.group(3) for r in rows[previous + 1:index]))}
            executed.append(key)
            seen.append(values)
            previous = index
    report["dut_executions"] = len(executed)
    report["dut_matches_spike_pc_encoding"] = None if spike is None else sorted(executed) == sorted(spike)
    report["dut_operand_written_before_each_case"] = (
        len(seen) == len(operands) and all(op in values for op, values in zip(operands, seen)))
    if spike is None:
        # Only the cases before the failing self-check ran; check those.
        report["dut_operand_written_before_each_case"] = bool(seen) and all(
            op in values for op, values in zip(operands, seen))
        report["ok"] = None
        return report
    report["ok"] = all(report[k] for k in ("testcase_matches_plan", "assembly_operands_in_order",
                                           "replayed_elf_is_generated", "dut_matches_spike_pc_encoding",
                                           "dut_operand_written_before_each_case")) and len(spike) == len(operands)
    return report


# RV64 FP convert encodings: funct7, rs2 and opcode identify the instruction; rm, rs1 and rd vary.
FCVT = {"fcvt.w.s": (0x60, 0), "fcvt.wu.s": (0x60, 1), "fcvt.l.s": (0x60, 2), "fcvt.lu.s": (0x60, 3),
        "fcvt.w.d": (0x61, 0), "fcvt.wu.d": (0x61, 1), "fcvt.l.d": (0x61, 2), "fcvt.lu.d": (0x61, 3),
        "fcvt.s.w": (0x68, 0), "fcvt.s.wu": (0x68, 1), "fcvt.s.l": (0x68, 2), "fcvt.s.lu": (0x68, 3),
        "fcvt.d.w": (0x69, 0), "fcvt.d.wu": (0x69, 1), "fcvt.d.l": (0x69, 2), "fcvt.d.lu": (0x69, 3),
        "fcvt.s.d": (0x20, 1), "fcvt.d.s": (0x21, 0)}


def is_target(word, instruction):
    funct7, rs2 = FCVT[instruction]
    return word & 0x7F == 0x53 and word >> 25 == funct7 and (word >> 20) & 0x1F == rs2


def main():
    reports = []
    for arm in sys.argv[1:]:
        for directory in sorted(Path(arm).glob("round1wt_*"), key=lambda p: int(p.name.rsplit("_", 1)[1])):
            if (directory / "plan.json").is_file() and (directory / "generator/generated/testcase.json").is_file():
                report = check_round(directory)
                if report:
                    report["arm"] = str(arm)
                    reports.append(report)
    print(json.dumps(reports, indent=1))
    return 0 if all(r["ok"] is not False for r in reports) else 1


if __name__ == "__main__":
    sys.exit(main())
