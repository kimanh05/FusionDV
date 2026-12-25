"""FusionDV coverage campaign planner using normalized, cumulative snapshots.

Planning and report ingestion ONLY.  No simulator, RISCV-DV, DUT, or BMC call.
Synthetic inputs never establish DUT effectiveness; RTL inputs still need provenance review.
"""
from __future__ import annotations

from datetime import datetime, timezone
import json
import time
from typing import Any
from urllib.request import Request, urlopen

from src.coverage.coverage_adapter import (
    CoverageFormatError, Report, compare_reports, parse_report, summarize,
)

SCHEMA = "fusiondv.coverage.campaign.v2"

# Explicit registry, not keyword guessing.  Proposed generation routes only.
CAPABILITIES = {
    "DIV_OVERFLOW": {
        "strategy": "DATA", "backend_candidate": "RISCV-DV / DRVFuzz",
        "next_action": "Generate signed DIV INT_MIN/-1 candidates; execute on RTL DUT and check retired operands.",
    },
    "REM_OVERFLOW": {
        "strategy": "DATA", "backend_candidate": "RISCV-DV / DRVFuzz",
        "next_action": "Generate signed REM INT_MIN/-1 candidates; execute on RTL DUT and check retired operands.",
    },
    "DIV_BY_ZERO_NONZERO": {
        "strategy": "DATA", "backend_candidate": "RISCV-DV / DRVFuzz",
        "next_action": "Generate DIV with nonzero numerator and zero denominator; validate on RTL DUT.",
    },
    "REM_BY_ZERO_NEGATIVE": {
        "strategy": "DATA", "backend_candidate": "RISCV-DV / DRVFuzz",
        "next_action": "Generate negative numerator with zero divisor for signed REM; validate on RTL DUT.",
    },
    "LW_ADD_ADJACENT_RAW": {
        "strategy": "SEQUENCE", "backend_candidate": "RISCV-DV PyFlow",
        "next_action": "Bias load-use hazards and confirm adjacent retired LW->ADD dependency on RTL trace.",
    },
}

PRIORITY = ("DIV_OVERFLOW", "REM_OVERFLOW", "LW_ADD_ADJACENT_RAW",
            "DIV_BY_ZERO_NONZERO", "REM_BY_ZERO_NEGATIVE")


def _timestamp() -> str:
    return datetime.now(timezone.utc).isoformat()


def _snapshot(r: Report) -> dict:
    return {
        "schema_version": 1, "run_id": r.run_id, "dut": r.dut,
        "dut_config": r.dut_config, "model_id": r.model_id,
        "origin": r.origin, "aggregation": r.aggregation,
        "test_result": r.test_result, "evidence": dict(r.evidence),
        "bins": [{"id": b.id, "hits": b.hits, "enabled": b.enabled} for b in r.bins],
    }


def _known_missing(r: Report) -> list[str]:
    return [k for k in PRIORITY if k in r.active_bins and not r.active_bins[k].hits]


def _manual_missing(r: Report) -> list[str]:
    return sorted(k for k, b in r.active_bins.items() if b.hits == 0 and k not in CAPABILITIES)


def _next_candidates(r: Report, attempts: dict, max_per_goal: int) -> list[str]:
    return [g for g in _known_missing(r) if attempts.get(g, 0) < max_per_goal]


def _choose_llm(candidates: list[str], r: Report, history: list[dict], *, model: str, url: str, timeout: float) -> str:
    """Choose only among registry candidates. LLM cannot authorize execution/coverage."""
    prompt = (
        "Choose ONE goal_id from allowed_goals to attempt next for coverage closure. "
        "These are candidate goals, NOT guaranteed supported actions. "
        "Reply JSON object {\"goal_id\":\"...\",\"reason\":\"...\"}. "
        "Never claim a simulator executed or coverage improved."
    )
    user = {
        "allowed_goals": candidates,
        "coverage": summarize(r),
        "recent_feedback": [
            {"selected_goal": h["selected_goal"], "goal_observed": h["goal_observed"],
             "newly_covered_bins": h["newly_covered_bins"]}
            for h in history[-4:]
        ],
    }
    body = json.dumps({"model": model, "stream": False, "format": "json",
                       "options": {"temperature": 0, "num_predict": 200},
                       "messages": [{"role": "system", "content": prompt},
                                    {"role": "user", "content": json.dumps(user)}]}).encode("utf-8")
    request = Request(url, data=body, headers={"Content-Type": "application/json"}, method="POST")
    with urlopen(request, timeout=timeout) as response:
        answer = json.load(response)
    raw = answer.get("message", {}).get("content")
    if not isinstance(raw, str):
        raise ValueError("LLM reply contains no text")
    selection = json.loads(raw)
    if not isinstance(selection, dict) or selection.get("goal_id") not in candidates:
        raise ValueError("LLM selected unsupported goal; refusing to plan")
    return selection["goal_id"]


