#!/usr/bin/env python3
"""FusionDV multi-backend orchestration campaign (direction A) with benchmark arms.

One campaign = one arm x one checkpoint x one seed, under a wall-clock budget that includes
planner (agent) time. Each round the planner picks a backend among DRVFuzz, Cascade and the
BMC proxy, a set of supported knobs and an attempt count; each attempt generates one testcase
with the backend's own algorithm, replays it on the pinned CVA6 WT DUT and Spike, applies the
per-bin oracle and credits coverage. Planners never write instructions or operands.

Arms: claude (agent), drvfuzz, cascade, bmc (single backend), round_robin, ucb (non-AI
schedulers), riscv_dv (reference: riscv-dv PyFlow on Verilator, not a VCS regression).
"""
import argparse
import collections
import fnmatch
import hashlib
import json
import math
import os
import random
import re
import resource
import shutil
import subprocess
import sys
import time
from pathlib import Path
from types import SimpleNamespace

import cva6_agent as agents
import cva6_campaign_wt as wt
import cva6_execution_runner_v114 as runner
import cva6_oracle as oracle
import fusiondv_backends as fb

R7 = wt.RELEASE
E0_CHECKPOINT = R7 / "r7/bench/checkpoint_e0.json"
KNOWN_ISSUES = R7 / "r7/knowledge/known_issues.json"
BLOCKING_KI = ("KI-042", "KI-071", "KI-060", "KI-074", "KI-065", "KI-MPP2", "KI-ZEXTH")
DEV_KI = {"DEV_042": "KI-042", "DEV_044": "KI-044", "DEV_060": "KI-060", "DEV_065": "KI-065", "DEV_071": "KI-071",
          "DEV_074": "KI-074", "DEV_082": "KI-082", "DEV_083": "KI-083", "DEV_084": "KI-084"}
ARMS = ("gpt", "hybrid_gpt", "claude", "hybrid", "drvfuzz", "cascade", "bmc", "round_robin", "ucb", "riscv_dv")
MAIN_BACKENDS = (fb.DRVFUZZ, fb.CASCADE, fb.BMC)


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def save(path, value):
    tmp = path.with_suffix(path.suffix + ".partial")
    tmp.write_text(json.dumps(value, indent=1, default=str) + "\n")
    tmp.replace(path)


# ---------------------------------------------------------------- checkpoints

def load_checkpoint(name):
    """R7: the audited ledger (1935/1664/1539), defining files pinned. E0: re-derived from the pinned R7 audit
    replays of riscv-arch-test + riscv-dv and compared with r7/bench/checkpoint_e0.json (fusiondv_checkpoints)."""
    import fusiondv_checkpoints as checkpoints
    if name == "R7":
        keys, scope, obs, val = checkpoints.r7()
        return keys, scope, obs, val, dict(name="R7", counts=[len(scope), len(obs), len(val)], pins=checkpoints.R7_PINS)
    if name != "E0":
        raise ValueError(f"unknown checkpoint {name}")
    keys, scope, obs, val, record = checkpoints.e0(E0_CHECKPOINT)
    return keys, scope, obs, val, dict(name="E0", counts=record["counts"], pins=record["pins"],
                                       inputs_sha256=record["inputs_sha256"], checkpoint_sha256=sha(E0_CHECKPOINT))


# Knowledge available to the planner at each checkpoint. E0 precedes the R3-R7 analysis, so it gets only the
# mentor's Known Issues list (COV-042, 017/071, 060, 074, 065 have native bins); R7 also gets the R3 hole
# inventory and the issues verified during R7 (MPP2, ZEXT.H, FDIV/FSQRT rounding, FCVT NV).
KNOWLEDGE = {
    "E0": dict(blocking=("KI-042", "KI-071", "KI-060", "KI-074", "KI-065"), inventory=False,
               notes=["Mentor Known Issues: MRET/SRET do not clear MPRV (COV-042); LR faults report store causes "
                      "(COV-017/071); LR checked as a write by PMP (COV-060); xtval holds the instruction on "
                      "ECALL/EBREAK (COV-074); non-canonical VA gives access faults (COV-065). Bins of these issues "
                      "are marked no_backend."]),
    "R7": dict(blocking=BLOCKING_KI, inventory=True,
               notes=["Bins of KI-042/071/060/065/074(tval)/MPP2/ZEXTH are blocked by verified RTL issues on this "
                      "DUT; their hits void runs or never validate.",
                      "Verified FPU issues: FDIV/FSQRT misround RDN/RUP/RMM (KI-DIVSQRT-RM); FSQRT.S with an "
                      "un-NaN-boxed operand (KI-DIVSQRT-BOX); FCVT.W/L raises NV for exact INT_MIN or values rounding "
                      "to INT_MIN (KI-FCVT-NV). These give oracle mismatches that withhold the affected bins."]),
}


# ---------------------------------------------------------------- routing

def known_issue_bins(scope, blocking=BLOCKING_KI):
    entries = json.loads(KNOWN_ISSUES.read_text())["entries"]
    blocked, verified = {}, {}
    for entry in entries:
        rule = entry["affected_bins_or_groups"]
        hits = set()
        for b in scope:
            if "regex" in rule and re.search(rule["regex"], b):
                hits.add(b)
            if b in rule.get("ids", []):
                hits.add(b)
            for group in rule.get("groups", []):
                if fnmatch.fnmatchcase(b, group if "*" in group else group + ".*"):
                    hits.add(b)
        if entry.get("kind") == "KNOWN_RTL_ISSUE" and entry.get("status") == "VERIFIED":
            verified[entry["id"]] = entry["title"]
        if entry["id"] in blocking:
            for b in hits:
                blocked.setdefault(b, entry["id"])
    return blocked, verified


def route(open_bins, registry, table, blocked, bmc_targets, inventory):
    """Per open bin: plausible backends (with profile/mode) or a no-backend reason."""
    routes = {}
    for b in sorted(open_bins):
        group = b.split(".")[0]
        needed = oracle.required_classes(b, table) or set()
        reason = None
        if b in blocked:
            reason = f"KNOWN_RTL_ISSUE {blocked[b]}"
        elif not needed:
            reason = "NO_ORACLE_CLASS"
        elif needed & oracle.NO_REFERENCE:
            reason = "NO_REFERENCE_ORACLE (" + "+".join(sorted(needed & oracle.NO_REFERENCE)) + ")"
        elif b in inventory and inventory[b]["status"] in ("UNREACHABLE_PROVEN", "NEEDS_HARNESS", "BLOCKED_KNOWN_BUG"):
            reason = inventory[b]["status"]
        options = []
        if reason is None:
            if b in bmc_targets:
                options.append("BMC_PROXY")
            drv_excluded = any(re.search(pat, b) for pat in registry[fb.DRVFUZZ].get("excluded_bin_patterns", []))
            for profile, groups in registry[fb.DRVFUZZ]["routing"].items():
                if drv_excluded:
                    break
                if any(group.startswith(g) if g.endswith("_") else group == g for g in groups):
                    if profile == "FP_CONVERSIONS" and not re.search(r"FCVT_(W|WU|L|LU)_[SD]|FCVT_[SD]_(W|WU|L|LU)", b):
                        continue
                    options.append(f"DRVFUZZ:{profile}")
            tokens = registry[fb.CASCADE]["excluded_bin_tokens"]
            if not any(t in b.upper() for t in tokens):
                for mode, groups in registry[fb.CASCADE]["routing"].items():
                    if any(group.startswith(g) if g.endswith("_") else group == g for g in groups):
                        options.append(f"CASCADE:{mode}")
            if not options:
                reason = "NO_BACKEND_CAPABILITY (group outside DRVFuzz/Cascade instruction sets; no BMC property)"
        routes[b] = dict(options=options, reason=reason)
    return routes


