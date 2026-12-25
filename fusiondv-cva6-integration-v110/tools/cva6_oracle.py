"""Compare the DUT and Spike per architectural class, so credit can follow the evidence each bin needs."""
import re

import cva6_fp_ref as fp_ref

BOOT_PC = 0x80000000
COMMIT_FLOW, GPR_RESULT, FPR_RESULT = "COMMIT_FLOW", "GPR_RESULT", "FPR_RESULT"
FFLAGS, STORE_MEM, LOAD_MEM = "FFLAGS", "STORE_MEM", "LOAD_MEM"
CSR_STATE, TRAP, TRAP_TVAL, MIP_READ = "CSR_STATE", "TRAP", "TRAP_TVAL", "MIP_READ"
INTERRUPT, MICROARCH, SAMPLER_ONLY, FP_OPERAND_BOX = "INTERRUPT", "MICROARCH", "SAMPLER_ONLY", "FP_OPERAND_BOX"
CLASSES = (COMMIT_FLOW, GPR_RESULT, FPR_RESULT, FFLAGS, STORE_MEM, LOAD_MEM, CSR_STATE, TRAP, TRAP_TVAL, INTERRUPT,
           MIP_READ, MICROARCH, SAMPLER_ONLY, FP_OPERAND_BOX)
PASS, VACUOUS, FAIL, UNAVAILABLE, PARTIAL = "PASS", "VACUOUS", "FAIL", "UNAVAILABLE", "PARTIAL"
SATISFIED = (PASS, VACUOUS)

COMMIT = re.compile(r"([0-3])\s+0x([0-9a-f]+)\s+\(0x([0-9a-f]+)\)")
WRITE = re.compile(r"\b([xf])\s*(\d+)\s+0x([0-9a-f]+)")
CSR = re.compile(r"\bc(\d+)_\w+\s+0x([0-9a-f]+)")
MEM = re.compile(r"\bmem\s+0x([0-9a-f]+)(?:\s+0x([0-9a-f]+))?")
TRAP_LINE = re.compile(r"exception (trap_\w+), epc 0x([0-9a-f]+)")
IRQ_LINE = re.compile(r"exception interrupt #(\d+), epc 0x([0-9a-f]+)")
TVAL_LINE = re.compile(r"\s*tval 0x([0-9a-f]+)")
TRAP_CAUSE = dict(trap_instruction_address_misaligned=0, trap_instruction_access_fault=1,
                  trap_illegal_instruction=2, trap_breakpoint=3, trap_load_address_misaligned=4,
                  trap_load_access_fault=5, trap_store_address_misaligned=6, trap_store_access_fault=7,
                  trap_user_ecall=8, trap_supervisor_ecall=9, trap_machine_ecall=11,
                  trap_instruction_page_fault=12, trap_load_page_fault=13, trap_store_page_fault=15)


def store_width(opcode):
    """Return the access width in bytes of a non-atomic store encoding, else None."""
    if opcode & 3 == 3:
        return 1 << ((opcode >> 12) & 7) if opcode & 0x7f in (0x23, 0x27) else None
    return {(0, 5): 8, (0, 6): 4, (0, 7): 8, (2, 5): 8, (2, 6): 4, (2, 7): 8}.get((opcode & 3, opcode >> 13))


def load_width(opcode):
    """Return the access width in bytes of a load, LR or AMO encoding, else None."""
    if opcode & 3 == 3:
        major, funct3 = opcode & 0x7f, (opcode >> 12) & 7
        if major == 0x03:
            return {0: 1, 1: 2, 2: 4, 3: 8, 4: 1, 5: 2, 6: 4}.get(funct3)
        return {2: 4, 3: 8}.get(funct3) if major in (0x07, 0x2f) else None
    return {(0, 1): 8, (0, 2): 4, (0, 3): 8, (2, 1): 8, (2, 2): 4, (2, 3): 8}.get((opcode & 3, opcode >> 13))


