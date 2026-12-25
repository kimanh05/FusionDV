#!/usr/bin/env python3
"""Turn the audit verdicts into the credit ledger and the R7 checkpoint.

Nothing is subtracted here. A bin leaves the credit only if a human decides so.
Promotion needs a dedicated verdict file, so the audit alone cannot add a bin.
"""
import collections
import csv
import json
from pathlib import Path

R = Path.home() / "fusiondv-r7-wip"
PROMOTIONS = {
    "cg_f_ext_conv.cross_conv_opcode_boundary.FCVT_S_WU_x_max_in_range":
        (R / "r7/oracles/fcvt_s_wu_max/promotion.json", "PROMOTABLE"),
}
REASON = {
    "cg_sv39": "Lấy mẫu ở PTW/TLB, không gắn với commit; Spike không ghi page walk",
    "cg_csr": "CSR cache tùy biến 0x7C0/0x7C1 nằm ngoài ISA của Spike",
    "cg_perf": "Cần đọc giá trị counter HPM; Spike không có tham chiếu",
    "cg_memory_map": "Vùng control 0x02010000 khác giữa DUT và Spike, hoặc chỉ có trong lần chạy bị loại",
    "cg_superscalar": "Sự kiện vi kiến trúc (issue, retire, mispredict), không có tham chiếu",
    "cg_reset_boot": "Lấy mẫu trước cửa sổ so sánh",
    "cg_interrupt": "Chỉ hit ở boot, trước cửa sổ so sánh",
    "cg_pmp": "Chỉ có trong lần chạy bị loại (NA4)",
    "cg_fence": "Chỉ có trong lần chạy bị loại",
    "cg_fence_t": "Lệnh tùy biến fence.t, không có tham chiếu",
}


def main():
    ledger = json.loads((R / "r7/audit_result/ledger.json").read_text())
    results, eligible = ledger["results"], ledger["new_eligible"]
    prov = json.loads((R / "r7/provenance/credit_provenance.json").read_text())
    delta = json.loads((R / "r7/sampler_delta/result.json").read_text())["rows"]
    lost_hit = collections.defaultdict(set)
    for row in delta:
        for name, (before, after) in row.get("delta", {}).items():
            if before and not after:
                lost_hit[name].update(row["ids"])
    replaced = {}
    for name, row in results.items():
        credit = set(prov["bins"][name].get("credit_elfs") or [])
        if credit and credit <= lost_hit.get(name, set()):
            replaced[name] = dict(old_evidence=sorted(credit), new_evidence=row["example"], verdict=row["verdict"])
    only_new = {name: dict(old_first_credit=(row.get("old") or {}).get("first_credit_kinds"), new_evidence=row["example"],
                           old_evidence_invalid=name in replaced)
                for name, row in results.items()
                if row["verdict"] == "KEEP" and row["example"] and all(e.startswith("r7:") for e in row["example"])
                and row["supporters"] == len(row["example"])}
    kept = sorted(k for k, v in results.items() if v["verdict"] == "KEEP")
    pending = sorted(k for k, v in results.items() if v["verdict"] == "PENDING")
    revoked = sorted(k for k, v in results.items() if v["verdict"] == "NO_HIT")
    promoted = []
    for name, (path, expected) in PROMOTIONS.items():
        record = json.loads(path.read_text())
        if record["verdict"] == expected and record["target"] == name and name in eligible:
            promoted.append(name)
    awaiting = sorted(set(eligible) - set(promoted))
    groups = collections.Counter(k.split(".")[0] for k in pending)
    out = R / "r7/audit_result"
    summary = dict(r6_validated=len(results), kept=len(kept), pending=len(pending), revoked=len(revoked), promoted=promoted,
                   evidence_replaced=replaced, kept_only_by_new_r7_evidence=only_new, awaiting_decision=awaiting,
                   count_keeping_pending=len(results) + len(promoted), count_proven_only=len(kept) + len(promoted),
                   pending_by_group={k: dict(bins=v, reason=REASON.get(k)) for k, v in groups.most_common()},
                   pending_reasons=collections.Counter(results[k]["reason"] for k in pending).most_common())
    (out / "credit_ledger.json").write_text(json.dumps(summary, indent=1, ensure_ascii=False))
    with open(out / "pending_bins.tsv", "w", newline="") as handle:
        writer = csv.writer(handle, delimiter="\t")
        writer.writerow(["bin", "reason", "old_stage", "old_layer", "old_manual", "old_first_credit_kinds", "required_classes"])
        for name in pending:
            row, old = results[name], results[name].get("old", {})
            writer.writerow([name, row["reason"], old.get("stage"), old.get("origin_layer"), old.get("manual"),
                             ",".join(old.get("first_credit_kinds") or []), ",".join(row["required"])])
    config = R / "fusiondv-cva6-integration-v110/configs/wt_r7_checkpoint.json"
    config.write_text(json.dumps(dict(kept=kept, promoted=promoted, pending=pending), indent=0))
    print(json.dumps({k: v for k, v in summary.items() if k != "evidence_replaced"}, indent=1, ensure_ascii=False))
    print("evidence replaced:", json.dumps(replaced, indent=0)[:900])


if __name__ == "__main__":
    main()
