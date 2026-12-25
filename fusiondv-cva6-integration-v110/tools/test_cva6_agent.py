import importlib.util
import json
import os
import subprocess
import tempfile
import types
import unittest
from pathlib import Path
from unittest.mock import patch

import cva6_agent as agent
import cva6_campaign_wt as wt


def fake_message(text, stop="end_turn", model="claude-opus-5-5", thinking=None, fallback=False):
    blocks = []
    if fallback:
        blocks.append(dict(type="fallback"))
    if thinking:
        blocks.append(dict(type="thinking", thinking=thinking, signature="s"))
    blocks.append(dict(type="text", text=text))
    body = dict(id="msg_fixture", model=model, stop_reason=stop, content=blocks,
                usage=dict(input_tokens=20, output_tokens=11))
    return types.SimpleNamespace(
        id=body["id"], model=model, stop_reason=stop, usage=body["usage"], to_dict=lambda: body,
        stop_details=types.SimpleNamespace(category="cyber") if stop == "refusal" else None,
        content=[types.SimpleNamespace(**block) for block in blocks])


class FakeClaude:
    def __init__(self, message):
        self.message, self.requests, self.timeouts, self.retries = message, [], [], []
        self.beta = types.SimpleNamespace(messages=types.SimpleNamespace(create=self.create))

    def with_options(self, timeout, max_retries):
        self.timeouts.append(timeout)
        self.retries.append(max_retries)
        return self

    def create(self, **request):
        self.requests.append(request)
        return self.message


