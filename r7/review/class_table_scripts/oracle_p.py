"""Compare the DUT and Spike per architectural class, so credit can follow the evidence each bin needs."""
import re, collections

BOOT_PC = 0x80000000
COMMIT_FLOW, GPR_RESULT, FPR_RESULT = "COMMIT_FLOW", "GPR_RESULT", "FPR_RESULT"
FFLAGS, STORE_MEM, LOAD_MEM = "FFLAGS", "STORE_MEM", "LOAD_MEM"
CSR_STATE, TRAP, TRAP_TVAL = "CSR_STATE", "TRAP", "TRAP_TVAL"
INTERRUPT, MICROARCH, SAMPLER_ONLY, FP_OPERAND_BOX = "INTERRUPT", "MICROARCH", "SAMPLER_ONLY", "FP_OPERAND_BOX"
CLASSES = (COMMIT_FLOW, GPR_RESULT, FPR_RESULT, FFLAGS, STORE_MEM, LOAD_MEM, CSR_STATE, TRAP, TRAP_TVAL, INTERRUPT,
           MICROARCH, SAMPLER_ONLY, FP_OPERAND_BOX)
PASS, VACUOUS, FAIL, UNAVAILABLE, PARTIAL = "PASS", "VACUOUS", "FAIL", "UNAVAILABLE", "PARTIAL"
SATISFIED = (PASS, VACUOUS)

COMMIT = re.compile(r"([0-3])\s+0x([0-9a-f]+)\s+\(0x([0-9a-f]+)\)")
WRITE = re.compile(r"\b([xf])\s*(\d+)\s+0x([0-9a-f]+)")
CSR = re.compile(r"\bc(\d+)_\w+\s+0x([0-9a-f]+)")
MEM = re.compile(r"\bmem\s+0x([0-9a-f]+)(?:\s+0x([0-9a-f]+))?")
TRAP_LINE = re.compile(r"exception (trap_\w+), epc 0x([0-9a-f]+)")
TVAL_LINE = re.compile(r"\s*tval 0x([0-9a-f]+)")
TRAP_CAUSE = dict(trap_instruction_address_misaligned=0, trap_instruction_access_fault=1,
                  trap_illegal_instruction=2, trap_breakpoint=3, trap_load_address_misaligned=4,
                  trap_load_access_fault=5, trap_store_address_misaligned=6, trap_store_access_fault=7,
                  trap_user_ecall=8, trap_supervisor_ecall=9, trap_machine_ecall=11,
                  trap_instruction_page_fault=12, trap_load_page_fault=13, trap_store_page_fault=15)


def store_width(opcode):
    """Return the access width in bytes of a store or AMO encoding, else None."""
    if opcode & 3 == 3:
        major, funct3 = opcode & 0x7f, (opcode >> 12) & 7
        if major in (0x23, 0x27):
            return 1 << funct3
        return {2: 4, 3: 8}.get(funct3) if major == 0x2f else None
    return {(0, 5): 8, (0, 6): 4, (0, 7): 8, (2, 5): 8, (2, 6): 4, (2, 7): 8}.get((opcode & 3, opcode >> 13))


def parse_trace(text, tohost):
    """Return committed rows and traps from the first 0x80000000 commit through the first tohost store."""
    rows, traps, active, end, pending = [], [], False, None, None
    irqs_ref = []
    for raw in text.splitlines():
        line = re.sub(r"^core\s+0:\s+", "", raw)
        irqline = re.match(r"exception interrupt #(\d+), epc 0x([0-9a-f]+)", line)
        if irqline:
            if active:
                irqs_ref.append(dict(index=len(rows), code=int(irqline[1]), epc=int(irqline[2], 16)))
            pending = None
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
    return dict(rows=rows, end=end, traps=traps, irqs=irqs_ref)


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


