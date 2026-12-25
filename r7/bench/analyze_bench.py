#!/usr/bin/env python3
"""Aggregate a FusionDV benchmark phase into metrics, tables and plots.

Usage: python3 analyze_bench.py <phase> [<phase> ...]   (plots need r7/bench/.venv-plot/bin/python)
Reads r7/bench/runs/<phase>/<checkpoint>/<arm>/seed<k>/{campaign_config.json,events.jsonl,summary.json}.
"""
import collections
import json
import statistics
import sys
from pathlib import Path

R = Path.home() / "fusiondv-r7-wip"
ORDER = ["claude", "hybrid", "ucb", "round_robin", "drvfuzz", "drvfuzz_native", "drvfuzz_native_guided", "cascade", "bmc",
         "riscv_dv"]
LABEL = dict(claude="FusionDV+Claude", hybrid="Hybrid UCB+Claude", ucb="UCB1 scheduler", round_robin="Round-robin",
             drvfuzz="DRVFuzz only (Mode A)", drvfuzz_native="DRVFuzz native (Mode B)",
             drvfuzz_native_guided="DRVFuzz native+guided (Mode B)", cascade="Cascade only", bmc="BMC proxy only",
             riscv_dv="riscv-dv PyFlow (ref)")
PAIRS = (("hybrid", "ucb"), ("hybrid", "claude"), ("hybrid", "round_robin"), ("claude", "ucb"), ("claude", "round_robin"),
         ("ucb", "round_robin"), ("drvfuzz_native_guided", "drvfuzz"), ("drvfuzz_native", "drvfuzz"),
         ("ucb", "cascade"))
VERIFIED_KI = {"KI-042", "KI-071", "KI-060", "KI-074", "KI-044", "KI-065", "KI-083", "KI-FCVT-NV", "KI-DIVSQRT-RM",
               "KI-DIVSQRT-BOX", "KI-PMP-TOR", "KI-MPP2", "KI-ZEXTH"}
MILESTONES = (5, 10, 25, 50, 100, 150, 200)


def load(phase):
    rows = []
    for summary in sorted((R / "r7/bench/runs" / phase).glob("*/*/seed*/summary.json")):
        d = summary.parent
        events = [json.loads(l) for l in (d / "events.jsonl").read_text().splitlines()]
        triage = json.loads((d / "triage.json").read_text())["summary"] if (d / "triage.json").is_file() else None
        job = json.loads((d / "job.json").read_text()) if (d / "job.json").is_file() else None
        native = json.loads((d / "native_findings.json").read_text())["summary"] if (d / "native_findings.json").is_file() else None
        rows.append(dict(dir=d, phase=phase, config=json.loads((d / "campaign_config.json").read_text()),
                         summary=json.loads(summary.read_text()), events=events, triage=triage, job=job, native=native))
    return rows


