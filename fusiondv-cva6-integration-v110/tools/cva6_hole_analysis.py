"""Source-backed WT hole inventory and backend admission for the pinned R3 scope."""
import argparse
import csv
import hashlib
import json
import re
import tomllib
from collections import Counter
from functools import lru_cache
from pathlib import Path

import cva6_campaign_wt as wt
from cva6_wt_capabilities import review_open_bin, indexed_predicate


HISTORY = "evidence/r3/auto-final"
AUDIT = "evidence/r3/audit-final"

# Semantic review of sampled points, applied only after matching the native
# covergroup and finding the point and its sample call in the pinned SV.
POINTS = {
    "atomic_cov": {
        "D E": "cp_region_capability cross_atomic_kind_region cross_aq_rl_main_ram",
        "D S A E": "cp_lrsc_permission_scenario",
    },
    "compressed_cov": {"D": "cross_c_alu_imm cross_c_alu_reg cp_c_ctrl_opcode"},
    "csr_cov": {
        "A": "cross_csr_legality", "D A": "cross_status_field_value",
        "A S": "cp_cache_access_kind cross_cache_csr_access_kind",
    },
    "d_ext_cov": {"D A": "cross_conv_opcode_boundary cp_d_conv_opcode"},
    "f_ext_cov": {"D A": "cross_conv_opcode_boundary"},
    "exception_cov": {
        "D A": "cp_load_exception_scenario cp_store_exception_scenario cp_tval_contract_scenario",
        "A": "cross_ecall_source_target", "D A E": "cp_priority_scenario",
    },
    "extra_isa_cov": {"D": "cp_exact_opcode cp_zbb_opcode"},
    "fence_t_cov": {
        "D": "cp_field_pattern cp_opcode0b",
        "D A": "cp_pad_class cp_pad_pattern",
        "S A": "cp_ceil_high_zero cp_ceil_relation cp_ceil_trigger cp_prefence_activity cp_observed_effect",
    },
    "fp_ctrl_cov": {"A": "cp_fp_csr", "D A": "cp_ftran_pattern"},
    "interrupt_cov": {
        "A E": "cp_selected_irq cp_priority_pending_set cp_external_irq_scenario cross_irq_source_scenario",
        "S A E": "cp_msip_eligibility_scenario",
    },
    "memory_map_cov": {
        "D E": "cp_access_type cp_boundary_address cp_region_window cross_boundary_access cross_window_boundary_access",
        "D A E": "cp_outcome cp_special_region_scenario", "E": "cp_bus_response",
    },
    "perf_cov": {"A": "cp_hpm_access", "S A": "cp_counter_scenario"},
    "pmp_cov": {"D A": "cp_pmp_permission_scenario", "D A E": "cp_fault_combination cp_selected_fault"},
    "privilege_cov": {"S A": "cp_mprv_clear cross_xret_mprv_clear"},
    "sv39_cov": {"D S A": "cp_mapping_visibility cp_sfence_scope", "D A": "cp_sv39_translation_scenario"},
    "trap_cov": {
        "D S A": "cp_tval_payload_class",
        "S A": "cross_mode_target_check",
        "S A E": "cp_cause cross_vectored_csr_cause",
    },
}
AXES = {"D": "data", "S": "sequence", "A": "architectural_state", "E": "environment"}
LIMITATIONS = {
    "PROVEN_SAMPLER_UNREACHABLE": "UNREACHABLE_PROVEN",
    "PROVEN_WT_DELEGATION_MASK": "UNREACHABLE_PROVEN",
    "HARNESS_LIMITATION": "NEEDS_HARNESS",
    "FAULT_SETUP_HOOK_REQUIRED": "NEEDS_HARNESS",
    "KNOWN_DEV_060": "BLOCKED_KNOWN_BUG",
    "KNOWN_ZEXT_H_DECODE_DEVIATION": "BLOCKED_KNOWN_BUG",
}
CONTRACTS = {
    wt.DATA: dict(backend="DRVFuzz", mode="PROFILE_EXPLORATION", relative_cost=1,
                  stimulus="Pinned RV64 FP conversion profile and binary, SDModel, capture_fflags",
                  oracle="ELF/manifest checks, WT versus Spike commit gate, exact native hit",
                  limits="No per-bin operand steering and no machine/supervisor CSR generation in this profile"),
    wt.SEQUENCE: dict(backend="Cascade", mode="PROFILE_EXPLORATION", relative_cost=1,
                      stimulus="Pinned Cascade program generator and its WT FP/sequence path",
                      oracle="ELF/manifest checks, WT versus Spike commit gate, exact native hit",
                      limits="No per-bin operand steering, privilege/trap/MMIO contracts require separate evidence"),
    wt.STATE: dict(backend="BMC", mode="EXACT_PROPERTY", relative_cost=3,
                   stimulus="Registered auto-eligible RTL proxy property with pinned module and solver",
                   oracle="Witness and ELF replay, WT versus Spike commit gate, exact native hit",
                   limits="Only the registered exact ID is eligible, no generic state or full-core proof"),
}
DRV = "riscv-tools/DRVFuzz-cva6-rv64imafdc/DRVFuzz"
CASCADE = "riscv-tools/cascade-meta/fuzzer/cascade"


