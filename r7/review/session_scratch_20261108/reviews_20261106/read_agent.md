# Agent decision layer audit: FusionDV R6, CVA6 PULP WT

Everything below comes from reading the code, except where marked SIM or DATA.
- SIM: in-memory `planner.packet`/`validate` runs against the real `wt_evidence.json`. SHA matches its `.sha256` file.
- DATA: reads of `evidence/`.
- I ran no tests, campaigns or LLMs.
- Paths are relative to `tools/`.
- `tools/__pycache__` and `runs/takeover-20261106` are newer than the README. They did not come from this audit, because all my Python used `-B`.

## 1. Data flow

**Compile (offline):**
1. `cva6_wt_evidence.main` calls `compile_index` (:199).
2. `compile_index` runs `load_document` on the COV/FL/TP files (`SOURCES` :12), reads the inventory `holes`/`contracts`, and takes the `include` bins from `frozen_policy.tsv`.
3. It then runs `history_records` (:139), dedupes by `(run_id, scope, baseline)` (:216-222), and runs `crosswalk` (:107).

**Runtime:**
1. `main` → `trial` → `run_trial` → `plan_round` (campaign:152) → `plan_evidence_round` (:274).
2. Integrity checks run first: SHA recheck (:280), `planner.cached_index`, and index-versus-`analysis.inventory()` parity (:284).
3. Bindings are built from `directed_fp.preflight`/`TARGETS` (:289-299) and `state.PROPERTIES` + `analysis.preflight` (:300-309).
4. `planner.packet` (planner:59) and `planner.seal` (:138) run, then `selector_context.json` is saved.
5. `agents.select` (agent:147) calls `ProviderAgent.choose` (:76), which uses `planner.schema`, `planner.model_packet` (:144) and the provider. `with_pinned_controls` adds `constraints=[]` for the live providers.
6. `planner.validate` (:193) checks the decision.
7. `EXECUTABLE` maps through `bindings[key]["action"]` (campaign:322-329).
8. `run_trial` :552-559 calls `directed_fp.generate` or `generators.generate`, then `replay` (:363), then `apply_feedback` (:419).

Without `--wt-evidence`, the legacy path runs `rank` (:111), then `plan_round`, with the `{action_id, reason, first_check}` schema.

## 2. LLM versus Python

| Mode | LLM decides | Python decides |
|---|---|---|
| R6 `--wt-evidence` | `target_id` from at most 3 Python-picked targets (planner:87), plus free text | Target shortlist, backend (validator equality, :228), oracle (constant `WT_SPIKE_STRICT`, :229), program |
| Legacy (R4/R5, `--post-r3` without index) | Backend `action_id` among preflighted ones (campaign:208, 257) | STATE target (:168-183, 268); DATA/SEQUENCE are profile exploration with no target |

**In R6:**
- `status` is effectively forced. A bound target must be `EXECUTABLE` (:225) and an unbound target cannot be (:228). So picking the target also decides whether anything runs.
- `constraints` must be `[]` for `EXECUTABLE`.
- Count is always one target per round. Rounds come from the CLI.
- `stimulus`, `strategy`, `expected_hit`, `tradeoff` and `interpretation` do not drive DirectedFP: `generate` takes only `target_id` (campaign:554-555), and the program comes from fixed `TARGETS` tuples.
- `interpretation` becomes the row's `reason` (:325).
- Whether `generators.generate` reads plan text on the STATE path: **unverified**.
- A binding's `controls`/`stimulus` (:296-299) are packet descriptions only.

**Doc versus code:** README_R6:37 says the agent "proposes stimulus, oracle and how to execute". Code consumes none of that. BAO_CAO_R6:17 ("selects native ID") is accurate.

## 3. Providers

CLI choices are `ollama|windows-ollama|claude|deterministic` (campaign:634). The default is `$FUSIONDV_PROVIDER`, else `ollama`, and the env value is rechecked at :675.

| Provider | Model default | Endpoint | Env / requirements |
|---|---|---|---|
| deterministic | `ranked-v1` | none; evidence mode returns `planner.deterministic` before any budget check (agent:84) | none |
| ollama | `qwen3:4b-instruct` (:680) | `--ollama-url` / `FUSIONDV_OLLAMA_URL`, default `127.0.0.1:11434/api/chat`; `temperature=0`, `num_ctx=4096`, `num_predict=480` | response model must equal requested, `done_reason=stop` (agent:141) |
| windows-ollama | same | PowerShell bridge to a hardcoded Windows-side `127.0.0.1:11434` (compact:134); `--ollama-url` ignored | `powershell.exe`, `wslpath` |
| claude | **none; parser error if missing** (:677) | hardcoded `api.anthropic.com/v1/messages`, `max_tokens=850`, `output_config` json_schema | `ANTHROPIC_API_KEY` only (agent:98) |

