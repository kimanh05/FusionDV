#!/usr/bin/env python3
"""Run FusionDV with exact native WT accounting and a scoped Spike gate."""
import argparse
import csv
import fcntl
import os
import uuid
import io
import json
import re
import shutil
import sys
import time
import zipfile
from pathlib import Path
from urllib.parse import urlsplit

import cva6_deviation as deviation
import cva6_oracle as oracle
import cva6_dut_worker_v115 as worker
import cva6_execution_runner_v114 as runner
import cva6_generators_v116 as generators
import cva6_orchestrator_v116 as orchestrator
import cva6_agent as agents
import cva6_state_proxy_v120 as state
from fusiondv_release_paths import ROOT, CVA6
from cva6_wt_capabilities import data_candidate, sequence_candidate

RELEASE = ROOT.parent
DATA, SEQUENCE, STATE = generators.DATA, generators.SEQUENCE, generators.STATE
ACTIONS = {"DATA": DATA, "SEQUENCE": SEQUENCE, "STATE": STATE}
PROVIDERS = ["claude", "claude-code", "windows-ollama", "ollama", "deterministic"]
TARGET = state.TARGET
SIM = CVA6 / "work-ver-wt-r7/Variane_native_signature"
SPIKE = CVA6 / "work-ver-wt/spike"
BRIDGE = CVA6 / "tests/round1e/cva6_verilator_bridge.py"
sha = worker.sha
WT_SHA = {
    "observed.dat": "c9d466e51513e5623bfcadd423e1f3998966022c112b99f9c7dbd4418da48e2f",
    "validated.dat": "bed5bd076579704b9cbe132540042a03910c6a668ecb00ee1fb272931b8ff6b8",
    "frozen_policy.tsv": "92ed2f40c3865ed18d35af10201a431e203fe22771148c9b23c6c235128df00d",
}
REPLAY_SHA = {
    SIM: "62842db58aaa956a2fb5a0c2033cc5a436cac9863471c765002021db83b46b8a",
    SPIKE: "0b7024c800c9b5fb14ffa0f2d40d622979c77ae548926033af8e4d49fe6a0cda",
}
R2_DELTA_SHA = "1148889f84fd157c2d9892193a2896a8a72a0eefac71e6e4720240a06337c759"
C70_SHA = "f3d74db475ffdd53b3f01026c49e53dfb7f14c91c9046dfd973b946889d1e9d3"
ORACLE_TABLE = ROOT / "configs/wt_oracle_classes.json"
BOOT_BASELINE = ROOT / "configs/wt_boot_baseline.json"


def save(path, value):
    tmp = path.with_suffix(".partial")
    tmp.write_text(json.dumps(value, indent=2) + "\n")
    tmp.replace(path)


def native(data):
    bins = {}
    for line in data.decode().splitlines():
        if not line.startswith("C '"):
            continue
        key, count = line[3:].rsplit("' ", 1)
        fields = dict(part.split("\x02", 1) for part in key.split("\x01") if part)
        if fields.get("t") != "covergroup":
            continue
        bin_id = fields["h"]
        if bin_id in bins or int(count) < 0:
            raise ValueError(f"Invalid native bin {bin_id}")
        bins[bin_id] = (key, int(count))
    return bins


def table(data):
    return list(csv.DictReader(io.StringIO(data.decode("utf-8-sig")), delimiter="\t"))


def checkpoint(c70):
    root = RELEASE / "evidence"
    if c70:
        bundle = root / "blind_c70_inputs.zip"
        if sha(bundle) != C70_SHA:
            raise ValueError("Blind C70 bundle hash mismatch")
        with zipfile.ZipFile(bundle) as z:
            files = {name: z.read(name) for name in (
                "cumulative_scoped_observed.dat", "cumulative_scoped_validated.dat", "native_ignore.tsv")}
        observed, validated = (native(files[f"cumulative_scoped_{kind}.dat"])
                               for kind in ("observed", "validated"))
        excluded = {r["id"] for r in table(files["native_ignore.tsv"])}
        expected = (2213, 1554, 1189)
    else:
        paths = {name: root / "wt_stage_f" / name for name in WT_SHA}
        if any(sha(path) != WT_SHA[name] for name, path in paths.items()):
            raise ValueError("WT stage F hash mismatch")
        files = {name: path.read_bytes() for name, path in paths.items()}
        observed, validated = (native(files[f"{kind}.dat"]) for kind in ("observed", "validated"))
        policy = {r["bin"]: r["decision"] for r in table(files["frozen_policy.tsv"])}
        if policy.keys() != observed.keys() or set(policy.values()) != {"include", "exclude"}:
            raise ValueError("WT policy does not match native universe")
        excluded = {b for b, rule in policy.items() if rule == "exclude"}
        expected = (2020, 1664, 1612)
    if len(observed) != 2219 or observed.keys() != validated.keys() or not excluded <= observed.keys():
        raise ValueError("Checkpoint universe mismatch")
    if any(key != validated[b][0] or count < validated[b][1] for b, (key, count) in observed.items()):
        raise ValueError("Checkpoint metadata/count mismatch")
    scope = set(observed) - excluded
    obs = {b for b in scope if observed[b][1]}
    val = {b for b in scope if validated[b][1]}
    if (len(scope), len(obs), len(val)) != expected:
        raise ValueError("Checkpoint count mismatch")
    return {b: row[0] for b, row in observed.items()}, scope, obs, val


