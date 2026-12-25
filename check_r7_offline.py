#!/usr/bin/env python3
"""Check the R7 work tree offline: R6 baseline bytes, the R6 checkpoint and the DUT pins."""
import hashlib
import json
import sys
from pathlib import Path

root = Path(__file__).resolve().parent
sys.path.insert(0, str(root / "fusiondv-cva6-integration-v110/tools"))
import cva6_campaign_wt as wt
import cva6_hole_analysis as analysis


def main():
    changed, missing = [], []
    for line in (root / "SHA256SUMS.R6.baseline").read_text().splitlines():
        digest, name = line.split(None, 1)
        name = name.lstrip("*")
        path = root / name
        if not path.is_file():
            missing.append(name)
        elif hashlib.sha256(path.read_bytes()).hexdigest() != digest:
            changed.append(name.removeprefix("./"))
    protected = [n for n in changed if n.startswith("evidence/") or n == "wt_evidence.json"]
    print(json.dumps(dict(r6_files_changed=sorted(changed), r6_files_missing=missing,
                          protected_changed=protected), indent=1))
    _, scope, observed, validated = analysis.baseline_r6()
    print("R6 checkpoint", len(scope), len(observed), len(validated))
    _, _, _, audited = analysis.baseline_r7()
    print("R7 audited checkpoint", len(audited))
    for path, pin in wt.REPLAY_SHA.items():
        if wt.sha(path) != pin:
            raise SystemExit(f"DUT pin mismatch: {path}")
    print("DUT and Spike pins match")
    if protected or missing:
        raise SystemExit("R6 evidence changed")


if __name__ == "__main__":
    main()
