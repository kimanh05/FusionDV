#!/usr/bin/env python3
"""Exercise AUTO feedback with a held-out PMP bin in an isolated WT scenario."""
import json
import sys
from pathlib import Path
from types import SimpleNamespace

import cva6_agent as agents
import cva6_campaign_wt as wt

root = Path(sys.argv[1]).resolve()
history_dir = Path(sys.argv[2]).resolve()
root.mkdir()
keys, scope, observed, validated = wt.checkpoint(False)
target = "cg_pmp.cp_pmp_permission_scenario.R_allow_load"
assert target in validated
validated.remove(target)
args = SimpleNamespace(mode="campaign", goal="AUTO", top_k=8, timeout=90, llm_timeout=70,
                       agent_retries=0, agent_fallback="stop", max_cycles=30000)
agent = agents.ProviderAgent("windows-ollama", "qwen3:4b-instruct")
summary = json.loads((history_dir / "summary.json").read_text())
history = summary["rounds"][4:6]
assert len(history) == 2 and all(row["action"] == wt.SEQUENCE and row["gate"] == "PASS_SCOPED"
                                 and not row["observed_delta"] and not row["validated_delta"]
                                 for row in history)
round_name = "round1wt_7"
for name, feedback in (("before", []), ("after", history)):
    out = root / name
    out.mkdir()
    plan = wt.plan_round(out, args, scope, observed, validated, feedback, round_name, agent)
    if name == "before":
        before = plan["decision"]["action_id"]
        continue
    assert plan["decision"]["action_id"] == wt.STATE
    assert plan["state_binding"]["target"] == target
    gen = out / "generator"
    gen.mkdir()
    wt.generators.generate(wt.STATE, gen, out / "plan.json", round_name, args.timeout, execute=True)
    tohost = wt.generators.validate_manifest(gen, plan)["tohost"]
    result, hits, _ = wt.replay(out, gen / "generated/program.elf", tohost, args, keys, wt.STATE, target)
    assert result["gate"] == "PASS_SCOPED" and target in hits
    wt.save(root / "scenario.json", dict(
        scope="ISOLATED_HELD_OUT_VALIDATED_BIN; NEVER MERGE INTO WT",
        held_out_target=target, source_feedback_rounds=[row["round"] for row in history],
        before=before, after=wt.STATE, changed=before != wt.STATE, replay=result,
    ))