def rank(scope, obs, val, history, wt_mapping=True, holes=None):
    groups = {action: [] for action in ACTIONS.values()}
    for b in sorted(scope - val):
        if holes is not None:
            # R7 reopens audited-pending bins that the R3 hole inventory never listed; they can still be
            # re-validated by any hit, but there is no plan evidence for them.
            for action in holes.get(b, {}).get("candidates", []):
                groups[action].append((b in obs, b))
            continue
        if b in state.PROPERTIES and getattr(state.PROPERTIES[b], "auto_eligible", True):
            groups[STATE].append((b in obs, b))
        data = data_candidate(b) if wt_mapping else b.startswith(("cg_m_ext.", "cg_alu."))
        if data:
            groups[DATA].append((b in obs, b))
        sequence = sequence_candidate(b) if wt_mapping else re.search(
            r"branch|jump|compressed|cg_rv64i_ctrl|cg_rv64c", b, re.I)
        if sequence:
            groups[SEQUENCE].append((b in obs, b))
    candidates = []
    for goal, action in ACTIONS.items():
        misses = sorted(groups[action], key=lambda pair: (not pair[0], pair[1])) if holes is not None else sorted(groups[action])
        trials = [row for row in history if row.get("action") == action]
        gain = sum(len(row.get("validated_delta", [])) for row in trials)
        recent = trials[-2:]
        stalled = len(recent) == 2 and all(not (row.get("observed_delta") or row.get("validated_delta"))
                                          for row in recent)
        candidate = dict(id=action, profile=generators.PROFILES[action], strategy=goal,
                         missing_bin_count=len(misses), unobserved_count=sum(not x[0] for x in misses),
                         examples=[b for _, b in misses[:12]], attempts=len(trials), validated_gain=gain,
                         stalled=stalled, last_gate=trials[-1].get("gate") if trials else None)
        candidates.append(candidate)
    if holes is not None:
        from cva6_hole_analysis import CONTRACTS
        for c in candidates:
            cost = CONTRACTS[c["id"]]["relative_cost"]
            observed_open = c["missing_bin_count"] - c["unobserved_count"]
            c.update(relative_cost=cost,
                     priority=(2 * observed_open + c["unobserved_count"] + c["validated_gain"])
                              / (cost * (1 + c["attempts"])))
        return sorted(candidates, key=lambda c: (-c["priority"], c["id"]))
    return sorted(candidates, key=lambda c: (-c["unobserved_count"] / (1 + c["attempts"]), c["id"]))


