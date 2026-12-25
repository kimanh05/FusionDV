"""Matched held-out WT replay with separately measured zero-delta feedback."""
import argparse
import json
from pathlib import Path
from types import SimpleNamespace

import cva6_agent as agents
import cva6_campaign_wt as wt
from cva6_audit_wt_r3 import r2_checkpoint

TARGET = "cg_pmp.cp_pmp_permission_scenario.W_allow_store"


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("output", type=Path)
    cli.add_argument("r2", type=Path)
    cli.add_argument("pilot", type=Path)
    cli.add_argument("--provider", choices=("deterministic", "windows-ollama"), default="windows-ollama")
    cfg = cli.parse_args()
    root = cfg.output.resolve()
    root.mkdir()
    keys, scope, observed, validated, _ = r2_checkpoint(cfg.r2)
    assert TARGET in observed and TARGET in validated
    observed.remove(TARGET)
    validated.remove(TARGET)
    args = SimpleNamespace(mode="campaign", goal="AUTO", top_k=8, timeout=70, llm_timeout=70,
                           agent_retries=0, agent_fallback="stop", max_cycles=30000)
    agent = agents.ProviderAgent(cfg.provider, "qwen3:4b-instruct")
    pilot = json.loads((cfg.pilot / "summary.json").read_text())
    assert pilot["baseline"] == [1664, 1619]
    histories = {}
    for action in (wt.SEQUENCE, wt.DATA):
        zero = [r for r in pilot["rounds"] if r.get("action") == action
                and r.get("status") == "MEASURED" and not (r.get("observed_delta") or r.get("validated_delta"))][:2]
        assert len(zero) == 2
        for row in zero:
            run = cfg.pilot / f"round1wt_{row['round']}"
            assert json.loads((run / "feedback.json").read_text()) == row
        histories[action] = zero
    decisions = {}
    plans = {}
    round_name = "round1wt_9"
    for name, feedback in (
        ("without-feedback", []),
        ("cascade-feedback", histories[wt.SEQUENCE]),
        ("both-feedback", sorted(histories[wt.SEQUENCE] + histories[wt.DATA], key=lambda row: row["round"])),
    ):
        out = root / name
        out.mkdir()
        # Only counters enter the context. Do not pass the held-out ELF, expected gain or prior decisions.
        plan = wt.plan_round(out, args, scope, observed, validated, feedback, round_name, agent)
        context = json.loads((out / "selector_context.json").read_text())
        decisions[name] = dict(decision=plan["decision"],
                               allowed=[candidate["id"] for candidate in context["candidates"]],
                               feedback_rounds=[r["round"] for r in feedback])
        plans[name] = plan
    after = plans["both-feedback"]
    assert after["decision"]["action_id"] == wt.STATE and after["state_binding"]["target"] == TARGET
    out = root / "both-feedback"
    gen = out / "generator"
    gen.mkdir()
    wt.generators.generate(wt.STATE, gen, out / "plan.json", round_name, args.timeout, execute=True)
    tohost = wt.generators.validate_manifest(gen, after)["tohost"]
    result, hits, _ = wt.replay(out, gen / "generated/program.elf", tohost, args, keys, wt.STATE, TARGET)
    assert result["gate"] == "PASS_SCOPED" and TARGET in hits
    wt.save(root / "scenario.json", dict(
        scope="HELD_OUT_PMP; DO_NOT_MERGE_WITH_WT",
        held_out_target=TARGET, provider=cfg.provider, decisions=decisions,
        changed=plans["without-feedback"]["decision"]["action_id"] != wt.STATE,
        replay=result,
    ))


if __name__ == "__main__":
    main()