@lru_cache(maxsize=1)
def backend_opcodes():
    root = wt.RELEASE
    profile = tomllib.loads((root / DRV / "configs/rv64_fusiondv_wt_fp.toml").read_text())["testcase_config"]
    flags = profile["random_config"]
    if profile["isa_base"] != "Rv64" or not flags["fp_conversions_only"] or not flags["capture_fflags"]:
        raise ValueError("Unexpected WT DRVFuzz FP profile")
    source = f"{DRV}/src/riscv_impls_vec.rs"
    whitelist = (root / source).read_text().split("if testcase_config.random_config.fp_conversions_only", 1)[1]
    cascade_source = f"{CASCADE}/util.py"
    pool = (root / cascade_source).read_text()
    encoder = (root / CASCADE / "cfinstructionclasses.py").read_text()
    opcode = r'"(fcvt\.[a-z]+\.[a-z]+)"'
    return {
        wt.DATA: (source, set(re.findall(opcode, whitelist.split("});", 1)[0]))),
        wt.SEQUENCE: (cascade_source, set(re.findall(opcode, pool)) & set(re.findall(opcode, encoder))),
    }


@lru_cache(maxsize=1)
def baseline():
    keys, scope, observed, validated = wt.checkpoint(False)
    seed = wt.RELEASE / "evidence/r3_seed/r2_validated_delta.json"
    delta = set(json.loads(seed.read_text()))
    if wt.sha(seed) != wt.R2_DELTA_SHA or len(delta) != 7 or not delta <= observed - validated:
        raise ValueError("R2 seed mismatch")
    validated.update(delta)
    root = wt.RELEASE / HISTORY
    summary = json.loads((root / "summary.json").read_text())
    if summary["baseline"] != [1664, 1619] or summary["denominator"] != 2020:
        raise ValueError("R3 initial checkpoint mismatch")
    for index, row in enumerate(summary["rounds"], 1):
        directory = root / f"round1wt_{index}"
        native = directory / "native_bins.json"
        if (row["round"] != index or json.loads((directory / "feedback.json").read_text()) != row
                or wt.sha(native) != row["evidence_sha256"]["native_bins.json"]):
            raise ValueError(f"R3 replay evidence mismatch in round {index}")
        hits = set(json.loads(native.read_text())["observed"])
        delta = wt.apply_feedback(scope, observed, validated, hits, row["gate"] == "PASS_SCOPED")
        if list(delta) != [row["observed_delta"], row["validated_delta"]]:
            raise ValueError(f"R3 delta mismatch in round {index}")
    if [len(observed), len(validated)] != summary["final"] or summary["final"] != [1664, 1621]:
        raise ValueError("R3 final coverage mismatch")
    return keys, scope, observed, validated