def plan_round(out, args, scope, obs, val, history, round_name, agent):
    if getattr(args, "wt_evidence", None):
        return plan_evidence_round(out, args, scope, obs, val, history, round_name, agent)
    wt_mapping = args.mode != "benchmark"
    holes = None
    if getattr(args, "post_r3", False):
        import cva6_hole_analysis as analysis
        holes = analysis.inventory()
    candidates = rank(scope, obs, val, history, wt_mapping, holes)
    status = {}
    for c in candidates:
        action = c["id"]
        try:
            if holes is not None and not c["missing_bin_count"]:
                raise ValueError("no source-backed remaining targets for this backend")
            if action == STATE:
                targets = [target for target in c["examples"] if target in state.PROPERTIES]
                if args.mode == "smoke" and args.goal == "STATE":
                    targets = [args.state_target]
                if not targets:
                    raise ValueError("no unvalidated registered BMC target")
                attempts = {target: sum(row.get("state_target") == target for row in history)
                            for target in targets}
                errors = {}
                for target in sorted(targets, key=attempts.get):
                    try:
                        if holes is None:
                            state.preflight(wt=True, target=target)
                        else:
                            analysis.preflight(action, target)
                        c["target"] = target
                        break
                    except ValueError as exc:
                        errors[target] = str(exc)
                if errors:
                    c["target_preflight_failures"] = errors
                if "target" not in c:
                    raise ValueError(f"registered targets failed preflight: {errors}")
            else:
                if holes is None:
                    generators.preflight(action, wt_data=wt_mapping and action == DATA)
                else:
                    analysis.preflight(action)
            if not c["missing_bin_count"] and args.mode != "smoke":
                raise ValueError("no classified remaining bins")
            status[action] = "AVAILABLE"
        except Exception as exc:
            status[action] = f"UNAVAILABLE: {exc}"
    save(out / "backend_status.json", dict(
        actions=status,
        hole_audit=analysis.summarize({b: holes[b] for b in scope - val if b in holes}) if holes is not None else None,
        bmc_registered={k: v.category for k, v in state.PROPERTIES.items()},
        bmc_diagnostic_only=sorted(b for b in scope - val if b in state.PROPERTIES
                                   and not getattr(state.PROPERTIES[b], "auto_eligible", True)),
        bmc_unsupported_remaining=sorted(scope - val - state.PROPERTIES.keys()),
    ))
    allowed = [c for c in candidates if status[c["id"]] == "AVAILABLE"
               and args.goal in ("AUTO", c["strategy"])]
    if not allowed:
        return None
    deferred = []
    if holes is None and args.goal == "AUTO" and any(not candidate["stalled"] for candidate in allowed):
        deferred = [candidate["id"] for candidate in allowed if candidate["stalled"]]
        allowed = [candidate for candidate in allowed if not candidate["stalled"]]
    save(out / "escalation.json", dict(
        deferred=deferred,
        reason="Two latest attempts yielded no scoped delta and another backend is available" if deferred else None,
    ))
    remaining = args.top_k
    examples = {c["id"]: c.pop("examples") for c in allowed}
    # Keep one example per actionable backend before allocating remaining slots.
    for c in allowed:
        c["ranked_holes"] = examples[c["id"]][:1]
        remaining -= len(c["ranked_holes"])
    for c in allowed:
        extra = examples[c["id"]][1:1 + remaining]
        c["ranked_holes"] += extra
        remaining -= len(extra)
    if holes is not None:
        for c in allowed:
            c["target_mode"] = analysis.CONTRACTS[c["id"]]["mode"]
            c["target_evidence"] = [
                dict(id=b, source=holes[b]["evidence_id"], axes=holes[b]["axes"],
                     oracle="OBSERVED_UNVALIDATED" if b in obs else "UNOBSERVED")
                for b in c["ranked_holes"]
            ]
    recent = [{**{k: row[k] for k in ("round", "action", "gate") if k in row},
               **{k: len(row.get(k, [])) for k in ("observed_delta", "validated_delta")}}
              for row in history[-3:]]
    context = dict(candidates=allowed, backend_status={k: v.split(':', 1)[0] for k, v in status.items()}, recent_outcomes=recent, deferred_after_no_gain=deferred,
                   coverage=dict(observed=len(obs), validated=len(val), total=len(scope)),
                   rules=("Ranked exact holes are hypotheses. DATA uses SDModel and Cascade explores generated programs. "
                          "STATE supports registered RTL proxy predicates. Prefer new holes and use recent measured "
                          "outcomes to decide whether another backend is better. Explain the choice briefly."))
    if holes is not None:
        context["blocked_reason_counts"] = analysis.summarize({b: holes[b] for b in scope - val if b in holes})["statuses"]
        context["rules"] = ("Prefer validation of observed exact IDs. Profile exploration supplies no per-bin "
                            "steering. Use exact property binding when offered. Consider cost and measured gain.")
    save(out / "selector_context.json", context)
    def validate(raw):
        if not isinstance(raw, dict) or set(raw) != {"action_id", "reason", "first_check"}:
            raise ValueError("Wrong agent decision schema")
        if (not isinstance(raw["action_id"], str) or not isinstance(raw["reason"], str)
                or not 1 <= len(raw["reason"].strip()) <= 280 or raw["first_check"] != agents.FIRST_CHECK):
            raise ValueError("Invalid agent decision fields")
        decision = orchestrator.p.validate_choice(raw, allowed)
        orchestrator.evidence_claims(raw, dict(executable_generator_actions=[c["id"] for c in allowed]))
        return decision

    decision, selected_by = agents.select(agent, context, out, args.llm_timeout,
                                          args.agent_retries, args.agent_fallback, validate, save)
    plan = dict(decision=decision, planner=selected_by, requested_goal=args.goal,
                resume_binding=dict(round=round_name), candidates=allowed)
    if decision["action_id"] == DATA and wt_mapping:
        plan["data_mode"] = "WT_FP_CONVERSIONS"
    if decision["action_id"] == STATE:
        target = next(c["target"] for c in allowed if c["id"] == STATE)
        plan.update(candidates=[state.candidate(None, target)], state_binding=state.binding(target, wt=True))
    save(out / "plan.json", plan)
    return plan


def checkpoint_label(args):
    return ("WT_R7_AUDITED" if getattr(args, "post_r7", False) else
            "WT_R6_FINAL" if getattr(args, "post_r6", False) else "WT_R3_FINAL")


