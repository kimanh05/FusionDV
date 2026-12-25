#!/usr/bin/env python3
"""Isolated measured coverage experiments. No official merge or legacy memory."""
import argparse,csv,fcntl,hashlib,importlib.util,json,os,subprocess,sys,time
from pathlib import Path
import cva6_coverage_plan_v114 as p
import cva6_generators_v116 as g
import cva6_cascade_backend_v117 as cascade
import cva6_orchestrator_v116 as orch
import cva6_feedback_plan_v115 as feedback
import cva6_qwen_benchmark_v126 as qwen
OFFICIAL='7ac44081d707dfe8f76c2efb15c2640f9cd68124120fdc5a2e1ebb34507eccba'
ARMS={'E1':g.DATA,'E2':g.SEQUENCE}

def _v126_missing_groups(baseline, union):
    groups = {}

    for bin_id, hit in baseline.items():
        if hit or bin_id in union:
            continue

        group = str(bin_id).split(".", 1)[0]
        groups.setdefault(group, []).append(bin_id)

    return groups


def _v126_sample_missing(baseline, union, limit=30):
    groups = _v126_missing_groups(baseline, union)

    names = sorted(
        groups,
        key=lambda name: (-len(groups[name]), name)
    )

    result = []
    offset = 0

    while len(result) < limit:
        found = False

        for name in names:
            if offset < len(groups[name]):
                result.append(groups[name][offset])
                found = True

                if len(result) >= limit:
                    return result

        if not found:
            break

        offset += 1

    return result


def _v126_group_summary(baseline, union):
    groups = _v126_missing_groups(baseline, union)

    names = sorted(
        groups,
        key=lambda name: (-len(groups[name]), name)
    )

    return {
        name: len(groups[name])
        for name in names[:16]
    }


def save(path,x):
    tmp=path.with_suffix('.tmp');tmp.write_text(json.dumps(x,ensure_ascii=False,indent=2));tmp.replace(path)
def pins():
    files=[f for d in ('tools','src','configs') for f in (p.ROOT/d).rglob('*') if f.is_file() and '__pycache__' not in str(f) and f.suffix in ('.py','.json','.sv','.in')]
    c=p.DEFAULT_CVA6
    files += [c/'work-ver-cov/Variane_testharness',c/'tests/round1e/cva6_verilator_bridge.py']
    files += list((c/'src/cov').rglob('*.sv'))
    for action in (g.DATA,g.SEQUENCE):
        reg,v=g.preflight(action);files.append(reg)
        files += [Path(x) for x in v.get('pins',{})]
        files += [Path(v[x]) for x in ('binary','config','spike') if x in v]
    return {str(f):p.sha(f) for f in sorted(set(files))}
def validate_plan(plan,round_name):
    if plan.get('schema')!='fusiondv.benchmark.v121' or plan.get('round')!=round_name: raise ValueError('benchmark binding mismatch')
    if plan['decision']['action_id'] not in (g.DATA,g.SEQUENCE): raise ValueError('unsupported benchmark action')
    if plan['planner'] not in ('DETERMINISTIC_BENCHMARK','LIVE_QWEN_BENCHMARK'): raise ValueError('invalid benchmark planner')
    for f,h in plan['provenance'].items():
        if p.sha(f)!=h: raise ValueError('source/input drift: '+f)
    if p.sha(p.DEFAULT_CVA6/'logs/round1g/coverage_round1g_merged.dat')!=OFFICIAL: raise ValueError('baseline drift')
def generate(action,out,plan,round_name,seed,timeout):
    cmd,cwd,env=g.command(action,out,seed if action==g.SEQUENCE else None)
    import signal
    with (out/'generate.log').open('x') as log:
        proc=subprocess.Popen(cmd,cwd=cwd,env=env,stdout=log,stderr=subprocess.STDOUT,start_new_session=True)
        try:rc=proc.wait(timeout=timeout);state='EXITED'
        except BaseException:
            os.killpg(proc.pid,signal.SIGKILL);proc.wait();raise
    if rc or state!='EXITED': raise RuntimeError('generation failed: '+state+' '+str(rc))
    if action==g.SEQUENCE:cascade.finish(out,seed)
    files=[out/'generated'/n for n in ('program.S','program.elf','testcase.json')]
    validation=g.elf_check(files[1],action)
    save(out/'elf_validation.json',validation)
    reg,_=g.preflight(action)
    info=dict(status='GENERATOR_COMPLETED',action=action,round=round_name,command=cmd,cwd=str(cwd),plan_path=str(plan),plan_sha256=p.sha(plan),registry=str(reg),profile_sha256=p.sha(reg),artifacts={str(f):p.sha(f) for f in files},elf_validation_sha256=p.sha(out/'elf_validation.json'),seed=seed if action==g.SEQUENCE else None,data_seed_policy='UNSUPPORTED_INTERNAL_ENTROPY_ARCHIVE_ELF',coverage_merge='NOT_RUN')
    save(out/'result.json',info);return info
