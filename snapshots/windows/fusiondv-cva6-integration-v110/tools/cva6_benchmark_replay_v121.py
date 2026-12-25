#!/usr/bin/env python3
"""Replay archived ELF on the same pinned DUT; never present as new generation."""
import argparse,json,shutil,sys,time
from pathlib import Path
import cva6_benchmark_v121 as b
def main():
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--generator',required=True,type=Path);ap.add_argument('--out',required=True,type=Path);a=ap.parse_args()
    src=a.generator.resolve();out=a.out.resolve();out.mkdir(parents=True,exist_ok=False)
    old=json.loads((src/'result.json').read_text());plan=json.loads(Path(old['plan_path']).read_text());b.validate_plan(plan,old['round']);b.g.validate_manifest(src,plan)
    gen=out/'generator';shutil.copytree(src,gen,ignore=shutil.ignore_patterns('.dut_consumed'))
    old['artifacts']={str(gen/'generated'/Path(f).name):h for f,h in old['artifacts'].items()};old['replay_of']=str(src);b.save(gen/'result.json',old);b.g.validate_manifest(gen,plan)
    t=time.monotonic();rc,state=b.orch.runner.run_bounded([sys.executable,str(b.p.ROOT/'tools/cva6_benchmark_worker_v121.py'),'--runner',str(gen),'--round',old['round'],'--execute'],b.p.ROOT,out/'worker.log',165)
    summary=json.loads((out/'worker.log').read_text().splitlines()[-1]);report=b.p.old.load_report(b.p.DEFAULT_CVA6/'logs/round1g/bridge/round1g_coverage.json')
    if rc or state!='EXITED':raise RuntimeError(str(summary))
    fb=b.feedback.verified_feedback(Path(summary['result']).parent,b.p.DEFAULT_CVA6,report)
    b.save(out/'replay.json',dict(replay_of=str(src),elf_sha256=b.p.sha(gen/'generated/program.elf'),feedback=fb,wall_seconds=time.monotonic()-t,interpretation='DUT corpus replay, not a new generation or LLM benchmark'))
    print(out/'replay.json')
if __name__=='__main__':main()
