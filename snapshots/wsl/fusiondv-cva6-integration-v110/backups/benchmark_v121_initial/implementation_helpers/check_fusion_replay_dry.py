from pathlib import Path
import sys,json,shutil
R=Path('/home/kiman/fusiondv-cva6-integration-v110');sys.path.insert(0,str(R/'tools'))
import cva6_benchmark_v121 as b
src=R/'experiments/benchmark_v121/main_20261026/E1_trial0/test00000/generator';out=R/'experiments/benchmark_v121/replay_contract_dryrun';out.mkdir(exist_ok=False);gen=out/'generator'
old=json.loads((src/'result.json').read_text());plan=json.loads(Path(old['plan_path']).read_text());b.validate_plan(plan,old['round']);b.g.validate_manifest(src,plan)
shutil.copytree(src,gen,ignore=shutil.ignore_patterns('.dut_consumed'));old['artifacts']={str(gen/'generated'/Path(f).name):h for f,h in old['artifacts'].items()};old['replay_of']=str(src);b.save(gen/'result.json',old);b.g.validate_manifest(gen,plan)
rc,state=b.orch.runner.run_bounded([sys.executable,str(R/'tools/cva6_benchmark_worker_v121.py'),'--runner',str(gen),'--round',old['round'],'--dry-run'],R,out/'worker.log',40)
print((out/'worker.log').read_text());assert rc==0 and state=='EXITED'
b.save(out/'validation.json',dict(status='DRY_RUN_VALIDATED',dut='NOT_RUN',coverage_gain='NOT_MEASURED',corpus_source=str(src)))