def summarize(root,manifest,rows):
    save(root/'results.json',dict(manifest=manifest,rows=rows,coverage_merge='NOT_RUN',status='PRELIMINARY',architectural_equivalence='NOT_CHECKED'))
    fields=['arm','trial','attempt','action','generated','valid','dut_completed','new_hit_test','unique_new','cumulative_hit','elapsed_seconds','round_seconds','llm_seconds','generation_seconds','dut_seconds','error']
    with (root/'results.csv').open('w',newline='') as f:
        w=csv.DictWriter(f,fieldnames=fields,extrasaction='ignore');w.writeheader();w.writerows(rows)
    groups={}
    for r in rows:groups.setdefault((r['arm'],r['trial']),[]).append(r)
    body=['# Benchmark CVA6 v121 — số đo sơ bộ','', 'Baseline chính thức 506/2275; không merge. Mỗi nhánh bắt đầu từ baseline, không đọc ledger/memory phát triển. DATA không có seed CLI: chỉ tái lập DUT bằng corpus ELF đã lưu; không coi trial là seeded generation. Không kết luận ưu thế Qwen từ một trial. Chi phí tiền/điện không đo; thời gian và token Ollama được lưu.','', '|Arm|Trial|Attempts|Generated|Valid|DUT completed|New-HIT tests|Candidate hit|New unique|Seconds|','|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|']
    unions={}
    for (arm,trial),rs in groups.items():
        u=set(b for r in rs for b in r.get('new_bins',[]));unions[arm+':'+str(trial)]=u
        body.append('|'+ '|'.join(map(str,[arm,trial,len(rs),sum(r['generated'] for r in rs),sum(r['valid'] for r in rs),sum(r['dut_completed'] for r in rs),sum(r['new_hit_test'] for r in rs),506+len(u),len(u),round(rs[-1]['elapsed_seconds'],2)]))+'|')
    body += ['', 'E0: DISABLED — có log PyFlow Round1G nhưng chưa chứng minh toàn bộ merged baseline là riscv-dv-only, chưa có adapter E0 được kiểm chứng.', 'E5: DEFERRED — target JALR đã được quan sát trong lịch sử phát triển, chưa chắc trong baseline hoặc từng arm mới. Runner này chưa có arm formal biệt lập được kiểm chứng; không gọi BMC hoặc công bố E5. Không nhập HIT từ lịch sử phát triển.', '', 'Các bin tăng là HIT_CANDIDATE; DUT completion và Spike completion không chứng minh tương đương kiến trúc. Đếm attempt gồm cả lỗi; lỗi không cộng coverage. Wall time gồm kiểm tra mỗi test, Qwen, generator/compile, simulation và đọc coverage; preflight toàn campaign và thời gian vẽ báo cáo chưa tính vào từng arm.']
    save(root/'overlap.json',{a:{b:len(x&y) for b,y in unions.items()} for a,x in unions.items()})
    (root/'REPORT_VI.md').write_text('\n'.join(body))
    # Dependency-free SVG step plots, exact observations, no interpolated gains.
    colors=['#2563eb','#16a34a','#f97316','#9333ea']
    for key,label in [('elapsed_seconds','Wall time (seconds)'),('attempt','Attempted tests')]:
        xmax=max([r[key] for r in rows]+[1]);svg=['<svg xmlns="http://www.w3.org/2000/svg" width="960" height="520"><rect width="100%" height="100%" fill="white"/><text x="60" y="25">CVA6 candidate coverage / 2275 — preliminary</text><path d="M60 50V440H900" fill="none" stroke="black"/>']
        for j,((arm,trial),rs) in enumerate(groups.items()):
            pts=[(60,440-(506/2275)*370)]
            for r in rs:
                x=60+r[key]/xmax*840;y=440-r['cumulative_hit']/2275*370;pts.extend([(x,pts[-1][1]),(x,y)])
            color=colors[j%4];svg.append('<polyline fill="none" stroke="'+color+'" points="'+' '.join(f'{x:.2f},{y:.2f}' for x,y in pts)+'"/>');svg.append(f'<text x="{60+j*210}" y="485" fill="{color}">{arm} trial {trial}</text>')
        svg.append(f'<text x="360" y="510">{label}; max={xmax:.1f}; Y: 0–100%</text></svg>');(root/f'coverage_vs_{key}.svg').write_text(''.join(svg))