R6_ARM = "evidence/r6/r6-deterministic"
R6_NATIVE_SHA = {
    "round1wt_1": "5acdb51d044d2be52fcf3261779bbcf0a84d36854b023e90c6bcf70dcc5e61bb",
    "round1wt_2": "19d4aef2f1657ef049533649b83bf711d80ec8b85817b4d871b47c649822c4a5",
}


def baseline_r6():
    """Rebuild the R6 final state from the pinned R6 deterministic arm, checking every SHA."""
    keys, scope, observed, validated = (item.copy() for item in baseline())
    root = wt.RELEASE / R6_ARM
    for name, pin in R6_NATIVE_SHA.items():
        directory = root / name
        native = directory / "native_bins.json"
        row = json.loads((directory / "feedback.json").read_text())
        if wt.sha(native) != pin or row["evidence_sha256"]["native_bins.json"] != pin:
            raise ValueError(f"R6 evidence mismatch in {name}")
        hits = set(json.loads(native.read_text())["observed"])
        delta = wt.apply_feedback(scope, observed, validated, hits, row["gate"] == "PASS_SCOPED")
        if list(delta) != [row["observed_delta"], row["validated_delta"]]:
            raise ValueError(f"R6 delta mismatch in {name}")
    if (len(scope), len(observed), len(validated)) != (2020, 1664, 1623):
        raise ValueError("R6 final coverage mismatch")
    return keys, scope, observed, validated


R7_CHECKPOINT = wt.ROOT / "configs/wt_r7_checkpoint.json"
R7_SCOPE = wt.ROOT / "configs/wt_scope_r7.json"


def r7_exclusions():
    """Bins removed from the R7 denominator, each with a verified category. Empty if no scope file."""
    if not R7_SCOPE.is_file():
        return {}
    record = json.loads(R7_SCOPE.read_text())
    allowed = set(record["excludable_categories"])
    excluded = record["excluded"]
    if any(row["category"] not in allowed for row in excluded.values()):
        raise ValueError("R7 scope excludes a bin without an excludable category")
    return excluded


def baseline_r7():
    """Start from the R7 ledger on the R7 scope.

    Bins that kept their evidence stay validated and pending bins stay open. Bins verified as
    ignored or not applicable leave the denominator, and so leave observed and validated too.
    """
    keys, scope, observed, validated = baseline_r6()
    record = json.loads(R7_CHECKPOINT.read_text())
    kept, promoted = set(record["kept"]), set(record["promoted"])
    if not kept <= validated or not promoted <= observed or promoted & validated:
        raise ValueError("R7 checkpoint differs from the R6 state")
    excluded = set(r7_exclusions())
    if not excluded <= scope:
        raise ValueError("R7 scope excludes a bin outside the R6 applicable scope")
    return keys, scope - excluded, observed - excluded, (kept | promoted) - excluded


def numbered(source, match):
    return {"line": source.count("\n", 0, match.start()) + 1, "sv": match[0].strip()}


def fp_mask(evidence):
    if "cross_conv_opcode_boundary" not in evidence["point"]:
        return None
    opcode, edge = evidence["label"].split("_x_")
    edge_index = {"zero": 0, "min_in_range": 1, "max_in_range": 2,
                  "just_below_min_or_above_max": 3}.get(edge)
    function = next((r for r in evidence["sampler_regions"] if " bnd_mask(" in r["sv"]
                     and r["sv"].startswith("function")), None)
    if edge_index is None or function is None or opcode not in evidence["resolved_terms"]:
        return None
    body = function["sv"]
    if not ("m = '0" in body and "default: ;" in body and
            any("if (bm[k])" in c["sv"] for c in evidence["sample_calls"])):
        return None
    # WT S/D have a multiline FP-to-int arm and single-line int-to-FP
    # arms. Match the enum token from the exact native opcode declaration.
    token = f"I_{opcode}"
    first_arm = body.split("case (mn)", 2)[1].split(": begin", 1)[0]
    arm = re.search(rf"^[ \t]*{token}:[ \t]*begin[^\n]*\bend\b", body, re.M)
    if token in re.findall(r"\bI_FCVT_\w+\b", first_arm):
        emits = True
    elif arm:
        emits = f"m[{edge_index}]" in arm[0]
    else:
        emits = False
    return dict(opcode=token, mask_bit=edge_index, can_emit=emits, source_line=function["line"])