def parse_trace(text, tohost):
    """Return committed rows and traps from the first 0x80000000 commit through the first tohost store."""
    rows, traps, irqs, active, end, pending = [], [], [], False, None, None
    for raw in text.splitlines():
        line = re.sub(r"^core\s+0:\s+", "", raw)
        irq = IRQ_LINE.match(line)
        if irq:
            if active:
                irqs.append(dict(index=len(rows), code=int(irq[1]), epc=int(irq[2], 16)))
            continue
        trap = TRAP_LINE.match(line)
        if trap:
            pending = dict(index=len(rows), cause=TRAP_CAUSE.get(trap[1]), epc=int(trap[2], 16), tval=None)
            if active:
                traps.append(pending)
            continue
        tval = TVAL_LINE.match(line)
        if tval and pending is not None:
            pending["tval"] = int(tval[1], 16)
            pending = None
            continue
        match = COMMIT.match(line)
        if not match:
            continue
        privilege, pc, opcode = (int(value, 16) for value in match.groups())
        active = active or pc == BOOT_PC
        if not active:
            continue
        if opcode & 3 != 3:
            opcode &= 65535
        tail = line[match.end():]
        store = load = None
        for mem in MEM.finditer(tail):  # An AMO logs its read and its write.
            if mem[2] is None:
                load = int(mem[1], 16)
            else:
                store = (int(mem[1], 16), int(mem[2], 16))
        without_mem = MEM.sub(" ", tail)
        rows.append(dict(pc=pc, opcode=opcode, privilege=privilege,
                         writes={f"{kind}{int(n)}": int(value, 16) for kind, n, value in WRITE.findall(without_mem)
                                 if kind != "x" or int(n)},
                         csrs={int(n): int(value, 16) for n, value in CSR.findall(without_mem)},
                         store=store, load=load))
        if store and store[0] == tohost:
            end = store[1]
            break
    return dict(rows=rows, end=end, traps=traps, irqs=irqs)


def parse_commit_log(text):
    """Parse the sampler-side commit log. Records keep their stream order."""
    rows = []
    for line in text.splitlines():
        part = line.split()
        if not part:
            continue
        if part[0] == "R" and len(part) == 21:
            rows.append(dict(kind="R", pc=int(part[2], 16), raw=int(part[3], 16), mn=part[6],
                             rd=int(part[7]), rs1=int(part[8]), rs2=int(part[9]), ops_vld=part[10] == "1",
                             opa=int(part[11], 16), opb=int(part[12], 16), imm=int(part[13], 16),
                             vaddr=int(part[14], 16), result=int(part[15], 16), we_gpr=part[16] == "1", we_fpr=part[17] == "1",
                             fflags=int(part[18], 16), rm=int(part[19]), priv=int(part[20])))
        elif part[0] == "T" and len(part) == 6:
            rows.append(dict(kind="T", pc=int(part[1], 16), cause=int(part[2], 16), tval=int(part[3], 16)))
        elif part[0] == "C" and len(part) == 7:
            rows.append(dict(kind="C", pc=int(part[1], 16), addr=int(part[2], 16), csr_kind=part[3],
                             illegal=part[4] == "1", rdata=int(part[5], 16), wval=int(part[6], 16)))
        elif part[0] == "P" and len(part) == 3:
            rows.append(dict(kind="P", addr=int(part[1], 16), value=int(part[2], 16)))
    return rows


def result(compared, mismatches, *, uncompared=0):
    """Summarize one class. No event means the class is vacuous for this run."""
    if mismatches:
        status = FAIL
    elif uncompared:
        status = PARTIAL if compared else UNAVAILABLE
    else:
        status = PASS if compared else VACUOUS
    return dict(status=status, compared=compared, uncompared=uncompared, mismatches=len(mismatches),
                first_mismatch=mismatches[0] if mismatches else None)


def committed_stream(commit_log):
    """Split the commit log into the records of the compared window and everything after a boot prefix."""
    start = next((i for i, row in enumerate(commit_log) if row["kind"] == "R" and row["pc"] == BOOT_PC), None)
    return [] if start is None else commit_log[start:]


def align_trapped(rtl, ref):
    """Drop RVFI rows of trapping instructions: the tracer logs them, Spike reports only the trap."""
    rows, removed = list(rtl["rows"]), 0
    for trap in ref["traps"]:
        index = trap["index"]
        if index < len(rows) and rows[index]["pc"] == trap["epc"] and (
                index >= len(ref["rows"]) or ref["rows"][index]["pc"] != trap["epc"]):
            del rows[index]
            removed += 1
    return dict(rtl, rows=rows, trapped=removed)