def _make_plan(goal_id: str, seq: int, origin: str, policy: str, selection_seconds: float) -> dict:
    return {
        "round": seq, "goal_id": goal_id, "strategy": CAPABILITIES[goal_id]["strategy"],
        "backend_candidate": CAPABILITIES[goal_id]["backend_candidate"],
        "recommended_action": CAPABILITIES[goal_id]["next_action"],
        "policy": policy, "planning_seconds": round(selection_seconds, 4),
        "execution": "NOT_RUN", "native_backend_executed": False,
        "dut_coverage_measured_by_agent": False,
        "note": "Action proposal only. RISCV-DV/DRVFuzz/RTL runner not invoked by this campaign manager.",
        "origin": origin,
    }


def _select(r: Report, events: list[dict], attempts: dict, max_per_goal: int,
            *, policy: str, model: str, url: str, timeout: float) -> dict | None:
    candidates = _next_candidates(r, attempts, max_per_goal)
    if not candidates:
        return None
    start = time.monotonic()
    if policy == "registry":
        goal = min(candidates, key=lambda x: (attempts.get(x, 0), PRIORITY.index(x)))
    elif policy == "llm":
        goal = _choose_llm(candidates, r, events, model=model, url=url, timeout=timeout)
    else:
        raise ValueError("policy must be registry or llm")
    return _make_plan(goal, len(events) + 1, r.origin, policy, time.monotonic() - start)


def _validate_session(session: dict) -> Report:
    if not isinstance(session, dict) or session.get("schema") != SCHEMA:
        raise CoverageFormatError("invalid or outdated campaign session")
    r = parse_report(session["current_snapshot"])
    if session.get("policy") not in ("registry", "llm"):
        raise CoverageFormatError("invalid campaign policy")
    if type(session.get("budget")) is not int or session["budget"] < 1:
        raise CoverageFormatError("invalid campaign budget")
    if type(session.get("max_per_goal")) is not int or session["max_per_goal"] < 1:
        raise CoverageFormatError("invalid max_per_goal")
    if not isinstance(session.get("events"), list) or not isinstance(session.get("attempts_by_goal"), dict):
        raise CoverageFormatError("invalid campaign history")
    return r


def start_campaign(r: Report, *, budget: int = 3, max_per_goal: int = 1,
                   policy: str = "registry", model: str = "qwen3:4b-instruct",
                   url: str = "http://localhost:11434/api/chat", timeout: float = 60) -> dict:
    if r.aggregation != "cumulative" or r.test_result != "PASS":
        raise CoverageFormatError("baseline must be cumulative and test_result PASS")
    if not 1 <= budget <= 100 or not 1 <= max_per_goal <= 20:
        raise ValueError("budget must be 1..100; max-per-goal must be 1..20")
    if policy not in ("registry", "llm"):
        raise ValueError("policy must be registry or llm")
    plan = _select(r, [], {}, max_per_goal, policy=policy, model=model, url=url, timeout=timeout)
    return {
        "schema": SCHEMA, "created_at": _timestamp(), "policy": policy, "model": model,
        "ollama_url": url, "llm_timeout": timeout, "budget": budget, "max_per_goal": max_per_goal,
        "initial_snapshot": _snapshot(r), "current_snapshot": _snapshot(r),
        "attempts_by_goal": {}, "events": [], "pending_plan": plan,
        "state": "AWAITING_REPORT" if plan else ("MANUAL_REVIEW" if _manual_missing(r) else "NO_HOLES"),
        "measurement_claim": "SYNTHETIC_PLANNING_ONLY" if r.origin == "synthetic" else "RTL_REPORT_UNVERIFIED",
        "backend_runs_performed_by_campaign": 0,
    }