def sampler(source, meta, bin_id):
    group, point, label = bin_id.split(".", 2)
    block = re.search(rf"\bcovergroup\s+{re.escape(group)}\b.*?\bendgroup\b", source, re.S)
    if not block:
        raise ValueError(f"Missing covergroup for {bin_id}")
    header = re.search(rf"\b{re.escape(point)}\s*:\s*(?:coverpoint|cross)\b[^{{;]+", block[0])
    if not header:
        raise ValueError(f"Missing coverpoint/cross for {bin_id}")
    components = re.findall(r"\bcp_\w+", header[0].split(":", 1)[1]) if ": cross" in header[0] else []
    predicates = []
    declarations = {}
    for name in components or [point]:
        cp = re.search(rf"\b{re.escape(name)}\s*:\s*coverpoint\b((?:[^{{;(]|\([^)]*\))+)(?:\{{((?:[^{{}}]|\{{[^{{}}]*\}})*)\}})?",
                       block[0].removesuffix("endgroup").rstrip(), re.S)
        if not cp:
            continue
        predicates.append(f"{name} : coverpoint{cp[1]}".strip())
        declarations[name] = {}
        if cp[2]:
            for m in re.finditer(r"(?:\bbins|`CVA6_COV_NA_BINS)\s+(\w+)(\[\])?\s*=\s*([^;]+);", cp[2]):
                absolute = block.start() + cp.start(2) + m.start()
                declarations[name][m[1]] = dict(
                    expression=m[3], array=bool(m[2]), line=source.count("\n", 0, absolute) + 1)
    parts = label.split("_x_") if components else [label]
    terms = {}
    term_details = []
    for name, part in zip(components or [point], parts):
        indexed = re.fullmatch(r"(\w+)\[(\d+)\]", part)
        declaration = declarations.get(name, {}).get(indexed[1] if indexed else part)
        if declaration is None or declaration["array"] != bool(indexed):
            continue
        value = declaration["expression"]
        if indexed:
            value = indexed_predicate(point, value, int(indexed[2]), source)
        if value is not None:
            terms[part] = value
            term_details.append(dict(coverpoint=name, label=part, value=value, **declaration))
    # Include enclosing sampler functions with gating and signal definitions.
    # Report only functions that feed this covergroup or are called by its module.
    calls = [numbered(source, m) for m in re.finditer(
        rf"^[^\n]*\b{re.escape(group)}_i\.sample\s*\([^;]+;", source, re.M)]
    functions = list(re.finditer(r"^[ \t]*(?:function\b.*?\bendfunction\b|task\b.*?\bendtask\b)",
                                 source, re.M | re.S))
    processes = list(re.finditer(r"^[ \t]*always(?:_ff|_comb)?\b.*?(?=^[ \t]*(?:always\b|always_ff\b|"
                            r"always_comb\b|endmodule\b)|\Z)", source, re.M | re.S))
    direct = [m for m in [*functions, *processes] if any(c["sv"] in m[0] for c in calls)]
    # Include local callers and helpers of direct sampler regions, e.g. bnd_mask
    # for FCVT and boundary_index for the address sampler.
    regions = {m.start(): m for m in direct}
    for match in functions:
        names = re.findall(r"\b(\w+)\s*\(", match[0].split(";", 1)[0])
        if names and any(re.search(rf"\b{names[0]}\s*\(", m[0]) for m in direct):
            regions[match.start()] = match
    callers = [*functions, *processes]
    while True:
        prior = len(regions)
        for match in functions:
            if match.start() not in regions:
                continue
            names = re.findall(r"\b(\w+)\s*\(", match[0].split(";", 1)[0])
            if names:
                for caller in callers:
                    if re.search(rf"\b{names[0]}\s*\(", caller[0]):
                        regions[caller.start()] = caller
        if prior == len(regions):
            break
    proof = [numbered(source, regions[start]) for start in sorted(regions)]
    return dict(point=header[0].strip(), components=predicates, label=label,
                resolved_terms=terms, term_details=term_details, all_terms_resolved=len(term_details) == len(parts),
                cross_constraints=[dict(line=source.count("\n", 0, block.start() + m.start()) + 1,
                                        sv=m[0])
                                   for m in re.finditer(r"(?:ignore_bins|`CVA6_COV_NA_BINS)\s+\w+[^;]*;",
                                                        block[0])
                                   if m.start() >= header.end()
                                   and not re.search(r"\w+\s*:\s*(?:coverpoint|cross)\b",
                                                     block[0][header.end():m.start()])],
                clock="posedge cif.clk" if any("always `CVA6_COV_EDGE" in r["sv"] for r in proof) else None,
                line=int(meta["l"]), declaration=source.splitlines()[int(meta["l"]) - 1].strip(),
                sample_calls=calls, sampler_regions=proof)