def atomic_effect_read_back(rows, index, address, width):
    """Say if an AMO or SC write reaches the compared register stream through a later load."""
    for row in rows[index + 1:]:
        if row["load"] == address and (load_width(row["opcode"]) or 0) >= width and row["writes"]:
            return True
        if row["store"] and row["store"][0] < address + width and address < row["store"][0] + (store_width(row["opcode"]) or 8):
            return False
    return False


def csr_read_address(opcode):
    """Return the CSR a read-only CSR instruction reads, else None."""
    is_csr = opcode & 3 == 3 and opcode & 0x7f == 0x73 and (opcode >> 12) & 3
    writes_nothing = ((opcode >> 15) & 0x1f) == 0 and ((opcode >> 12) & 7) in (2, 3, 6, 7)
    return opcode >> 20 if is_csr and writes_nothing else None


def compare_trace_classes(rtl, ref):
    """Compare classes visible in both commit traces."""
    rtl = align_trapped(rtl, ref)
    a, b = rtl["rows"], ref["rows"]
    pairs = list(zip(a, b))
    flow = [dict(index=i, rtl=hex(x["pc"]), ref=hex(y["pc"])) for i, (x, y) in enumerate(pairs)
            if (x["pc"], x["opcode"], x["privilege"]) != (y["pc"], y["opcode"], y["privilege"])]
    if len(a) != len(b):
        flow.append(dict(index=len(pairs), rtl_commits=len(a), ref_commits=len(b)))
    if rtl["end"] != 1 or ref["end"] != 1:
        flow.append(dict(first_tohost=[rtl["end"], ref["end"]]))
    results = {COMMIT_FLOW: result(len(pairs), flow)}
    for name, prefix in ((GPR_RESULT, "x"), (FPR_RESULT, "f")):
        mismatches, count, excluded = [], 0, 0
        for i, (x, y) in enumerate(pairs):
            left = {k: v for k, v in x["writes"].items() if k[0] == prefix}
            right = {k: v for k, v in y["writes"].items() if k[0] == prefix}
            csr = csr_read_address(x["opcode"]) if prefix == "x" else None
            if csr in NO_REFERENCE_READS:
                excluded += 1
                continue
            if csr == 0x301:  # The ISA string has no B extension, so bit 1 of misa has no reference.
                left = {k: v & ~2 for k, v in left.items()}
                right = {k: v & ~2 for k, v in right.items()}
            count += bool(left or right)
            if left != right:
                mismatches.append(dict(index=i, pc=hex(x["pc"]), rtl=left, ref=right))
        results[name] = dict(result(count, mismatches), excluded_reads=excluded)
    stores, store_count, store_skipped = [], 0, 0
    for i, (x, y) in enumerate(pairs):
        if not (x["store"] or y["store"]):
            continue
        if x["opcode"] & 0x7f == 0x2f and x["opcode"] & 3 == 3:
            # The tracer logs no AMO write data and logs a failed SC as a store. Only a later load
            # that reads the location back into a compared register shows the memory effect.
            if y["store"]:
                width = load_width(x["opcode"])
                if atomic_effect_read_back(b, i, y["store"][0], width):
                    store_count += 1
                else:
                    store_skipped += 1
            continue
        store_count += 1
        width = store_width(x["opcode"])
        mask = (1 << (8 * width)) - 1 if width else (1 << 64) - 1
        left = [x["store"][0], x["store"][1] & mask] if x["store"] else None
        right = [y["store"][0], y["store"][1] & mask] if y["store"] else None
        if left != right:
            stores.append(dict(index=i, pc=hex(x["pc"]), rtl=left, ref=right))
    results[STORE_MEM] = result(store_count, stores, uncompared=store_skipped)
    return results


FP_FLAG_OP = re.compile(r"I_F(ADD|SUB|MUL|DIV|SQRT|MIN|MAX|CVT|EQ|LT|LE|MADD|MSUB|NMADD|NMSUB)")
# fflags, frm, fcsr fields; mstatus without SD, which the core derives on read; the counter-enable
# bits Spike models; the software-writable mip bits. Hardware-driven mip bits have no Spike reference.
CSR_FIELDS = {1: 0x1f, 2: 0x7, 3: 0xff, 0x300: (1 << 63) - 1, 0x100: (1 << 63) - 1,
              0x306: 0x7, 0x106: 0x7, 0x344: 0x222, 0x144: 0x222}
