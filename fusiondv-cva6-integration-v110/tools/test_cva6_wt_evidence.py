import tempfile
import unittest
import zipfile
from pathlib import Path
from unittest.mock import patch

import cva6_agent as agent
import cva6_wt_evidence as evidence
import cva6_wt_planner as planner


class EvidenceTests(unittest.TestCase):
    def test_markdown_escaped_pipe_and_multiline(self):
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "fl.md"
            raw = b"# Features\n\n| **ID** | Description |\n| --- | --- |\n| fl-1 | a \\| b\nsecond line |\n"
            path.write_bytes(raw)
            row = evidence.load_document(path, "FL", "ID")["FL-001"]
            self.assertEqual(row["fields"]["Description"], "a | b\nsecond line")
            self.assertEqual(row["source"]["line"], 5)
            self.assertEqual(row["source"]["sha256"], evidence.digest(raw))

    def test_tsv_quoted_multiline(self):
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "cov.tsv"
            path.write_bytes(b'\xef\xbb\xbfCov ID\tBins\nCOV-1\t"a\nb"\nCOV-2\tc\n')
            rows = evidence.load_document(path, "COV", "Cov ID")
            self.assertEqual(rows["COV-001"]["fields"]["Bins"], "a\nb")
            self.assertEqual(rows["COV-002"]["source"]["line"], 4)

    def test_crosswalk_shared_labels_are_only_partial(self):
        docs = {"COV": {"COV-001": {"fields": {
            "Feature ID": "FL-1", "Testplan ID": "TP-1", "Coverpoint / Cross": "cp_x",
            "Covergroup Name": "cg_a"}}}, "FL": {}, "TP": {}}
        holes = {"cg_a.cp_x.bin": {}, "cg_a.cp_y.bin": {}}
        walk = evidence.crosswalk(docs, holes)
        self.assertEqual(walk["verified"], [])
        self.assertEqual(walk["by_cov"]["COV-001"]["status"], "partial")
        self.assertFalse(walk["by_cov"]["COV-001"]["links"][0]["present"])
        self.assertEqual(walk["by_native"]["cg_a.cp_y.bin"], [])

    def test_history_scope_and_unknown_delta(self):
        archive = {}
        row = dict(round=1, action="BMC", gate="PASS_SCOPED", observed_delta=["not_a_native_bin"])
        for name, scope in (("runs/wt", "WT_R3_FINAL"), ("runs/C70", "WT_R3_FINAL"),
                            ("runs/held-out", "WT_R3_FINAL"), ("runs/e0", "WT_R3_FINAL"),
                            ("runs/unknown", None)):
            archive[name + "/campaign_config.json"] = evidence.encoded(dict(mode="campaign", post_r3=True))
            archive[name + "/summary.json"] = evidence.encoded(dict(
                scope=scope, denominator=2020, rounds=[row], baseline=[1664, 1621]))
            archive[name + "/round1wt_1/feedback.json"] = evidence.encoded(row)
        records = list(evidence.history_records(archive, archive.__getitem__, "test", set()))
        self.assertEqual(len(records), 1)
        self.assertIsNone(records[0]["observed_delta"])
        self.assertIsNone(records[0]["validated_delta"])

    def test_compile_deduplicates_archive_and_loose_run(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            matrix, fl, tp = (root / evidence.SOURCES[k][0] for k in ("COV", "FL", "TP"))
            matrix.write_text("Cov ID\tFeature ID\tTestplan ID\tCovergroup Name\tCoverpoint / Cross\n"
                              "COV-1\tFL-1\tTP-1\tcg_x\tcp_x\n")
            fl.write_text("| ID | Feature |\n| --- | --- |\n| FL-1 | Sample |\n")
            tp.write_text("| Test ID | Feature ID |\n| --- | --- |\n| TP-1 | FL-1 |\n")
            inventory = root / "inventory.json"
            inventory.write_bytes(evidence.encoded(dict(holes={"cg_x.cp_x.bin": {}}, contracts={})))
            run = "runs/wt/"
            row = dict(round=1, gate="PASS_SCOPED", observed_delta=[], validated_delta=[])
            files = {
                run + "campaign_config.json": dict(mode="campaign", post_r3=True),
                run + "summary.json": dict(scope="WT_R3_FINAL", denominator=2020,
                                           baseline=[1664, 1621], rounds=[row]),
                run + "round1wt_1/feedback.json": row,
            }
            archive = root / "archive.zip"
            with zipfile.ZipFile(archive, "w") as bundle:
                bundle.writestr("evidence/wt_stage_f/frozen_policy.tsv", "bin\tdecision\ncg_x.cp_x.bin\tinclude\n")
                for name, value in files.items():
                    path = root / name
                    path.parent.mkdir(parents=True, exist_ok=True)
                    path.write_bytes(evidence.encoded(value))
                    bundle.writestr(name, path.read_bytes())
            index = evidence.compile_index(root, inventory, archive, [root])
            self.assertEqual(len(index["history"]), 1)
            self.assertEqual(len(index["history"][0]["sources"]), 2)
            self.assertEqual(index["crosswalk"]["by_cov"]["COV-001"]["links"][1]["shared_feature_ids"], ["FL-001"])


class PlannerTests(unittest.TestCase):
    def setUp(self):
        self.key = "cg_test.cp_exact.label"
        self.context = {"targets": {self.key: {
            "rtl": "sampler.sv:21@abcdef", "status": "NEEDS_GENERATOR", "binding": None,
            "links": {"COV-001": {"linked": ["FL-001", "TP-001"]}}}},
            "history": {self.key: [{"run_id": "RUN-1"}]}}
        self.plan = planner.deterministic(self.context)

    def test_required_citations(self):
        self.assertEqual(planner.validate(self.plan, self.context), self.plan)
        for citation in self.plan["citations"]:
            with self.subTest(citation=citation), self.assertRaises(ValueError):
                planner.validate(dict(self.plan, citations=[item for item in self.plan["citations"]
                                                           if item != citation]), self.context)

    def test_rejects_wrong_target_and_unsupported_execution(self):
        for changes in ({"target_id": "unknown"}, {"status": "EXECUTABLE", "backend": "BMC"}):
            with self.subTest(changes=changes), self.assertRaises(ValueError):
                planner.validate(dict(self.plan, **changes), self.context)

    def test_exact_binding_checks_oracle_and_constraints(self):
        self.context["targets"][self.key]["binding"] = {"backend": "BMC"}
        plan = planner.deterministic(self.context)
        self.assertEqual(planner.validate(plan, self.context)["status"], "EXECUTABLE")
        for changes in ({"oracle": "unverified"}, {"constraints": ["arbitrary flag"]}):
            with self.subTest(changes=changes), self.assertRaises(ValueError):
                planner.validate(dict(plan, **changes), self.context)
        for status in planner.BLOCKED:
            with self.subTest(status=status), self.assertRaisesRegex(ValueError, "already has an exact binding"):
                planner.validate(dict(plan, status=status), self.context)

    def test_retry_receives_validator_feedback_without_changing_evidence(self):
        from unittest.mock import Mock
        bad = dict(self.plan, citations=["invented"])
        provider = Mock()
        provider.choose.side_effect = [bad, self.plan]
        with tempfile.TemporaryDirectory() as tmp:
            def save(path, value):
                path.write_bytes(evidence.encoded(value))
            result, _ = agent.select(provider, self.context, Path(tmp), 30, 1, "stop",
                                     lambda raw: planner.validate(raw, self.context), save)
        self.assertEqual(result, self.plan)
        retry = provider.choose.call_args.args[0]
        self.assertIn("Citations must include", retry["validator_feedback"])
        self.assertEqual(retry["targets"], self.context["targets"])

    def test_mock_claude_and_explicit_fallback(self):
        import json
        import types
        with tempfile.TemporaryDirectory() as tmp:
            out = Path(tmp)
            provider = agent.ProviderAgent("claude", "claude-opus-5-5")
            def save(path, value):
                path.write_bytes(evidence.encoded(value))
            body = dict(id="m", model="claude-opus-5-5", stop_reason="end_turn", usage={},
                        content=[dict(type="text", text=json.dumps(self.plan))])
            message = types.SimpleNamespace(id="m", model=body["model"], stop_reason="end_turn", to_dict=lambda: body,
                                            content=[types.SimpleNamespace(type="text", text=body["content"][0]["text"])])
            requests = []
            client = types.SimpleNamespace(
                with_options=lambda timeout, max_retries: client,
                beta=types.SimpleNamespace(messages=types.SimpleNamespace(
                    create=lambda **request: requests.append(request) or message)))
            with patch.object(agent, "claude_client", return_value=client):
                plan, selected = agent.select(provider, self.context, out, 30, 0, "stop",
                                              lambda raw: planner.validate(raw, self.context), save)
                self.assertEqual(selected, "claude")
                self.assertEqual(plan, self.plan)
                self.assertEqual(requests[0]["system"], planner.SYSTEM)
            with patch.object(agent, "claude_client", side_effect=OSError("provider down")):
                with self.assertRaises(agent.AgentUnavailable):
                    agent.select(provider, self.context, out, 30, 0, "stop", lambda raw: raw, save)
                plan, selected = agent.select(provider, self.context, out, 30, 0, "ranked",
                                              lambda raw: planner.validate(raw, self.context), save)
                self.assertEqual(selected, "ranked-fallback")
                self.assertEqual(plan["status"], "NEEDS_GENERATOR")