def hole_summary(routes, obs, max_examples=3):
    groups = collections.defaultdict(lambda: dict(open=0, observed_unvalidated=0, routable=0, options=collections.Counter(),
                                                  no_backend=collections.Counter(), examples=[]))
    for b, r in routes.items():
        g = groups[b.split(".")[0]]
        g["open"] += 1
        g["observed_unvalidated"] += b in obs
        if r["options"]:
            g["routable"] += 1
            g["options"].update(r["options"])
            if len(g["examples"]) < max_examples:
                g["examples"].append(b.split(".", 1)[1])
        else:
            g["no_backend"][r["reason"].split(" (")[0]] += 1
    rows = []
    for name, g in sorted(groups.items(), key=lambda kv: -kv[1]["open"]):
        rows.append(dict(group=name, open=g["open"], observed_unvalidated=g["observed_unvalidated"],
                         routable=g["routable"], plausible=dict(g["options"]), no_backend=dict(g["no_backend"]),
                         examples=g["examples"]))
    return rows


# ---------------------------------------------------------------- bug triage

def mnemonic_at(spike_log, pc):
    """Return (mnemonic, encoding) of the first Spike commit at pc, or ("?", None)."""
    if not spike_log.is_file() or pc is None:
        return "?", None
    target = int(pc, 16) if isinstance(pc, str) else int(pc)
    pattern = re.compile(r"^core\s+0:\s+0x([0-9a-f]+)\s+\(0x([0-9a-f]+)\)\s+(\S+)")
    for line in spike_log.read_text(errors="replace").splitlines():
        m = pattern.match(line)
        if m and int(m.group(1), 16) == target:
            return m.group(3), int(m.group(2), 16)
    return "?", None


FP_CSRS = {0x001, 0x002, 0x003}
DATA_CLASSES = (oracle.GPR_RESULT, oracle.FPR_RESULT, oracle.FFLAGS, oracle.STORE_MEM, oracle.LOAD_MEM)
TVAL_KI_CAUSES = {3, 8, 9, 11}  # EBREAK, ECALL from U/S/M: KI-074 (tval holds the encoding)


def classify(cls, first, spike_log):
    """Map one failing oracle class to (signature, category, known issue id).

    Categories: KNOWN_RTL_ISSUE (matches a VERIFIED known issue), RTL_CANDIDATE (matches a suspected issue),
    UNCLASSIFIED_MISMATCH (data mismatch with no known cause), CONFIG_OR_REFERENCE (CSR value/WARL or
    implementation-defined difference between CVA6 and Spike; not counted as an RTL bug without triage),
    DERIVED (follows from another signature in the same run), UNDETERMINED (commit-flow divergence).
    """
    if cls in (oracle.TRAP_TVAL, oracle.TRAP, oracle.INTERRUPT):
        cause = first.get("cause", (first.get("dut") or [None])[0] if isinstance(first.get("dut"), list) else None)
        epc = first.get("epc") or ((first.get("dut") or [None, None])[1] if isinstance(first.get("dut"), list) else None)
        mnemonic, _ = mnemonic_at(spike_log, epc)
        if cls == oracle.TRAP_TVAL and cause in TVAL_KI_CAUSES:
            return f"TRAP_TVAL:cause{cause}", "KNOWN_RTL_ISSUE", "KI-074"
        if mnemonic.startswith("lr."):
            return f"{cls}:lr", "KNOWN_RTL_ISSUE", "KI-071"
        return f"{cls}:cause{cause}:{mnemonic}", "UNCLASSIFIED_MISMATCH", None
    if cls == oracle.CSR_STATE:
        return f"CSR_STATE:{first.get('csr')}", "CONFIG_OR_REFERENCE", None
    pc = first.get("pc") or (first.get("rtl") if isinstance(first.get("rtl"), str) else None)
    mnemonic, encoding = mnemonic_at(spike_log, pc)
    if cls == oracle.COMMIT_FLOW:
        return f"COMMIT_FLOW:{mnemonic}", "UNDETERMINED", None
    if cls == oracle.FFLAGS:
        if re.match(r"fcvt\.[wl]\.[sd]$", mnemonic):  # FP -> signed int: NV at |x| >= 2^31 / exact INT_MIN
            return f"FFLAGS:{mnemonic}", "RTL_CANDIDATE", "KI-FCVT-NV"
        if mnemonic.startswith(("fdiv.", "fsqrt.")):
            return f"FFLAGS:{mnemonic}", "RTL_CANDIDATE", "SI-DIVSQRT-FLAGS"
        return f"FFLAGS:{mnemonic}", "UNCLASSIFIED_MISMATCH", None
    if mnemonic.startswith("csrr") and encoding is not None:
        csr = encoding >> 20
        if csr in FP_CSRS:
            return f"{cls}:csr_read_{csr:#x}", "DERIVED", None
        return f"{cls}:csr_read_{csr:#x}", "CONFIG_OR_REFERENCE", None
    if cls == oracle.FPR_RESULT and mnemonic.startswith(("fdiv.", "fsqrt.")):
        return f"FPR_RESULT:{mnemonic}", "RTL_CANDIDATE", "KI-DIVSQRT-RM/BOX"
    return f"{cls}:{mnemonic}", "UNCLASSIFIED_MISMATCH", None


def signatures(out, backend, result, gen_error):
    """Root-cause-level signatures for one attempt. Repeated hits of one cause share a signature."""
    sigs = []
    if gen_error:
        stage, _, detail = gen_error.partition(":")
        category = "GENERATOR" if stage == "GEN" else "HARNESS_OR_FRAMEWORK"
        sigs.append(dict(sig=f"{stage}_FAIL:{backend}:{detail.strip().split(':')[0][:60]}", category=category, ki=None))
        return sigs
    deviation = result.get("deviation") or {}
    for dev in sorted(set(deviation.get("deviation_ids", []))):
        prefix = "_".join(dev.split("_")[:2])
        sigs.append(dict(sig=f"DEVIATION:{dev}", category="KNOWN_RTL_ISSUE" if prefix in DEV_KI else "RTL_CANDIDATE",
                         ki=DEV_KI.get(prefix)))
    if not result.get("dut_completed"):
        sigs.append(dict(sig=f"DUT_NOT_COMPLETED:{result.get('dut_status')}", category="HARNESS_OR_GENERATOR", ki=None))
        return sigs
    if result.get("spike_status") != "EXITED" or result.get("spike_returncode") != 0:
        sigs.append(dict(sig="SPIKE_NOT_COMPLETED", category="REFERENCE_OR_GENERATOR", ki=None))
    failing = [(cls, row.get("first_mismatch") or {}) for cls, row in (result.get("oracle") or {}).items()
               if row.get("status") == oracle.FAIL]
    data = [first.get("index") for cls, first in failing if cls in DATA_CLASSES and isinstance(first.get("index"), int)]
    root = min(data) if data else None
    for cls, first in failing:
        sig, category, ki = classify(cls, first, out / "spike.log")
        index = first.get("index")
        if (cls in DATA_CLASSES and root is not None and isinstance(index, int) and index > root
                and category in ("UNCLASSIFIED_MISMATCH", "RTL_CANDIDATE")):
            # A later mismatch in the same run may only propagate the first wrong value.
            category, ki = "DERIVED", None
        if not any(x["sig"] == sig for x in sigs):
            sigs.append(dict(sig=sig, category=category, ki=ki, index=index))
    return sigs


# ---------------------------------------------------------------- planners