CSR_ALIAS = {0x100: 0x300, 0x104: 0x304, 0x144: 0x344}  # Spike logs the backing M-mode CSR.
# Reads whose value has no Spike reference. Bins that depend on the value list MICROARCH.
NO_REFERENCE_READS = {0xb00, 0xc00, *range(0xb03, 0xb20), *range(0xc03, 0xc20)}
# Writes the commit log reports by intended value, because no architectural snapshot exists.
WRITE_VALUE_CSRS = {0xb00, 0xb02, *range(0x323, 0x329)}
# Registers Spike models as constant zero, so a write has no state to compare.
CONST_ZERO_CSRS = {*range(0xb03, 0xb20), *range(0x329, 0x340)}
FCVT_FROM_INT = re.compile(r"I_FCVT_([SD])_(WU?|LU?)$")
FCVT_TO_INT = re.compile(r"I_FCVT_(WU?|LU?)_([SD])$")
MASK_32 = (1 << 32) - 1
LOGGED_CSRS = {1, 2, 3, 0x100, 0x104, 0x105, 0x106, 0x140, 0x141, 0x142, 0x143, 0x144, 0x180, 0x300, 0x301, 0x302,
               0x303, 0x304, 0x305, 0x306, 0x320, 0x340, 0x341, 0x342, 0x343, 0x344, 0x3a0, *range(0x3b0, 0x3b8)}


def conversion_flags(row):
    """Return the exact fflags of an FP conversion, or None for any other instruction."""
    rm = fp_ref.RM_NAME.get(row["rm"])
    if rm is None:
        return None
    from_int, to_int = FCVT_FROM_INT.match(row["mn"]), FCVT_TO_INT.match(row["mn"])
    if from_int:
        dst, src = from_int.groups()
        value = {"W": ((row["opa"] & MASK_32) ^ 0x80000000) - 0x80000000, "WU": row["opa"] & MASK_32,
                 "L": (row["opa"] ^ (1 << 63)) - (1 << 63), "LU": row["opa"]}[src]
        return fp_ref.int_to_float(value, dst, rm)[1]
    if to_int:
        dst, src = to_int.groups()
        bits = fp_ref.unbox(row["opa"]) if src == "S" else row["opa"]
        return fp_ref.float_to_int(bits, src, dst, rm)[1]
    return None


def compare_flags(row, ref_row, before, after):
    """Compare one instruction's fflags. Return (mismatch, hidden).

    Spike logs c1_fflags exactly when an instruction raises flags, but only the accrued value.
    A flag already accrued cannot be read from that log, so those bits count as not compared.
    """
    logged = 1 in ref_row["csrs"]
    mismatch = bool(row["fflags"]) != logged or (row["fflags"] & ~before) != (after & ~before)
    if mismatch or not (logged and before):
        return mismatch, False
    exact = conversion_flags(row)
    return (exact is not None and exact != row["fflags"]), exact is None