def main():
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--out',type=Path,required=True);ap.add_argument('--arms',nargs='+',choices=['E1','E2','E3','E4'],default=['E1','E2','E3','E4']);ap.add_argument('--tests',type=int,default=100);ap.add_argument('--seconds',type=int,default=3600);ap.add_argument('--trials',type=int,default=3);ap.add_argument('--seed',type=int,default=12572);ap.add_argument('--timeout',type=int,default=120);ap.add_argument('--resume',action='store_true');a=ap.parse_args()
    if not(1<=a.tests<=10000 and 1<=a.seconds<=86400 and 1<=a.trials<=20 and 1<=a.timeout<=180):ap.error('invalid bounds')
    root=a.out.resolve();root.mkdir(parents=True,exist_ok=True)
    with (root/'.lock').open('a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        # Global campaign lock avoids other cooperating campaigns during instrumentation.
        global_lock=(p.ROOT/'experiments/cva6_closure/.benchmark_v121.lock').open('a');fcntl.flock(global_lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        report=p.old.load_report(p.DEFAULT_CVA6/'logs/round1g/bridge/round1g_coverage.json');native=orch.baseline_check(p.DEFAULT_CVA6,report)
        bridge=orch.bridge_at(p.DEFAULT_CVA6);baseline=bridge.read_covergroups(native)
        source=pins();config={k:v for k,v in vars(a).items() if k not in ('out','resume')}
        if (root/'manifest.json').exists():
            if not a.resume:raise ValueError('existing experiment requires --resume')
            manifest=json.loads((root/'manifest.json').read_text())
            if manifest['config']!=config or manifest['source_pins']!=source:raise ValueError('resume config/source drift')
        else:
            manifest=dict(schema='fusiondv.benchmark.v121',config=config,source_pins=source,baseline_sha256=OFFICIAL,universe=sorted(baseline),E0='DISABLED_PROVENANCE_INCOMPLETE',E5='DEFERRED_ISOLATED_FORMAL_ARM_NOT_VALIDATED');save(root/'manifest.json',manifest)
        rows=json.loads((root/'results.json').read_text())['rows'] if (root/'results.json').exists() else []
        # Saved summaries are never sufficient evidence on resume.
        for row in rows:
            if row.get('dut_completed'):
                fb=feedback.verified_feedback(Path(row['dut_result']).parent,p.DEFAULT_CVA6,report)
                if fb['candidate_new_bins']!=row['new_bins']:raise ValueError('checkpoint/native mismatch')
        for trial in range(a.trials):
            for arm in a.arms:
                previous=[r for r in rows if r['arm']==arm and r['trial']==trial];union=set(b for r in previous for b in r.get('new_bins',[]));elapsed=previous[-1]['elapsed_seconds'] if previous else 0
                start=time.monotonic()-elapsed
                for i in range(len(previous),a.tests):
                    if time.monotonic()-start>=a.seconds:break
                    out=root/f'{arm}_trial{trial}'/f'test{i:05d}'
                    if out.exists():
                        # An interrupted reservation counts as failed work, never reused or granted hits.
                        row=dict(arm=arm,trial=trial,attempt=i+1,action=None,generated=0,valid=0,dut_completed=0,new_hit_test=0,new_bins=[],unique_new=0,llm_seconds=0,generation_seconds=0,dut_seconds=0,error='INTERRUPTED_RESERVATION_NOT_REPLAYED',cumulative_hit=506+len(union),round_seconds=0,elapsed_seconds=time.monotonic()-start)
                        save(out/'interrupted_checkpoint.json',row);rows.append(row);previous.append(row);summarize(root,manifest,rows);continue
                    out.mkdir(parents=True);gen=out/'generator';gen.mkdir();t=time.monotonic();row=dict(arm=arm,trial=trial,attempt=i+1,action=None,generated=0,valid=0,dut_completed=0,new_hit_test=0,new_bins=[],unique_new=0,llm_seconds=0,generation_seconds=0,dut_seconds=0,error=None)
                    round_name=f'round1bench_{arm.lower()}_{trial}_{i}_{p.sha(root/"manifest.json")[:8]}'
                    try:
                        action=ARMS.get(arm) or ([g.DATA,g.SEQUENCE][i%2] if arm=='E3' else None)
                        if arm=='E4':
                            qstart=time.monotonic();context=dict(candidates=[dict(id=x,profile=g.PROFILES[x],capability='BOUNDED_GENERATION; EXACT_BIN_TARGETING_UNPROVEN',example_bin_ids=[]) for x in (g.DATA,g.SEQUENCE)],official_hit=506,total=2275,arm_unique_new=len(union),missing_group_counts=_v126_group_summary(baseline,union),missing_bin_ids=_v126_sample_missing(baseline,union,30),recent_outcomes=[{k:r.get(k) for k in ('action','unique_new','round_seconds')} for r in previous if r.get('error') is None and r.get('action') in (g.DATA,g.SEQUENCE)][-8:],rules='Choose DATA or SEQUENCE using this arm only. Return action_id,reason. Generate one new testcase. No exact targeting promise.')
                            raw=qwen.live_choose(context,out,'qwen',180,num_predict=300);action=raw.get('action_id');row['llm_seconds']=time.monotonic()-qstart
                            if action not in (g.DATA,g.SEQUENCE):
                                raise ValueError('AGENT_INVALID_ACTION; no fallback')
                            if not isinstance(raw.get('reason'),str) or not raw['reason'].strip():
                                raise ValueError('AGENT_INVALID_REASON; no fallback')
                        row['action']=action
                        plan=dict(schema='fusiondv.benchmark.v121',round=round_name,decision=dict(action_id=action),planner='LIVE_QWEN_BENCHMARK' if arm=='E4' else 'DETERMINISTIC_BENCHMARK',provenance={**source,str(native):OFFICIAL},arm=arm,trial=trial,attempt=i+1)
                        plan['resume_binding']=dict(round=round_name)
                        save(out/'plan.json',plan);validate_plan(plan,round_name)
                        gt=time.monotonic();generate(action,gen,out/'plan.json',round_name,1+(a.seed+trial*100000+i)%2147483646,a.timeout);row['generation_seconds']=time.monotonic()-gt;row['generated']=1;g.validate_manifest(gen,plan);row['valid']=1
                        dt=time.monotonic();cmd=[sys.executable,str(p.ROOT/'tools/cva6_benchmark_worker_v121.py'),'--runner',str(gen),'--round',round_name,'--execute','--timeout',str(a.timeout)]
                        rc,state=orch.runner.run_bounded(cmd,p.ROOT,out/'worker.log',a.timeout+45);row['dut_seconds']=time.monotonic()-dt
                        summary=json.loads((out/'worker.log').read_text().splitlines()[-1]);dut=Path(summary['result']).parent;row['dut_result']=str(dut/'result.json')
                        if rc or state!='EXITED':raise ValueError('DUT failed: '+str(summary))
                        fb=feedback.verified_feedback(dut,p.DEFAULT_CVA6,report);validate_plan(plan,round_name);save(out/'feedback.json',fb);row['dut_completed']=1;new=set(fb['candidate_new_bins'])
                        row.update(new_bins=sorted(new),unique_new=len(new-union),new_hit_test=int(bool(new-union)),native_sha256=p.sha(dut/'coverage_isolated.dat'),deviation_review=fb['deviation_review']);union.update(new)
                    except Exception as exc:
                        row['error']=str(exc)
                        if (out/'qwen_metrics.json').exists():row['llm_seconds']=json.loads((out/'qwen_metrics.json').read_text()).get('wall_seconds',0)
                    row.update(cumulative_hit=506+len(union),round_seconds=time.monotonic()-t,elapsed_seconds=time.monotonic()-start)
                    save(out/'measurement.json',row);rows.append(row);previous.append(row);summarize(root,manifest,rows)
                    print(json.dumps({k:row[k] for k in ('arm','trial','attempt','cumulative_hit','unique_new','round_seconds','error')}),flush=True)
        return 0
if __name__=='__main__':raise SystemExit(main())
