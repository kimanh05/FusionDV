"""Compile source-linked specification and historical evidence for CVA6 WT."""
import argparse
import csv
import hashlib
import io
import json
import re
import zipfile
from pathlib import Path, PurePosixPath

VERSION = "wt-evidence/1"
SOURCES = {
    "COV": ("Pasted text(20261106-012445).txt", "Cov ID"),
    "FL": ("Pasted markdown (2)(2).md", "ID"),
    "TP": ("Pasted markdown (3).md", "Test ID"),
}


def digest(data):
    return hashlib.sha256(data).hexdigest()


def encoded(value):
    return (json.dumps(value, sort_keys=True, ensure_ascii=False, indent=2) + "\n").encode()


def ids(value, prefix):
    return sorted({f"{prefix}-{int(n):03d}" for n in
                   re.findall(rf"(?<![\w-]){prefix}\s*-\s*(\d+)(?![\w-])", value, re.I)})


def markdown_cells(line):
    cells = re.split(r"(?<!\\)((?:\\\\)*)\|", line.strip())
    values = [cells[0]]
    for slashes, cell in zip(cells[1::2], cells[2::2]):
        values[-1] += slashes
        values.append(cell)
    if line.lstrip().startswith("|"):
        values.pop(0)
    if len(values) > 1 and not values[-1].strip():
        values.pop()
    return [re.sub(r"\\([|\\])", r"\1", cell).strip() for cell in values]


def markdown_rows(lines, start, prefix, width):
    buffer = ""
    for line_no, line in enumerate(lines[start:], start + 1):
        if (re.match(rf"\s*\|?\s*\**{prefix}\s*-\s*\d+\b", line, re.I)
                or (buffer and len(markdown_cells(buffer)) == width and line.lstrip().startswith("|")
                    and len(markdown_cells(line)) == width)):
            if buffer:
                yield row_no, markdown_cells(buffer)
            buffer, row_no = line, line_no
        elif buffer and line.strip():
            buffer += "\n" + line
        elif buffer:
            yield row_no, markdown_cells(buffer)
            buffer = ""
    if buffer:
        yield row_no, markdown_cells(buffer)


def tsv_rows(reader):
    while True:
        start = reader.line_num + 1
        row = next(reader, None)
        if row is None:
            return
        if row:
            yield start, row


def load_document(path, prefix, key):
    raw = path.read_bytes()
    content = raw.decode("utf-8-sig")
    if path.suffix.lower() == ".md":
        lines = content.splitlines()
        start = next(i for i, line in enumerate(lines[:-1])
                     if key in [cell.strip("* ") for cell in markdown_cells(line)]
                     and all(re.fullmatch(r":?-{3,}:?", cell) for cell in markdown_cells(lines[i+1])))
        header = markdown_cells(lines[start])
        rows = markdown_rows(lines, start + 2, prefix, len(header))
    else:
        reader = csv.reader(io.StringIO(content, newline=""), delimiter="\t", strict=True)
        header = next(reader)
        rows = tsv_rows(reader)
    header = [cell.strip("* ") for cell in header]
    if len(set(header)) != len(header) or key not in header:
        raise ValueError(f"Invalid header in {path.name}")
    sha = digest(raw)
    records = {}
    for line, cells in rows:
        if len(cells) != len(header):
            raise ValueError(f"Wrong column count in {path.name}:{line}")
        fields = dict(zip(header, cells))
        identity = ids(fields[key], prefix)
        if not identity and prefix == "TP" and fields[key].startswith("Global Co-simulation Convention:"):
            identity = ["TP-GLOBAL"]
        if len(identity) != 1 or identity[0] in records:
            raise ValueError(f"Invalid or duplicate ID in {path.name}:{line}")
        records[identity[0]] = dict(fields=fields, source=dict(file=path.name, line=line, sha256=sha))
    if not records:
        raise ValueError(f"No records in {path.name}")
    return records


def crosswalk(documents, holes):
    rows = {}
    by_native = {key: [] for key in holes}
    for cov, record in documents["COV"].items():
        fields = record["fields"]
        fl = ids(fields["Feature ID"], "FL")
        tp = ids(fields["Testplan ID"], "TP")
        links = [dict(id=key, present=key in documents[prefix])
                 for prefix, keys in (("FL", fl), ("TP", tp)) for key in keys]
        for link in links:
            if link["id"].startswith("TP-") and link["present"]:
                tp_fields = documents["TP"][link["id"]]["fields"]
                link["shared_feature_ids"] = sorted(set(fl) & set(ids(tp_fields["Feature ID"], "FL")))
        points = {part.strip().split()[0] for part in fields["Coverpoint / Cross"].split(";") if part.strip()}
        group = fields["Covergroup Name"].strip()
        mapped = {}
        for native_id, hole in holes.items():
            native_group, point, _ = native_id.split(".", 2)
            sampler = hole.get("sampler") or {}
            components = {match for item in sampler.get("components", [])
                          for match in re.findall(r"(\w+)\s*:\s*coverpoint\b", item)}
            overlap = sorted(points & ({point} | components))
            if group == native_group and overlap:
                mapped[native_id] = dict(status="partial", shared_points=overlap,
                                         rtl=hole.get("evidence_id"), sampler_sha256=hole.get("sampler_sha256"),
                                         reason="Shared group and point names; cross-DUT predicate equivalence unverified.")
                by_native[native_id].append(cov)
        rows[cov] = dict(links=links, native=mapped, status="partial" if mapped else "unmapped")
    return dict(version=VERSION, comparison="VtCPU cv64a6_sc_imafdc_sv39_wb vs CVA6 PULP WT R3-final",
                verified=[], by_cov=rows, by_native=by_native)


