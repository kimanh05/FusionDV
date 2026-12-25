#!/usr/bin/env python3
"""Coverage adapter CLI: strict normalized JSON schema; no external DUT execution."""
import argparse
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))
from src.coverage.coverage_adapter import (CoverageFormatError, compare_reports,
                                           load_report, plan_uncovered, summarize)


def main(argv=None):
    parser = argparse.ArgumentParser(description="FusionDV normalized coverage adapter (no RTL execution)")
    subs = parser.add_subparsers(dest="action", required=True)
    for action in ("summary", "plan"):
        p = subs.add_parser(action)
        p.add_argument("--input", required=True)
        p.add_argument("--output")
    p = subs.add_parser("compare")
    p.add_argument("--before", required=True)
    p.add_argument("--after", required=True)
    p.add_argument("--output")
    args = parser.parse_args(argv)
    try:
        if args.action == "compare":
            result = compare_reports(load_report(args.before), load_report(args.after))
        else:
            report = load_report(args.input)
            result = summarize(report) if args.action == "summary" else plan_uncovered(report)
    except (CoverageFormatError, OSError) as exc:
        print(f"COVERAGE_ERROR: {exc}", file=sys.stderr)
        return 2
    payload = json.dumps(result, ensure_ascii=False, indent=2) + "\n"
    if args.output:
        dst = Path(args.output)
        dst.parent.mkdir(parents=True, exist_ok=True)
        dst.write_text(payload, encoding="utf-8")
        print(f"RESULT_JSON={dst}")
    else:
        print(payload, end="")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
