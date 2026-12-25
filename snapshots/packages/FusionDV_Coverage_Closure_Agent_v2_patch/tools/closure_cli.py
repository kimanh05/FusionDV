#!/usr/bin/env python3
"""Coverage closure planner + report ingestion. No DUT execution."""
from __future__ import annotations
import argparse
import json
from pathlib import Path
import os
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))
from src.coverage.coverage_adapter import CoverageFormatError, load_report
from src.coverage.closure_campaign import (
    start_campaign, observe_report, next_plan, campaign_summary,
)


def _write_new(path: Path, payload: dict) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    # Exclusive creation prevents replacing an existing campaign without permission.
    with path.open("x", encoding="utf-8") as f:
        json.dump(payload, f, ensure_ascii=False, indent=2)
        f.write("\n")


def _write_atomic(path: Path, payload: dict) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    temp = None
    try:
        with tempfile.NamedTemporaryFile(mode="w", encoding="utf-8", dir=path.parent,
                                         prefix=".closure_", suffix=".tmp", delete=False) as f:
            temp = Path(f.name)
            json.dump(payload, f, ensure_ascii=False, indent=2)
            f.write("\n")
        os.replace(temp, path)
    finally:
        if temp and temp.exists():
            temp.unlink()


def main(argv=None):
    p = argparse.ArgumentParser(description="FusionDV coverage campaign planner: no RTL/DUT execution")
    commands = p.add_subparsers(dest="command", required=True)
    create = commands.add_parser("start", help="initialize a campaign from an existing cumulative coverage report")
    create.add_argument("--baseline", required=True)
    create.add_argument("--session", required=True)
    create.add_argument("--budget", type=int, default=3)
    create.add_argument("--max-per-goal", type=int, default=1)
    create.add_argument("--policy", choices=("registry", "llm"), default="registry")
    create.add_argument("--model", default="qwen3:4b-instruct")
    create.add_argument("--ollama-url", default="http://localhost:11434/api/chat")
    create.add_argument("--timeout", type=float, default=60)
    record = commands.add_parser("observe", help="ingest a newer, cumulative report from an external run")
    record.add_argument("--session", required=True)
    record.add_argument("--report", required=True)
    review = commands.add_parser("status", help="show current campaign plan and observed coverage")
    review.add_argument("--session", required=True)
    resume = commands.add_parser("resume", help="finish selecting next plan after an interrupted Ollama call")
    resume.add_argument("--session", required=True)
    args = p.parse_args(argv)
    try:
        session_path = Path(args.session)
        if args.command == "start":
            if session_path.exists():
                raise CoverageFormatError(f"session already exists: {session_path}")
            session = start_campaign(load_report(args.baseline), budget=args.budget,
                                     max_per_goal=args.max_per_goal, policy=args.policy,
                                     model=args.model, url=args.ollama_url, timeout=args.timeout)
            _write_new(session_path, session)
        else:
            with session_path.open("r", encoding="utf-8") as f:
                session = json.load(f)
            if args.command == "resume":
                session = next_plan(session)
                _write_atomic(session_path, session)
            if args.command == "observe":
                # Persist the accepted observation before contacting Ollama, if needed.
                # Interrupted DECIDING state can be completed with the `resume` command.
                session = observe_report(session, load_report(args.report))
                _write_atomic(session_path, session)
                if session["state"] == "DECIDING":
                    session = next_plan(session)
                    _write_atomic(session_path, session)
        print(json.dumps(campaign_summary(session), ensure_ascii=False, indent=2))
        return 0
    except (ValueError, KeyError, OSError, json.JSONDecodeError) as exc:
        print(f"CLOSURE_ERROR: {type(exc).__name__}: {exc}", file=sys.stderr)
        return 2
    except Exception as exc:
        # urllib/Ollama network errors are safe to surface; no backend execution occurred.
        print(f"CLOSURE_ERROR: {type(exc).__name__}: {exc}", file=sys.stderr)
        return 2


if __name__ == "__main__":
    raise SystemExit(main())