class Planner:
    name = "base"
    def decide(self, ctx):
        raise NotImplementedError
    def observe(self, attempt):
        pass


class FixedPlanner(Planner):
    """Single-backend arm with the backend's default knobs (Cascade: upstream descriptor sampling)."""
    def __init__(self, backend):
        self.backend, self.name, self.tried = backend, backend.lower(), collections.Counter()

    def decide(self, ctx):
        if self.backend == fb.BMC:
            targets = [t for t in ctx["bmc_targets"] if self.tried[t] < 2]
            if not targets:
                return dict(action="STOP", backend="NONE", knobs={}, attempts=1, focus_groups=[],
                            no_backend=[dict(group="*", reason="no open registered BMC proxy target left")],
                            rationale="NO_BACKEND_SUPPORTS_TARGET for the remaining holes")
            target = min(targets, key=lambda t: (self.tried[t], t))
            self.tried[target] += 1
            return dict(action="RUN", backend=fb.BMC, knobs=dict(target=target), attempts=1, focus_groups=[],
                        no_backend=[], rationale="fixed BMC arm: next registered target")
        return dict(action="RUN", backend=self.backend, knobs={}, attempts=1, focus_groups=[], no_backend=[],
                    rationale="fixed single-backend arm, default knobs")


class RoundRobinPlanner(Planner):
    name = "round_robin"
    def __init__(self):
        self.turn, self.bmc_tried = 0, collections.Counter()

    def decide(self, ctx):
        order = [fb.DRVFUZZ, fb.CASCADE] + ([fb.BMC] if [t for t in ctx["bmc_targets"] if self.bmc_tried[t] < 2] else [])
        backend = order[self.turn % len(order)]
        self.turn += 1
        knobs = {}
        if backend == fb.BMC:
            target = min((t for t in ctx["bmc_targets"] if self.bmc_tried[t] < 2), key=lambda t: (self.bmc_tried[t], t))
            self.bmc_tried[target] += 1
            knobs = dict(target=target)
        return dict(action="RUN", backend=backend, knobs=knobs, attempts=1, focus_groups=[], no_backend=[],
                    rationale="round-robin over available backends, default knobs")


UCB_PRESETS = {
    "DRVFUZZ:GENERAL": (fb.DRVFUZZ, dict(profile="GENERAL")),
    "DRVFUZZ:FP_CONVERSIONS": (fb.DRVFUZZ, dict(profile="FP_CONVERSIONS")),
    "CASCADE:upstream": (fb.CASCADE, {}),
    "CASCADE:small": (fb.CASCADE, dict(nmax_bbs=10, memsize=65536)),
    "BMC_PROXY": (fb.BMC, None),
}


class UCBPlanner(Planner):
    """Discounted UCB (gamma=0.9) over backend presets. Reward = (new validated + 0.2 x new observed bins) per second
    of attempt time, normalized by the running maximum, so cost and decaying gains both count."""
    name = "ucb"
    def __init__(self, seed, c=math.sqrt(2), gamma=0.9):
        self.c, self.gamma, self.last = c, gamma, None
        self.n, self.reward, self.bmc_tried = collections.defaultdict(float), collections.defaultdict(float), collections.Counter()
        self.max_rate = 1e-9
        self.presets = dict(UCB_PRESETS)
        self.order = list(UCB_PRESETS)
        random.Random(seed).shuffle(self.order)  # seed-dependent first-try order

    def add_arm(self, name, backend, knobs):
        """A new arm proposed by the agent (Hybrid). It starts untried, so UCB tries it next."""
        if name not in self.presets:
            self.presets[name] = (backend, dict(knobs))
            self.order.append(name)

    def stats(self):
        return [dict(arm=a, backend=self.presets[a][0], knobs=self.presets[a][1],
                     discounted_pulls=round(self.n[a], 2),
                     mean_normalized_reward=round(self.reward[a] / self.n[a], 3) if self.n[a] else None)
                for a in self.order]

    def decide(self, ctx):
        def usable(a):
            backend, knobs = self.presets[a]
            if backend != fb.BMC:
                return True
            if knobs and "target" in knobs:
                return knobs["target"] in ctx["bmc_targets"]
            return bool([t for t in ctx["bmc_targets"] if self.bmc_tried[t] < 2])
        arms = [a for a in self.order if usable(a)]
        untried = [a for a in arms if self.n[a] == 0]
        total = sum(self.n[a] for a in arms)
        arm = untried[0] if untried else max(
            arms, key=lambda a: self.reward[a] / self.n[a] + self.c * math.sqrt(math.log(max(total, 1.0 + 1e-9)) / self.n[a]))
        backend, knobs = self.presets[arm]
        if backend == fb.BMC and (knobs is None or "target" not in knobs):
            target = min((t for t in ctx["bmc_targets"] if self.bmc_tried[t] < 2), key=lambda t: (self.bmc_tried[t], t))
            self.bmc_tried[target] += 1
            knobs = dict(target=target)
        self.last = arm
        return dict(action="RUN", backend=backend, knobs=dict(knobs), attempts=1, focus_groups=[], no_backend=[],
                    rationale=f"discounted UCB arm {arm}", ucb_arm=arm)

    def observe(self, attempt):
        if not self.last:
            return
        rate = (len(attempt.get("new_validated", [])) + 0.2 * len(attempt.get("new_observed", []))) / max(attempt["seconds"], 0.1)
        self.max_rate = max(self.max_rate, rate)
        for a in list(self.n):
            self.n[a] *= self.gamma
            self.reward[a] *= self.gamma
        self.n[self.last] += 1
        self.reward[self.last] += rate / self.max_rate


# Hybrid trigger rule, fixed from development data before any Hybrid run (main1 seeds 2-4, UCB arm only; the
# extended benchmark uses fresh seeds). At E0 the number of testcases up to and including the next validated gain
# has median 2, p90 9, p95 13 (r7/bench/hybrid_trigger.json, derive_hybrid_trigger.py), so 10 consecutive testcases
# without a gain is unusual while coverage still grows. A saturated checkpoint (R7: one gain per ~70 testcases)
# would trigger every 10 testcases, so the cooldown doubles after each call that was followed by no validated gain
# and returns to its base value at the next validated gain.
HYBRID_PLATEAU = 10        # call Claude after this many consecutive testcases without a new validated bin
HYBRID_COOLDOWN = 10       # and at least this many testcases since the previous Claude call
HYBRID_COOLDOWN_MAX = 160  # cap of the doubling cooldown
DEFAULT_MAX_GPT_CALLS = 3  # per campaign, including validator-feedback retries


class AgentCallBudgetExceeded(RuntimeError):
    """No additional GPT adapter invocation is permitted in this campaign."""