def compare_commit_log(commit_log, ref):
    """Compare per-instruction fflags, loads, CSR write effects, traps and interrupts against Spike."""
    stream = committed_stream(commit_log)
    rows = ref["rows"]
    if not stream:
        missing = dict(status=UNAVAILABLE, compared=0, uncompared=0, mismatches=0, first_mismatch=None)
        return {name: dict(missing) for name in (LOAD_MEM, FFLAGS, CSR_STATE, TRAP, TRAP_TVAL, INTERRUPT, MIP_READ)}
    flags, index, last_csr, last_write, stop = 0, 0, None, None, len(stream)
    fflag_events, fflag_hidden, fflag_bad, csr_events, csr_bad, csr_skipped = 0, 0, [], 0, [], 0
    dut_traps, dut_irqs, load_events, load_bad, mip_reads, mip_bits = [], [], 0, [], 0, 0
    broken = False
    for position, row in enumerate(stream):
        if row["kind"] == "R":
            if index >= len(rows):
                stop = position
                break
            ref_row = rows[index]
            if row["pc"] != ref_row["pc"]:
                fflag_bad.append(dict(index=index, alignment=[hex(row["pc"]), hex(ref_row["pc"])]))
                broken, stop = True, position
                break
            after = ref_row["csrs"].get(1, flags)
            if not row["mn"].startswith("I_CSR"):
                fflag_events += bool(FP_FLAG_OP.match(row["mn"]))
                mismatch, hidden = compare_flags(row, ref_row, flags, after)
                fflag_hidden += hidden
                if mismatch:
                    fflag_bad.append(dict(index=index, pc=hex(row["pc"]), dut_op_flags=row["fflags"],
                                          ref_before=flags, ref_after=after))
            flags = after
            last_csr = ref_row["csrs"]
            if ref_row["load"] is not None:
                load_events += 1
                if row["vaddr"] != ref_row["load"]:
                    load_bad.append(dict(index=index, pc=hex(row["pc"]), dut=hex(row["vaddr"]), ref=hex(ref_row["load"])))
            index += 1
        elif row["kind"] == "T":
            if row["cause"] >> 63:
                dut_irqs.append(dict(index=index, code=row["cause"] & 0xff, epc=row["pc"], tval=row["tval"]))
            else:
                dut_traps.append(dict(index=index, cause=row["cause"], epc=row["pc"], tval=row["tval"]))
        elif row["kind"] == "P":
            addr = CSR_ALIAS.get(row["addr"], row["addr"])
            if last_csr is not None and addr == 3 and 1 in last_csr and 2 in last_csr:
                expected = (last_csr[2] << 5) | last_csr[1]  # Spike logs fcsr as its two fields.
            elif last_csr is not None and addr in last_csr:
                expected = last_csr[addr]
            elif last_write and last_write["addr"] == row["addr"] and last_write["rdata"] == row["value"]:
                expected = row["value"]  # Spike logged no change, and the DUT kept the old value.
            else:
                csr_skipped += 1
                continue
            csr_events += 1
            mask = CSR_FIELDS.get(row["addr"], (1 << 64) - 1)
            if row["value"] & mask != expected & mask:
                csr_bad.append(dict(index=index - 1, csr=hex(row["addr"]), dut=hex(row["value"]), ref=hex(expected)))
        elif row["kind"] == "C":
            if row["csr_kind"] == "CK_READ" and row["addr"] in (0x344, 0x144):
                mip_reads += 1
                mip_bits |= row["rdata"]
            if row["illegal"] or row["csr_kind"] == "CK_READ":
                continue
            last_write = row
            if row["addr"] in WRITE_VALUE_CSRS and last_csr is not None and row["addr"] in last_csr:
                csr_events += 1
                if row["wval"] != last_csr[row["addr"]]:
                    csr_bad.append(dict(index=index - 1, csr=hex(row["addr"]), dut=hex(row["wval"]),
                                        ref=hex(last_csr[row["addr"]])))
            elif row["addr"] not in LOGGED_CSRS and row["addr"] not in CONST_ZERO_CSRS:
                csr_skipped += 1
    tail = sum(row["kind"] == "T" or (row["kind"] == "C" and row["csr_kind"] != "CK_READ") for row in stream[stop:])
    unseen = tail + int(broken or index < len(rows))
    traps, tvals = [], []
    ref_traps = [t for t in ref["traps"] if t["index"] <= len(rows)]
    for i, (x, y) in enumerate(zip(dut_traps, ref_traps)):
        if (x["cause"], x["epc"]) != (y["cause"], y["epc"]):
            traps.append(dict(event=i, dut=[x["cause"], hex(x["epc"])], ref=[y["cause"], hex(y["epc"])]))
        elif x["tval"] != (y["tval"] or 0):  # Spike omits the tval line when it is zero.
            tvals.append(dict(event=i, cause=x["cause"], epc=hex(x["epc"]), dut=hex(x["tval"]), ref=hex(y["tval"] or 0)))
    if len(dut_traps) != len(ref_traps):
        traps.append(dict(dut_traps=len(dut_traps), ref_traps=len(ref_traps)))
    irqs = []
    ref_irqs = ref.get("irqs", [])
    for i, (x, y) in enumerate(zip(dut_irqs, ref_irqs)):
        if (x["code"], x["epc"], x["index"]) != (y["code"], y["epc"], y["index"]):
            irqs.append(dict(event=i, dut=[x["code"], hex(x["epc"]), x["index"]], ref=[y["code"], hex(y["epc"]), y["index"]]))
            continue
        mip_reads += 1  # A compared taken interrupt also shows that its source was pending.
        mip_bits |= 1 << x["code"]
        if x["tval"]:  # Interrupts must leave tval at zero.
            tvals.append(dict(event=i, cause=x["code"], epc=hex(x["epc"]), dut=hex(x["tval"]), ref="0x0"))
    if len(dut_irqs) != len(ref_irqs):
        irqs.append(dict(dut_irqs=len(dut_irqs), ref_irqs=len(ref_irqs)))
    mip = result(mip_reads, [], uncompared=0 if mip_reads else 1)
    return {LOAD_MEM: result(load_events, load_bad, uncompared=unseen),
            FFLAGS: result(fflag_events, fflag_bad, uncompared=unseen + fflag_hidden),
            CSR_STATE: result(csr_events, csr_bad, uncompared=unseen + csr_skipped),
            TRAP: result(len(ref_traps), traps, uncompared=unseen),
            TRAP_TVAL: result(len(ref_traps) + len(ref_irqs), tvals, uncompared=unseen),
            INTERRUPT: result(len(ref_irqs), irqs, uncompared=unseen),
            MIP_READ: dict(mip, bits=mip_bits)}