**Other points:**
- **`anthropic-version` value `2026-10-21`:** validity unverified.
- **Retries:** `--agent-retries` 0-2, default 1 (:638), so at most 3 attempts. Validator text is fed back on retry (agent:155, 167-168).
- **`--llm-timeout`:** 30-300, default 90 (:671). R6 used 240.
- **Fallback:** `--agent-fallback stop|ranked`, default `stop`. `stop` raises `AgentUnavailable`, which gives terminal `AGENT_UNAVAILABLE` (:579-582). `ranked` uses `planner.deterministic`, labelled `ranked-fallback` (agent:174-178).
- **Mock:** not a campaign provider. `--mock-qwen` exists only in the legacy `cva6_orchestrator_v116.py:230`, cannot execute (:238), and is labelled `MOCK_NOT_MEASURED`. Tests mock `agent.post` with `ProviderAgent("claude", "mock")`.
- **Custom agents:** the `Agent` Protocol allows them (reported as `custom`, agent:162).
- **Legacy env paths:** `compact.PROVIDER/MODEL` are read at import. Benchmark tools call `live_choose` directly.

**Claude Code versus `--provider claude`:**
- These are unrelated. Claude Code driving a terminal is an outside operator running `run.sh`.
- `--provider claude` is a direct HTTPS API call.
- Grep over `.py`/`.sh` (excluding `source/`, `riscv-tools`) finds no `CLAUDECODE`, `CLAUDE_CODE*`, `ANTHROPIC_AUTH_TOKEN`, `ANTHROPIC_BASE_URL`, or `claude` CLI invocation. Nothing auto-detects Claude Code.
- Without `--provider`/`FUSIONDV_PROVIDER`, a run started by Claude Code uses local Ollama, with Claude making no decisions inside FusionDV.
- README.md:78 correctly notes a subscription login differs from an API key.
- DATA: no `summary.json`/`campaign_config.json` in `evidence/` shows provider `claude`. README_R6:22 says the adapter is "mock-tested".

## 4. Schema, validator, statuses

**Fields:** `target_id, status, backend, oracle, constraints, citations`, plus five text fields (planner:28-29). The live schema makes `target_id`, `status` and `citations` enums. `backend` and `oracle` are free strings, and `constraints` is omitted (:168-180).

**`validate` rejects:**
- wrong key set (:194)
- text outside 1-700 chars (:198)
- `constraints` over 8 or `citations` over 24 items, or items over 350 chars, or duplicates (:202)
- unknown target or status (:207)
- citations missing target/RTL, or citing outside its evidence (:216)
- no COV-/FL-/TP- citation where such links exist (:218)
- no run citation where runs exist (:222)
- non-`EXECUTABLE` on a bound target (:225)
- `EXECUTABLE` with no binding, wrong backend, wrong oracle, or non-empty constraints (:227-230)

**Not checked:** claim content, "12 words" (the SYSTEM prompt limit), `expected_hit`, and agreement with `hole["status"]`.

**Statuses (:7-8):** `EXECUTABLE` plus four blocked values.
- All four blocked values behave identically: `ENHANCEMENT_PLAN`, no replay, no credit, round consumed, target marked tried (campaign:544-546; planner:69).
- `READY` is **not** a planner status. It exists only in `audit-capabilities` output (`cva6_hole_analysis.py:418`).

**Hole statuses are a separate vocabulary.** DATA: `NEEDS_HARNESS` 97, `UNKNOWN` 89, `UNREACHABLE_PROVEN` 70, `NEEDS_GENERATOR` 69, `NEEDS_ORACLE` 36, `SAMPLER_NATIVE_MISMATCH` 18, `EXPERIMENTAL` 17, `BLOCKED_KNOWN_BUG` 3. `deterministic` maps any hole status outside the blocked list to `BLOCKED_NEEDS_EXTENSION` (:243).

## 5. Capabilities

`cva6_wt_capabilities.py` registers **no bindings**. It holds:
- `data_candidate` and `sequence_candidate` regex predicates, used in `rank` only when `holes is None` (campaign:120-123), and in the audit tool. Not used in evidence mode.
- `indexed_predicate`.
- `REVIEW` (14 sampler requirement rows).
- `review_open_bin`.

**Actual registries:**
- **DirectedFP:** `directed_fp.TARGETS` has 2 entries, `cg_d_ext_conv.cp_d_conv_opcode.FCVT_D_S` and `.FCVT_S_D` (:7-10).
- **BMC:** `state.PROPERTIES` (proxy:137-145) has JALR `preclear_bit0_1`/`_0`, `BEQ_x_taken`, two `PmpAllow`, `LR_Ronly_allow` (`auto_eligible=False`, pmp:171), and `FCVT_D_W_x_min_in_range`.
- **DRVFuzz and Cascade:** `CONTRACTS` only, mode `PROFILE_EXPLORATION` (hole_analysis:71-84). No exact binding exists.

**At the checkpoint (DATA):**
- Only 17 holes have routes, and none has STATE.
- Of the seven properties I checked the five named above: only `LR_Ronly_allow` is an open hole, and it is ineligible. The two `PmpAllow` targets are absent from `cp_pmp_permission_scenario` holes.
- So BMC bindings number 0 (:302), and live bindings are exactly the 2 DirectedFP targets.

## 6. Crosswalk