class HybridPlanner(Planner):
    """UCB runs the ordinary rounds; Claude is called only on a plateau. Claude's configuration runs for the
    attempts it asks for and then stays in the bandit as a new arm, so UCB keeps allocating with its own statistics."""
    name = "hybrid"
    def __init__(self, seed, claude, plateau=HYBRID_PLATEAU, cooldown=HYBRID_COOLDOWN, cooldown_max=HYBRID_COOLDOWN_MAX):
        self.ucb, self.claude, self.plateau = UCBPlanner(seed), claude, plateau
        self.base_cooldown, self.cooldown, self.cooldown_max = cooldown, cooldown, cooldown_max
        self.since_gain, self.since_call, self.calls, self.batch = 0, cooldown, 0, None
        self.gain_since_call = None  # validated bins since the previous call (None before the first call)

    def triggered(self):
        return self.batch is None and self.since_gain >= self.plateau and self.since_call >= self.cooldown

    def state(self):
        return dict(since_gain=self.since_gain, since_call=self.since_call, plateau=self.plateau,
                    cooldown=self.cooldown, calls=self.calls, gain_since_previous_call=self.gain_since_call)

    def trigger_reason(self):
        return (f"plateau: {self.since_gain} consecutive testcases without a new validated bin "
                f"(threshold {self.plateau}); {self.since_call} testcases since the previous call (cooldown "
                f"{self.cooldown}); previous call followed by {self.gain_since_call} validated bins")

    def invocation(self):
        return dict(mode="HYBRID", reason=self.trigger_reason(), call_index=self.calls + 1,
                    scheduler_arms=self.ucb.stats(),
                    note="A discounted-UCB scheduler runs the other rounds. Your configuration runs for the attempts "
                         "you request and is then added to the scheduler as a new arm.")

    def adopt(self, decision):
        if self.calls and self.gain_since_call == 0:
            self.cooldown = min(self.cooldown * 2, self.cooldown_max)  # the previous call did not help: ask less often
        self.calls += 1
        self.since_call, self.gain_since_call = 0, 0
        source = "GPT" if isinstance(self.claude, GPTPlanner) else "CLAUDE"
        name = f"{source}#{self.calls}:{decision['backend']}"
        if decision["action"] == "RUN":
            self.ucb.add_arm(name, decision["backend"], decision["knobs"])
            self.batch = dict(arm=name, left=decision["attempts"])
            self.ucb.last = name
        return dict(decision, hybrid_source=source, ucb_arm=name, hybrid_state=self.state())

    def decide(self, ctx):
        decision = self.ucb.decide(ctx)
        return dict(decision, hybrid_source="UCB", hybrid_state=self.state())

    def observe(self, attempt):
        if self.batch is not None:
            self.ucb.last = self.batch["arm"]
            self.batch["left"] -= 1
            if self.batch["left"] <= 0:
                self.batch = None
        self.ucb.observe(attempt)
        gain = len(attempt.get("new_validated", []))
        self.since_call += 1
        if self.gain_since_call is not None:
            self.gain_since_call += gain
        if gain:
            self.since_gain, self.cooldown = 0, self.base_cooldown
        else:
            self.since_gain += 1


class RiscvDvPlanner(Planner):
    name = "riscv_dv"
    def __init__(self):
        self.turn = 0

    def decide(self, ctx):
        test = fb.RISCV_DV_TESTS[self.turn % len(fb.RISCV_DV_TESTS)]
        self.turn += 1
        return dict(action="RUN", backend=fb.RISCV_DV, knobs=dict(test=test), attempts=1, focus_groups=[], no_backend=[],
                    rationale="riscv-dv PyFlow reference: cycle the compatible test list")


SYSTEM = """You are the planning agent of FusionDV, an AI-based multi-backend orchestration framework for CVA6 RISC-V coverage closure.
Each round you choose ONE backend to run next, the backend knobs, and how many attempts (1-10 testcases, same knobs, fresh seeds) to spend on it, or you stop. Larger batches amortize your planning time; smaller batches react faster to feedback.
Backends generate testcases with their own algorithms. You cannot write instructions, operands or programs; you can only set the knobs listed in the capability registry, within their ranges. Knobs you omit use the backend default (Cascade samples missing descriptor fields like upstream fuzzdesign).
- DRVFUZZ: data-sensitive random straight-line programs (SDModel boundary operands). Profiles GENERAL (I/M/F/D/C/Zicsr/Zifencei) or FP_CONVERSIONS (16 fcvt int<->FP only).
- CASCADE: seeded random programs with entangled control/data flow (no privileges, no RVC, no atomics in this harness); descriptor knobs nmax_bbs, memsize, max_num_instructions, no_dependency_bias. The seed comes from the benchmark schedule.
- BMC_PROXY: SMT witness for one registered module-level cover property; only the listed open targets.
Every attempt is replayed on the CVA6 DUT and Spike; a bin counts as validated only when the per-bin oracle classes pass. Runs with a commit-flow mismatch or a non-TVAL deviation are voided.
Goal: maximize newly validated bins within the shared wall-clock budget, which includes your own thinking time. Use the measured per-backend history (gains, gates, voided runs, seconds) and the hole routing. Prefer changing backend or knobs when repeated attempts gain nothing.
Holes marked no_backend cannot be reached or validated by any backend (harness, oracle, known RTL issue). If you judge that no backend can make measurable progress on the remaining routable holes, return action STOP with backend NONE and list the unsupported groups in no_backend (NO_BACKEND_SUPPORTS_TARGET). Do not stop while a backend still has plausible open targets and budget remains, unless the history shows it is exhausted.
If the packet has an "invocation" field, a lightweight UCB scheduler runs the other rounds and you are called only on a plateau; your configuration runs for the attempts you request and then becomes a new scheduler arm. Use the scheduler_arms statistics.
Return only the JSON object required by the schema. Keep the rationale under 500 characters."""

SCHEMA = {
    "type": "object", "additionalProperties": False,
    "properties": {
        "action": {"type": "string", "enum": ["RUN", "STOP"]},
        "backend": {"type": "string", "enum": ["DRVFUZZ", "CASCADE", "BMC_PROXY", "NONE"]},
        "knobs": {"type": "object", "additionalProperties": False, "properties": {
            "profile": {"type": "string", "enum": ["GENERAL", "FP_CONVERSIONS"]},
            "sdmodel": {"type": "boolean"}, "sdmodel_probability": {"type": "number"},
            "insts_per_extension": {"type": "integer"},
            "csr_groups": {"type": "array", "items": {"type": "string", "enum": ["machine", "floating", "debug"]}},
            "nmax_bbs": {"type": "integer"}, "memsize": {"type": "integer"},
            "max_num_instructions": {"type": "integer"},
            "no_dependency_bias": {"type": "boolean"}, "target": {"type": "string"}}},
        "attempts": {"type": "integer", "minimum": 1, "maximum": 10},
        "focus_groups": {"type": "array", "items": {"type": "string"}, "maxItems": 8},
        "no_backend": {"type": "array", "maxItems": 16, "items": {
            "type": "object", "additionalProperties": False,
            "properties": {"group": {"type": "string"}, "reason": {"type": "string"}}, "required": ["group", "reason"]}},
        "rationale": {"type": "string"},
    },
    "required": ["action", "backend", "knobs", "attempts", "focus_groups", "no_backend", "rationale"],
}


class AgentPlanner(Planner):
    def __init__(self, model, effort, timeout, registry):
        self.model, self.effort, self.timeout, self.registry = model, effort, timeout, registry

    def packet(self, ctx):
        reg = {}
        for name in MAIN_BACKENDS:
            spec = self.registry[name]
            reg[name] = dict(algorithm=spec["algorithm"], knobs=spec["knobs"], unsupported=spec["unsupported"],
                             benchmark_controls=spec.get("controlled_by_benchmark", {}))
        reg[fb.BMC]["available_targets"] = ctx["bmc_targets"]
        reg[fb.BMC]["unavailable"] = ctx["bmc_rejected"]
        packet = dict(checkpoint=ctx["checkpoint"], budget=ctx["budget"], backends=reg, holes=ctx["holes"],
                      history=ctx["history"], known_issues=ctx["known_issue_notes"], round=ctx["round"])
        if "invocation" in ctx:  # Hybrid: why the agent is called and the scheduler's arm statistics
            packet["invocation"] = ctx["invocation"]
        if "gpt_call_budget" in ctx:
            packet["gpt_call_budget"] = ctx["gpt_call_budget"]
        return packet

    def decide(self, ctx, out, metrics, feedback=None, timeout=None):
        user = json.dumps(self.packet(ctx), separators=(",", ":"), default=str)
        if feedback:
            user += "\nvalidator_feedback: " + feedback
        tick = time.monotonic()
        try:
            return self.choose(self.model, self.effort, SYSTEM, user, SCHEMA, out,
                                             f"decision_{ctx['round']}" + ("_retry" if feedback else ""),
                                             timeout or self.timeout, metrics)
        finally:
            metrics["seconds"] = round(time.monotonic() - tick, 3)
            metrics["packet_bytes"] = len(user.encode())


