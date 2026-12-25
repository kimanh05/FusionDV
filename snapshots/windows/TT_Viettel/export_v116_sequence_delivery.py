from pathlib import Path
import json,shutil,difflib,hashlib
R=Path('/home/kiman/fusiondv-cva6-integration-v110');T=R/'tools';B=sorted((R/'backups').glob('sequence-v116-*'))[-1]
D=Path('/mnt/c/Users/kiman/OneDrive/Tài liệu/ChatGPT/TT Viettel/v116_sequence_delivery');D.mkdir(exist_ok=False)
readme=T/'README_cva6_orchestrator_v116.md';readme.write_text(readme.read_text().replace('54 CVA6 tests passed','55 CVA6 tests passed'))
new=['tools/cva6_generators_v116.py','tools/cva6_pending_coverage_v116.py','tools/cva6_sequence_preflight_v116.py','tools/cva6_dry_run_backends_v116.py','tools/test_cva6_sequence_v116.py','configs/cva6_sequence_pyflow_v116.json']
modified=['tools/'+f.name for f in B.iterdir() if f.is_file()]
patch=[];manifest={}
for name in sorted(set(modified+new)):
    src=R/name;dest=D/name;dest.parent.mkdir(parents=True,exist_ok=True);shutil.copy2(src,dest)
    old=B/src.name
    before=old.read_text().splitlines(keepends=True) if old.exists() else []
    patch+=difflib.unified_diff(before,src.read_text().splitlines(keepends=True),fromfile='a/'+name if old.exists() else '/dev/null',tofile='b/'+name)
    manifest[name]=dict(wsl_path=str(src),sha256=hashlib.sha256(src.read_bytes()).hexdigest(),change='MODIFIED' if old.exists() else 'NEW')
(D/'changes.patch').write_text(''.join(patch))
backend=[json.loads(line) for line in Path('/tmp/v116-backends.log').read_text().splitlines() if line.startswith('{')]
assert len(backend)==2 and all(x['status']=='DRY_RUN_PASS' for x in backend)
latest=Path(backend[-1]['output'])
pending=json.loads((latest/'pending_coverage_after.json').read_text())
assert pending['distinct_candidate_count']==65
shutil.copy2(latest/'pending_coverage_after.json',D/'pending_coverage.json')
preflight=sorted((R/'experiments/cva6_closure/sequence_preflight_v116').glob('*/result.json'))[-1]
smoke=json.loads(preflight.read_text());assert smoke['status']=='GENERATOR_PREFLIGHT_PASS'
shutil.copy2(preflight,D/'generator_preflight.json')
for src,name in [('/tmp/v116-final-tests.log','tests_cva6.log'),('/tmp/v116-memory-final.log','tests_memory.log'),('/tmp/v116-backends.log','dry_runs.log')]:shutil.copy2(src,D/name)
summary=dict(installed=True,wsl_root=str(R),backup=str(B),changed_paths=manifest,tests=dict(cva6=55,memory=2,all_passed=True),dry_runs=backend,
    pyflow_generator_preflight=str(preflight),new_cva6_simulation='NOT_RUN',coverage_merge='NOT_RUN',official_cumulative='506/2275',architectural_equivalence='NOT_CHECKED',
    pending=dict(round1h=44,round1i=34,intersection=13,distinct_union=65),baseline_sha256='7ac44081d707dfe8f76c2efb15c2640f9cd68124120fdc5a2e1ebb34507eccba',
    remaining_gaps=['Live Qwen choice across both backends not called in this delivery','Integrated SEQUENCE DUT execution awaits explicit user opt-in','Variable seed generation command tested; only smoke seed 12571 generated','DEV_074_EBREAK_TVAL review remains open; architectural equivalence not checked'])
(D/'validation_summary.json').write_text(json.dumps(summary,indent=2))
shutil.copy2(readme,D/'README.md')
print(json.dumps(dict(delivery=str(D),backup=str(B),changed_files=len(manifest),tests=57,pending=65)))
