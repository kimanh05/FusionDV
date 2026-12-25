"""Minimal, strict normalized coverage report interface for FusionDV.

No CVA6/Verilator parser is claimed: upstream formats are not yet known.
All calculations are from already-normalized atomic coverage bins.
"""
from __future__ import annotations

import json
from dataclasses import dataclass
from pathlib import Path


class CoverageFormatError(ValueError):
    """A source report is structurally invalid or cannot be compared."""


@dataclass(frozen=True)
class Bin:
    id: str
    hits: int
    enabled: bool = True


@dataclass(frozen=True)
class Report:
    run_id: str
    dut: str
    dut_config: str
    model_id: str
    origin: str
    aggregation: str
    test_result: str
    bins: tuple[Bin, ...]
    evidence: dict[str, str]

    @property
    def active_bins(self) -> dict[str, Bin]:
        return {b.id: b for b in self.bins if b.enabled}

    @property
    def total(self) -> int:
        return len(self.active_bins)

    @property
    def covered(self) -> int:
        return sum(b.hits > 0 for b in self.active_bins.values())

    @property
    def percent(self) -> float:
        return 100.0 * self.covered / self.total


def _string(data: dict, name: str) -> str:
    val = data.get(name)
    if not isinstance(val, str) or not val.strip():
        raise CoverageFormatError(f"{name} must be a nonempty string")
    return val


def parse_report(data: dict) -> Report:
    if not isinstance(data, dict):
        raise CoverageFormatError("report must be a JSON object")
    if type(data.get("schema_version")) is not int or data["schema_version"] != 1:
        raise CoverageFormatError("schema_version must be integer 1")
    origin = _string(data, "origin")
    if origin not in ("synthetic", "rtl"):
        raise CoverageFormatError("origin must be synthetic or rtl")
    aggregation = _string(data, "aggregation")
    if aggregation not in ("cumulative", "single_run"):
        raise CoverageFormatError("aggregation must be cumulative or single_run")
    result = _string(data, "test_result")
    if result not in ("PASS", "FAIL", "UNKNOWN"):
        raise CoverageFormatError("test_result must be PASS, FAIL or UNKNOWN")
    evidence = data.get("evidence", {})
    if not isinstance(evidence, dict) or any(not isinstance(k, str) or not isinstance(v, str) for k, v in evidence.items()):
        raise CoverageFormatError("evidence must map strings to strings")
    if origin == "rtl" and not (evidence.get("coverage_file") and evidence.get("simulator")):
        raise CoverageFormatError("RTL evidence requires coverage_file and simulator identifiers")
    bins = data.get("bins")
    if not isinstance(bins, list) or not bins:
        raise CoverageFormatError("bins must be a nonempty array of atomic bins")
    parsed = []
    seen = set()
    for i, b in enumerate(bins):
        if not isinstance(b, dict):
            raise CoverageFormatError(f"bins[{i}] is not an object")
        bid = _string(b, "id")
        if bid in seen:
            raise CoverageFormatError(f"duplicate bin id: {bid}")
        seen.add(bid)
        hits = b.get("hits")
        if type(hits) is not int or hits < 0:
            raise CoverageFormatError(f"{bid}: hits must be nonnegative integer")
        enabled = b.get("enabled", True)
        if type(enabled) is not bool:
            raise CoverageFormatError(f"{bid}: enabled must be boolean")
        parsed.append(Bin(bid, hits, enabled))
    if not any(b.enabled for b in parsed):
        raise CoverageFormatError("no enabled bins")
    return Report(
        run_id=_string(data, "run_id"),
        dut=_string(data, "dut"),
        dut_config=_string(data, "dut_config"),
        model_id=_string(data, "model_id"),
        origin=origin,
        aggregation=aggregation,
        test_result=result,
        bins=tuple(parsed),
        evidence=evidence,
    )


def load_report(path: str | Path) -> Report:
    with Path(path).open("r", encoding="utf-8") as f:
        try:
            raw = json.load(f)
        except json.JSONDecodeError as exc:
            raise CoverageFormatError(f"invalid JSON: {exc}") from exc
    return parse_report(raw)