def campaign_metrics(row):
    s, ev = row["summary"], row["events"]
    budget = s.get("budget_seconds") or row["config"]["budget_seconds"]
    start = next(e for e in ev if e["type"] == "start")
    # Headline metrics count only attempts that finished inside the wall budget.
    attempts = [e for e in ev if e["type"] == "attempt" and e["t"] <= budget]
    plans = [e for e in ev if e["type"] == "plan"]
    v0, o0 = start["validated"], start["observed"]
    curve = [(0.0, 0, 0, 0)]
    first_new, milestones, stall, longest, gains, plateaus = None, {}, 0, 0, [], 0
    for i, a in enumerate(attempts, 1):
        dv = a["cumulative"][1] - v0
        curve.append((a["t"], i, dv, a["cumulative"][0] - o0))
        n = len(a.get("new_validated", []))
        gains.append(n)
        if n and first_new is None:
            first_new = a["t"]
        for m in MILESTONES:
            if dv >= m and m not in milestones:
                milestones[m] = a["t"]
        stall = 0 if n else stall + 1
        if stall == 10:
            plateaus += 1
        longest = max(longest, stall)
    tools = collections.Counter()
    cpu = 0.0
    for a in attempts:
        tools["generate"] += a.get("gen_seconds") or 0
        cpu += a.get("gen_cpu_seconds") or 0
        for t in a.get("tools", []):
            tools["DUT" if t["tool"].startswith("Variane") else "Spike" if t["tool"] == "spike" else t["tool"]] += t["wall"]
            cpu += t["cpu"]
        tools["repro"] += a.get("seconds_repro") or 0
    agent = s.get("agent_seconds", 0)
    native_mode = s.get("mode") == "NATIVE_END_TO_END"
    if native_mode:  # Mode B: DUT seconds from the shim; the rest of the native loop is DRVFuzz-internal
        tools = collections.Counter(DUT=s.get("dut_seconds_in_budget") or 0)
        tools["native_other"] = max(0.0, min(s["seconds"], budget) - tools["DUT"])
    hybrid = None
    if s["arm"] == "hybrid":
        by = collections.defaultdict(lambda: [0, 0])
        for a in attempts:
            src = a.get("hybrid_source") or "UCB"
            kind = "claude_batch" if src == "CLAUDE" else ("ucb_pull_of_claude_arm" if (a.get("ucb_arm") or "").startswith("CLAUDE#")
                                                            else "ucb_preset")
            by[kind][0] += 1
            by[kind][1] += len(a.get("new_validated", []))
        calls = [p for p in plans if p.get("agent_called")]
        hybrid = dict(calls=len(calls), call_t=[p["t"] for p in calls], triggers=[p.get("trigger") for p in calls][:12],
                      attempts_and_gain={k: dict(attempts=v[0], new_validated=v[1]) for k, v in by.items()},
                      stop_by_claude=s["stop"] == "NO_BACKEND_SUPPORTS_TARGET")
    job = row.get("job") or {}
    tri = row["triage"] or dict(verified_ki={}, suspected_ki={}, rtl_candidates={}, template_known_issues=[], buckets={})
    roots = {k: t for k, t in tri["verified_ki"].items() if t <= budget}
    suspected = {k: t for k, t in tri["suspected_ki"].items() if t <= budget}
    candidates = {k: v["t"] for k, v in tri["rtl_candidates"].items() if v["t"] <= budget}
    # Orchestration behaviour
    switches_after_stall = stalls_seen = 0
    prev = None
    for p in plans:
        if prev is not None and prev["executed"] and prev["new_validated"] == 0:
            stalls_seen += 1
            if (p["decision"]["backend"], p["decision"]["knobs"]) != (prev["decision"]["backend"], prev["decision"]["knobs"]):
                switches_after_stall += 1
        prev = dict(p, executed=sum(1 for a in attempts if a["round"] == p["round"]),
                    new_validated=sum(len(a.get("new_validated", [])) for a in attempts if a["round"] == p["round"]))
    gain = curve[-1][2]
    gain_obs = curve[-1][3]
    return dict(
        arm=s["arm"], checkpoint=s["checkpoint"], seed=s["seed"], stop=s["stop"], seconds=s["seconds"],
        attempts=len(attempts), rounds=len(plans), new_validated=gain, new_observed=gain_obs,
        final_validated=start["validated"] + gain, first_new_validated_t=first_new, milestones=milestones,
        longest_zero_gain_streak=longest, trailing_zero_gain_streak=stall,
        failed_attempts=s["failed_attempts"], voided_attempts=s["voided_attempts"],
        time=dict(tools, agent=agent, total=min(s["seconds"], budget),
                  other=round(max(0.0, min(s["seconds"], budget) - agent - sum(tools.values())), 1)), cpu_seconds=round(cpu, 1),
        agent_cost_usd=s.get("agent_cost_usd_list_price", 0), validator_rejections=s.get("validator_rejections", 0),
        seconds_per_new_bin=round(min(s["seconds"], budget) / gain, 2) if gain else None,
        usd_per_new_bin=round(s.get("agent_cost_usd_list_price", 0) / gain, 4) if gain else None,
        backend_counts=dict(collections.Counter(a["backend"] for a in attempts)), bug_roots=roots,
        suspected_ki=suspected, rtl_candidates=candidates, template_known_issues=tri["template_known_issues"],
        triage_buckets=tri["buckets"], first_verified_ki_t=min(roots.values()) if roots else None,
        switches_after_stall=switches_after_stall, rounds_after_stall=stalls_seen,
        unsupported_focus=sum(len(p.get("unsupported_focus_groups") or []) for p in plans),
        no_backend_stop=s["stop"] == "NO_BACKEND_SUPPORTS_TARGET",
        plateau_episodes=plateaus, bins_per_wall_second=round(gain / max(min(s["seconds"], budget), 1e-9), 4),
        agent_calls=s.get("agent_calls", 0), hybrid=hybrid, mode="B" if native_mode else "A",
        primary_programs=s.get("primary_programs"), validation_seconds=s.get("validation_seconds"),
        native_findings=row.get("native"),
        job_cpu_seconds=round((job.get("cpu_user_seconds") or 0) + (job.get("cpu_sys_seconds") or 0), 1) if job else None,
        job_wall_seconds=job.get("wall_seconds"), peak_tree_rss_mb=round(job["peak_tree_rss_kb"] / 1024) if job.get("peak_tree_rss_kb") else None,
        min_mem_available_mb=round(job["min_mem_available_kb"] / 1024) if job.get("min_mem_available_kb") else None,
        curve=curve, validated_set=sorted(set().union(*(set(a.get("new_validated", [])) for a in attempts))) if attempts else [],
        decisions=[dict(round=p["round"], t=p["t"], backend=p["decision"]["backend"], knobs=p["decision"]["knobs"],
                        agent_called=p.get("agent_called"), trigger=p.get("trigger"),
                        attempts=p["decision"].get("attempts"), rationale=(p["decision"].get("rationale") or "")[:300],
                        agent_seconds=(p.get("agent") or {}).get("seconds")) for p in plans],
        attempt_backends=[(a["t"], a["backend"], len(a.get("new_validated", []))) for a in attempts])