def evaluate(rtl_text, spike_text, commit_text, tohost):
    """Compare one run across every class that has an architectural reference."""
    rtl = parse_trace(rtl_text, tohost)
    ref = parse_trace(spike_text, tohost)
    classes = compare_trace_classes(rtl, ref)
    classes.update(compare_commit_log(parse_commit_log(commit_text), ref))
    return dict(classes=classes, commits=[len(align_trapped(rtl, ref)["rows"]), len(ref["rows"])],
                first_tohost=[rtl["end"], ref["end"]], traps=len(ref["traps"]))


TVAL_DEVIATIONS = {"DEV_074_ECALL_TVAL", "DEV_074_EBREAK_TVAL", "DEV_074_IRQ_TVAL"}
NO_REFERENCE = {MICROARCH, SAMPLER_ONLY}  # No architectural reference exists for these classes.
PENDING_BIT = dict(SSIP=1, MSIP=3, STIP=5, MTIP=7, SEIP=9, MEIP=11)


def run_blockers(dut_ok, spike_ok, classes, deviation):
    """Conditions that void a run for every bin. Each entry names the reason."""
    blockers = []
    if not dut_ok:
        blockers.append("DUT_NOT_COMPLETED")
    if not spike_ok:
        blockers.append("SPIKE_NOT_COMPLETED")
    if classes is None:
        return blockers + ["NO_TRACE"]
    if classes[COMMIT_FLOW]["status"] != PASS:
        blockers.append("COMMIT_FLOW_MISMATCH")
    if deviation.get("deviation_parse_issues") or not deviation.get("deviation_summary_counts"):
        blockers.append("MONITOR_UNREADABLE")
    if set(deviation.get("deviation_ids", [])) - TVAL_DEVIATIONS:
        blockers.append("DEVIATION_REVIEW")
    if any(line for line in deviation.get("deviation_lines", []) if "[CVA6_COV][DEVIATION]" not in line):
        blockers.append("DIAGNOSTIC_IN_LOG")
    return blockers


def required_classes(bin_id, table):
    """Return the classes a bin needs, or None when the bin has no classification."""
    if bin_id not in table:
        return None
    needed = set(table[bin_id])
    if "tval" in bin_id.lower():
        needed.add(TRAP_TVAL)
    return needed


def pending_bit_seen(bin_id, read):
    """An interrupt-state bin needs a compared mip read or taken interrupt showing that state."""
    if read.get("status") != PASS:
        return False
    source = next((name for name in PENDING_BIT if name in bin_id.upper()), None)
    if source is None or "PENDING0" in bin_id.upper():
        return True
    return bool(read.get("bits", 0) >> PENDING_BIT[source] & 1)


def unmet(bin_id, table, classes, count, baseline):
    """Return why this run cannot validate this bin. An empty list means it can."""
    needed = required_classes(bin_id, table)
    if needed is None:
        return ["NO_ORACLE_CLASS"]
    missing = set()
    for name in needed:
        if name in NO_REFERENCE:
            missing.add(name)
        elif name == FP_OPERAND_BOX:
            # Met by the R7 sampler, pinned in REPLAY_SHA: an unboxed operand counts only as canonical NaN.
            continue
        elif name == MIP_READ:
            if not pending_bit_seen(bin_id, classes.get(name, {})):
                missing.add(name)
        elif classes.get(name, {}).get("status") not in SATISFIED:
            missing.add(name)
    if bin_id in baseline and count <= baseline[bin_id]:
        missing.add("OUTSIDE_COMPARE_WINDOW")
    return sorted(missing)