def summarize(r: Report) -> dict:
    active = r.active_bins
    return {
        "run_id": r.run_id,
        "dut": r.dut,
        "model_id": r.model_id,
        "origin": r.origin,
        "test_result": r.test_result,
        "aggregation": r.aggregation,
        "total_bins": r.total,
        "covered_bins": r.covered,
        "uncovered_bins": r.total - r.covered,
        "coverage_pct": round(r.percent, 4),
        "missing_bin_ids": sorted(k for k, b in active.items() if b.hits == 0),
        "measurement_claim": "SYNTHETIC_EXAMPLE_ONLY" if r.origin == "synthetic" else "REPORTED_RTL_BINS_NOT_INDEPENDENTLY_VALIDATED",
    }


def compare_reports(before: Report, after: Report) -> dict:
    for key in ("dut", "dut_config", "model_id", "origin"):
        if getattr(before, key) != getattr(after, key):
            raise CoverageFormatError(f"incomparable reports: {key} differs")
    if before.run_id == after.run_id:
        raise CoverageFormatError("before/after run_id must differ")
    if before.aggregation != "cumulative" or after.aggregation != "cumulative":
        raise CoverageFormatError("before/after must be cumulative (merged) coverage snapshots")
    if before.active_bins.keys() != after.active_bins.keys():
        raise CoverageFormatError("incomparable coverage bin universe: enabled IDs differ")
    a, b = before.active_bins, after.active_bins
    newly = sorted(k for k in a if a[k].hits == 0 and b[k].hits > 0)
    lost = sorted(k for k in a if a[k].hits > 0 and b[k].hits == 0)
    compatible = not lost and before.test_result == "PASS" and after.test_result == "PASS"
    measured = compatible and before.origin == "rtl"
    return {
        "before": summarize(before), "after": summarize(after),
        "delta_bins": after.covered - before.covered,
        "delta_percentage_points": round(after.percent - before.percent, 4),
        "relative_increase_pct": round(100 * (after.covered - before.covered) / before.covered, 4) if before.covered else None,
        "newly_covered_bins": newly,
        "lost_covered_bins": lost,
        "test_results_pass": before.test_result == after.test_result == "PASS",
        "coverage_monotonic": not lost,
        "eligible_as_rtl_coverage_improvement": measured,
        "interpretation": (
            "SYNTHETIC_DEMO_NOT_DUT_COVERAGE" if before.origin == "synthetic"
            else "RTL_REPORTED_COMPARISON_REQUIRES_INDEPENDENT_EVIDENCE_CHECK" if measured
            else "NOT_VALIDATED_FOR_CLOSURE_CLAIM"
        ),
        "closure_claim": "NOT_ESTABLISHED",
    }


def strategy_for_bin(bin_id: str) -> str:
    """Simple named-goal heuristic; *not* an LLM policy or a guaranteed valid generator constraint."""
    x = bin_id.upper()
    if any(s in x for s in ("RAW", "HAZARD", "DEPEND", "SEQUENCE", "LOAD_ADD", "LW_ADD")):
        return "SEQUENCE"
    if any(s in x for s in ("DIV", "REM", "OPERAND", "NUMERIC", "OVERFLOW", "BOUNDARY")):
        return "DATA"
    if any(s in x for s in ("FSM", "STATE", "INTERRUPT", "TRAP", "TOGGLE", "PRIV", "CSR")):
        return "STATE"
    return "UNCLASSIFIED"


def plan_uncovered(r: Report) -> dict:
    return {
        "run_id": r.run_id,
        "origin": r.origin,
        "execution": "NOT_RUN",
        "policy": "DETERMINISTIC_HEURISTIC_ONLY",
        "warning": "Goal ID keyword routing is a placeholder, not proof of tool capability or DUT verification.",
        "items": [
            {"goal_id": k, "strategy": strategy_for_bin(k)}
            for k in sorted(r.active_bins)
            if r.active_bins[k].hits == 0
        ],
    }