def plan_evidence_round(out, args, scope, obs, val, history, round_name, agent):
    import cva6_hole_analysis as analysis
    import cva6_wt_directed_fp as directed_fp
    import cva6_wt_planner as planner

    index_path = Path(args.wt_evidence)
    if sha(index_path) != args.wt_evidence_sha256:
        raise ValueError("WT evidence changed during campaign")
    index, digest = planner.cached_index(index_path, args.wt_evidence_sha256)
    holes = analysis.inventory()
    _, applicable, _, _ = checkpoint(False)
    if (not scope <= applicable or index["holes"].keys() != holes.keys()
            or any((index["holes"][key]["native_key_sha256"], index["holes"][key]["sampler_sha256"])
                   != (hole["native_key_sha256"], hole["sampler_sha256"]) for key, hole in holes.items())):
        raise ValueError("WT index differs from the pinned checkpoint and sampler")
    bindings, failures = {}, {}
    # Plan only over holes the evidence index describes. Audited-pending bins outside it stay open.
    open_holes = (scope - val) & holes.keys()
    try:
        directed_fp.preflight()
    except ValueError as exc:
        failures[directed_fp.ACTION] = str(exc)
    else:
        for key in sorted(directed_fp.TARGETS.keys() & open_holes):
            bindings[key] = dict(backend=directed_fp.BACKEND, action=directed_fp.ACTION,
                                 oracle=planner.ORACLE, stimulus="Convert exact +1.5 between S and D, "
                                 "check raw result and zero fflags in assembly, then compare WT and Spike.",
                                 controls=dict(operand="+1.5", rounding="RNE", csr=["mstatus.FS", "fflags"],
                                               sequence="Enable FS, clear flags, convert, compare raw bits and flags."))
        for key in sorted(open_holes):
            spec = directed_fp.stimulus_spec(key)
            if spec:
                bindings[key] = dict(backend=directed_fp.BACKEND, action=directed_fp.ACTION, oracle=planner.ORACLE,
                                     agent_stimulus=spec, stimulus="Author stimulus_plan from the predicate.")
    for key in sorted(open_holes):
        prop = state.PROPERTIES.get(key)
        if prop is None or not getattr(prop, "auto_eligible", True) or STATE not in holes[key]["candidates"]:
            continue
        try:
            analysis.preflight(STATE, key)
        except (ValueError, OSError, RuntimeError) as exc:
            failures[key] = str(exc)
        else:
            bindings[key] = dict(backend="BMC", action=STATE, oracle=planner.ORACLE)
    local = [dict(round=row.get("round"), target=(row.get("agent_plan") or {}).get("target_id"),
                  backend=row.get("action"), gate=row.get("gate"), status=row.get("status"),
                  observed_delta=row.get("observed_delta"), validated_delta=row.get("validated_delta"),
                  error=row.get("error")) for row in history]
    knowledge = planner.load_knowledge()
    if knowledge[1] != args.knowledge_sha256:
        raise ValueError("DUT knowledge changed during campaign")
    context = planner.packet(index, open_holes, obs, val, bindings, local, len(history) + 1,
                             checkpoint_label(args), total=len(scope), knowledge=knowledge)
    context["open_without_plan_evidence"] = len(scope - val - open_holes)
    context["preflight_failures"] = {key: planner.excerpt(value, 200) for key, value in list(failures.items())[:3]}
    planner.seal(context, digest)
    save(out / "selector_context.json", context)
    decision, selected_by = agents.select(agent, context, out, args.llm_timeout,
                                          args.agent_retries, args.agent_fallback,
                                          lambda raw: planner.validate(raw, context), save)
    plan = dict(agent_plan=decision, planner=selected_by, resume_binding=dict(round=round_name))
    if decision["status"] == "EXECUTABLE":
        key = decision["target_id"]
        action = bindings[key]["action"]
        plan.update(decision=dict(action_id=action, reason=decision["interpretation"],
                                  first_check=agents.FIRST_CHECK),
                    requested_goal=args.goal)
        if action == STATE:
            plan.update(candidates=[state.candidate(None, key)], state_binding=state.binding(key, wt=True))
    save(out / "plan.json", plan)
    return plan


def oracle_tables():
    return json.loads(ORACLE_TABLE.read_text())["bins"], json.loads(BOOT_BASELINE.read_text())


def monitor_text(out):
    """Return dut.log without run-specific paths, which must not reach the diagnostics scan."""
    log = (out / "dut.log").read_text(errors="replace")
    inputs = out / "replay_inputs.json"
    if inputs.is_file():
        elf = json.loads(inputs.read_text())["dut"][4]
        log = log.replace(elf, "<ELF>")
    return log.replace(str(out), "<OUT>")


def evaluate_round(out, tohost, dut_ok, spike_ok, action=None, native_hit=True):
    """Derive the gate of one round from its stored traces, so resume can recompute it."""
    trace, spike_log, commit_log = out / "trace_rvfi_hart_00.dasm", out / "spike.log", out / "cov_commit_hart_0.log"
    review = deviation.parse(monitor_text(out))
    if not (trace.is_file() and spike_log.is_file() and commit_log.is_file()):
        return dict(gate="WITHHELD", blockers=["NO_TRACE"], classes=None, commits=[0, 0],
                    first_tohost=[None, None], deviation=review)
    run = oracle.evaluate(trace.read_text(errors="replace"), spike_log.read_text(errors="replace"),
                          commit_log.read_text(errors="replace"), tohost)
    blockers = oracle.run_blockers(dut_ok, spike_ok, run["classes"], review)
    if action in ("DIRECTED_WT_FP", STATE) and not native_hit:
        blockers.append("TARGET_NOT_HIT")
    return dict(run, gate="WITHHELD" if blockers else "PASS_SCOPED", blockers=blockers, deviation=review)


