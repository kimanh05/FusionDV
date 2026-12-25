"""Benchmark checkpoints shared by the E0 builder and the campaign loader.

R7: the audited ledger (1935/1664/1539), with its defining files pinned.
E0: riscv-arch-test + riscv-dv ELFs replayed by the R7 audit on the R7 DUT, credited with the R7 per-bin
oracle and restricted to bins the R7 ledger credits (the audit alone never adds a bin). FusionDV-written
directed tests that sit inside the C70 arch stage are excluded.
"""
import glob
import hashlib
import json
from pathlib import Path

import cva6_oracle as oracle
from fusiondv_release_paths import ROOT

R7 = ROOT.parent
E0_STAGES = ("C70/E0_arch_INCLUDED", "C70/E0_652_filelist")
R7_PINS = {
    "fusiondv-cva6-integration-v110/configs/wt_r7_checkpoint.json": "5062c83ff6f31c10b8378f0d5e6f45a8b7f9552b1cb83c3d9de381137277c18b",
    "fusiondv-cva6-integration-v110/configs/wt_scope_r7.json": "033bb29b9b73ab1cce1ccf75e034a19aebc31eb07b0d58ef760926e80676c5e0",
    "fusiondv-cva6-integration-v110/configs/wt_oracle_classes.json": "b2964526a8c8290030679a4a914efb7fdc5dd199c7de1d6982e9c897f156b4b9",
    "fusiondv-cva6-integration-v110/configs/wt_boot_baseline.json": "1c4bfe4113f90167707c3086c8ebafed04a6cc837210c2a6b3a27009db7d9ae8",
}
E0_PINS = dict(R7_PINS, **{"r7/provenance/credit_provenance.json":
                           "c16a5424457f83cdb25cb9f1195d27a2559d02df9c1d4acc9fbd4cdfcbb6efd9"})
SIM_SHA = "62842db58aaa956a2fb5a0c2033cc5a436cac9863471c765002021db83b46b8a"


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def check_pins(pins):
    for path, digest in pins.items():
        if sha(R7 / path) != digest:
            raise ValueError(f"checkpoint pin changed: {path}")


def r7():
    import cva6_hole_analysis as analysis
    check_pins(R7_PINS)
    keys, scope, obs, val = analysis.baseline_r7()
    if (len(scope), len(obs), len(val)) != (1935, 1664, 1539):
        raise ValueError("R7 checkpoint differs from the audited 1935/1664/1539")
    return keys, set(scope), set(obs), set(val)


def derive_e0():
    """Recompute E0 from the pinned R7 audit replays. Pure function of pinned inputs."""
    check_pins(E0_PINS)
    if sha(R7 / "r7/build/out-r7/Variane_native_signature") != SIM_SHA:
        raise ValueError("audit simulator is not the R7 DUT")
    _, scope, r7_obs, r7_val = r7()
    tools = ROOT / "configs"
    table = json.loads((tools / "wt_oracle_classes.json").read_text())["bins"]
    boot = json.loads((tools / "wt_boot_baseline.json").read_text())
    prov = json.loads((R7 / "r7/provenance/credit_provenance.json").read_text())
    stage = {e["id"]: e.get("source_stage") for e in prov["elfs"]}
    name = {e["id"]: e.get("name") or "" for e in prov["elfs"]}
    inputs, excluded_directed, observed, raw_validated, usable, by_stage = [], [], set(), set(), 0, {}
    for path in sorted(glob.glob(str(R7 / "r7/audit/*/summary.json"))):
        run = json.loads(Path(path).read_text())
        if not all(stage.get(i) in E0_STAGES for i in run["ids"]):
            continue
        if any(name[i].startswith("directed-") for i in run["ids"]):
            excluded_directed.append(dict(ids=run["ids"], names=[name[i] for i in run["ids"]]))
            continue
        inputs.append(str(Path(path).relative_to(R7)))
        for i in run["ids"]:
            by_stage[stage[i]] = by_stage.get(stage[i], 0) + 1
        hits = run.get("hits") or {}
        observed |= set(hits) & scope
        if oracle.run_blockers(run.get("dut_success"), run.get("spike_rc") == 0, run.get("classes"), run["deviation"]):
            continue
        usable += 1
        for b, count in hits.items():
            if b in scope and b in table and not oracle.unmet(b, table, run["classes"], count, boot):
                raw_validated.add(b)
    validated = raw_validated & r7_val  # R7 ledger rule: an audit verdict alone never adds a credit
    if not observed <= r7_obs:
        raise ValueError("E0 observes bins the R7 checkpoint does not")
    digest = hashlib.sha256("".join(f"{p}:{sha(R7 / p)}\n" for p in inputs).encode()).hexdigest()
    return dict(stages=E0_STAGES, runs=len(inputs), usable_runs=usable, runs_by_stage=by_stage,
                excluded_directed=excluded_directed, counts=[len(scope), len(observed), len(validated)],
                not_credited_by_r7_ledger=sorted(raw_validated - validated),
                observed=sorted(observed), validated=sorted(validated), inputs=inputs, inputs_sha256=digest,
                pins=E0_PINS)


def e0(path):
    """Load the stored E0 record and prove it equals a fresh derivation from pinned inputs."""
    import cva6_hole_analysis as analysis
    keys, scope, _, _ = analysis.baseline_r7()
    stored = json.loads(Path(path).read_text())
    fresh = derive_e0()
    for field in ("counts", "observed", "validated", "inputs", "inputs_sha256", "excluded_directed"):
        if stored.get(field) != fresh[field]:
            raise ValueError(f"E0 checkpoint field {field} differs from a fresh derivation")
    return keys, set(scope), set(fresh["observed"]), set(fresh["validated"]), fresh