class ClaudePlanner(AgentPlanner):
    name = "claude"
    @staticmethod
    def choose(*args):
        return agents.claude_code_choose(*args)


class GPTPlanner(AgentPlanner):
    name = "gpt"

    def __init__(self, model, effort, timeout, registry, provider="codex_cli"):
        super().__init__(model, effort, timeout, registry)
        self.provider = provider

    def choose(self, *args):
        if self.provider == "codex_cli":
            from fusiondv_codex import choose
        elif self.provider == "openai":
            from fusiondv_openai import choose
        else:
            raise ValueError("Unknown GPT provider: " + self.provider)
        raw = choose(*args)
        from fusiondv_schema import validate
        validate(raw, SCHEMA)
        return raw


def validate_decision(raw, registry, bmc_targets):
    if raw["action"] == "STOP":
        if raw["backend"] != "NONE" or raw["knobs"]:
            raise fb.KnobError("STOP requires backend NONE and empty knobs")
        if not raw["no_backend"]:
            raise fb.KnobError("STOP requires the unsupported groups in no_backend")
        return raw
    if raw["backend"] not in MAIN_BACKENDS:
        raise fb.KnobError("RUN requires backend DRVFUZZ, CASCADE or BMC_PROXY")
    if raw["backend"] == fb.BMC and not bmc_targets:
        raise fb.KnobError("BMC_PROXY has no available target at this checkpoint")
    knobs = fb.validate_knobs(raw["backend"], raw["knobs"], registry, bmc_targets)
    if not 1 <= raw["attempts"] <= 10:
        raise fb.KnobError("attempts must be 1..10")
    return dict(raw, knobs=knobs)  # normalized knobs (e.g. max_num_instructions 0 -> None) go to the backend


# ---------------------------------------------------------------- campaign

class Timer:
    """Records wall and child-CPU time of every bounded subprocess the pinned replay starts."""
    def __init__(self):
        self.rows = []
        self.original = runner.run_bounded

    def __enter__(self):
        def timed(cmd, cwd, log, timeout):
            before = resource.getrusage(resource.RUSAGE_CHILDREN)
            tick = time.monotonic()
            value = self.original(cmd, cwd, log, timeout)
            after = resource.getrusage(resource.RUSAGE_CHILDREN)
            self.rows.append(dict(tool=Path(cmd[0]).name, wall=round(time.monotonic() - tick, 3),
                                  cpu=round(after.ru_utime - before.ru_utime + after.ru_stime - before.ru_stime, 3)))
            return value
        runner.run_bounded = timed
        return self

    def __exit__(self, *exc):
        runner.run_bounded = self.original


def backend_stats(attempts):
    stats = {}
    for a in attempts:
        s = stats.setdefault(a["backend"], dict(attempts=0, pass_scoped=0, voided=collections.Counter(), new_validated=0,
                                               new_observed=0, seconds=0.0, last=[]))
        s["attempts"] += 1
        s["pass_scoped"] += a.get("gate") == "PASS_SCOPED"
        if a.get("gate") != "PASS_SCOPED":
            reason = ",".join(a.get("blockers") or []) or a.get("status", "?")
            if a.get("error"):
                reason += ": " + a["error"].split(":", 1)[-1].strip()[:90]
            s["voided"][reason] += 1
        s["new_validated"] += len(a.get("new_validated", []))
        s["new_observed"] += len(a.get("new_observed", []))
        s["seconds"] += a["seconds"]
        s["last"].append(dict(knobs=a["knobs"], gate=a.get("gate") or a.get("status"), error=(a.get("error") or "")[:120] or None,
                              new_validated=a.get("new_validated", [])[:4], n_new_validated=len(a.get("new_validated", [])),
                              n_new_observed=len(a.get("new_observed", []))))
        s["last"] = s["last"][-4:]
    for s in stats.values():
        s["voided"] = dict(s["voided"])
        s["mean_seconds_per_attempt"] = round(s["seconds"] / s["attempts"], 1)
        s["seconds"] = round(s["seconds"], 1)
    return stats


def build_context(round_index, meta, scope, obs, val, base, args, elapsed, attempts, decisions, bmc_targets,
                  bmc_rejected, registry, table, blocked, inventory, knowledge, agent_seconds):
    routes = route(scope - val, registry, table, blocked, set(bmc_targets), inventory)
    calls = [d for d in decisions if d.get("agent")]
    ctx = dict(round=round_index, checkpoint=dict(name=meta["name"], denominator=len(scope), observed=len(obs),
                                                  validated=len(val), start=list(base)),
               budget=dict(seconds_total=args.seconds, seconds_used=round(elapsed, 1),
                           seconds_left=round(args.seconds - elapsed, 1), attempts_used=len(attempts),
                           attempts_total=args.max_attempts, attempts_left=max(0, args.max_attempts - len(attempts)),
                           planning_seconds_used=round(agent_seconds, 1),
                           mean_planning_seconds_per_round=round(agent_seconds / len(calls), 1) if calls else None),
               bmc_targets=bmc_targets, bmc_rejected=bmc_rejected, holes=hole_summary(routes, obs),
               history=dict(per_backend=backend_stats(attempts), recent_rounds=[
                   dict(round=d["round"], backend=d["decision"]["backend"], knobs=d["decision"]["knobs"],
                        attempts=d["executed"], new_validated=d["new_validated"], new_observed=d["new_observed"])
                   for d in decisions[-6:] if d.get("decision")]),
               known_issue_notes=knowledge["notes"])
    return ctx, routes


def agent_cli_version():
    binary = shutil.which("claude")
    if not binary:
        return dict(path=None, version=None)
    try:
        import subprocess
        out = subprocess.run([binary, "--version"], capture_output=True, text=True, timeout=30).stdout.strip()
    except (OSError, subprocess.SubprocessError) as exc:  # recorded, not fatal: the planner call itself fails loudly
        out = f"ERROR {exc}"
    return dict(path=binary, version=out)


class Clock:
    """Budget clock. Bug-triage replays are paused out of it and reported separately."""
    def __init__(self):
        self.start, self.paused = time.monotonic(), 0.0

    def now(self):
        return time.monotonic() - self.start - self.paused