NOREF_READ = {0xb00, 0xc00, *range(0xb03, 0xb09), *range(0xc03, 0xc09)}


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
        mismatches, count = [], 0
        for i, (x, y) in enumerate(pairs):
            left = {k: v for k, v in x["writes"].items() if k[0] == prefix}
            right = {k: v for k, v in y["writes"].items() if k[0] == prefix}
            if prefix == "x" and x["opcode"] & 0x7f == 0x73 and (x["opcode"] >> 12) & 3:
                addr = x["opcode"] >> 20
                if addr in NOREF_READ:
                    continue
                if addr == 0x301:
                    left = {k: v & ~2 for k, v in left.items()}
                    right = {k: v & ~2 for k, v in right.items()}
            count += bool(left or right)
            if left != right:
                mismatches.append(dict(index=i, pc=hex(x["pc"]), rtl=left, ref=right))
        results[name] = result(count, mismatches)
    stores, store_count, store_skipped = [], 0, 0
    loaded_later = {}
    for i, y in enumerate(b):
        if y["load"] is not None:
            loaded_later[y["load"]] = i
    for i, (x, y) in enumerate(pairs):
        if not (x["store"] or y["store"]):
            continue
        if x["opcode"] & 0x7f == 0x2f and x["opcode"] & 3 == 3:
            # The tracer logs no AMO write data, and logs a failed SC as a store. The memory effect is
            # compared only if a later load reads it back into the compared register stream.
            if y["store"]:
                if loaded_later.get(y["store"][0], -1) > i:
                    store_count += 1
                else:
                    store_skipped += 1
            continue
        store_count += 1
        width = store_width(x["opcode"])
        mask = (1 << (8 * width)) - 1 if width else (1 << 64) - 1
        left = (x["store"][0], x["store"][1] & mask) if x["store"] else None
        right = (y["store"][0], y["store"][1] & mask) if y["store"] else None
        if left != right:
            stores.append(dict(index=i, pc=hex(x["pc"]), rtl=x["store"], ref=y["store"]))
    results[STORE_MEM] = result(store_count, stores, uncompared=store_skipped)
    loads, load_count, load_skipped = [], 0, 0
    for i, (x, y) in enumerate(pairs):
        if x["load"] is None and y["load"] is None:
            continue
        if x["load"] is None or y["load"] is None:
            load_skipped += 1  # The tracer omits the address of FP loads and rd=x0 loads.
            continue
        load_count += 1
        if x["load"] != y["load"]:
            loads.append(dict(index=i, pc=hex(x["pc"]), rtl=x["load"], ref=y["load"]))
    results[LOAD_MEM] = result(load_count, loads, uncompared=load_skipped)
    return results


FP_FLAG_OP = re.compile(r"I_F(ADD|SUB|MUL|DIV|SQRT|MIN|MAX|CVT|EQ|LT|LE|MADD|MSUB|NMADD|NMSUB)")
# fflags, frm, fcsr fields; mstatus without SD, which the core derives on read; the counter-enable
# bits Spike models; the software-writable mip bits. Hardware-driven mip bits have no Spike reference.
CSR_FIELDS = {1: 0x1f, 2: 0x7, 3: 0xff, 0x300: (1 << 63) - 1, 0x100: (1 << 63) - 1,
              0x306: 0x7, 0x106: 0x7, 0x344: 0x222, 0x144: 0x222}
CSR_ALIAS = {0x100: 0x300, 0x104: 0x304, 0x144: 0x344}  # Spike logs the backing M-mode CSR.
LOGGED_CSRS = {1, 2, 3, 0x100, 0x104, 0x105, 0x106, 0x140, 0x141, 0x142, 0x143, 0x144, 0x180, 0x300, 0x301, 0x302,
               0x303, 0x304, 0x305, 0x306, 0x320, 0x340, 0x341, 0x342, 0x343, 0x344, 0x3a0, *range(0x3b0, 0x3b8)}