def replay(out, elf, tohost, args, keys, action, target=None):
    cov = out / "logs/round1b/coverage_smoke.dat"
    cov.parent.mkdir(parents=True)
    dut_cmd = [str(SIM), "--seed=20261028", f"--max-cycles={args.max_cycles}",
               "+debug_disable=1", str(elf), f"+tohost_addr={tohost:x}",
               f"+time_out={args.max_cycles}", "+cov_log"]
    spike_cmd = [str(SPIKE), "-l", "--log-commits", "--isa=rv64gc_zba_zbb_zbs_zbc_zicsr_zifencei",
                 "--pmpregions=8", str(elf)]
    pins = {str(p): sha(p) for p in (SIM, SPIKE, elf)}
    if any(pins[str(p)] != digest for p, digest in REPLAY_SHA.items()):
        raise ValueError("WT replay simulator or Spike hash mismatch")
    save(out / "replay_inputs.json", dict(dut=dut_cmd, spike=spike_cmd, sha256=pins))
    rc, execution = runner.run_bounded(dut_cmd, out, out / "dut.log", args.timeout)
    log = (out / "dut.log").read_text(errors="replace")
    dut_ok = execution == "EXITED" and worker.classify(rc, log) == "DUT_COMPLETED"
    cycles = re.search(r"DIAG final .*?cycles=(\d+)", log)
    result = dict(dut_returncode=rc, dut_status=execution, dut_completed=dut_ok,
                  cycles=int(cycles[1]) if cycles else None, gate="DUT_NOT_COMPLETED")
    hits = set()
    if not dut_ok:
        return result, hits, {}
    isolated = native(cov.read_bytes())
    if keys != {b: row[0] for b, row in isolated.items()}:
        raise ValueError("DUT coverage metadata differs from frozen checkpoint")
    hits = {b for b, row in isolated.items() if row[1] > 0}
    rc, execution = runner.run_bounded(spike_cmd, out, out / "spike.log", args.timeout)
    spike_ok = rc == 0 and execution == "EXITED"
    native_hit = target in hits if target else True
    if action == STATE:
        tc = json.loads((out / "generator/generated/testcase.json").read_text())
        try:
            rvfi = state.property_for(target).replay((out / "trace_rvfi_hart_00.dasm").read_text(), tc)
            result["state_replay"] = dict(rvfi=rvfi, target=target, native_target_hit=native_hit)
        except (OSError, ValueError) as exc:
            result["state_replay"] = dict(error=str(exc), native_target_hit=False)
            native_hit = False
    if action == "DIRECTED_WT_FP":
        result["directed_replay"] = dict(target=target, native_target_hit=native_hit)
    verdict = evaluate_round(out, tohost, dut_ok, spike_ok, action, native_hit)
    if any(sha(path) != value for path, value in pins.items()):
        raise ValueError("Replay inputs changed")
    result.update(spike_returncode=rc, spike_status=execution, gate=verdict["gate"],
                  gate_blockers=verdict["blockers"], oracle=verdict["classes"], commits=verdict["commits"],
                  first_tohost=verdict["first_tohost"], deviation=verdict["deviation"],
                  native_sha256=sha(cov), tohost=tohost)
    return result, hits, {b: row[1] for b, row in isolated.items() if row[1] > 0}


def credit_bins(scope, obs, val, counts, passed, classes):
    """Credit observed hits, and validate only bins whose own oracle classes are satisfied."""
    table, baseline = oracle_tables()
    applicable = set(counts) & scope
    new_obs = sorted(applicable - obs)
    eligible = sorted(applicable - val) if passed else []
    withheld = {b: oracle.unmet(b, table, classes, counts[b], baseline) for b in eligible}
    withheld = {b: reasons for b, reasons in withheld.items() if reasons}
    new_val = [b for b in eligible if b not in withheld]
    obs.update(new_obs)
    val.update(new_val)
    return new_obs, new_val, withheld


def apply_feedback(scope, obs, val, hits, passed):
    """Rebuild pinned R3 and R6 history under the run-level rule those releases used."""
    applicable = hits & scope
    new_obs = sorted(applicable - obs)
    new_val = sorted(applicable - val) if passed else []
    obs.update(new_obs)
    val.update(new_val)
    return new_obs, new_val


def no_progress(row, delta):
    """A measured zero-delta round or a blocked plan both count toward the plateau."""
    return row.get("status") == "ENHANCEMENT_PLAN" or (row.get("status") == "MEASURED" and not any(delta))


def trial(args, output, corpus=None, agent=None):
    resume = args.resume and corpus is None
    if not resume:
        output.mkdir()
    with (output / "campaign.lock").open("a") as lock:
        fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        return run_trial(args, output, corpus, resume, agent)


