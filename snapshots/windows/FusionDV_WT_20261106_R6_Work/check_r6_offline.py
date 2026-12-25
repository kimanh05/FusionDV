"""Verify the immutable R5 ZIP and test R6 planning/resume without executing a DUT."""
import argparse
import hashlib
import json
import shutil
import sys
import tempfile
import types
import unittest
from pathlib import Path
from unittest.mock import patch
from zipfile import ZipFile


def check(root, stage):
    tools = Path("fusiondv-cva6-integration-v110/tools")
    archive = root.parent / "FusionDV_WT_20261106_R5_Work/FusionDV_Mentor_20261106_Agent_BMC_WT_R5.zip"
    with ZipFile(archive) as bundle:
        manifest = bundle.read("SHA256SUMS").decode().splitlines()
        for line in manifest:
            pin, name = line.split("  ", 1)
            with bundle.open(name) as source:
                if hashlib.file_digest(source, "sha256").hexdigest() != pin:
                    raise ValueError(f"R5 archive SHA mismatch: {name}")
        bundle.extractall(stage)
    print(f"R5 ZIP members verified directly against SHA256SUMS: {len(manifest)}.", flush=True)
    for source in (root / tools).glob("*.py"):
        shutil.copyfile(source, stage / tools / source.name)
    sys.path.insert(0, str(stage / tools))
    if sys.platform == "win32":
        # Allow importing Linux modules. No lock or simulator call can use this stub.
        sys.modules["fcntl"] = types.ModuleType("fcntl")
    import cva6_agent as agents
    import cva6_campaign_wt as wt
    import cva6_hole_analysis as analysis
    import cva6_wt_planner as planner
    from cva6_wt_evidence import digest, encoded

    _, scope, observed, validated = analysis.baseline()
    validated = validated.copy()
    assert (len(scope), len(observed), len(validated)) == (2020, 1664, 1621)
    print("WT R3 checkpoint verified: 2020 applicable, 1664 observed, 1621 validated.")
    _, c70_scope, c70_obs, c70_val = wt.checkpoint(True)
    assert (len(c70_scope), len(c70_obs), len(c70_val)) == (2213, 1554, 1189)
    print("C70 checkpoint SHA and counts verified separately: 2213 applicable, 1554 observed, 1189 validated.")
    index_path = root / "wt_evidence.json"
    index, index_sha = planner.load_index(index_path)
    assert index_sha == (root / "wt_evidence.json.sha256").read_text().split()[0]
    for records in index["documents"].values():
        for row in records.values():
            source = row["source"]
            assert digest((root / "inputs" / source["file"]).read_bytes()) == source["sha256"]
    print(f"WT evidence and all input document hashes verified: {index_sha}.")

    recorded = root / "r6-deterministic"
    for number in (1, 2):
        path = recorded / f"round1wt_{number}/selector_context.json"
        old = json.loads(path.read_bytes())
        bindings = {key: item["binding"] for key, item in old["targets"].items() if item["binding"]}
        context = planner.packet(index, scope - validated, observed, validated, bindings, old["local_history"], number)
        context["preflight_failures"] = old["preflight_failures"]
        planner.seal(context, index_sha)
        size = lambda value: len(json.dumps(value, ensure_ascii=False, separators=(",", ":")).encode())
        print(f"Offline packet {number}: {size(old)} -> {size(context)} bytes; SHA {context['packet_sha256']}.")
        (root / f"qwen_current_packet_{number}.json").write_bytes(encoded(context))
        validated.update(json.loads(path.with_name("feedback.json").read_bytes())["validated_delta"])

    # Seed current config pins with a deliberately unavailable provider. Then
    # exercise the production resume reader against copies of recorded rounds.
    options = json.loads((recorded / "campaign_config.json").read_bytes())
    for field in ("source_sha256", "audit_sha256"):
        options.pop(field, None)
    options.update(wt_evidence=str(index_path), wt_evidence_sha256=index_sha)
    args = argparse.Namespace(**options)

    class Unavailable:
        def choose(self, *args):
            raise agents.AgentUnavailable("Offline check")

    replay = stage / "resume-check"
    replay.mkdir()
    with patch.object(wt, "plan_round", side_effect=agents.AgentUnavailable("Offline check")):
        seed = wt.run_trial(args, replay, None, False, Unavailable())
    assert seed["stop"] == "AGENT_UNAVAILABLE"
    for number in (1, 2):
        name = f"round1wt_{number}"
        target = replay / name
        if target.exists():
            target.rename(replay / "unavailable-round")
        shutil.copytree(recorded / name, target)
    report = wt.run_trial(args, replay, None, True, Unavailable())
    assert report["final"] == [1664, 1623]
    normalized = [json.loads(path.read_bytes()) for path in sorted(replay.glob("round*/normalized.json"))]
    assert len(normalized) == 2 and all(len(row["rtl"]) == 17 and row["rtl"] == row["spike"] for row in normalized)
    print("Resume reader accepted both recorded rounds, rechecked 38 artifact hashes and reconstructed 1664/1623.")
    artifact = replay / "round1wt_2/native_bins.json"
    artifact.write_bytes(artifact.read_bytes() + b" ")
    try:
        wt.run_trial(args, replay, None, True, Unavailable())
    except ValueError as error:
        assert str(error) == "Resume evidence mismatch"
        print(f"Tampered native evidence rejected: {error}.")
    else:
        raise AssertionError("Resume accepted tampered native evidence")
    names = ["test_cva6_agent", "test_cva6_compact_v116", "test_cva6_hole_analysis", "test_cva6_wt_evidence"]
    return unittest.TextTestRunner(verbosity=2).run(unittest.defaultTestLoader.loadTestsFromNames(names)).wasSuccessful()


if __name__ == "__main__":
    with tempfile.TemporaryDirectory(prefix="fusiondv-r6-check-") as directory:
        sys.exit(not check(Path(__file__).resolve().parent, Path(directory)))
