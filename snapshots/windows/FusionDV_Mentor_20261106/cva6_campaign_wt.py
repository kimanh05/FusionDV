#!/usr/bin/env python3
"""Run FusionDV with exact native WT accounting and a scoped Spike gate."""
import argparse
import csv
import io
import json
import re
import shutil
import sys
import time
import zipfile
from pathlib import Path

import cva6_deviation as deviation
import cva6_dut_worker_v115 as worker
import cva6_execution_runner_v114 as runner
import cva6_generators_v116 as generators
import cva6_orchestrator_v116 as orchestrator
import cva6_qwen_compact_v116 as model
import cva6_state_proxy_v120 as state
from fusiondv_release_paths import ROOT, CVA6

RELEASE = ROOT.parent
DATA, SEQUENCE, STATE = generators.DATA, generators.SEQUENCE, generators.STATE
ACTIONS = {"DATA": DATA, "SEQUENCE": SEQUENCE, "STATE": STATE}
TARGET = state.TARGET
SIM = CVA6 / "work-ver-wt/Variane_native_signature"
SPIKE = CVA6 / "work-ver-wt/spike"
BRIDGE = CVA6 / "tests/round1e/cva6_verilator_bridge.py"
sha = worker.sha
WT_SHA = {
    "observed.dat": "c9d466e51513e5623bfcadd423e1f3998966022c112b99f9c7dbd4418da48e2f",
    "validated.dat": "bed5bd076579704b9cbe132540042a03910c6a668ecb00ee1fb272931b8ff6b8",
    "frozen_policy.tsv": "92ed2f40c3865ed18d35af10201a431e203fe22771148c9b23c6c235128df00d",
}
REPLAY_SHA = {
    SIM: "bd8611bbdef3655b14aa6d58da816b5cadbfb7fd24a5b3fbe6a7ffb1d1123cb7",
    SPIKE: "0b7024c800c9b5fb14ffa0f2d40d622979c77ae548926033af8e4d49fe6a0cda",
}
C70_SHA = "f3d74db475ffdd53b3f01026c49e53dfb7f14c91c9046dfd973b946889d1e9d3"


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


def rank(scope, obs, val, history):
    groups = {action: [] for action in ACTIONS.values()}
    for b in sorted(scope - val):
        action = None
        if b == TARGET:
            action = STATE
        elif b.startswith(("cg_m_ext.", "cg_alu.")):
            action = DATA
        elif re.search(r"branch|jump|compressed|cg_rv64i_ctrl|cg_rv64c", b, re.I):
            action = SEQUENCE
        if action:
            groups[action].append((b in obs, b))
    candidates = []
    for goal, action in ACTIONS.items():
        misses = sorted(groups[action])
        trials = [row for row in history if row.get("action") == action]
        gain = sum(len(row.get("validated_delta", [])) for row in trials)
        candidate = dict(id=action, profile=generators.PROFILES[action], strategy=goal,
                         missing_bin_count=len(misses), unobserved_count=sum(not x[0] for x in misses),
                         examples=[b for _, b in misses[:12]], attempts=len(trials), validated_gain=gain,
                         last_gate=trials[-1].get("gate") if trials else None)
        candidates.append(candidate)
    return sorted(candidates, key=lambda c: (-c["unobserved_count"] / (1 + c["attempts"]), c["id"]))


def plan_round(out, args, scope, obs, val, history, round_name):
    candidates = rank(scope, obs, val, history)
    bridge_pin = json.loads(state.PROFILE.read_text())["pins"]
    expected = next(v for k, v in bridge_pin.items() if k.endswith("/cva6_verilator_bridge.py"))
    status = {}
    for c in candidates:
        action = c["id"]
        try:
            generators.preflight(action)
            if action == STATE and args.mode != "smoke" and TARGET in val:
                raise ValueError("single supported JALR target already validated")
            if action == STATE and args.mode == "benchmark":
                raise ValueError("STATE WT replay outside registered C70 pilot")
            if not c["missing_bin_count"] and args.mode != "smoke":
                raise ValueError("no classified remaining bins")
            status[action] = "AVAILABLE"
        except Exception as exc:
            status[action] = f"UNAVAILABLE: {exc}"
    save(out / "backend_status.json", dict(actions=status, bridge_sha256=sha(BRIDGE),
                                           bmc_expected_bridge_sha256=expected))
    allowed = [c for c in candidates if status[c["id"]] == "AVAILABLE"
               and args.goal in ("AUTO", c["strategy"])]
    if not allowed:
        return None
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
    recent = [{**{k: row[k] for k in ("round", "action", "gate") if k in row},
               **{k: len(row.get(k, [])) for k in ("observed_delta", "validated_delta")}}
              for row in history[-3:]]
    context = dict(candidates=allowed, backend_status=status, recent_outcomes=recent,
                   coverage=dict(observed=len(obs), validated=len(val), total=len(scope)),
                   rules=("Ranked exact holes are hypotheses. DATA and Cascade are unconstrained. "
                          "STATE supports one JALR predicate. Prefer new holes and use recent measured "
                          "outcomes to decide whether another backend is better. Explain the choice briefly."))
    save(out / "selector_context.json", context)
    for attempt in range(2):
        raw = model.live_choose(context, out, f"selector_{attempt}", args.llm_timeout,
                                num_predict=160)
        save(out / f"decision_{attempt}.json", raw)
        try:
            decision = orchestrator.p.validate_choice(raw, allowed)
            orchestrator.evidence_claims(raw, dict(executable_generator_actions=[c["id"] for c in allowed]))
            if raw["first_check"] != "Generate one new ELF testcase.":
                raise ValueError("Invalid first_check")
            break
        except ValueError as exc:
            context["last_rejection"] = str(exc)
    else:
        raise ValueError("Model did not return a valid executable decision")
    plan = dict(decision=decision, planner=model.LIVE_PLANNER, model=model.MODEL,
                requested_goal=args.goal, resume_binding=dict(round=round_name),
                candidates=[state.candidate(None)] if decision["action_id"] == STATE else allowed,
                state_binding=dict(profile=state.ID, target=TARGET, profile_sha256=state.PROFILE_SHA,
                                   scope=state.SCOPE))
    save(out / "plan.json", plan)
    return plan