def compare_commit_log(commit_log, ref):
    """Compare per-instruction fflags, CSR write effects and traps against Spike."""
    stream = committed_stream(commit_log)
    rows = ref["rows"]
    if not stream:
        missing = dict(status=UNAVAILABLE, compared=0, uncompared=0, mismatches=0, first_mismatch=None)
        return {name: dict(missing) for name in (LOAD_MEM, FFLAGS, CSR_STATE, TRAP, TRAP_TVAL, INTERRUPT)}
    flags, index, last_csr = 0, 0, None
    fflag_events, fflag_bad, csr_events, csr_bad, csr_skipped = 0, [], 0, [], 0
    dut_traps, irqs, load_events, load_bad = [], 0, 0, []
    dut_irqs = []
    irq_tval = []
    shadow = {}
    noref_writes = collections.Counter()
    wv_events = 0
    for row in stream:
        if index >= len(rows) and row["kind"] == "R":
            break
        if row["kind"] == "R":
            ref_row = rows[index]
            if row["pc"] != ref_row["pc"]:
                fflag_bad.append(dict(index=index, alignment=[hex(row["pc"]), hex(ref_row["pc"])]))
                break
            after = ref_row["csrs"].get(1, flags)
            if not row["mn"].startswith("I_CSR"):
                fflag_events += bool(FP_FLAG_OP.match(row["mn"]))
                if (flags | row["fflags"]) != after:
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
                irqs += 1
                dut_irqs.append(dict(index=index, code=row["cause"] & 63, epc=row["pc"]))
                irq_tval.append(row["tval"])
            else:
                dut_traps.append(dict(index=index, cause=row["cause"], epc=row["pc"], tval=row["tval"]))
        elif row["kind"] == "P":
            addr = CSR_ALIAS.get(row["addr"], row["addr"])
            if 0x3a0 <= row["addr"] <= 0x3bf and last_csr is not None and addr not in last_csr and row["addr"] in shadow:
                # P5: Spike ignored the write (locked entry); the DUT value must be unchanged
                csr_events += 1
                if row["value"] != shadow[row["addr"]]:
                    csr_bad.append(dict(index=index - 1, csr=hex(row["addr"]), dut=hex(row["value"]), ref="unchanged"))
                continue
            shadow[row["addr"]] = row["value"]
            if row["addr"] == 0x320 and (last_csr is None or addr not in last_csr):
                noref_writes[0x320] += 1
                continue
            if last_csr is not None and addr == 3 and 1 in last_csr and 2 in last_csr:
                expected = (last_csr[2] << 5) | last_csr[1]  # Spike logs fcsr as its two fields.
            elif last_csr is None or addr not in last_csr:
                csr_skipped += 1
                continue
            else:
                expected = last_csr[addr]
            csr_events += 1
            mask = CSR_FIELDS.get(row["addr"], (1 << 64) - 1)
            if row["value"] & mask != expected & mask:
                csr_bad.append(dict(index=index - 1, csr=hex(row["addr"]), dut=hex(row["value"]), ref=hex(expected)))
        elif row["kind"] == "C" and not row["illegal"] and row["csr_kind"] != "CK_READ" and row["addr"] not in LOGGED_CSRS:
            a = row["addr"]
            if a in (0xb00, 0xb02) or 0x323 <= a <= 0x328:
                # P2: wval against the value Spike logged
                if last_csr is not None and a in last_csr:
                    csr_events += 1
                    if row["wval"] != last_csr[a]:
                        csr_bad.append(dict(index=index - 1, csr=hex(a), dut=hex(row["wval"]), ref=hex(last_csr[a])))
                else:
                    csr_skipped += 1
            elif 0xb03 <= a <= 0xb1f or 0x329 <= a <= 0x33f:
                noref_writes[a] += 1  # P3: Spike const-zero; WARL no-op or implementation-defined counter
            else:
                csr_skipped += 1
    traps, tvals = [], []
    ref_traps = [t for t in ref["traps"] if t["index"] <= len(rows)]
    for i, (x, y) in enumerate(zip(dut_traps, ref_traps)):
        if (x["cause"], x["epc"]) != (y["cause"], y["epc"]):
            traps.append(dict(event=i, dut=[x["cause"], hex(x["epc"])], ref=[y["cause"], hex(y["epc"])]))
        elif x["tval"] != (y["tval"] or 0):  # Spike omits the tval line when it is zero.
            tvals.append(dict(event=i, cause=x["cause"], epc=hex(x["epc"]), dut=hex(x["tval"]), ref=hex(y["tval"] or 0)))
    if len(dut_traps) != len(ref_traps):
        traps.append(dict(dut_traps=len(dut_traps), ref_traps=len(ref_traps)))
    ref_irqs = [t for t in ref.get("irqs", []) if t["index"] <= len(rows)]
    irq_bad = [dict(dut=x, ref=y) for x, y in zip(dut_irqs, ref_irqs) if x != y]
    if len(dut_irqs) != len(ref_irqs):
        irq_bad.append(dict(dut=len(dut_irqs), ref=len(ref_irqs)))
    return {LOAD_MEM: result(load_events, load_bad),
            FFLAGS: result(fflag_events, fflag_bad),
            CSR_STATE: result(csr_events, csr_bad, uncompared=csr_skipped),
            TRAP: result(len(ref_traps), traps),
            TRAP_TVAL: result(len(ref_traps) + len(irq_tval), tvals + [dict(irq_tval=hex(t)) for t in irq_tval if t]),
            INTERRUPT: result(len(ref_irqs), irq_bad)}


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
            continue  # The R7 sampler unboxes operands, so its hit already means a boxed operand.
        elif classes.get(name, {}).get("status") not in SATISFIED:
            missing.add(name)
    if bin_id in baseline and count <= baseline[bin_id]:
        missing.add("OUTSIDE_COMPARE_WINDOW")
    return sorted(missing)