def run_campaign(args):
    out = args.out.resolve()
    gpt = args.arm in ("gpt", "hybrid_gpt")
    max_gpt_calls = getattr(args, "max_gpt_calls", DEFAULT_MAX_GPT_CALLS)
    if type(max_gpt_calls) is not int or max_gpt_calls < 0:
        raise ValueError("max_gpt_calls must be a nonnegative integer")
    if gpt:
        provider = getattr(args, "provider", "codex_cli")
        if provider == "codex_cli":
            from fusiondv_codex import preflight
        elif provider == "openai":
            from fusiondv_openai import preflight
        else:
            raise ValueError("Unknown GPT provider: " + provider)
        cli_version = preflight(args.model)
    out.mkdir(parents=True)
    registry, registry_sha = fb.load_registry()
    keys, scope, obs, val, meta = load_checkpoint(args.checkpoint)
    base_obs, base_val = set(obs), set(val)
    table, baseline = wt.oracle_tables()
    knowledge = KNOWLEDGE[meta["name"]]
    blocked, verified = known_issue_bins(scope, knowledge["blocking"])
    import cva6_hole_analysis as analysis
    inventory = analysis.inventory() if knowledge["inventory"] else {}
    # Proxy preflight (RTL pin checks) runs once; each round only filters by the open bins.
    bmc_ready, bmc_rejected_static = fb.bmc_available(scope - val)
    config = dict(arm=args.arm, checkpoint=meta, seed=args.seed, budget_seconds=args.seconds, max_attempts=args.max_attempts,
                  max_cycles=args.max_cycles, timeout=args.timeout, gen_timeout=args.gen_timeout,
                  riscv_dv_gen_timeout=args.riscv_dv_gen_timeout, model=args.model, effort=args.effort,
                  registry_sha256=registry_sha, knowledge=dict(knowledge, blocking=list(knowledge["blocking"])),
                  source_sha256={n: sha(Path(__file__).with_name(n)) for n in (
                      "fusiondv_orchestrate.py", "fusiondv_backends.py", "fusiondv_checkpoints.py",
                      "cascade_cva6_handoff_v2.py", "cva6_campaign_wt.py", "cva6_oracle.py", "cva6_state_proxy_v120.py",
                      "cva6_generators_v116.py", "cva6_agent.py")},
                  replay_sha256={str(k): v for k, v in wt.REPLAY_SHA.items()},
                  oracle_sha256={p.name: sha(p) for p in (wt.ORACLE_TABLE, wt.BOOT_BASELINE)},
                  verified_known_issues=verified, bmc_targets=bmc_ready, bmc_rejected=bmc_rejected_static,
                  cpu_affinity=sorted(os.sched_getaffinity(0)), started=time.time(),
                  hybrid_rule=dict(plateau=HYBRID_PLATEAU, cooldown=HYBRID_COOLDOWN, cooldown_max=HYBRID_COOLDOWN_MAX)
                  if args.arm in ("hybrid", "hybrid_gpt") else None,
                  agent_cli=agent_cli_version() if args.arm in ("claude", "hybrid") else None)
    if gpt:
        config["agent_provider"] = provider
        config["max_gpt_calls"] = max_gpt_calls
        config["gpt_call_budget_policy"] = "hybrid: continue UCB; gpt: stop; retries count"
        config["agent_cli"] = cli_version if provider == "codex_cli" else None
        config["source_sha256"]["fusiondv_schema.py"] = sha(Path(__file__).with_name("fusiondv_schema.py"))
        config["source_sha256"]["fusiondv_codex.py"] = sha(Path(__file__).with_name("fusiondv_codex.py"))
        config["source_sha256"]["fusiondv_openai.py"] = sha(Path(__file__).with_name("fusiondv_openai.py"))
    save(out / "campaign_config.json", config)
    planner = dict(drvfuzz=lambda: FixedPlanner(fb.DRVFUZZ), cascade=lambda: FixedPlanner(fb.CASCADE),
                   bmc=lambda: FixedPlanner(fb.BMC), round_robin=RoundRobinPlanner, ucb=lambda: UCBPlanner(args.seed),
                   riscv_dv=RiscvDvPlanner,
                   gpt=lambda: GPTPlanner(args.model, args.effort, args.llm_timeout, registry, provider),
                   hybrid_gpt=lambda: HybridPlanner(args.seed, GPTPlanner(args.model, args.effort, args.llm_timeout, registry, provider)),
                   claude=lambda: ClaudePlanner(args.model, args.effort, args.llm_timeout, registry),
                   hybrid=lambda: HybridPlanner(args.seed, ClaudePlanner(args.model, args.effort, args.llm_timeout, registry))
                   )[args.arm]()
    events = (out / "events.jsonl").open("a")
    def emit(row):
        events.write(json.dumps(row, default=str) + "\n")
        events.flush()
    clock = Clock()
    attempts, decisions, bugs = [], [], {}
    per_backend_index = collections.Counter()
    stop, crash = "WALL_BUDGET", None
    agent_seconds = 0.0
    gpt_calls_used, gpt_budget_reported = 0, False

    def request_agent(agent, ctx, rdir, metrics, **kwargs):
        nonlocal gpt_calls_used
        if gpt:
            if gpt_calls_used >= max_gpt_calls:
                raise AgentCallBudgetExceeded("GPT call budget exhausted; no validator retry permitted")
            ctx["gpt_call_budget"] = dict(limit=max_gpt_calls, used=gpt_calls_used,
                                         remaining=max_gpt_calls - gpt_calls_used)
            # Reserve before invoking: failed calls also consume a slot. A Codex slot is one exec launch.
            gpt_calls_used += 1
            metrics.update(gpt_call_index=gpt_calls_used, max_gpt_calls=max_gpt_calls)
        return agent.decide(ctx, rdir, metrics, **kwargs)

    emit(dict(type="start", t=0.0, observed=len(obs), validated=len(val), denominator=len(scope)))
    round_index = 0
    try:
        while True:
            elapsed = clock.now()
            if elapsed >= args.seconds:
                stop = "WALL_BUDGET"
                break
            if len(attempts) >= args.max_attempts:
                stop = "ATTEMPT_BUDGET"
                break
            if val == scope:
                stop = "VALIDATED_COMPLETE"
                break
            if args.arm == "gpt" and gpt_calls_used >= max_gpt_calls:
                stop = "AGENT_CALL_BUDGET"
                emit(dict(type="agent_call_budget", t=round(clock.now(), 3), used=gpt_calls_used,
                          limit=max_gpt_calls, policy="stop", reason=stop))
                break
            round_index += 1
            rdir = out / f"round_{round_index:03d}"
            rdir.mkdir()
            open_bins = scope - val
            bmc_targets = [t for t in bmc_ready if t in open_bins]
            bmc_rejected = dict(bmc_rejected_static, **{t: "validated during this campaign" for t in bmc_ready
                                                         if t not in open_bins})
            tick = time.monotonic()
            agent_metrics, rejected, routes = None, [], None
            hybrid = isinstance(planner, HybridPlanner)
            use_agent = isinstance(planner, AgentPlanner) or (hybrid and planner.triggered())
            if gpt and hybrid and use_agent and gpt_calls_used >= max_gpt_calls:
                use_agent = False  # explicit scheduling policy, never recovery from an Agent error
                if not gpt_budget_reported:
                    emit(dict(type="agent_call_budget", t=round(clock.now(), 3), used=gpt_calls_used,
                              limit=max_gpt_calls, policy="continue_ucb", hybrid_state=planner.state()))
                    gpt_budget_reported = True
            agent = planner.claude if hybrid else planner
            try:
                if use_agent:
                    # The packet (routing, history) is part of the agent's planning cost.
                    ctx, routes = build_context(round_index, meta, scope, obs, val, (len(base_obs), len(base_val)), args,
                                                elapsed, attempts, decisions, bmc_targets, bmc_rejected, registry, table,
                                                blocked, inventory, knowledge, agent_seconds)
                    if hybrid:
                        ctx["invocation"] = planner.invocation()
                    if gpt:
                        ctx["gpt_call_budget"] = dict(limit=max_gpt_calls, used=gpt_calls_used,
                                                     remaining=max_gpt_calls - gpt_calls_used)
                    save(rdir / "context.json", ctx)
                    remaining = max(10, int(args.seconds - clock.now()))
                    agent_metrics = {}
                    raw = request_agent(agent, ctx, rdir, agent_metrics, timeout=min(args.llm_timeout, remaining))
                    try:
                        decision = validate_decision(raw, registry, bmc_targets)
                    except (fb.KnobError, KeyError, TypeError) as exc:
                        rejected.append(dict(raw=raw, error=str(exc)))
                        retry_metrics = {}
                        try:
                            raw = request_agent(agent, ctx, rdir, retry_metrics, feedback=str(exc),
                                                timeout=min(args.llm_timeout, max(10, int(args.seconds - clock.now()))))
                        finally:
                            agent_metrics = dict(first=agent_metrics, retry=retry_metrics,
                                                 seconds=agent_metrics["seconds"] + retry_metrics.get("seconds", 0),
                                                 cost_usd_list_price=(agent_metrics.get("cost_usd_list_price") or 0)
                                                 + (retry_metrics.get("cost_usd_list_price") or 0))
                        try:
                            decision = validate_decision(raw, registry, bmc_targets)
                        except (fb.KnobError, KeyError, TypeError) as exc2:
                            rejected.append(dict(raw=raw, error=str(exc2)))
                            raise
                    if hybrid:
                        decision = planner.adopt(decision)
                else:
                    ctx = dict(bmc_targets=bmc_targets)
                    decision = planner.decide(ctx)
                    if decision["action"] == "RUN" and decision["backend"] != fb.RISCV_DV:
                        decision["knobs"] = fb.validate_knobs(decision["backend"], decision["knobs"], registry, bmc_targets)
            except Exception as exc:  # noqa: BLE001 - no fallback planner: the campaign stops
                if agent_metrics is not None:
                    agent_seconds += agent_metrics.get("seconds", 0)
                over = clock.now() >= args.seconds
                # A planning call whose timeout was cut to the remaining budget ran out of budget; it is not an
                # unavailable agent (a timeout at the full --llm-timeout still is).
                budget_cut = (use_agent and isinstance(exc, subprocess.TimeoutExpired)
                              and (exc.timeout or 0) < args.llm_timeout)
                stop = "WALL_BUDGET" if over or budget_cut else ("AGENT_UNAVAILABLE" if use_agent else "PLANNER_ERROR")
                if isinstance(exc, AgentCallBudgetExceeded):
                    stop = "AGENT_CALL_BUDGET"
                error = f"{type(exc).__name__}: {exc}"[:500]
                record = dict(round=round_index, decision=None, rejected=rejected, agent=agent_metrics, error=error,
                              plan_seconds=round(time.monotonic() - tick, 3), executed=0, new_validated=0, new_observed=0)
                decisions.append(record)
                emit(dict(type="plan_error", t=round(clock.now(), 3), **record))
                save(rdir / "plan_error.json", record)
                break
            plan_seconds = round(time.monotonic() - tick, 3)
            if agent_metrics is not None:
                agent_seconds += plan_seconds
                agent_metrics["seconds_including_packet"] = plan_seconds
            unsupported_focus = []
            if routes is not None and decision["action"] == "RUN":
                unsupported_focus = [g for g in decision.get("focus_groups", [])
                                     if not any(o.split(":")[0] == decision["backend"] for b, r in routes.items()
                                                if b.split(".")[0] == g for o in r["options"])]
            record = dict(round=round_index, decision=decision, rejected=rejected, plan_seconds=plan_seconds,
                          agent=agent_metrics, agent_called=use_agent, unsupported_focus_groups=unsupported_focus,
                          executed=0, new_validated=0, new_observed=0,
                          trigger=ctx.get("invocation", {}).get("reason") if use_agent and hybrid else None)
            emit(dict(type="plan", t=round(clock.now(), 3), **record))
            if decision["action"] == "STOP":
                stop = "NO_BACKEND_SUPPORTS_TARGET"
                decisions.append(record)
                save(rdir / "decision.json", record)
                break
            for j in range(decision["attempts"]):
                remaining = args.seconds - clock.now()
                if remaining <= 0 or len(attempts) >= args.max_attempts:
                    break
                attempt = run_attempt(args, decision, j, rdir, round_index, per_backend_index, bmc_targets, keys, scope,
                                      obs, val, remaining, clock, bugs, len(attempts) + 1)
                attempts.append(attempt)
                planner.observe(attempt)
                record["executed"] += 1
                record["new_validated"] += len(attempt.get("new_validated", []))
                record["new_observed"] += len(attempt.get("new_observed", []))
                emit(dict(type="attempt", **{k: v for k, v in attempt.items() if k != "applied"},
                          applied_summary=summarize_applied(attempt.get("applied"))))
            decisions.append(record)
            save(rdir / "decision.json", record)
    except Exception as exc:  # noqa: BLE001 - a framework crash still writes the summary
        stop, crash = f"CRASH:{type(exc).__name__}", f"{exc}"[:500]
    finally:
        total = round(clock.now(), 3)
        in_budget = [a for a in attempts if a["t"] <= args.seconds]
        at_budget = in_budget[-1]["cumulative"] if in_budget else [len(base_obs), len(base_val)]
        summary = dict(arm=args.arm, checkpoint=meta["name"], seed=args.seed, stop=stop, crash=crash, seconds=total,
                       budget_seconds=args.seconds, overshoot_seconds=round(max(0.0, total - args.seconds), 3),
                       triage_seconds=round(clock.paused, 3),
                       start=[len(base_obs), len(base_val)], final=[len(obs), len(val)], final_at_budget=at_budget,
                       denominator=len(scope), new_validated=sorted(val - base_val), new_observed=sorted(obs - base_obs),
                       attempts=len(attempts), attempts_in_budget=len(in_budget), rounds=len(decisions),
                       agent_seconds=round(agent_seconds, 3),
                       agent_cost_usd_list_price=round(sum((d.get("agent") or {}).get("cost_usd_list_price") or 0
                                                           for d in decisions), 4),
                       validator_rejections=sum(len(d["rejected"]) for d in decisions),
                       agent_calls=sum(bool(d.get("agent")) for d in decisions),
                       backend_counts=dict(collections.Counter(a["backend"] for a in attempts)),
                       failed_attempts=sum(a["status"] == "FAILED" for a in attempts),
                       voided_attempts=sum(a.get("gate") not in (None, "PASS_SCOPED") for a in attempts),
                       bugs_preliminary=bugs)
        if gpt:
            summary["agent_provider"] = provider
            summary["max_gpt_calls"] = max_gpt_calls
            summary["gpt_calls_used"] = gpt_calls_used
            summary["gpt_call_budget_exhausted"] = gpt_calls_used >= max_gpt_calls
            summary["agent_model"] = args.model or "CLI default"
            def requests(m):
                return requests(m["first"]) + requests(m["retry"]) if "first" in m else m.get("request_attempts", 0)
            summary["agent_request_attempts"] = sum(requests(d.get("agent") or {}) for d in decisions)
            if provider == "codex_cli":
                summary["agent_cost_usd_list_price"] = None
        save(out / "summary.json", summary)
        emit(dict(type="stop", t=total, stop=stop, final=[len(obs), len(val)]))
        events.close()
    return summary