def run_trial(args, output, corpus, resume, agent=None):
    c70 = args.mode == "benchmark"
    keys, scope, obs, val = checkpoint(c70)
    if getattr(args, "post_r7", False):
        from cva6_hole_analysis import baseline_r7
        keys, scope, obs, val = baseline_r7()
    elif getattr(args, "post_r6", False):
        from cva6_hole_analysis import baseline_r6
        keys, scope, obs, val = baseline_r6()
    elif getattr(args, "post_r3", False):
        from cva6_hole_analysis import baseline
        keys, scope, obs, val = (item.copy() for item in baseline())
    if getattr(args, "post_r2", False):
        if c70:
            raise ValueError("Post-R2 is only a WT checkpoint")
        audit = RELEASE / "evidence/r3_seed/r2_validated_delta.json"
        if sha(audit) != R2_DELTA_SHA:
            raise ValueError("Post-R2 delta hash mismatch")
        delta = set(json.loads(audit.read_text()))
        if len(delta) != 7 or not delta <= obs - val:
            raise ValueError("Post-R2 delta differs from WT baseline")
        val.update(delta)
    if getattr(args, "wt_evidence", None) and getattr(args, "knowledge_sha256", None) is None:
        import cva6_wt_planner as planner
        args.knowledge_sha256 = planner.load_knowledge()[1]  # Pinned in the config; resume rejects a change.
    config = {k: v for k, v in vars(args).items() if k not in ("out", "resume", "conventional")}
    if config.get("wt_evidence") is None:
        config.pop("wt_evidence", None)
    config["oracle_sha256"] = {path.name: sha(path) for path in (ORACLE_TABLE, BOOT_BASELINE)}
    config["source_sha256"] = {name: sha(Path(__file__).with_name(name)) for name in (
        "cva6_campaign_wt.py", "cva6_oracle.py", "cva6_fp_ref.py", "cva6_deviation.py", "cva6_dut_worker_v115.py",
        "cva6_wt_capabilities.py", "cva6_agent.py", "cva6_qwen_compact_v116.py",
        "cva6_state_proxy_v120.py", "cva6_fp_cast_formal.py", "cva6_pmp_formal.py", "cva6_generators_v116.py", "cva6_execution_runner_v114.py",
    )}
    if getattr(args, "post_r3", False):
        config["source_sha256"]["cva6_hole_analysis.py"] = sha(Path(__file__).with_name("cva6_hole_analysis.py"))
        config["audit_sha256"] = {
            name: sha(RELEASE / "evidence/r3/audit-final" / name)
            for name in ("missing_validated.tsv", "data_family_provenance.tsv")
        }
    if getattr(args, "post_r7", False):
        import cva6_hole_analysis as analysis
        config["oracle_sha256"].update({path.name: sha(path) for path in (analysis.R7_CHECKPOINT, analysis.R7_SCOPE)})
    if getattr(args, "wt_evidence", None):
        config["source_sha256"].update({name: sha(Path(__file__).with_name(name)) for name in
                                        ("cva6_wt_evidence.py", "cva6_wt_planner.py", "cva6_wt_directed_fp.py")})
    config_path = output / "campaign_config.json"
    if resume:
        if json.loads(config_path.read_text()) != config:
            raise ValueError("Resume requires the original campaign options")
    else:
        save(config_path, config)
    if agent is None:
        agent = agents.ProviderAgent(args.provider, args.model, args.ollama_url, args.agent_effort)
    history = []
    start = time.monotonic()
    summary = dict(scope="C70" if c70 else checkpoint_label(args) if getattr(args, "post_r3", False)
                   else "WT_STAGE_F", denominator=len(scope),
                   post_r2=getattr(args, "post_r2", False),
                   baseline=[len(obs), len(val)], rounds=history, stop="ROUND_BUDGET",
                   checkpoint_sha256=C70_SHA if c70 else WT_SHA,
                   provider=args.provider if corpus is None else None,
                   model=args.model if corpus is None else None,
                   max_cycles_per_attempt=args.max_cycles)
    stale = 0
    previous_seconds = 0
    if resume:
        for index in range(args.rounds):
            out = output / f"round1wt_{index + 1}"
            if not out.exists():
                break
            commit = out / "feedback.json"
            if not commit.is_file():
                out.rename(output / f"interrupted-{out.name}-{uuid.uuid4().hex[:8]}")
                break
            row = json.loads(commit.read_text())
            bins_path = out / "native_bins.json"
            if bins_path.is_file() != ("native_bins.json" in row["evidence_sha256"]):
                raise ValueError("Resume native coverage evidence mismatch")
            if row["round"] != index + 1 or any(
                not (out / name).resolve().is_relative_to(out)
                or sha(out / name) != digest for name, digest in row["evidence_sha256"].items()
            ):
                raise ValueError("Resume evidence mismatch")
            counts = json.loads(bins_path.read_text())["counts"] if bins_path.is_file() else {}
            verdict = dict(gate=row.get("gate"), classes=row.get("oracle"))
            if bins_path.is_file() and row.get("dut_completed"):
                # Recompute the gate from the stored traces instead of trusting feedback.json.
                if "tohost" not in row:
                    raise ValueError("Resume round has no replay record")
                verdict = evaluate_round(out, row["tohost"], row["dut_completed"],
                                         row.get("spike_status") == "EXITED" and row.get("spike_returncode") == 0,
                                         row.get("action"),
                                         (row.get("directed_replay") or row.get("state_replay") or {}).get("native_target_hit", True))
                if verdict["gate"] != row.get("gate") or verdict["classes"] != row.get("oracle"):
                    raise ValueError("Resume gate differs from stored traces")
            elif row.get("gate") == "PASS_SCOPED" or counts:
                # A failed DUT run stores empty counts and earns nothing; anything else needs a replay record.
                raise ValueError("Resume round has no replay record")
            delta = credit_bins(scope, obs, val, counts, verdict["gate"] == "PASS_SCOPED", verdict.get("classes") or {})
            if list(delta[:2]) != [row.get("observed_delta", []), row.get("validated_delta", [])]:
                raise ValueError("Resume coverage delta mismatch")
            if row["cumulative"] != [len(obs), len(val)]:
                raise ValueError("Resume cumulative coverage mismatch")
            history.append(row)
            previous_seconds += row["seconds"]
            stale = stale + 1 if no_progress(row, delta[:2]) else 0
    terminal = {"NO_ACTIONABLE_BACKEND", "AGENT_UNAVAILABLE"}
    for index in range(len(history), args.rounds):
        if history and history[-1]["status"] in terminal:
            summary["stop"] = history[-1]["status"]
            break
        if val == scope:
            summary["stop"] = "VALIDATED_COMPLETE"
            break
        if args.plateau and stale >= args.plateau:
            summary["stop"] = "PLATEAU"
            break
        if previous_seconds + time.monotonic() - start >= args.seconds:
            summary["stop"] = "WALL_BUDGET"
            break
        round_name = f"round1wt_{index + 1}"
        out = output / round_name
        out.mkdir()
        row = dict(round=index + 1, status="FAILED")
        history.append(row)
        tick = time.monotonic()
        try:
            target = None
            if corpus is None:
                plan = plan_round(out, args, scope, obs, val, history[:-1], round_name, agent)
                if plan is None:
                    row["status"] = summary["stop"] = "NO_ACTIONABLE_BACKEND"
                    break
                if "agent_plan" in plan:
                    row.update(agent_plan=plan["agent_plan"], selected_by=plan["planner"])
                    if plan["agent_plan"]["status"] != "EXECUTABLE":
                        row["status"] = "ENHANCEMENT_PLAN"
                        stale += 1
                        if args.plateau and stale >= args.plateau:
                            summary["stop"] = "PLATEAU"
                            break
                        continue
                row.update(action=plan["decision"]["action_id"], reason=plan["decision"]["reason"])
                target = plan.get("state_binding", {}).get("target")
                row.update(selected_by=plan["planner"], state_target=target)
                gen = out / "generator"
                gen.mkdir()
                if row["action"] == "DIRECTED_WT_FP":
                    import cva6_wt_directed_fp as directed_fp
                    target = plan["agent_plan"]["target_id"]
                    elf, tohost = directed_fp.generate(gen, target, args.timeout, runner, generators, save,
                                                       plan["agent_plan"].get("stimulus_plan"))
                else:
                    generators.generate(row["action"], gen, out / "plan.json", round_name, args.timeout, execute=True)
                    tohost = generators.validate_manifest(gen, plan)["tohost"]
                    elf = gen / "generated/program.elf"
            else:
                source, digest = corpus[index]
                elf = out / "conventional.elf"
                shutil.copyfile(source, elf)
                if sha(elf) != digest:
                    raise ValueError("Frozen conventional ELF hash mismatch")
                row["action"] = "CONVENTIONAL"
                try:
                    tohost = generators.elf_check(elf, DATA)["tohost"]
                except ValueError:
                    tohost = generators.elf_check(elf, SEQUENCE)["tohost"]
            result, hits, counts = replay(out, elf, tohost, args, keys, row["action"], target)
            row.update(result, status="MEASURED" if result["dut_completed"] else "DUT_FAILED",
                       elf_sha256=sha(elf))
            before = set(val)
            row["observed_delta"], row["validated_delta"], row["withheld"] = credit_bins(
                scope, obs, val, counts, row["gate"] == "PASS_SCOPED", row.get("oracle") or {})
            save(out / "native_bins.json", dict(observed=sorted(hits & scope), counts=counts,
                                                validated=sorted(val - before), withheld=row["withheld"],
                                                excluded_observed=sorted(hits - scope)))
        except agents.AgentUnavailable as exc:
            row["status"] = summary["stop"] = "AGENT_UNAVAILABLE"
            row["error"] = str(exc)
            break
        except Exception as exc:
            row["status"] = "FAILED"
            row["error"] = str(exc)
        finally:
            row.update(cumulative=[len(obs), len(val)], seconds=round(time.monotonic() - tick, 3))
            row["evidence_sha256"] = {str(p.relative_to(out)): sha(p) for p in sorted(out.rglob("*"))
                                      if p.is_file() and not p.is_symlink()}
            save(out / "feedback.json", row)
            save(output / "summary.json", summary)
        stale = stale + 1 if no_progress(row, (row.get("observed_delta"), row.get("validated_delta"))) else 0
        if args.plateau and stale >= args.plateau:
            summary["stop"] = "PLATEAU"
            break
    if history and history[-1]["status"] in terminal:
        summary["stop"] = history[-1]["status"]
    summary.update(final=[len(obs), len(val)], seconds=round(previous_seconds + time.monotonic() - start, 3),
                   observed_delta_total=len(obs) - summary["baseline"][0],
                   validated_delta_total=len(val) - summary["baseline"][1],
                   reported_dut_cycles=sum(row.get("cycles") or 0 for row in history),
                   cycle_budget_upper_bound=args.rounds * args.max_cycles)
    if getattr(args, "wt_evidence", None):
        elapsed = 0
        time_to_target = {}
        for row in history:
            elapsed += row["seconds"]
            target = (row.get("agent_plan") or {}).get("target_id")
            if row.get("gate") == "PASS_SCOPED" and target in row.get("validated_delta", []):
                time_to_target.setdefault(target, round(elapsed, 3))
        summary["performance"] = dict(
            attempts=len(history), replay_attempts=sum("dut_completed" in row for row in history),
            validated_target_seconds=time_to_target,
            validated_bins_per_hour=(round(summary["validated_delta_total"] * 3600 / summary["seconds"], 2)
                                     if summary["seconds"] > 0 else None),
        )
    save(output / "summary.json", summary)
    return summary