def aggregate(metrics):
    groups = collections.defaultdict(list)
    for m in metrics:
        groups[(m["checkpoint"], m["arm"])].append(m)
    table = {}
    for (ck, arm), ms in groups.items():
        def stat(key):
            vals = [m[key] for m in ms if m[key] is not None]
            return dict(mean=round(statistics.mean(vals), 2), min=min(vals), max=max(vals), n=len(vals)) if vals else None
        union = set().union(*(set(m["validated_set"]) for m in ms))
        table[f"{ck}/{arm}"] = dict(
            checkpoint=ck, arm=arm, seeds=sorted(m["seed"] for m in ms),
            new_validated=stat("new_validated"), new_observed=stat("new_observed"), attempts=stat("attempts"),
            first_new_validated_t=stat("first_new_validated_t"), longest_zero_gain_streak=stat("longest_zero_gain_streak"),
            seconds_per_new_bin=stat("seconds_per_new_bin"), agent_cost_usd=stat("agent_cost_usd"),
            failed_attempts=stat("failed_attempts"), voided_attempts=stat("voided_attempts"),
            union_new_validated=len(union),
            bug_roots=sorted(set().union(*(set(m["bug_roots"]) for m in ms))),
            suspected_ki=sorted(set().union(*(set(m["suspected_ki"]) for m in ms))),
            rtl_candidates=sorted(set().union(*(set(m["rtl_candidates"]) for m in ms))),
            first_verified_ki_t=stat("first_verified_ki_t"),
            plateau_episodes=stat("plateau_episodes"), bins_per_wall_second=stat("bins_per_wall_second"),
            agent_calls=stat("agent_calls"), job_cpu_seconds=stat("job_cpu_seconds"), peak_tree_rss_mb=stat("peak_tree_rss_mb"),
            min_mem_available_mb=stat("min_mem_available_mb"), primary_programs=stat("primary_programs"),
            validation_seconds=stat("validation_seconds"),
            sd_new_validated=round(statistics.stdev([m["new_validated"] for m in ms]), 2) if len(ms) > 1 else None,
            per_seed_new_validated={m["seed"]: m["new_validated"] for m in ms},
            mean_time=dict((k, round(statistics.mean(m["time"].get(k, 0) for m in ms), 1))
                           for k in ("generate", "DUT", "Spike", "agent", "other", "native_other", "total")),
            backend_share=dict(sum((collections.Counter(m["backend_counts"]) for m in ms), collections.Counter())),
            switches_after_stall=sum(m["switches_after_stall"] for m in ms),
            rounds_after_stall=sum(m["rounds_after_stall"] for m in ms))
    # Complementarity within each (checkpoint, seed) group.
    overlap = {}
    by_group = collections.defaultdict(dict)
    for m in metrics:
        by_group[(m["checkpoint"], m["seed"])][m["arm"]] = set(m["validated_set"])
    for (ck, seed), arms in by_group.items():
        everything = set().union(*arms.values())
        overlap[f"{ck}/seed{seed}"] = dict(union_all_arms=len(everything), unique_to_arm={
            a: len(v - set().union(*(w for b, w in arms.items() if b != a))) for a, v in arms.items()})
    # Equal-attempt comparison inside each (checkpoint, seed) group: validated bins after K testcases, where
    # K is the smallest attempt count among the arms that ran the whole budget (single-arm BMC excluded).
    equal = {}
    for (ck, seed) in sorted({(m["checkpoint"], m["seed"]) for m in metrics}):
        ms = {m["arm"]: m for m in metrics if (m["checkpoint"], m["seed"]) == (ck, seed) and m["arm"] not in ("bmc", "riscv_dv")}
        if not ms:
            continue
        k = min(m["attempts"] for m in ms.values())
        equal[f"{ck}/seed{seed}"] = dict(k=k, validated_at_k={a: next((p[2] for p in m["curve"] if p[1] == k), m["curve"][-1][2])
                                                               for a, m in ms.items()})
    for ck in {m["checkpoint"] for m in metrics}:
        for arm in {m["arm"] for m in metrics if m["checkpoint"] == ck}:
            row = table.get(f"{ck}/{arm}")
            if row is None:
                continue
            ms = [m for m in metrics if m["checkpoint"] == ck and m["arm"] == arm]
            row["milestone_seconds"] = {str(t): (round(statistics.mean(m["milestones"][t] for m in ms), 1)
                                                 if all(t in m["milestones"] for m in ms) else f"{sum(t in m['milestones'] for m in ms)}/{len(ms)} seeds")
                                        for t in MILESTONES}
            row["validated_per_attempt"] = round(statistics.mean(m["new_validated"] / m["attempts"] for m in ms if m["attempts"]), 3) \
                if any(m["attempts"] for m in ms) else None
    paired = {}
    for ck in sorted({m["checkpoint"] for m in metrics}):
        for a, b in PAIRS:
            xa = {m["seed"]: m for m in metrics if m["checkpoint"] == ck and m["arm"] == a}
            xb = {m["seed"]: m for m in metrics if m["checkpoint"] == ck and m["arm"] == b}
            seeds = sorted(set(xa) & set(xb))
            if not seeds:
                continue
            for key in ("new_validated", "bins_per_wall_second"):
                d = [xa[k][key] - xb[k][key] for k in seeds]
                wins, losses = sum(x > 0 for x in d), sum(x < 0 for x in d)
                n = wins + losses
                # exact two-sided sign test over the non-tied seeds
                from math import comb
                p = min(1.0, 2 * sum(comb(n, i) for i in range(0, min(wins, losses) + 1)) / 2 ** n) if n else 1.0
                paired[f"{ck}/{a}-vs-{b}/{key}"] = dict(seeds=seeds, diffs=[round(x, 4) for x in d],
                                                       mean=round(statistics.mean(d), 4),
                                                       sd=round(statistics.stdev(d), 4) if len(d) > 1 else None,
                                                       wins=wins, losses=losses, ties=len(d) - n, sign_test_p=round(p, 4))
            # equal-testcase comparison: validated after K = min attempts of the two arms, per seed
            dk = []
            for k in seeds:
                kk = min(xa[k]["attempts"], xb[k]["attempts"])
                at = lambda m: next((c[2] for c in m["curve"] if c[1] == kk), m["curve"][-1][2])
                dk.append(at(xa[k]) - at(xb[k]))
            paired[f"{ck}/{a}-vs-{b}/validated_at_equal_testcases"] = dict(seeds=seeds, diffs=dk, mean=round(statistics.mean(dk), 2),
                                                                           wins=sum(x > 0 for x in dk), losses=sum(x < 0 for x in dk))
    return table, overlap, equal, paired