def read_commits(path, tohost):
    # WT strict trace normalization from mentor_fp_check_20261104.py.
    rows, active = [], False
    for line in path.read_text(errors="replace").splitlines():
        line = re.sub(r"^core\s+0:\s+", "", line)
        match = re.match(r"([0-3])\s+0x([0-9a-f]+)\s+\(0x([0-9a-f]+)\)", line)
        if not match:
            continue
        privilege, pc, opcode = (int(v, 16) for v in match.groups())
        active = active or pc == 0x80000000
        if not active:
            continue
        if opcode & 3 != 3:
            opcode &= 65535
        writes = {f"{kind}{int(n)}": int(value, 16)
                  for kind, n, value in re.findall(r"\b([xf])\s*(\d+)\s+0x([0-9a-f]+)", line)
                  if kind != "x" or int(n)}
        rows.append(dict(pc=pc, opcode=opcode, privilege=privilege, writes=writes))
        store = re.search(r"\bmem\s+0x([0-9a-f]+)\s+0x([0-9a-f]+)", line)
        if store and int(store[1], 16) == tohost:
            return rows, int(store[2], 16)
    return rows, None


def gate(rtl, ref, rtl_end, ref_end, dut_ok, spike_ok, deviations):
    return bool(dut_ok and spike_ok and rtl and rtl == ref and rtl_end == ref_end == 1
                and not deviations)


def replay(out, elf, tohost, args, keys, action):
    cov = out / "logs/round1b/coverage_smoke.dat"
    cov.parent.mkdir(parents=True)
    dut_cmd = [str(SIM), "--seed=20261028", f"--max-cycles={args.max_cycles}",
               "+debug_disable=1", str(elf), f"+tohost_addr={tohost:x}",
               f"+time_out={args.max_cycles}"]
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
        return result, hits
    isolated = native(cov.read_bytes())
    if keys != {b: row[0] for b, row in isolated.items()}:
        raise ValueError("DUT coverage metadata differs from frozen checkpoint")
    hits = {b for b, row in isolated.items() if row[1] > 0}
    rc, execution = runner.run_bounded(spike_cmd, out, out / "spike.log", args.timeout)
    trace = out / "trace_rvfi_hart_00.dasm"
    rtl, rtl_end = read_commits(trace, tohost) if trace.is_file() else ([], None)
    ref, ref_end = read_commits(out / "spike.log", tohost)
    save(out / "normalized.json", dict(rtl=rtl, spike=ref))
    review = deviation.parse(log)
    # Trap equivalence is outside this gate. Withhold credit when either trace reports traps.
    trap = any(re.search(r"\b(?:trap|exception|interrupt)\b", p.read_text(errors="replace"), re.I)
               for p in (trace, out / "spike.log") if p.is_file())
    passed = gate(rtl, ref, rtl_end, ref_end, dut_ok, rc == 0 and execution == "EXITED",
                  trap or review["deviation_review"] == "REVIEW_REQUIRED")
    if action == STATE:
        tc = json.loads((out / "generator/generated/testcase.json").read_text())
        try:
            rvfi = state.check_trace(trace.read_text(), tc["base"], tc["immediate"])
            result["state_replay"] = dict(rvfi=rvfi, native_target_hit=TARGET in hits)
        except (OSError, ValueError) as exc:
            result["state_replay"] = dict(error=str(exc))
        passed = passed and result["state_replay"].get("native_target_hit", False)
    if any(sha(path) != value for path, value in pins.items()):
        raise ValueError("Replay inputs changed")
    result.update(spike_returncode=rc, spike_status=execution,
                  gate="PASS_SCOPED" if passed else "WITHHELD",
                  commits=[len(rtl), len(ref)], first_tohost=[rtl_end, ref_end],
                  traps_reported=trap, deviation=review, native_sha256=sha(cov))
    return result, hits