@lru_cache(maxsize=1)
def inventory():
    keys, scope, observed, validated = baseline()
    audit = wt.RELEASE / AUDIT
    prior = {r["bin"]: r for r in wt.table((audit / "missing_validated.tsv").read_bytes())}
    families = {r["bin"]: r for r in wt.table((audit / "data_family_provenance.tsv").read_bytes())}
    if len(prior) != 401 or set(prior) - validated != scope - validated:
        raise ValueError("R2/R3 exact hole sets disagree")
    source_cache = {}
    holes = {}
    for bin_id in sorted(scope - validated):
        old = prior[bin_id]
        key = keys[bin_id]
        meta = dict(field.split("\x02", 1) for field in key.split("\x01") if field)
        filename = Path(meta["f"]).name
        location = f"src/cov/{filename}"
        if location not in source_cache:
            path = wt.CVA6 / location
            source_cache[location] = wt.sha(path), path.read_text()
        digest, source = source_cache[location]
        key_digest = hashlib.sha256(key.encode()).hexdigest()
        if (digest != old["sampler_sha256"] or key_digest != old["native_key_sha256"]
                or meta["l"] != old["line"]):
            raise ValueError(f"Source or native key mismatch for {bin_id}")
        evidence = sampler(source, meta, bin_id)
        if evidence["declaration"] != old["declaration"]:
            raise ValueError(f"R3 declaration mismatch for {bin_id}")
        evidence["fp_mask"] = fp_mask(evidence)
        point = bin_id.split(".")[1]
        axes = next(([AXES[tag] for tag in tags.split()] for tags, names in
                     POINTS.get(Path(filename).stem, {}).items() if point in names.split()), [])
        if not evidence["sample_calls"]:
            axes = []
        oracle = "OBSERVED_UNVALIDATED" if bin_id in observed else "UNOBSERVED"
        status = LIMITATIONS.get(old["disposition"], "UNKNOWN")
        if status == "UNREACHABLE_PROVEN" and old["prior_sampler_matches"] != "1":
            status = "UNKNOWN"
        if evidence["fp_mask"] is not None and not evidence["fp_mask"]["can_emit"]:
            status = "UNREACHABLE_PROVEN"
        if status == "UNREACHABLE_PROVEN" and bin_id in observed:
            status = "UNKNOWN"
        entry = dict(id=bin_id, native_key_sha256=key_digest, native_metadata=meta,
                     source=location, sampler_sha256=digest, evidence_id=f"{location}:{meta['l']}@{digest[:12]}",
                     sampler=evidence, axes=axes, axis_confidence="SOURCE_REVIEW" if axes else "UNKNOWN",
                     oracle=oracle, status=status, prior_disposition=old["disposition"],
                     reachability=("OBSERVED" if bin_id in observed else
                                   "SAMPLER_OR_WT_LIMIT" if status == "UNREACHABLE_PROVEN" else "UNKNOWN"),
                     controllability="UNKNOWN", prior_evidence=old["prior_evidence"],
                     prior_rationale=old["rationale"], prior_runtime_evidence=old["prior_runtime_evidence"],
                     priority="ORACLE_REVIEW" if bin_id in observed else "STIMULUS_REVIEW",
                     r2_routes=old["supported_routes"].split(",") if old["supported_routes"] else [],
                     data_provenance=families.get(bin_id))
        entry["candidates"] = candidates(entry)
        entry["candidate_evidence"] = {action: backend_opcodes()[action][0]
                                       if action in backend_opcodes()
                                       else "tools/cva6_state_proxy_v120.py:PROPERTIES"
                                       for action in entry["candidates"]}
        if entry["candidates"]:
            entry["controllability"] = "PROFILE_EXPLORATION"
            if status == "UNKNOWN":
                entry["status"] = "EXPERIMENTAL"
        elif (status == "UNKNOWN" and filename == "compressed_cov.sv"
              and point == "cp_c_ctrl_opcode" and evidence["all_terms_resolved"]):
            entry["status"] = "NEEDS_GENERATOR"
        entry["blocked_or_limit_reason"] = describe_limit(entry)
        if point == "cross_c_alu_imm" and evidence["label"] in {"c_nop_x_min_legal", "c_nop_x_max_legal"}:
            entry["blocked_or_limit_reason"] = (
                "SV nop_imm ignore_bins intersects this exact pair, yet the pinned native table includes it. "
                "Reconcile the instrumented cross before proposing stimulus.")
        entry["r4_style_status"] = entry["status"]
        entry["requirements"] = review_open_bin(entry)
        reviewed = entry["requirements"]
        if entry["status"] == "UNKNOWN" and reviewed["status"] != "UNKNOWN":
            entry["status"] = reviewed["status"]
            entry["blocked_or_limit_reason"] = reviewed["reason"]
            if entry["status"] == "UNREACHABLE_PROVEN":
                entry["reachability"] = "SAMPLER_OR_WT_LIMIT"
        holes[bin_id] = entry
    return holes