def run_attempt(args, decision, j, rdir, round_index, per_backend_index, bmc_targets, keys, scope, obs, val, remaining,
                clock, bugs, index):
    backend = decision["backend"]
    k = per_backend_index[backend]
    per_backend_index[backend] += 1
    seed = fb.seed_for(args.seed, backend, k)
    if backend == fb.RISCV_DV:
        knobs, sampled = dict(decision["knobs"]), []
    else:
        knobs, sampled = fb.resolve_knobs(backend, decision["knobs"], fb.rng_for(args.seed, backend, k), bmc_targets)
    adir = rdir / f"attempt_{j + 1}"
    adir.mkdir()
    attempt = dict(index=index, round=round_index, backend=backend, knobs=knobs, sampled=sampled, seed=seed,
                   backend_index=k, ucb_arm=decision.get("ucb_arm"), hybrid_source=decision.get("hybrid_source"))
    # BMC: the proxy hashes its plan; naming the round by the backend index keeps the k-th BMC attempt identical
    # across arms (common random numbers). Other backends ignore the name.
    round_name = f"bmc{k}" if backend == fb.BMC else f"r{round_index}a{j + 1}"
    gen_timeout = args.riscv_dv_gen_timeout if backend == fb.RISCV_DV else args.gen_timeout
    replay_args = SimpleNamespace(max_cycles=args.max_cycles, timeout=max(5, min(args.timeout, int(remaining) + 1)))
    tick = time.monotonic()
    gen_error, result, stage, gen = None, {}, "GEN", None
    try:
        gen = fb.generate(backend, adir / "generator", knobs, seed, round_name, max(5, min(gen_timeout, int(remaining) + 1)))
        stage = "REPLAY"
        attempt.update(applied=gen["applied"], gen_seconds=gen["gen_seconds"], gen_cpu_seconds=gen["gen_cpu_seconds"],
                       elf_sha256=sha(gen["elf"]))
        with Timer() as timer:
            result, hits, counts = wt.replay(adir, gen["elf"], gen["tohost"], replay_args, keys, gen["action"], gen["target"])
        attempt["tools"] = timer.rows
        before_val = set(val)
        new_obs, new_val, withheld = wt.credit_bins(scope, obs, val, counts, result["gate"] == "PASS_SCOPED",
                                                    result.get("oracle") or {})
        attempt.update(status="MEASURED" if result["dut_completed"] else "DUT_FAILED", gate=result["gate"],
                       blockers=result.get("gate_blockers"), cycles=result.get("cycles"),
                       commits=result.get("commits"), deviation_ids=(result.get("deviation") or {}).get("deviation_ids"),
                       new_observed=new_obs, new_validated=new_val, withheld_reasons=dict(collections.Counter(
                           r for reasons in withheld.values() for r in reasons)),
                       target=gen["target"], target_hit=(gen["target"] in hits) if gen["target"] else None)
        save(adir / "native_bins.json", dict(observed=sorted(hits & scope), counts=counts,
                                             validated=sorted(val - before_val), withheld=withheld))
    except Exception as exc:  # noqa: BLE001 - every failure is recorded as a failed attempt
        gen_error = f"{stage}: {type(exc).__name__}: {exc}"
        attempt.update(status="FAILED", gate=None, error=gen_error[:500], new_observed=[], new_validated=[])
    attempt["seconds"] = round(time.monotonic() - tick, 3)
    attempt["t"] = round(clock.now(), 3)
    attempt["cumulative"] = [len(obs), len(val)]
    # Preliminary signatures only; the authoritative bug triage runs offline on the stored traces
    # (r7/bench/triage_bench.py) with one rule for every arm, so it never consumes campaign budget.
    sigs = signatures(adir, backend, result, gen_error)
    for s in sigs:
        entry = bugs.setdefault(s["sig"], dict(s, first_t=attempt["t"], first_attempt=index, backend=backend, count=0,
                                               attempt_dir=str(adir)))
        entry["count"] += 1
    attempt["oracle"] = {k: dict(status=v.get("status"), first_mismatch=v.get("first_mismatch"))
                         for k, v in (result.get("oracle") or {}).items()}
    attempt["tohost"] = gen["tohost"] if gen else None
    attempt["signatures"] = [s["sig"] for s in sigs]
    attempt["compressed"] = compress_traces(adir)
    save(adir / "attempt.json", attempt)
    return attempt


