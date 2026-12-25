#!/usr/bin/env python3
"""Materialize every replayable ELF from the provenance map into r7/corpus, checking SHA-256."""
import hashlib, json, zipfile
from pathlib import Path

R = Path.home() / "fusiondv-r7-wip"


def main():
    prov = json.loads((R / "r7/provenance/credit_provenance.json").read_text())
    out = R / "r7/corpus/elf"
    out.mkdir(parents=True, exist_ok=True)
    rows, skipped = {}, []
    archives = {}
    for e in prov["elfs"]:
        if not e.get("replayable"):
            skipped.append(dict(id=e["id"], reason="not replayable")); continue
        digest = e["sha256"]
        target = out / f"{digest}.elf"
        if not target.exists():
            if e.get("container"):
                z = archives.setdefault(e["container"], zipfile.ZipFile(e["container"]))
                data = z.read(e["path"])
            else:
                data = Path(e["path"]).read_bytes()
            if hashlib.sha256(data).hexdigest() != digest:
                skipped.append(dict(id=e["id"], reason="sha mismatch")); continue
            target.write_bytes(data)
        row = rows.setdefault(digest, dict(sha=digest, tohost=e["tohost"], cycles=e.get("cycles_cap"), ids=[], names=[], kinds=set()))
        row["ids"].append(e["id"]); row["names"].append(e.get("name")); row["kinds"].add(e.get("source_stage"))
        if e["tohost"] != row["tohost"]:
            row["tohost_conflict"] = True
    data = [dict(r, kinds=sorted(map(str, r["kinds"]))) for r in rows.values()]
    (R / "r7/corpus/manifest.json").write_text(json.dumps(dict(elfs=data, skipped=skipped), indent=0))
    print(len(data), "unique ELFs,", len(skipped), "skipped", {r["reason"] for r in skipped})
    print("tohost conflicts", sum(bool(r.get("tohost_conflict")) for r in data))


if __name__ == "__main__":
    main()