def markdown(table, overlap, equal=None, paired=None):
    lines = []
    for ck in ("E0", "R7"):
        rows = [table[f"{ck}/{a}"] for a in ORDER if f"{ck}/{a}" in table]
        if not rows:
            continue
        lines += [f"\n### Checkpoint {ck}\n",
                  "| Arm | Seeds | New validated mean [min–max] | Union | New observed mean | Attempts mean | "
                  "First new bin (s) | Longest zero-gain streak | s/new bin | Agent USD | Failed / voided |",
                  "|---|---|---|---|---|---|---|---|---|---|---|"]
        for r in rows:
            nv, fo = r["new_validated"], r["first_new_validated_t"]
            fmt = lambda x: "—" if x is None else f"{x['mean']}"
            lines.append(f"| {LABEL[r['arm']]} | {len(r['seeds'])} | {nv['mean']} [{nv['min']}–{nv['max']}] | "
                         f"{r['union_new_validated']} | {fmt(r['new_observed'])} | {fmt(r['attempts'])} | {fmt(fo)} | "
                         f"{fmt(r['longest_zero_gain_streak'])} | {fmt(r['seconds_per_new_bin'])} | {fmt(r['agent_cost_usd'])} | "
                         f"{fmt(r['failed_attempts'])} / {fmt(r['voided_attempts'])} |")
        lines += ["", "| Arm | gen s | DUT s | Spike s | agent s | other s | native other s (Mode B) | total s | backend share (attempts, all seeds) |",
                  "|---|---|---|---|---|---|---|---|---|"]
        for r in rows:
            t = r["mean_time"]
            lines.append(f"| {LABEL[r['arm']]} | {t['generate']} | {t['DUT']} | {t['Spike']} | {t['agent']} | {t['other']} | "
                         f"{t['native_other']} | {t['total']} | {r['backend_share']} |")
        lines += ["", "| Arm | Verified KI reached (union) | First verified KI (s, mean) | Suspected KI | RTL candidates (union, need triage) |",
                  "|---|---|---|---|---|"]
        for r in rows:
            f = r["first_verified_ki_t"]
            lines.append(f"| {LABEL[r['arm']]} | {', '.join(r['bug_roots']) or '—'} | {'—' if f is None else f['mean']} | "
                         f"{', '.join(r['suspected_ki']) or '—'} | {len(r['rtl_candidates'])}: {', '.join(r['rtl_candidates'][:6]) or '—'} |")
    if equal:
        lines += ["", "| Group | K (equal testcases) | Validated after K testcases |", "|---|---|---|"]
        for g, v in sorted(equal.items()):
            lines.append(f"| {g} | {v['k']} | {v['validated_at_k']} |")
    lines += ["", "| Checkpoint/arm | validated per testcase | seconds to reach +N validated (mean; 'a/b seeds' if not all reached) |", "|---|---|---|"]
    for key, r in sorted(table.items()):
        lines.append(f"| {key} | {r.get('validated_per_attempt')} | {r.get('milestone_seconds')} |")
    lines += ["", "| Checkpoint/arm | per-seed new validated | sd | plateau episodes (mean) | bins / wall s | agent calls | "
              "job CPU s | peak tree RSS MB | min MemAvailable MB |", "|---|---|---|---|---|---|---|---|---|"]
    fm = lambda x, k="mean": "—" if x is None else x[k]
    for key, r in sorted(table.items()):
        lines.append(f"| {key} | {r.get('per_seed_new_validated')} | {r.get('sd_new_validated')} | {fm(r.get('plateau_episodes'))} | "
                     f"{fm(r.get('bins_per_wall_second'))} | {fm(r.get('agent_calls'))} | {fm(r.get('job_cpu_seconds'))} | "
                     f"{fm(r.get('peak_tree_rss_mb'), 'max')} | {fm(r.get('min_mem_available_mb'), 'min')} |")
    if paired:
        lines += ["", "| Paired comparison (per seed, A minus B) | diffs | mean | sd | wins/losses/ties | sign-test p |",
                  "|---|---|---|---|---|---|"]
        for key, v in sorted(paired.items()):
            lines.append(f"| {key} | {v['diffs']} | {v['mean']} | {v.get('sd')} | {v['wins']}/{v['losses']}/{v.get('ties', '')} | "
                         f"{v.get('sign_test_p', '')} |")
    lines += ["", "| Group | Union of all arms | Bins only this arm found |", "|---|---|---|"]
    for g, v in sorted(overlap.items()):
        lines.append(f"| {g} | {v['union_all_arms']} | {v['unique_to_arm']} |")
    return "\n".join(lines)