TRACE_NAMES = ("trace_rvfi_hart_00.dasm", "trace_hart_0.dasm", "spike.log", "cov_commit_hart_0.log", "dut.log")


def compress_traces(adir):
    """Gzip the bulky replay traces after triage; record the digest of each original."""
    import gzip
    done = {}
    for directory in (adir, adir / "repro"):
        for name in TRACE_NAMES:
            path = directory / name
            if path.is_file() and path.stat().st_size > 4096:
                done[str(path.relative_to(adir))] = sha(path)
                with path.open("rb") as src, gzip.open(str(path) + ".gz", "wb", compresslevel=6) as dst:
                    shutil.copyfileobj(src, dst)
                path.unlink()
    return done


def summarize_applied(applied):
    if not applied:
        return None
    keep = ("tool_echo", "round_config_sha256", "handoff_sha256", "env", "target", "bounds", "test", "seed")
    return {k: applied[k] for k in keep if k in applied}


def reproduce(adir, gen, args, keys, backend):
    """Replay the same ELF once more and return the signatures it shows (or an error string)."""
    rdir = adir / "repro"
    rdir.mkdir()
    (rdir / "generator").symlink_to(adir / "generator", target_is_directory=True)  # STATE replay reads the testcase
    try:
        result, _, _ = wt.replay(rdir, gen["elf"], gen["tohost"], SimpleNamespace(max_cycles=args.max_cycles,
                                 timeout=args.timeout), keys, gen["action"], gen["target"])
    except Exception as exc:  # noqa: BLE001
        return f"REPLAY_ERROR: {exc}"[:200]
    return {s["sig"] for s in signatures(rdir, backend, result, None)}


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--arm", choices=ARMS, default="gpt")
    ap.add_argument("--checkpoint", choices=["R7", "E0"], required=True)
    ap.add_argument("--seed", type=int, required=True)
    ap.add_argument("--seconds", type=int, default=900, help="wall-clock budget, includes planner time")
    ap.add_argument("--max-attempts", type=int, default=100000, help="safety cap; the wall budget binds")
    ap.add_argument("--max-gpt-calls", type=int, default=DEFAULT_MAX_GPT_CALLS,
                    help="GPT adapter calls per campaign, including retries (default: 3; 0 disables calls); "
                         "hybrid_gpt continues UCB at the cap, gpt stops")
    ap.add_argument("--max-cycles", type=int, default=200000)
    ap.add_argument("--timeout", type=int, default=150, help="seconds per DUT or Spike run")
    ap.add_argument("--gen-timeout", type=int, default=170, help="seconds per DRVFuzz/Cascade/BMC generator run")
    ap.add_argument("--riscv-dv-gen-timeout", type=int, default=900, help="seconds per riscv-dv PyFlow generation")
    ap.add_argument("--provider", choices=["codex_cli", "openai"], default="codex_cli")
    ap.add_argument("--model")
    ap.add_argument("--effort", choices=["low", "medium", "high", "xhigh", "max"])
    ap.add_argument("--llm-timeout", type=int, default=240)
    ap.add_argument("--out", type=Path, required=True)
    args = ap.parse_args()
    if args.max_gpt_calls < 0:
        ap.error("--max-gpt-calls must be nonnegative")
    if args.arm in ("gpt", "hybrid_gpt"):
        args.model = args.model or os.getenv("FUSIONDV_CODEX_MODEL" if args.provider == "codex_cli" else "FUSIONDV_OPENAI_MODEL")
        args.effort = args.effort or "medium"
        if args.provider == "openai" and args.effort not in ("low", "medium", "high"):
            ap.error("GPT effort must be low, medium, or high")
        if args.provider == "openai" and not args.model:
            ap.error("set FUSIONDV_OPENAI_MODEL or pass --model for GPT")
    else:
        args.model = args.model or agents.CLAUDE_MODEL
        args.effort = args.effort or agents.CLAUDE_EFFORT
    summary = run_campaign(args)
    print(json.dumps({k: v for k, v in summary.items() if k not in ("bugs", "new_validated", "new_observed")}))
    return 0


if __name__ == "__main__":
    sys.exit(main())
