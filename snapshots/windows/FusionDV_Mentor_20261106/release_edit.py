from pathlib import Path
import sys

root = Path(sys.argv[1]) / "fusiondv-cva6-integration-v110" / "tools"

def add(name, code):
    (root / (name + ".py")).write_text(code.lstrip())

def edit(name, pairs):
    path = root / (name + ".py")
    value = path.read_text()
    for before, after in pairs:
        if before not in value:
            raise RuntimeError(f"{name}: missing {before}")
        value = value.replace(before, after)
    path.write_text(value)

add("fusiondv_release_paths", '''
import os
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
TOOLS = Path(os.environ.get("FUSIONDV_TOOLS_ROOT", ROOT.parent / "riscv-tools")).resolve()
CVA6 = TOOLS / "cva6-pulp-v1.0.0"

def runtime_path(name):
    path = Path(name)
    for source, dest in (
        (Path("/home/kiman/fusiondv-cva6-integration-v110"), ROOT),
        (Path("/home/kiman/riscv-tools"), TOOLS),
    ):
        if path.is_relative_to(source):
            return dest / path.relative_to(source)
    return path

def runtime_profile(profile):
    for key in ("binary", "config", "evidence_log", "root", "python", "spike"):
        if key in profile:
            profile[key] = str(runtime_path(profile[key]))
    if "pins" in profile:
        profile["pins"] = {str(runtime_path(path)): sha for path, sha in profile["pins"].items()}
    return profile
''')