def apply_feedback(scope, obs, val, hits, passed):
    applicable = hits & scope
    new_obs = sorted(applicable - obs)
    new_val = sorted(applicable - val) if passed else []
    obs.update(new_obs)
    val.update(new_val)
    return new_obs, new_val


def trial(args, output, corpus=None):
    c70 = args.mode == "benchmark"
    keys, scope, obs, val = checkpoint(c70)
    output.mkdir()
    history = []
    start = time.monotonic()
    summary = dict(scope="C70" if c70 else "WT_STAGE_F", denominator=len(scope),
                   baseline=[len(obs), len(val)], rounds=history, stop="ROUND_BUDGET",
                   checkpoint_sha256=C70_SHA if c70 else WT_SHA,
                   provider=model.PROVIDER if corpus is None else None,
                   model=model.MODEL if corpus is None else None,
                   max_cycles_per_attempt=args.max_cycles)
    stale = 0
    for index in range(args.rounds):
        if time.monotonic() - start >= args.seconds:
            summary["stop"] = "WALL_BUDGET"
            break
        round_name = f"round1wt_{index + 1}"
        out = output / round_name
        out.mkdir()
        row = dict(round=index + 1, status="FAILED")
        history.append(row)
        tick = time.monotonic()
        try:
            if corpus is None:
                plan = plan_round(out, args, scope, obs, val, history[:-1], round_name)
                if plan is None:
                    row["status"] = summary["stop"] = "NO_ACTIONABLE_BACKEND"
                    break
                row.update(action=plan["decision"]["action_id"], reason=plan["decision"]["reason"])
                gen = out / "generator"
                gen.mkdir()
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
            result, hits = replay(out, elf, tohost, args, keys, row["action"])
            row.update(result, status="MEASURED" if result["dut_completed"] else "DUT_FAILED",
                       elf_sha256=sha(elf))
            row["observed_delta"], row["validated_delta"] = apply_feedback(
                scope, obs, val, hits, row["gate"] == "PASS_SCOPED")
            save(out / "native_bins.json", dict(observed=sorted(hits & scope),
                                                validated=sorted(hits & scope) if row["gate"] == "PASS_SCOPED" else [],
                                                excluded_observed=sorted(hits - scope)))
        except Exception as exc:
            row["error"] = str(exc)
        finally:
            row.update(cumulative=[len(obs), len(val)], seconds=round(time.monotonic() - tick, 3))
            row["evidence_sha256"] = {str(p.relative_to(out)): sha(p) for p in sorted(out.rglob("*"))
                                      if p.is_file() and not p.is_symlink()}
            save(out / "feedback.json", row)
            save(output / "summary.json", summary)
        stale = 0 if row.get("observed_delta") or row.get("validated_delta") else stale + 1
        if args.plateau and stale >= args.plateau:
            summary["stop"] = "PLATEAU"
            break
    summary.update(final=[len(obs), len(val)], seconds=round(time.monotonic() - start, 3),
                   reported_dut_cycles=sum(row.get("cycles") or 0 for row in history),
                   cycle_budget_upper_bound=args.rounds * args.max_cycles)
    save(output / "summary.json", summary)
    return summary


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    modes = parser.add_subparsers(dest="mode", required=True)
    for mode in ("smoke", "campaign", "benchmark"):
        sub = modes.add_parser(mode, help={"smoke": "one live WT round", "campaign": "bounded live AUTO WT rounds",
                                           "benchmark": "paired C70 pilot using a frozen conventional ELF list"}[mode])
        sub.add_argument("--out", type=Path, required=True, help="new run directory")
        sub.add_argument("--timeout", type=int, default=40, help="seconds per generator, DUT or Spike")
        sub.add_argument("--llm-timeout", type=int, default=90)
        sub.add_argument("--max-cycles", type=int, default=30000)
        sub.add_argument("--seconds", type=int, default=3600, help="wall-time admission budget per arm")
        sub.add_argument("--top-k", type=int, default=8, help="number of ranked examples in model context (3–12)")
        sub.add_argument("--plateau", type=int, default=0 if mode != "campaign" else 3,
                         help="stop after this many consecutive zero-delta attempts; 0 disables")
        sub.set_defaults(goal="AUTO", rounds=1)
        if mode == "smoke":
            sub.add_argument("--goal", choices=["AUTO", *ACTIONS], default="AUTO")
        else:
            sub.add_argument("--rounds", type=int, default=2, help="attempt limit per arm (1–30)")
        if mode == "benchmark":
            sub.add_argument("--conventional", type=Path, required=True,
                             help="pre-registered JSON array of {elf, sha256}, paths relative to manifest")
            sub.add_argument("--conventional-first", action="store_true")
    args = parser.parse_args()
    if not (1 <= args.rounds <= 30 and 1 <= args.timeout <= 180 and 30 <= args.llm_timeout <= 300
            and 1 <= args.max_cycles <= 200000 and 3 <= args.top_k <= 12
            and 0 <= args.plateau <= args.rounds + 3 and args.seconds > 0):
        parser.error("invalid bounds; see mode --help")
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