def history_records(names, read, origin, native_ids):
    paths = set(names)
    for name in sorted(paths):
        p = PurePosixPath(name)
        if not re.fullmatch(r"(?:runs|evidence)/.+/round1wt_\d+/feedback\.json", name):
            continue
        if any(re.search(r"(?:^|[-_])(?:held[-_]?out|blind|c70|e0)(?:$|[-_])", part, re.I)
               for part in p.parts):
            continue
        campaign = p.parent.parent
        config_name, summary_name = (str(campaign / f) for f in ("campaign_config.json", "summary.json"))
        if not {config_name, summary_name} <= paths:
            continue
        try:
            raw = read(name)
            row = json.loads(raw)
            config_raw, summary_raw = read(config_name), read(summary_name)
            config, summary = json.loads(config_raw), json.loads(summary_raw)
            scope = summary.get("scope")
            if (config.get("mode") not in {"smoke", "campaign"} or scope not in {"WT_STAGE_F", "WT_R3_FINAL"}
                    or summary.get("denominator") != 2020 or row.get("round") != int(p.parent.name.split("_")[-1])
                    or row not in summary.get("rounds", [])
                    or bool(config.get("post_r3")) != (scope == "WT_R3_FINAL")):
                continue
        except (ValueError, TypeError, OSError, AttributeError):
            continue
        def artifact(relative):
            key = str(p.parent / relative)
            if key in paths:
                try:
                    data = read(key)
                    if digest(data) == (row.get("evidence_sha256") or {}).get(relative):
                        value = json.loads(data)
                        return value if isinstance(value, dict) else {}
                except (ValueError, OSError):
                    pass
            return {}
        def delta(field):
            value = row.get(field)
            if isinstance(value, list) and all(isinstance(x, str) and x in native_ids for x in value):
                return value
            return None
        plan = artifact("plan.json")
        testcase = artifact("generator/generated/testcase.json")
        targets = [row.get("state_target"), (row.get("agent_plan") or {}).get("target_id"), testcase.get("target"),
                   (plan.get("state_binding") or {}).get("target")]
        target_ids = sorted({key for key in targets if isinstance(key, str) and key in native_ids})
        yield dict(run_id="RUN-" + digest(encoded(row))[:16], scope=scope, baseline=summary.get("baseline"),
                   backend=row.get("action"), target_ids=target_ids or None,
                   observed_delta=delta("observed_delta"),
                   validated_delta=delta("validated_delta") if row.get("gate") == "PASS_SCOPED" else None,
                   gate=row.get("gate"), status=row.get("status"), error=row.get("error"),
                   seconds=row.get("seconds"), cycles=row.get("cycles"), elf_sha256=row.get("elf_sha256"),
                   testcase_params={k: testcase[k] for k in ("seed", "profile", "round", "instructions",
                                                             "operand", "result", "fflags", "offset")
                                    if k in testcase and isinstance(testcase[k], (int, str))} or None,
                   sources=[dict(origin=origin, path=name, sha256=digest(raw),
                                 config_sha256=digest(config_raw), summary_sha256=digest(summary_raw))])


def compile_index(inputs, inventory, archive, history_roots=()):
    documents = {prefix: load_document(inputs / name, prefix, key)
                 for prefix, (name, key) in SOURCES.items()}
    inventory_raw = inventory.read_bytes()
    audit = json.loads(inventory_raw)
    holes = audit["holes"]
    with zipfile.ZipFile(archive) as z:
        native = z.read("evidence/wt_stage_f/frozen_policy.tsv").decode("utf-8-sig")
        native_ids = {row["bin"] for row in csv.DictReader(io.StringIO(native), delimiter="\t")
                      if row["decision"] == "include"}
        attempts = list(history_records(z.namelist(), z.read, archive.name, native_ids))
    for history_root in history_roots:
        names = [p.relative_to(history_root).as_posix() for branch in ("runs", "evidence")
                 for p in (history_root / branch).rglob("*.json")
                 if p.resolve().is_relative_to(history_root.resolve()) and p.is_file()]
        attempts.extend(history_records(names, lambda name: (history_root / name).read_bytes(),
                                        history_root.name, native_ids))
    unique = {}
    for attempt in attempts:
        key = (attempt["run_id"], attempt["scope"], tuple(attempt["baseline"] or ()))
        if key in unique:
            unique[key]["sources"].extend(attempt["sources"])
        else:
            unique[key] = attempt
    return dict(version=VERSION, documents=documents, crosswalk=crosswalk(documents, holes),
                inventory_sha256=digest(inventory_raw), holes=holes, contracts=audit["contracts"],
                history=list(unique.values()))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for key in ("inputs", "inventory", "archive", "output"):
        parser.add_argument("--" + key, type=Path, required=True)
    parser.add_argument("--history-root", type=Path, action="append", default=[])
    args = parser.parse_args()
    value = compile_index(args.inputs, args.inventory, args.archive, args.history_root)
    data = encoded(value)
    with args.output.open("xb") as output:
        output.write(data)
    print(digest(data))


if __name__ == "__main__":
    main()

