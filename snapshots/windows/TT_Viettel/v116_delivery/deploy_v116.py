"""Run inside WSL; backs up existing targets and preserves v114/v115."""
from pathlib import Path
import hashlib
import json
import shutil
import time
import uuid

root = Path('/home/kiman/fusiondv-cva6-integration-v110')
src = Path(__file__).resolve().parent
backup = root/'experiments/cva6_closure/backups'/('v116-'+time.strftime('%Y%m%dT%H%M%SZ')+'-'+uuid.uuid4().hex[:8])
backup.mkdir(parents=True)
worker = (root/'tools/cva6_dut_worker_v115.py').read_text()
worker = worker.replace("        plan = fusion / 'experiments/cva6_closure/round1h/v114_validation/qwen_plan_final.json'", "        provenance = json.loads((runner / 'result.json').read_text())\n        plan = Path(provenance['plan_path']).resolve()")
worker = worker.replace("        if sha(elf) != EXPECTED_ELF:\n            raise ValueError('ELF SHA mismatch')", """        import cva6_execution_runner_v114 as generator
        import cva6_orchestrator_v116 as orchestrator
        selected = json.loads(plan.read_text())
        orchestrator.feasible(selected)
        if selected.get('planner') != 'WINDOWS_OLLAMA_QWEN':
            raise ValueError('live planner required')
        profile = json.loads(generator.REGISTRY.read_text())
        generator.preflight(profile)
        if provenance.get('profile_sha256') != sha(generator.REGISTRY):
            raise ValueError('profile provenance mismatch')
        required = [runner/'generated'/n for n in ('program.S','program.elf','testcase.json')]
        if set(provenance.get('artifacts', {})) != {str(x) for x in required}:
            raise ValueError('incomplete generation manifest')
        for artifact in required:
            if artifact.is_symlink() or sha(artifact) != provenance['artifacts'][str(artifact)]:
                raise ValueError('generator artifact hash mismatch')""")
worker = worker.replace("'dut-v115-'", "'dut-v116-'")
worker = worker.replace('fusiondv.dut_worker.v1.15', 'fusiondv.dut_worker.adapter.v1.16')
manifest = {}
files = {name:(src/name).read_text(encoding='utf-8') for name in ('cva6_orchestrator_v116.py','test_cva6_orchestrator_v116.py','README_cva6_orchestrator_v116.md')}
files['cva6_dut_adapter_v116.py'] = worker
for name, content in files.items():
    target = root/'tools'/name
    if target.exists():
        shutil.copy2(target,backup/name)
        manifest[str(target)] = hashlib.sha256(target.read_bytes()).hexdigest()
    target.write_text(content,encoding='utf-8')
(backup/'manifest.json').write_text(json.dumps(manifest,indent=2))
print('DEPLOYED',len(files),'files; backup:',backup)