def observe_report(session: dict, after: Report) -> dict:
    """Ingest one externally produced cumulative snapshot. Cannot assert why it changed."""
    before = _validate_session(session)
    if session.get("state") != "AWAITING_REPORT" or not isinstance(session.get("pending_plan"), dict):
        raise CoverageFormatError("no pending plan to evaluate")
    if len(session["events"]) >= session["budget"]:
        raise CoverageFormatError("campaign budget exhausted")
    if after.test_result != "PASS":
        raise CoverageFormatError("new snapshot must be PASS; failed test cannot count toward closure")
    comparison = compare_reports(before, after)
    if not comparison["coverage_monotonic"]:
        raise CoverageFormatError("coverage regressed (lost covered bins): check cumulative merge")
    plan = session["pending_plan"]
    goal = plan["goal_id"]
    new_session = json.loads(json.dumps(session))
    new_session["events"].append({
        "round": plan["round"], "selected_goal": goal, "strategy": plan["strategy"],
        "baseline_run_id": before.run_id, "new_run_id": after.run_id,
        "goal_observed": bool(after.active_bins[goal].hits),
        "newly_covered_bins": comparison["newly_covered_bins"],
        "delta_bins": comparison["delta_bins"],
        "delta_percentage_points": comparison["delta_percentage_points"],
        "report_origin": after.origin,
        "backend_execution_verified": False,
        "causal_attribution_to_plan": "NOT_ESTABLISHED",
        "coverage_closure_claim": "NOT_ESTABLISHED",
    })
    new_session["attempts_by_goal"][goal] = new_session["attempts_by_goal"].get(goal, 0) + 1
    new_session["current_snapshot"] = _snapshot(after)
    new_session["pending_plan"] = None
    new_session["state"] = "BUDGET_EXHAUSTED" if len(new_session["events"]) >= session["budget"] else "DECIDING"
    return new_session


def next_plan(session: dict) -> dict:
    """Separate step so a failed Ollama call cannot overwrite the ingested report."""
    r = _validate_session(session)
    if session["state"] not in ("DECIDING", "BUDGET_EXHAUSTED"):
        raise CoverageFormatError("next-plan only after observation")
    if session["state"] == "BUDGET_EXHAUSTED":
        return session
    plan = _select(r, session["events"], session["attempts_by_goal"], session["max_per_goal"],
                   policy=session["policy"], model=session["model"],
                   url=session["ollama_url"], timeout=session["llm_timeout"])
    new_session = json.loads(json.dumps(session))
    new_session["pending_plan"] = plan
    if plan:
        new_session["state"] = "AWAITING_REPORT"
    else:
        missing = [k for k, v in r.active_bins.items() if v.hits == 0]
        new_session["state"] = "NO_HOLES" if not missing else "REVIEW_REMAINING_HOLES"
    return new_session


def campaign_summary(session: dict) -> dict[str, Any]:
    r = _validate_session(session)
    initial = parse_report(session["initial_snapshot"])
    # session stores only cumulative snapshots. NO execution or causality inferred.
    return {
        "state": session["state"], "origin": r.origin,
        "policy": session["policy"], "budget": session["budget"],
        "observed_rounds": len(session["events"]),
        "baseline": summarize(initial), "current": summarize(r),
        "observed_delta_bins": r.covered - initial.covered,
        "observed_delta_percentage_points": round(r.percent-initial.percent, 4),
        "pending_plan": session["pending_plan"],
        "manual_review_bins": _manual_missing(r),
        "remaining_supported_bins": _known_missing(r),
        "history": session["events"],
        "dut_execution_proven": False,
        "agent_improvement_proven": False,
        "measurement_claim": session["measurement_claim"],
        "note": "Reported coverage snapshot comparison; cannot establish backend execution or Agent-caused improvement.",
    }