def candidates(entry):
    if entry["status"] in {"UNREACHABLE_PROVEN", "BLOCKED_KNOWN_BUG", "NEEDS_HARNESS"}:
        return []
    bin_id = entry["id"]
    out = []
    sv = entry["sampler"]
    if (entry["source"] in {"src/cov/d_ext_cov.sv", "src/cov/f_ext_cov.sv"}
            and sv["all_terms_resolved"] and sv["sample_calls"]):
        if sv["fp_mask"] and sv["fp_mask"]["can_emit"]:
            opcode = sv["fp_mask"]["opcode"].removeprefix("I_").lower().replace("_", ".")
            out.extend(action for action, (_, opcodes) in backend_opcodes().items() if opcode in opcodes)
        elif (sv["point"].startswith("cp_d_conv_opcode") and
              sv["label"] in {"FCVT_D_S", "FCVT_S_D"}):
            opcode = sv["label"].lower().replace("_", ".")
            if opcode in backend_opcodes()[wt.SEQUENCE][1]:
                out.append(wt.SEQUENCE)
    prop = wt.state.PROPERTIES.get(bin_id)
    if prop and prop.auto_eligible:
        out.append(wt.STATE)
    return out


def describe_limit(entry):
    status = entry["status"]
    if status == "UNREACHABLE_PROVEN":
        return ("Pinned sampler cannot emit this case in WT. See sampler predicate and prior evidence. "
                "Keep the native ID in scope.")
    if status == "NEEDS_HARNESS":
        return "Active WT needs an external stimulus, fault setup, or observation hook. See prior evidence."
    if status == "BLOCKED_KNOWN_BUG":
        return "Known deviation blocks validation. Preserve exact raw-hit and oracle status separately."
    if status == "NEEDS_GENERATOR":
        return "Exact opcode/register/immediate-class targeting needs a verified generator contract."
    if status == "EXPERIMENTAL":
        return "Pinned profile can explore this case. Exact operand steering and validated hit are unproven."
    return "Source identifies the sampled condition. End-to-end reachability and executable targeting remain unresolved."