edit("cva6_coverage_plan_v114", [
    ("DEFAULT_CVA6=Path.home()/'riscv-tools/cva6-pulp-v1.0.0'", "from fusiondv_release_paths import CVA6 as DEFAULT_CVA6"),
])
edit("cva6_execution_runner_v114", [
    ("import cva6_coverage_plan_v114 as planner", "import cva6_coverage_plan_v114 as planner\nfrom fusiondv_release_paths import TOOLS, runtime_profile"),
    ("expected=Path.home()/'riscv-tools/DRVFuzz-cva6-rv64imafdc/DRVFuzz'", "profile=runtime_profile(dict(profile))\n    expected=TOOLS/'DRVFuzz-cva6-rv64imafdc/DRVFuzz'"),
])
edit("cva6_generators_v116", [
    ("import cva6_execution_runner_v114 as runner", "import cva6_execution_runner_v114 as runner\nfrom fusiondv_release_paths import TOOLS, runtime_profile"),
    ("value=json.loads(path.read_text())", "value=runtime_profile(json.loads(path.read_text()))"),
    ("approved = Path.home()/'riscv-tools'", "approved = TOOLS"),
    ("        cascade.preflight(value)", """        if p.sha(path) != AUDITED_REGISTRY_SHA256:
            raise ValueError('Cascade registry pin mismatch')
        if not os.access(value['python'], os.X_OK):
            raise ValueError('Cascade Python launcher unavailable')
        subprocess.run([value['python'], '-c', 'import numpy, filelock'],
                       check=True, capture_output=True, timeout=10)
        cascade.preflight(value)"""),
    ("d8b674074dfa1a8b3c100f6ee47b15f2934961ddce68ec09c9eadf424fff70cc",
     "9b86419ecedc8e5cef774f0b87b39b4bce43e51418dfdf768b16060e1b04dc3c"),
])
# Preserve the pinned Cascade backend byte-for-byte. Only its post-generation
# checks load the registry directly, so supply relocated input via its optional wrapper.
cascade = root / "cva6_cascade_backend_v117.py"
# A separate release module carries the relocation changes. The original
# remains in the registry and both implementations are bound in new plans.
(root / "cva6_cascade_release.py").write_text(cascade.read_text())
edit("cva6_cascade_release", [
    ("import cva6_coverage_plan_v114 as p", "import cva6_coverage_plan_v114 as p\nfrom fusiondv_release_paths import runtime_profile"),
    ("value=json.loads((p.ROOT/'configs/cva6_sequence_cascade_v117.json').read_text())",
     "value=runtime_profile(json.loads((p.ROOT/'configs/cva6_sequence_cascade_v117.json').read_text()))"),
])
edit("cva6_generators_v116", [("import cva6_cascade_backend_v117 as cascade", "import cva6_cascade_release as cascade")])
edit("cva6_state_proxy_v120", [
    ("ROOT=p.ROOT", "from fusiondv_release_paths import TOOLS, runtime_path\nROOT=p.ROOT"),
    ("TOOL=Path('/home/kiman/riscv-tools/oss-cad-suite/bin')", "TOOL=TOOLS/'oss-cad-suite/bin'"),
    ("q=Path(name)\n  if not q.is_file() or p.sha(q)!=digest: raise ValueError('STATE input pin mismatch: '+name)",
     """q=runtime_path(name)
  actual=p.sha(q) if q.is_file() else 'MISSING'
  if actual!=digest:
   raise ValueError(f'STATE input pin mismatch: {q}; expected={digest}; actual={actual}')"""),
    ("def build_script(directory):",
     """def build_script(directory):
 for path in (directory, C):
  if not re.fullmatch(r'[A-Za-z0-9_./-]+',str(path)):
   raise ValueError('STATE requires an absolute Linux path with ASCII letters, digits, dot, underscore or hyphen')"""),
])
edit("cva6_dut_adapter_v116", [
    ("def main():", "from fusiondv_release_paths import ROOT, CVA6, TOOLS\n\ndef main():"),
    ("Path('/home/kiman/fusiondv-cva6-integration-v110')", "ROOT"),
    ("Path('/home/kiman/riscv-tools/cva6-pulp-v1.0.0')", "CVA6"),
    ("Path('/home/kiman/riscv-tools')", "TOOLS"),
    ("'WINDOWS_OLLAMA_QWEN'", "orchestrator.compact.LIVE_PLANNER"),
])
edit("cva6_orchestrator_v116", [
    ("class PlannerRejected", "from fusiondv_release_paths import TOOLS\n\nclass PlannerRejected"),
    ("'--drv-root','/home/kiman/riscv-tools/DRVFuzz-cva6-rv64imafdc',", "'--drv-root',str(TOOLS/'DRVFuzz-cva6-rv64imafdc'),"),
    ("prior=feedback_tool.verified_feedback(root/'round1h/dut-v115-20261024T092059Z-cf5cb6a95257',cva6,report)",
     """previous = root/'round1h/dut-v115-20261024T092059Z-cf5cb6a95257'
    prior = (feedback_tool.verified_feedback(previous,cva6,report) if previous.exists()
             else {'execution': 'NO_PRIOR_RUN_IN_RELEASE'})"""),
    ("""            previous = p.ROOT/'experiments/cva6_closure/round1h/dut-v115-20261024T092059Z-cf5cb6a95257'
            prior = feedback_tool.verified_feedback(previous,cva6,report)
""", ""),
    ("""            for completed in sorted(parent.glob('*/result.json'),key=lambda x:x.stat().st_mtime):
                recorded = load(completed)
                if 'ISOLATED_COMPARE_VERIFIED' in recorded.get('stages',[]):
                    entry = load(completed.parent/'feedback.json')
                    # Reverify the native coverage and all evidence, never trust a saved summary alone.
                    evidence = [Path(x).parent for x in entry.get('provenance',{}) if x.endswith('/coverage_isolated.dat')]
                    if len(evidence) != 1: raise ValueError('completed round lacks isolated provenance')
                    prior = feedback_tool.verified_feedback(evidence[0],cva6,report)
""", ""),
    ("            evidence_claims(raw, plan)\n            plan['decision'] = p.validate_choice(raw, plan['candidates'])",
     "            plan['decision'] = p.validate_choice(raw, plan['candidates'])\n            evidence_claims(raw, plan)"),
    ("'WINDOWS_OLLAMA_QWEN'", "compact.LIVE_PLANNER"),
    ("Execution requires live validated Qwen plan", "Execution requires a live validated plan"),
    ("state.PROFILE,state.HARNESS):", "state.PROFILE,state.HARNESS,p.ROOT/'tools/cva6_cascade_release.py',p.ROOT/'tools/fusiondv_release_paths.py'):"),
    ("context_data = compact.retrieval(report, plan, feedback, [])",
     """write(out/(stem+'_availability.json'),plan['generator_capabilities'])
    try:
        context_data = compact.retrieval(report, plan, feedback, [])
    except ValueError as exc:
        raise PlannerRejected(str(exc)) from exc"""),
    ("A concrete sentence requesting generation of one NEW ELF/testcase for requested_round. Never return a previous round name or a diagnostic/inspection step.",
     "Use the exact first_check literal from the schema. The scheduler binds the round."),
    ("context_data['rejected'].append(dict(response=raw,error=str(exc)))\n            write(out/(stem+'_rejection_'+str(attempt)+'.json'),context_data['rejected'][-1])",
     """context_data['rejected'] = [{'error': str(exc)[:240]}]
            write(out/(stem+'_rejection_'+str(attempt)+'.json'),dict(response=raw,error=str(exc)))"""),
    ("parent.mkdir(exist_ok=True)", "parent.mkdir(parents=True,exist_ok=True)"),
    ("default=160)", "default=300)"),
    ("    a = ap.parse_args()", "    ap.add_argument('--skip-advisory', action='store_true')\n    a = ap.parse_args()"),
    ("            try:\n                next_plan = choose", "            if a.skip_advisory:\n                result.update(status=result['round_status'],next_plan_status='SKIPPED_BY_CLI')\n                write(out/'result.json',result)\n                print(json.dumps(result,ensure_ascii=False))\n                return 0\n            try:\n                next_plan = choose"),
])
edit("cva6_campaign_v117", [
    ("default=160)", "default=300)"),
    ("out.mkdir()", "out.mkdir(parents=True)"),
    ("selected=fb.get('selected')", "selected=fb.get('selected') or (json.loads(Path(record['plan']).read_text())['decision']['action_id'] if record.get('plan') else None)"),
])
edit("test_cva6_orchestrator_regression", [
    ("late_feedback_error and verifications[0]==3", "late_feedback_error and verifications[0]==2"),
])
edit("test_cva6_compact_v116", [
    ("context['missing_bins']", "context['candidates'][0]['example_bin_ids']"),
    ("planner='WINDOWS_OLLAMA_QWEN'", "planner=c.LIVE_PLANNER"),
    ("with patch.object(c.subprocess,'run',side_effect=fake),",
     "with patch.object(c,'PROVIDER','windows-ollama'),patch.object(c.subprocess,'run',side_effect=fake),"),
    ("{'bulk':'x'*11000}", "{'candidates': [], 'bulk':'x'*11000}"),
])
edit("cva6_qwen_compact_v116", [
    ("MODEL = 'qwen3:4b-instruct'", """import os
from urllib.request import Request, urlopen

PROVIDER = os.environ.get('FUSIONDV_PROVIDER', 'ollama')
MODEL = os.environ.get('FUSIONDV_MODEL', 'qwen3:4b-instruct' if PROVIDER != 'claude' else '')
LIVE_PLANNER = {'ollama': 'LOCAL_OLLAMA', 'windows-ollama': 'WINDOWS_OLLAMA_QWEN',
                'claude': 'ANTHROPIC_CLAUDE'}.get(PROVIDER, 'INVALID_PROVIDER')

def response_schema(context):
    return {'type': 'object', 'additionalProperties': False,
            'properties': {'action_id': {'type': 'string', 'enum': [c['id'] for c in context['candidates']]},
                           'reason': {'type': 'string'},
                           'first_check': {'type': 'string', 'enum': ['Generate one new ELF testcase.']}},
            'required': ['action_id', 'reason', 'first_check']}

def api_choose(payload, out, stem, timeout, metrics):
    if PROVIDER == 'claude':
        key = os.environ.get('ANTHROPIC_API_KEY')
        if not key:
            raise ValueError('ANTHROPIC_API_KEY is required')
        endpoint = 'https://api.anthropic.com/v1/messages'
        headers = {'x-api-key': key, 'anthropic-version': '2026-10-21'}
        payload = dict(model=payload['model'], max_tokens=payload['options']['num_predict'],
                       system=payload['messages'][0]['content'], messages=payload['messages'][1:],
                       output_config={'format': {'type': 'json_schema', 'schema': payload['format']}})
    else:
        endpoint = 'http://127.0.0.1:11434/api/chat'
        headers = {}
    encoded = json.dumps(payload, ensure_ascii=False).encode()
    (out/(stem+'_request.json')).write_bytes(encoded)
    metrics['request_bytes'] = len(encoded)
    request = Request(endpoint, data=encoded, headers={'Content-Type': 'application/json', **headers})
    with urlopen(request, timeout=timeout) as response:
        data = response.read(1048577)
    if len(data) > 1048576:
        raise ValueError('Model response exceeded size limit')
    (out/(stem+'_provider.json')).write_bytes(data)
    full = json.loads(data)
    if PROVIDER == 'claude':
        metrics.update(model_returned=full.get('model'), usage=full.get('usage'), stop=full.get('stop_reason'))
        if full.get('stop_reason') != 'end_turn':
            raise ValueError('Claude response did not finish')
        blocks = [x['text'] for x in full['content'] if x['type'] == 'text']
        if len(blocks) != 1:
            raise ValueError('Expected one Claude text block')
        return json.loads(blocks[0])
    metrics.update({k: full.get(k) for k in ('model', 'done_reason', 'total_duration', 'eval_count')})
    if full.get('model') != payload['model'] or full.get('done') is not True or full.get('done_reason') != 'stop':
        raise ValueError('Wrong model or incomplete Ollama response')
    return json.loads(full['message']['content'])
"""),
    ("'profile','strategy','example_bin_ids'", "'profile','strategy','missing_bin_count','example_bin_ids'"),
    ("    state=feedback.get('state_evidence')",
     """    examples = {c['id']: c['example_bin_ids'][:4] for c in allowed}
    selected_bins = {b for values in examples.values() for b in values}
    if 'bins' in pending:
        pending['bins'] = [b for b in pending['bins'] if b.get('id') in selected_bins]
    state=feedback.get('state_evidence')"""),
    ("candidates=[{k:c[k] for k in fields if k in c} for c in allowed],\n        missing_bins=[b for c in allowed for b in c['example_bin_ids']],",
     "candidates=[dict({k:c[k] for k in fields if k in c}, example_bin_ids=examples[c['id']]) for c in allowed],"),
    ("    payload = dict(model=model, stream=False, format='json', keep_alive='5m',",
     """    if not model or LIVE_PLANNER == 'INVALID_PROVIDER':
        raise ValueError('Set a valid FUSIONDV_PROVIDER and FUSIONDV_MODEL')
    payload = dict(model=model, stream=False, format=response_schema(context), keep_alive='5m', think=False,"""),
    ("Be brief. No invented measured results.", "Keep reason to one short sentence. Use the exact first_check from the schema. No invented measured results."),
    ("    metrics=dict(model=model,", "    metrics=dict(provider=PROVIDER,model=model,"),
    ("    try:\n        win_temp=", """    try:
        if PROVIDER != 'windows-ollama':
            raw = api_choose(payload, out, stem, timeout, metrics)
            metrics['status'] = 'RESPONSE_RECEIVED_UNVALIDATED'
            return raw
        win_temp="""),
])