def plots(metrics, out):
    import matplotlib
    matplotlib.use("Agg")
    import matplotlib.pyplot as plt
    colors = dict(claude="#d62728", hybrid="#e377c2", ucb="#1f77b4", round_robin="#2ca02c", drvfuzz="#9467bd",
                  drvfuzz_native="#17becf", drvfuzz_native_guided="#bcbd22", cascade="#ff7f0e", bmc="#8c564b",
                  riscv_dv="#7f7f7f")
    for ck in ("E0", "R7"):
        ms = [m for m in metrics if m["checkpoint"] == ck]
        if not ms:
            continue
        for xkey, xlabel, fname in ((0, "Wall-clock time (s), includes agent time", "validated_vs_time"),
                                    (1, "Attempts (testcases executed)", "validated_vs_attempts")):
            fig, ax = plt.subplots(figsize=(8, 5))
            for arm in ORDER:
                runs = [m for m in ms if m["arm"] == arm]
                for k, m in enumerate(runs):
                    xs = [p[xkey] for p in m["curve"]]
                    ys = [p[2] for p in m["curve"]]
                    ax.step(xs, ys, where="post", color=colors[arm], alpha=0.8, lw=1.6,
                            label=LABEL[arm] if k == 0 else None)
            ax.set_xlabel(xlabel)
            ax.set_ylabel(f"New validated native bins (from {ck})")
            ax.set_title(f"Validated coverage growth, checkpoint {ck} (one line per seed)")
            ax.grid(alpha=0.3)
            ax.legend(fontsize=8)
            fig.tight_layout()
            fig.savefig(out / f"{fname}_{ck}.png", dpi=130)
            plt.close(fig)
        fig, ax = plt.subplots(figsize=(8, 4.5))
        for arm in ORDER:
            runs = [m for m in ms if m["arm"] == arm]
            for k, m in enumerate(runs):
                pts = sorted(m["bug_roots"].values())
                xs, ys = [0], [0]
                for i, t in enumerate(pts, 1):
                    xs.append(t)
                    ys.append(i)
                xs.append(m["seconds"])
                ys.append(len(pts))
                ax.step(xs, ys, where="post", color=colors[arm], alpha=0.8, label=LABEL[arm] if k == 0 else None)
        ax.set_xlabel("Wall-clock time (s)")
        ax.set_ylabel("Distinct verified known issues reached")
        ax.set_title(f"Bug roots found vs time, checkpoint {ck}")
        ax.grid(alpha=0.3)
        ax.legend(fontsize=8)
        fig.tight_layout()
        fig.savefig(out / f"bugs_vs_time_{ck}.png", dpi=130)
        plt.close(fig)
        arms = [a for a in ORDER if any(m["arm"] == a for m in ms)]
        parts = ("generate", "DUT", "Spike", "agent", "other", "native_other")
        fig, ax = plt.subplots(figsize=(8, 4.5))
        bottom = [0] * len(arms)
        for part in parts:
            vals = [statistics.mean(m["time"].get(part, 0) for m in ms if m["arm"] == a) for a in arms]
            ax.bar([LABEL[a] for a in arms], vals, bottom=bottom, label=part)
            bottom = [b + v for b, v in zip(bottom, vals)]
        ax.set_ylabel("Mean seconds per campaign")
        ax.set_title(f"Where the wall-clock budget went, checkpoint {ck}")
        ax.legend(fontsize=8)
        plt.setp(ax.get_xticklabels(), rotation=25, ha="right", fontsize=8)
        fig.tight_layout()
        fig.savefig(out / f"time_breakdown_{ck}.png", dpi=130)
        plt.close(fig)
        for arm in ("claude", "hybrid", "ucb"):
            runs = [m for m in ms if m["arm"] == arm]
            if not runs:
                continue
            fig, ax = plt.subplots(figsize=(8, 1.2 + 0.6 * len(runs)))
            pal = dict(DRVFUZZ="#9467bd", CASCADE="#ff7f0e", BMC_PROXY="#8c564b")
            for k, m in enumerate(runs):
                for t, backend, n in m["attempt_backends"]:
                    ax.scatter(t, k, color=pal.get(backend, "k"), s=12 + 6 * n, alpha=0.8)
            ax.set_yticks(range(len(runs)), [f"seed {m['seed']}" for m in runs])
            ax.set_xlabel("Wall-clock time (s); dot size = new validated bins")
            ax.set_title(f"{LABEL[arm]}: backend chosen per attempt, checkpoint {ck}")
            for name, c in pal.items():
                ax.scatter([], [], color=c, label=name)
            ax.legend(fontsize=7, loc="upper right")
            fig.tight_layout()
            fig.savefig(out / f"selection_{arm}_{ck}.png", dpi=130)
            plt.close(fig)


def main():
    phases = sys.argv[1:]
    rows = [r for p in phases for r in load(p)]
    metrics = [campaign_metrics(r) for r in rows]
    table, overlap, equal, paired = aggregate(metrics)
    out = R / "r7/bench/analysis" / "+".join(phases)
    out.mkdir(parents=True, exist_ok=True)
    (out / "metrics.json").write_text(json.dumps(dict(campaigns=metrics, table=table, overlap=overlap, equal_attempts=equal,
                                                      paired=paired), indent=1, default=str))
    (out / "tables.md").write_text(markdown(table, overlap, equal, paired) + "\n")
    print(markdown(table, overlap, equal, paired))
    try:
        plots(metrics, out)
        print("plots written to", out)
    except ImportError:
        print("matplotlib not available; run with r7/bench/.venv-plot/bin/python for plots")


if __name__ == "__main__":
    main()
