from pathlib import Path
from collections import Counter
import csv
import hashlib
import io
import json
import re
import tarfile

HERE = Path(__file__).resolve().parent
AUDIT = HERE.parent / "FusionDV_Work_20261105" / "reaudit"
WT = AUDIT / "followup_wt"
ORIGINAL = HERE / "CVA6_Functional_Coverage_Detailed_Cross_Report_20261103(1).html"
OUTPUT = HERE / "CVA6_Functional_Coverage_Detailed_Cross_Report_20261105_WT.html"
RELEASE = HERE / "FusionDV_Mentor_20261106.tar.gz"


def tsv(data):
    return list(csv.DictReader(io.StringIO(data.decode("utf-8-sig")), delimiter="\t"))


def native(data):
    rows = {}
    for line in data.decode("utf-8").splitlines():
        if not line.startswith("C '"):
            continue
        key, count = line[3:].rsplit("' ", 1)
        fields = dict(part.split("\x02", 1) for part in key.split("\x01") if part)
        bin_id = fields["h"]
        assert bin_id not in rows
        rows[bin_id] = (key, int(count), fields)
    return rows


def source_ref(path):
    return path.split("cva6-pulp-v1.0.0/")[-1]


original = ORIGINAL.read_text(encoding="utf-8-sig")
style = re.search(r"<style>(.*?)</style>", original, re.S)[1]
old = json.loads(re.search(r'<script type="application/json" id="DATA">(.*?)</script>', original, re.S)[1])
with tarfile.open(WT / "wt_evidence.tar.gz") as archive:
    snapshot = {
        name: archive.extractfile("wt_followup_20261105_f/" + name).read()
        for name in ("observed.dat", "validated.dat", "frozen_policy.tsv")
    }
policy = {row["bin"]: row["decision"] for row in tsv(snapshot["frozen_policy.tsv"])}
assert policy == {row["bin"]: row["decision"] for row in tsv((WT / "frozen_policy.tsv").read_bytes())}
observed, validated = [native(snapshot[name]) for name in ("observed.dat", "validated.dat")]
assert observed.keys() == validated.keys() == policy.keys()
assert all(observed[k][0] == validated[k][0] and observed[k][1] >= validated[k][1] >= 0 for k in policy)
audit = {row["bin"]: row for row in tsv((AUDIT / "audit_479.tsv").read_bytes())}
review = {row["bin"]: row for row in tsv((WT / "audit_280_final.tsv").read_bytes())}
credits = {row["bin"]: row for row in tsv((WT / "new_hits_verified.tsv").read_bytes())}
remaining = {row["bin"]: (int(row["observed_count"]), int(row["validated_count"]))
             for row in tsv((WT / "remaining.tsv").read_bytes())}
assert remaining == {k: (observed[k][1], 0) for k in policy if policy[k] == "include" and not validated[k][1]}
assert Counter(audit[k]["classification"] for k in policy if policy[k] == "exclude") == {
    "NATIVE_IGNORE": 6, "CONFIRMED_NA": 193}
assert len(review) == 280 and all(policy[k] == "include" for k in review)
assert len(credits) == 216 and sum(int(x["observed_delta"]) for x in credits.values()) == 13

# Source declarations are used only to name the members of a cross. Membership and
# all metrics come from the native records above, never from a Cartesian product.
with tarfile.open(RELEASE) as archive:
    sources = {
        member.name.split("cva6-pulp-v1.0.0/")[-1]: archive.extractfile(member).read()
        for member in archive if "/src/cov/" in member.name and member.name.endswith(".sv")
    }
    with_oss = archive.extractfile("./evidence/preflight-with-oss.log").read().decode()
    cover_log = archive.extractfile("./evidence/smoke-final/orchestrator_v116/final-live-state/generator/cover.log").read().decode()

bins = []
crosses = {}
for bin_id in sorted(policy):
    group, point, leaf = bin_id.split(".", 2)
    key, hits, fields = observed[bin_id]
    val = validated[bin_id][1]
    ref = source_ref(fields["f"])
    src = ref + ":" + fields["l"] + ":" + fields["n"]
    prior = audit.get(bin_id, {})
    followup = review.get(bin_id, {})
    credit = credits.get(bin_id)
    if credit:
        assert hashlib.sha256(key.encode()).hexdigest() == credit["native_key_sha256"]
        assert val > 0 and policy[bin_id] == "include"
    kind = "cross" if point.startswith(("cross_", "cx_")) else "coverpoint"
    sv = sources.get(ref)
    declaration = None
    if sv:
        declaration = re.search(r"\b" + re.escape(point) + r"\s*:\s*cross\s+([^;{]+)", sv.decode("utf-8"))
        if declaration:
            kind = "cross"
    if kind == "cross":
        declaration_text = ""
        if declaration:
            declaration_text = re.split(r"\biff\s*\(", declaration[1], maxsplit=1)[0].strip()
        cross = crosses.setdefault(group + "." + point, {"members": declaration_text, "source": src})
        if declaration_text:
            cross["members"] = declaration_text
    status = ("excluded" if policy[bin_id] == "exclude" else
              "validated" if val else "observed" if hits else "missing")
    note = {
        "validated": "Native key có count validated dương trong snapshot WT.",
        "observed": "Có event RTL. Chưa có credit validation cho exact bin.",
        "missing": "Không có event trong snapshot WT. Chưa xác định nguyên nhân riêng cho bin này.",
        "excluded": prior.get("previous_explanation", ""),
    }[status]
    if followup:
        note += " " + followup["rationale"]
    bins.append(dict(id=bin_id, group=group, point=point, leaf=leaf, kind=kind, observed=hits,
                     validated=val, status=status, source=src, note=note,
                     reason=followup.get("category") or prior.get("classification", ""),
                     audit=followup.get("evidence") or prior.get("refs", ""),
                     runtime=followup.get("runtime_result", ""),
                     predicate=prior.get("condition", ""), credit=credit))
assert Counter(row["status"] for row in bins) == dict(excluded=199, validated=1612, observed=52, missing=356)
tests = tsv((WT / "tests_verified.tsv").read_bytes())
assert len(tests) == 38 and sum(row["test"].endswith("_negative") for row in tests) == 19
group_info = {name: {k: row[k] for k in ("category", "focus")}
              for name, row in old["group_info"].items() if name in {b["group"] for b in bins}}
data = dict(bins=bins, crosses=crosses, groupInfo=group_info, tests=tests,
            hpd=json.loads((WT / "hpd_smoke.json").read_bytes()), coverLog=cover_log.strip(),
            preflight=with_oss.strip(),
            auto=json.loads((HERE / "AUTO_PLAN_DEMO.json").read_bytes()),
            hashes={k: hashlib.sha256(v).hexdigest() for k, v in snapshot.items()})
template = (HERE / "wt_report_template.html").read_text(encoding="utf-8")
payload = json.dumps(data, ensure_ascii=False, separators=(",", ":")).replace("<", r"\u003c")
OUTPUT.write_text(template.replace("/* ORIGINAL_STYLE */", style).replace("/* WT_DATA */", payload), encoding="utf-8")
print(f"{OUTPUT.name}: {len(bins)} bins, {len({b['group'] for b in bins})} groups, {len(crosses)} crosses")
print(Counter(row["status"] for row in bins))
print(Counter(audit[k]["classification"] for k in policy if policy[k] == "exclude"))
print({k: v for k, v in crosses.items() if not v["members"]})