def main():
    if len(sys.argv) > 1 and sys.argv[1] in ("explain-hole", "audit-capabilities"):
        from cva6_hole_analysis import main as hole_main
        return hole_main()
    parser = argparse.ArgumentParser(description=__doc__)
    modes = parser.add_subparsers(dest="mode", required=True)
    for mode in ("smoke", "campaign", "benchmark"):
        sub = modes.add_parser(mode, help={"smoke": "one live WT round", "campaign": "bounded live AUTO WT rounds",
                                           "benchmark": "paired C70 pilot using a frozen conventional ELF list"}[mode])
        sub.add_argument("--out", type=Path, required=True, help="new run directory")
        sub.add_argument("--timeout", type=int, default=40, help="seconds per generator, DUT or Spike")
        sub.add_argument("--llm-timeout", type=int, default=240)
        sub.add_argument("--provider", choices=PROVIDERS, default=agents.default_provider(),
                         help="default: FUSIONDV_PROVIDER, else claude with API credentials, else claude-code")
        sub.add_argument("--agent-effort", choices=["low", "medium", "high", "xhigh", "max"],
                         default=agents.CLAUDE_EFFORT, help="Claude effort level")
        sub.add_argument("--model", default=os.getenv("FUSIONDV_MODEL"))
        sub.add_argument("--ollama-url", default=os.getenv("FUSIONDV_OLLAMA_URL", agents.OLLAMA_DEFAULT))
        sub.add_argument("--agent-retries", type=int, choices=range(3), default=1)
        sub.add_argument("--agent-fallback", choices=["stop", "ranked"], default="stop")
        sub.set_defaults(resume=False, state_target=TARGET)
        if mode == "campaign":
            sub.add_argument("--resume", action="store_true")
            sub.add_argument("--wt-evidence", help="compiled R6 evidence index for exact-target planning")
            checkpoint_group = sub.add_mutually_exclusive_group()
            checkpoint_group.add_argument("--post-r2", action="store_true", help="start at pinned R2 WT credit")
            checkpoint_group.add_argument("--post-r3", action="store_true",
                                          help="use source-backed R4 policy from final R3 WT credit")
            checkpoint_group.add_argument("--post-r6", action="store_true",
                                          help="start from the pinned R6 final state, 1664/1623")
            checkpoint_group.add_argument("--post-r7", action="store_true",
                                          help="start from the audited R7 ledger: pending bins stay open")
        if mode == "smoke":
            sub.add_argument("--state-target", choices=state.PROPERTIES, default=TARGET)
        sub.add_argument("--max-cycles", type=int, default=30000)
        sub.add_argument("--seconds", type=int, default=3600, help="wall-time admission budget per arm")
        sub.add_argument("--top-k", type=int, default=8, help="number of ranked examples in model context (3â€“12)")
        sub.add_argument("--plateau", type=int, default=0 if mode != "campaign" else 3,
                         help="stop after this many consecutive rounds without gain or with a blocked plan; 0 disables")
        sub.set_defaults(goal="AUTO", rounds=1)
        if mode == "smoke":
            sub.add_argument("--goal", choices=["AUTO", *ACTIONS], default="AUTO")
        else:
            sub.add_argument("--rounds", type=int, default=2, help="attempt limit per arm (1â€“30)")
        if mode == "benchmark":
            sub.add_argument("--conventional", type=Path, required=True,
                             help="pre-registered JSON array of {elf, sha256}, paths relative to manifest")
            sub.add_argument("--conventional-first", action="store_true")
    args = parser.parse_args()
    if getattr(args, "post_r6", False) or getattr(args, "post_r7", False):
        args.post_r3 = True  # These share the R3 hole policy; only the starting credit differs.
    if getattr(args, "wt_evidence", None):
        if not args.post_r3:
            parser.error("--wt-evidence requires the WT --post-r3, --post-r6 or --post-r7 checkpoint")
        import cva6_wt_planner as planner
        args.wt_evidence = str(Path(args.wt_evidence).resolve())
        _, args.wt_evidence_sha256 = planner.load_index(Path(args.wt_evidence))
    if not (1 <= args.rounds <= 30 and 1 <= args.timeout <= 180 and 30 <= args.llm_timeout <= 300
            and 1 <= args.max_cycles <= 200000 and 3 <= args.top_k <= 12
            and 0 <= args.plateau <= args.rounds + 3 and args.seconds > 0):
        parser.error("invalid bounds; see mode --help")
    if args.provider not in PROVIDERS:
        parser.error("invalid FUSIONDV_PROVIDER")
    if not args.model:
        args.model = ("ranked-v1" if args.provider == "deterministic"
                      else agents.CLAUDE_MODEL if args.provider in agents.CLAUDE_PROVIDERS
                      else "qwen3:4b-instruct")
    url = urlsplit(args.ollama_url)
    if url.scheme not in ("http", "https") or not url.hostname or url.username or url.password or url.query or url.fragment:
        parser.error("Ollama URL must be an HTTP(S) endpoint without credentials, query or fragment")
    if not SIM.is_file() or not SPIKE.is_file():
        parser.error("WT simulator/Spike missing; verify release and FUSIONDV_TOOLS_ROOT")
    output = args.out.resolve()
    output.parent.mkdir(parents=True, exist_ok=True)
    if args.mode != "benchmark":
        reports = [trial(args, output)]
    else:
        manifest = args.conventional.resolve()
        records = json.loads(manifest.read_text())
        corpus = [((manifest.parent / r["elf"]).resolve(), r["sha256"]) for r in records[:args.rounds]]
        if len(corpus) != args.rounds or any(sha(path) != digest for path, digest in corpus):
            parser.error("conventional manifest lacks a matching ELF for each attempt")
        output.mkdir()
        shutil.copyfile(manifest, output / "conventional_manifest.json")
        order = ["conventional", "fusiondv"] if args.conventional_first else ["fusiondv", "conventional"]
        comparison = {name: trial(args, output / name, corpus if name == "conventional" else None)
                      for name in order}
        save(output / "comparison.json", comparison)
        reports = list(comparison.values())
    print(output)
    return 0 if all(r["rounds"] and all(x["status"] == "MEASURED" for x in r["rounds"]) for r in reports) else 2


if __name__ == "__main__":
    sys.exit(main())

