#!/usr/bin/env python3
"""Compare the pinned evidence index with one rebuilt from shipped inputs."""
import json
import sys


def key(row):
    return row["run_id"], row["scope"], tuple(row["baseline"] or ())


def main():
    old, new = (json.load(open(path)) for path in sys.argv[1:3])
    a, b = {key(r): r for r in old["history"]}, {key(r): r for r in new["history"]}
    missing = a.keys() - b.keys()
    print(json.dumps(dict(
        pinned_runs=len(a), rebuilt_runs=len(b), missing=len(missing), added=len(b.keys() - a.keys()),
        holes_equal=old["holes"] == new["holes"], crosswalk_equal=old["crosswalk"] == new["crosswalk"],
        documents_equal=old["documents"] == new["documents"],
        missing_sources=sorted({str(s.get("path") or s) if isinstance(s, dict) else str(s)
                                for k in missing for s in a[k]["sources"]})[:12]), indent=1))


if __name__ == "__main__":
    main()