class ProviderTests(unittest.TestCase):
    def test_claude_request_response_and_schema(self):
        expected = dict(action_id="sequence", reason="Try remaining sequence holes.",
                        first_check=agent.FIRST_CHECK)
        context = {"candidates": [{"id": "sequence"}]}
        client = FakeClaude(fake_message(json.dumps(expected), thinking="Sequence holes remain."))
        with tempfile.TemporaryDirectory() as tmp, patch.object(agent, "claude_client", return_value=client):
            path = Path(tmp)
            result, provider = agent.select(agent.ProviderAgent("claude", "claude-opus-5-5"), context,
                                            path, 30, 0, "stop", lambda raw: raw, wt.save)
            self.assertEqual((result, provider), (expected, "claude"))
            body = client.requests[0]
            self.assertEqual(client.timeouts, [30])
            self.assertEqual(body["model"], "claude-opus-5-5")
            self.assertGreaterEqual(body["max_tokens"], 8192, "thinking shares max_tokens")
            self.assertEqual(body["thinking"], dict(type="adaptive", display="summarized"))
            self.assertEqual(body["output_config"]["effort"], "high")
            self.assertEqual(body["output_config"]["format"]["schema"]["properties"]["action_id"]["enum"],
                             ["sequence"])
            self.assertEqual((body["fallbacks"], body["betas"]), ("default", [agent.CLAUDE_FALLBACK_BETA]))
            self.assertNotIn("temperature", body)
            self.assertEqual(json.loads(body["messages"][0]["content"]), context)
            metrics = json.loads((path / "decision_0_metrics.json").read_text())
            self.assertEqual(metrics["usage"], {"input_tokens": 20, "output_tokens": 11})
            self.assertEqual(metrics["returned_model"], "claude-opus-5-5")
            self.assertFalse(metrics["fallback_used"])
            stored = json.loads((path / "decision_0_response.json").read_text())
            self.assertEqual(stored["content"][0]["thinking"], "Sequence holes remain.")

    def test_haiku_sends_no_fallback(self):
        expected = dict(action_id="sequence", reason="r", first_check=agent.FIRST_CHECK)
        client = FakeClaude(fake_message(json.dumps(expected)))
        with tempfile.TemporaryDirectory() as tmp, patch.object(agent, "claude_client", return_value=client):
            agent.select(agent.ProviderAgent("claude", "claude-haiku-5-5"), {"candidates": [{"id": "sequence"}]},
                         Path(tmp), 30, 0, "stop", lambda raw: raw, wt.save)
        self.assertNotIn("fallbacks", client.requests[0])
        self.assertNotIn("betas", client.requests[0])

    def test_claude_refusal_and_truncation_never_become_decisions(self):
        for stop, reason in (("refusal", "refused"), ("max_tokens", "incomplete")):
            client = FakeClaude(fake_message('{"action_id":"sequence"}', stop=stop))
            with tempfile.TemporaryDirectory() as tmp, patch.object(agent, "claude_client", return_value=client):
                with self.assertRaises(agent.AgentUnavailable):
                    agent.select(agent.ProviderAgent("claude", "claude-opus-5-5"),
                                 {"candidates": [{"id": "sequence"}]}, Path(tmp), 30, 0, "stop",
                                 lambda raw: raw, wt.save)
                metrics = json.loads((Path(tmp) / "decision_0_metrics.json").read_text())
                self.assertEqual(metrics["status"], "REJECTED")
                self.assertIn(reason, metrics["reason"])

    def test_claude_fallback_is_recorded(self):
        expected = dict(action_id="sequence", reason="r", first_check=agent.FIRST_CHECK)
        message = fake_message(json.dumps(expected), model="claude-opus-4-8", fallback=True)
        with tempfile.TemporaryDirectory() as tmp, patch.object(agent, "claude_client", return_value=FakeClaude(message)):
            agent.select(agent.ProviderAgent("claude", "claude-opus-5-5"), {"candidates": [{"id": "sequence"}]},
                         Path(tmp), 30, 0, "stop", lambda raw: raw, wt.save)
            metrics = json.loads((Path(tmp) / "decision_0_metrics.json").read_text())
        self.assertTrue(metrics["fallback_used"])
        self.assertEqual(metrics["returned_model"], "claude-opus-4-8")

    def test_llm_timeout_is_not_multiplied_by_sdk_retries(self):
        expected = dict(action_id="sequence", reason="r", first_check=agent.FIRST_CHECK)
        client = FakeClaude(fake_message(json.dumps(expected)))
        with tempfile.TemporaryDirectory() as tmp, patch.object(agent, "claude_client", return_value=client):
            agent.select(agent.ProviderAgent("claude", "claude-opus-5-5"), {"candidates": [{"id": "sequence"}]},
                         Path(tmp), 30, 0, "stop", lambda raw: raw, wt.save)
        self.assertEqual(client.retries, [0])

    def test_fallback_is_visible_in_the_selection(self):
        expected = dict(action_id="sequence", reason="r", first_check=agent.FIRST_CHECK)
        message = fake_message(json.dumps(expected), model="claude-opus-4-8", fallback=True)
        with tempfile.TemporaryDirectory() as tmp, patch.object(agent, "claude_client", return_value=FakeClaude(message)):
            _, selected = agent.select(agent.ProviderAgent("claude", "claude-opus-5-5"),
                                       {"candidates": [{"id": "sequence"}]}, Path(tmp), 30, 0, "stop",
                                       lambda raw: raw, wt.save)
        self.assertEqual(selected, "claude:fallback:claude-opus-4-8")

    def test_claude_code_request_is_toolless_and_structured(self):
        expected = dict(action_id="sequence", reason="r", first_check=agent.FIRST_CHECK)
        stdout = json.dumps(dict(is_error=False, structured_output=expected, session_id="s", stop_reason="tool_use",
                                 usage=dict(input_tokens=2, output_tokens=3), total_cost_usd=0.01,
                                 modelUsage={"claude-opus-5-5": {}}))
        done = subprocess.CompletedProcess([], 0, stdout, "")
        with tempfile.TemporaryDirectory() as tmp, patch.object(agent.shutil, "which", return_value="/bin/claude"), \
                patch.object(agent.subprocess, "run", return_value=done) as run:
            path = Path(tmp)
            result, provider = agent.select(agent.ProviderAgent("claude-code", "claude-opus-5-5"),
                                            {"candidates": [{"id": "sequence"}]}, path, 30, 0, "stop",
                                            lambda raw: raw, wt.save)
            self.assertEqual((result, provider), (expected, "claude-code"))
            argv = run.call_args.args[0]
            self.assertEqual(argv[argv.index("--tools") + 1], "")
            for flag in ("--no-session-persistence", "--strict-mcp-config", "--setting-sources=", "--json-schema"):
                self.assertIn(flag, argv)
            self.assertEqual(run.call_args.kwargs["timeout"], 30)
            metrics = json.loads((path / "decision_0_metrics.json").read_text())
            self.assertEqual(metrics["returned_model"], "claude-opus-5-5")

    def test_claude_code_error_and_timeout_stop_the_arm(self):
        failed = subprocess.CompletedProcess([], 1, json.dumps(dict(is_error=True, result="Not logged in")), "")
        for effect in (dict(return_value=failed), dict(side_effect=subprocess.TimeoutExpired("claude", 30))):
            with tempfile.TemporaryDirectory() as tmp, patch.object(agent.shutil, "which", return_value="/bin/claude"), \
                    patch.object(agent.subprocess, "run", **effect):
                with self.assertRaises(agent.AgentUnavailable):
                    agent.select(agent.ProviderAgent("claude-code", "claude-opus-5-5"),
                                 {"candidates": [{"id": "sequence"}]}, Path(tmp), 30, 0, "stop",
                                 lambda raw: raw, wt.save)

    def test_default_provider_prefers_api_credentials_then_claude_code(self):
        keys = ("FUSIONDV_PROVIDER", "ANTHROPIC_API_KEY", "ANTHROPIC_AUTH_TOKEN")
        clean = {k: v for k, v in os.environ.items() if k not in keys}
        with patch.dict("os.environ", clean, clear=True):
            self.assertEqual(agent.default_provider(), "claude-code")
        with patch.dict("os.environ", {**clean, "ANTHROPIC_API_KEY": "fixture"}, clear=True):
            self.assertEqual(agent.default_provider(), "claude")
        with patch.dict("os.environ", {**clean, "FUSIONDV_PROVIDER": "windows-ollama"}, clear=True):
            self.assertEqual(agent.default_provider(), "windows-ollama")

    @unittest.skipUnless(importlib.util.find_spec("anthropic"), "Anthropic SDK not installed")
    def test_real_sdk_wire_format(self):
        """The real SDK must send the expected headers and body to a local server."""
        import http.server
        import threading
        seen = {}
        reply = dict(id="msg_fixture", type="message", role="assistant", model="claude-opus-5-5",
                     stop_reason="end_turn", stop_sequence=None, usage=dict(input_tokens=5, output_tokens=7),
                     content=[dict(type="thinking", thinking="", signature="s"),
                              dict(type="text", text=json.dumps(
                                  dict(action_id="sequence", reason="r", first_check=agent.FIRST_CHECK)))])

        class Handler(http.server.BaseHTTPRequestHandler):
            def do_POST(self):
                seen.update(path=self.path, headers=dict(self.headers),
                            body=json.loads(self.rfile.read(int(self.headers["content-length"]))))
                data = json.dumps(reply).encode()
                self.send_response(200)
                self.send_header("content-type", "application/json")
                self.send_header("content-length", str(len(data)))
                self.end_headers()
                self.wfile.write(data)

            def log_message(self, *args):
                pass

        server = http.server.HTTPServer(("127.0.0.1", 0), Handler)
        threading.Thread(target=server.serve_forever, daemon=True).start()
        env = {"ANTHROPIC_API_KEY": "fixture-api-key", "ANTHROPIC_BASE_URL": f"http://127.0.0.1:{server.server_port}"}
        try:
            with tempfile.TemporaryDirectory() as tmp, patch.dict("os.environ", env):
                path = Path(tmp)
                result, _ = agent.select(agent.ProviderAgent("claude", "claude-opus-5-5"),
                                         {"candidates": [{"id": "sequence"}]}, path, 30, 0, "stop",
                                         lambda raw: raw, wt.save)
                stored = "".join(p.read_text() for p in path.iterdir())
        finally:
            server.shutdown()
        headers = {k.lower(): v for k, v in seen["headers"].items()}
        self.assertEqual(result["action_id"], "sequence")
        self.assertTrue(seen["path"].startswith("/v1/messages"))
        self.assertEqual(headers["anthropic-version"], "2026-10-21")
        self.assertIn(agent.CLAUDE_FALLBACK_BETA, headers["anthropic-beta"])
        self.assertEqual(seen["body"]["fallbacks"], "default")
        self.assertEqual(seen["body"]["output_config"]["format"]["type"], "json_schema")
        self.assertNotIn("fixture-api-key", stored)

    def test_retry_then_explicit_fallback(self):
        with tempfile.TemporaryDirectory() as tmp, patch.object(agent, "post", side_effect=TimeoutError) as post:
            result, selected_by = agent.select(agent.ProviderAgent("ollama", "test"),
                                               {"candidates": [{"id": "data"}]}, Path(tmp),
                                               30, 1, "ranked", lambda raw: raw, wt.save)
            self.assertEqual(post.call_count, 2)
            self.assertEqual(selected_by, "ranked-fallback")
            self.assertEqual(result["action_id"], "data")

    def test_conditional_bmc_rejects_wrong_operands_or_successor(self):
        prop = wt.state.property_for("cg_rv64i_ctrl.cross_branch_opcode_taken.BEQ_x_taken")
        testcase = prop.testcase(0x80000100, 256)
        trace = (
            "3 0x80000000 (0x10000293) x5 0x100\n"
            "3 0x80000004 (0x10000393) x7 0x100\n"
            "3 0x80000008 (0x1e728c63)\n"
            "3 0x80000200 (0x00100e93)\n"
        )
        self.assertEqual(prop.replay(trace, testcase)["next_retired_pc"], "0x80000200")
        with self.assertRaisesRegex(ValueError, "wrong target"):
            prop.replay(trace.replace("0x80000200", "0x8000000c"), testcase)
        with self.assertRaisesRegex(ValueError, "differ from witness"):
            prop.replay(trace.replace("x7 0x100", "x7 0x101"), testcase)

    def test_unregistered_bmc_target(self):
        with self.assertRaisesRegex(ValueError, "UNSUPPORTED_BMC_TARGET"):
            wt.state.property_for("cg_pmp.unmapped")


if __name__ == "__main__":
    unittest.main()