**How it works:**
- Link rule: `group == native_group` and coverpoint/component name overlap (evidence:120-133).
- Status is always `partial` and `verified=[]` (:136).
- DATA: 40 COV rows partial, 49 unmapped, 396/399 holes linked, 0 absent links. This matches BAO:9.

**Does any place treat partial as equivalent? I found none in code.**
- COV `Priority` affects retrieval order only (planner:65-68).
- Document status fields are excluded by `DOC_FIELDS` (:30-34).
- Nothing feeds `rank`, `validate`'s coverage logic, or `apply_feedback`.

**Weaker spots:**
- `model_packet` drops `links`, including `mapping="partial"` (:149-155), so the model gets only the SYSTEM sentence and the `configuration` string.
- `shared_points`, `reason` and `shared_feature_ids` never reach it.
- Citing WB COV/FL/TP rows is mandatory (:218). Free text could assert equivalence unchecked, which affects narrative only, not credit.
- Only the first two COVs per target are used (:96).

## 7. History filtering

**Compile time (`history_records`):**
- Path regex on each part: `(?:^|[-_])(held[-_]?out|blind|c70|e0)(?:$|[-_])` (:145).
- `mode` must be smoke/campaign, scope must be `WT_STAGE_F`/`WT_R3_FINAL`, and the denominator must be 2020.
- The row must be in `summary.rounds`, and `post_r3` must be consistent (:158-161).
- Deltas containing an unknown bin become `null`. `validated_delta` is kept only with `PASS_SCOPED` (:176-189).

**Runtime:** only `WT_R3_FINAL` with baseline `[1664, 1621]` (planner:115). DATA: 16 of 68 rows qualify, the other 52 (`WT_STAGE_F`) are indexed but never retrieved.

**Limits:**
- The regex misses `c70v2`, `c70.1`, `e01`, `heldout2` (SIM). These are name-based gaps. The C70 scope check covers C70 scope anyway.
- DATA: no source path contains these words, or `bench`.
- BAO:13 says "benchmark" paths are excluded, but the regex has no such token. The exclusion is via `mode` only.
- All 16 runtime rows have `target_ids=None`, so `exact` means delta-based only.

## Findings

1. **Credit hazard (not realized in R6).** `apply_feedback` credits every `hits & scope` bin on `PASS_SCOPED` (campaign:420-422). DirectedFP/STATE gates check only the declared target (:406, 409). There is no per-bin check against hole status. An incidental hit on a `NEEDS_ORACLE`, `BLOCKED_KNOWN_BUG` or `UNREACHABLE_PROVEN` bin is credited, although capabilities:162-163 says commit equality does not validate trap or internal state. A trap mention in the traces does withhold (:395-398). DATA: both R6 arms have `observed_delta=[]` and exactly the target in `validated_delta`.

2. **Agent's execution authority is minimal.** SIM:
   - Round 1 offers FCVT_D_S, FCVT_S_D, and one unbound target (`store_cause6_misaligned`).
   - After both are tried, nothing can execute. A 30-round SIM produced only blocked plans.
   - Those rounds call the LLM with no execution.
   - `continue` at :546 skips `stale`, so `--plateau` never fires. Only `--rounds` or the wall budget stops the run.

3. **R6's Qwen-versus-deterministic gain is structurally equal.** DATA: same two targets, same 1621→1623. BAO:56 notes bindings pre-existed, but the two-target ceiling means no LLM value is measurable there.

4. **Attribution.** `summary.provider` stays `args.provider` under `ranked` fallback (:483). Only per-round `selected_by` differs, and `performance` does not separate them. R6 used `stop`, so it is unaffected.

5. **Stale-looking history.** `FCVT_S_WU_x_max_in_range` is still a hole but carries `exact` `validated_gain=1` from `evidence/r5-development/deterministic/round1wt_4` (SIM/DATA). That directory is absent from this release's `evidence/`, and the credit is outside baseline 1621. Which is correct: unverified.

6. **`stale` mismatch.** Live `ENHANCEMENT_PLAN` preserves `stale` (:546), while resume resets it (:514). Resume can diverge on plateau.

7. **`api_choose` dispatches on global `PROVIDER`** (compact:20, 42), not the `provider` argument (:97, 122). Unreachable from `ProviderAgent`, which only passes `windows-ollama`.

8. **Uncaught exception.** A non-dict provider JSON raises `AttributeError` at `result.get` (agent:109, 136). `select` doesn't catch it (:163), so it bypasses retry and fallback and becomes a `FAILED` round (campaign:583).

9. **No status filter in `packet`.** Unreachable or known-bug holes can occupy slots. The 30-round SIM showed none, but `UNKNOWN` became `BLOCKED_NEEDS_EXTENSION` 3 times.

10. **Test gaps.** `packet`, `model_packet` and `plan_evidence_round` appear in no test file (grep). Evidence-mode ollama/windows-ollama paths are untested in the three named test files. The regex test omits `blind`.

Max model packet in SIM was 5,934 bytes against the 16,500 limit (agent:90). Max static citations were 7 (the validator's cap is 24), so the deterministic baseline would not hit the citation cap on any hole.