def preflight(action, target=None):
    for path, pin in wt.REPLAY_SHA.items():
        if wt.sha(path) != pin:
            raise ValueError(f"Replay binary SHA mismatch: {path.name}")
    if action == wt.STATE:
        wt.state.preflight(wt=True, target=target)
    else:
        wt.generators.preflight(action, wt_data=action == wt.DATA)


def summarize(holes):
    return dict(total=len(holes),
                r4_statuses=Counter(h["r4_style_status"] for h in holes.values()),
                unresolved_labels=sum(not h["sampler"]["all_terms_resolved"] for h in holes.values()),
                oracle_requirements=Counter(h["requirements"]["oracle"] for h in holes.values()),
                oracle=Counter(h["oracle"] for h in holes.values()),
                statuses=Counter(h["status"] for h in holes.values()),
                axes=Counter(axis for h in holes.values() for axis in h["axes"]),
                routes=Counter(action for h in holes.values() for action in h["candidates"]),
                old_unmapped=sum(not h["r2_routes"] for h in holes.values()),
                old_unmapped_status=Counter(h["status"] for h in holes.values() if not h["r2_routes"]),
                multi_backend=sum(len(h["candidates"]) > 1 for h in holes.values()),
                oracle_queue=sorted(h["id"] for h in holes.values() if h["priority"] == "ORACLE_REVIEW"))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    modes = parser.add_subparsers(dest="mode", required=True)
    explain = modes.add_parser("explain-hole")
    explain.add_argument("bin")
    audit = modes.add_parser("audit-capabilities")
    audit.add_argument("--output", type=Path)
    audit.add_argument("--tsv", type=Path)
    audit.add_argument("--preflight", action="store_true")
    args = parser.parse_args()
    holes = inventory()
    if args.mode == "explain-hole":
        if args.bin not in holes:
            parser.error("not an exact hole at the final R3 WT checkpoint")
        print(json.dumps(holes[args.bin], indent=2))
        return
    summary = summarize(holes)
    if args.preflight:
        results = {}
        for action in wt.ACTIONS.values():
            targets = [h["id"] for h in holes.values() if action in h["candidates"]]
            if not targets:
                results[action] = {"status": "UNKNOWN", "reason": "No supported remaining target"}
                continue
            try:
                preflight(action, targets[0])
                results[action] = {"status": "READY", "mode": CONTRACTS[action]["mode"],
                                   "executable": True, "target_count": len(targets)}
            except (ValueError, OSError) as exc:
                results[action] = {"status": "NEEDS_HARNESS", "executable": False, "reason": str(exc)}
        summary["preflight"] = results
    if args.output:
        args.output.write_text(json.dumps(dict(summary=summary, contracts=CONTRACTS, holes=holes),
                                          indent=2) + "\n", encoding="utf-8")
    if args.tsv:
        fields = ("id", "source", "line", "sampler_sha256", "native_key_sha256", "clock", "axes", "status",
                  "reachability", "oracle", "resolved", "term_details", "cross_constraints",
                  "requirements", "candidates")
        with args.tsv.open("w", encoding="utf-8", newline="") as stream:
            writer = csv.writer(stream, delimiter="\t", lineterminator="\n")
            writer.writerow(fields)
            for hole in holes.values():
                sv = hole["sampler"]
                writer.writerow([hole["id"], hole["source"], sv["line"], hole["sampler_sha256"],
                                 hole["native_key_sha256"], sv["clock"], ",".join(hole["axes"]),
                                 hole["status"], hole["reachability"], hole["oracle"], sv["all_terms_resolved"],
                                 json.dumps(sv["term_details"]), json.dumps(sv["cross_constraints"]),
                                 json.dumps(hole["requirements"]), ",".join(hole["candidates"])])
    print(json.dumps(summary, indent=2))


if __name__ == "__main__":
    main()
