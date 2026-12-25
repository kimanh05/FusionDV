from pathlib import Path
import hashlib
import json
import py_compile
import subprocess
from datetime import datetime

root = Path.home() / 'fusiondv-cva6-integration-v110'
source = root / 'tools/cva6_coverage_plan_v113.py'
report = Path.home() / 'riscv-tools/cva6-pulp-v1.0.0/logs/round1g/bridge/round1g_coverage.json'
feedback = root / 'experiments/cva6_closure/round1g/coverage_feedback.json'
experience = root / 'experiments/cva6_closure/experience_context_v1.json'
inputs = [report, feedback, experience]
def hashes():
    return {str(p): hashlib.sha256(p.read_bytes()).hexdigest() for p in inputs}
initial = hashes()
print('INPUT_SHA256_BEFORE:', json.dumps(initial), flush=True)
py_compile.compile(str(source), doraise=True)
print('PY_COMPILE=PASS', flush=True)
ps = subprocess.run(['powershell.exe', '-NoProfile', '-NonInteractive', '-Command', 'Write-Output PS_OK'], text=True, capture_output=True, timeout=20)
print('POWERSHELL:', ps.returncode, repr(ps.stdout), repr(ps.stderr), flush=True)
out = root / ('experiments/cva6_closure/qwen_plan_round1h_bridge_test_' + datetime.now().strftime('%Y%m%d_%H%M%S') + '.json')
try:
    result = subprocess.run(['python3', str(source), '--report', str(report), '--feedback', str(feedback), '--experience', str(experience), '--out', str(out), '--llm', '--model', 'qwen3:4b-instruct', '--llm-timeout', '120'], cwd=root, text=True, capture_output=True, timeout=180)
    print('PLAN_RETURN_CODE:', result.returncode, flush=True)
    print(result.stdout, flush=True)
    print(result.stderr, flush=True)
    if out.exists():
        data = json.loads(out.read_text())
        print('OUTPUT_VERIFIED:', json.dumps({k:data.get(k) for k in ['coverage','decision','execution','closure_claim']}, ensure_ascii=False), flush=True)
finally:
    final = hashes()
    print('INPUTS_UNCHANGED:', initial == final, flush=True)
    assert initial == final
