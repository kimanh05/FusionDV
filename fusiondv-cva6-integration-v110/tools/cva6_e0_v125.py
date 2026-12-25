#!/usr/bin/env python3
"""Isolated riscv-dv/PyFlow experiment; preserve all shared DUT artifacts."""
import argparse, collections, csv, fcntl, hashlib, importlib.util, json, os, re, shlex, shutil, signal, statistics, subprocess, sys, time
from pathlib import Path
R=Path('/home/kiman/fusiondv-cva6-integration-v110')
C=Path('/home/kiman/riscv-tools/cva6-pulp-v1.0.0')
D=Path('/home/kiman/riscv-tools/riscv-dv')
BASE=C/'logs/round1g/coverage_round1g_merged.dat'
EXPECTED='7ac44081d707dfe8f76c2efb15c2640f9cd68124120fdc5a2e1ebb34507eccba'
BINARY=C/'work-ver-cov/Variane_testharness'
PY='/home/kiman/riscv-tools/dvvenv/bin/python3'
def sha(p): return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def save(p,x):
    p=Path(p); t=p.with_suffix('.tmp');t.write_text(json.dumps(x,indent=2,ensure_ascii=False));t.replace(p)
def run(cmd,cwd,log,timeout=180,env=None):
    with Path(log).open('x') as f:
        proc=subprocess.Popen(cmd,cwd=cwd,env=env,stdout=f,stderr=subprocess.STDOUT,start_new_session=True)
        try: rc=proc.wait(timeout=timeout)
        except BaseException:
            os.killpg(proc.pid,signal.SIGKILL);proc.wait();raise
    if rc: raise RuntimeError(f'command exit {rc}: {log}')
def bridge():
    spec=importlib.util.spec_from_file_location('e0_bridge',C/'tests/round1e/cva6_verilator_bridge.py');m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m
def instructions(elf,trace_files,out):
    text=subprocess.check_output(['riscv64-unknown-elf-objdump','-d','-z',str(elf)],text=True)
    Path(out).write_text(text)
    matches=re.findall(r'^\s*([0-9a-f]+):\s+([0-9a-f]{4,16})\s+([^\n]+)',text,re.M)
    static=sum(not m[2].lstrip().startswith('.') for m in matches)
    undecoded=sum(m[2].lstrip().startswith('.') for m in matches)
    perhart={};pcs=set();dynamic=0;compressed=0;trap_lines=0
    for trace in trace_files:
        count=0
        for line in trace.read_text(errors='replace').splitlines():
            m=re.match(r'^core\s+(\d+):\s+0x([0-9a-f]+)\s+\(0x([0-9a-f]+)\)',line)
            if m:
                count+=1;dynamic+=1;pcs.add((m[1],m[2]));compressed+=int(int(m[3],16)&3!=3)
            elif 'exception' in line.lower() or 'trap' in line.lower():trap_lines+=1
        perhart[trace.name]=count
    return dict(static_instructions=static,undecoded_executable_entries=undecoded,static_encoded_entries=len(matches),static_rvc=sum(len(m[1])==4 and not m[2].lstrip().startswith('.') for m in matches),dynamic_retired=dynamic if trace_files else None,dynamic_rvc=compressed if trace_files else None,dynamic_unique_hart_pc=len(pcs) if trace_files else None,per_hart=perhart,trap_text_lines=trap_lines,elf_sha256=sha(elf),trace_sha256={str(p):sha(p) for p in trace_files})
def count_e1():
    root=R/'experiments/benchmark_v121/main_20261026';out=R/'experiments/benchmark_v121/e1_instruction_audit_v124';out.mkdir(exist_ok=True)
    rows=[]
    for test in sorted((root/'E1_trial0').glob('test*')):
        elf=test/'generator/generated/program.elf'
        if not elf.exists():continue
        measurement=json.loads((test/'measurement.json').read_text());dut=Path(measurement['dut_result']).parent
        result=json.loads((dut/'result.json').read_text())
        assert result['inputs'][str(elf)]==sha(elf)
        x=instructions(elf,sorted(dut.glob('trace_rvfi_hart_*.dasm')),out/(test.name+'.objdump'))
        x.update(test=test.name,dut_completed=measurement['dut_completed'],elf=str(elf),dut_result=str(dut/'result.json'));rows.append(x)
    summary={}
    for key in ('static_instructions','static_encoded_entries','static_rvc','undecoded_executable_entries','dynamic_retired','dynamic_rvc'):
        values=[r[key] for r in rows if r[key] is not None];summary[key]=dict(available=len(values),sum=sum(values),min=min(values) if values else None,max=max(values) if values else None,avg=statistics.mean(values) if values else None,median=statistics.median(values) if values else None)
    save(out/'instructions.json',dict(rows=rows,summary=summary,method='objdump -d -z: executable sections only, decoded instructions; RVC counts as one. RVFI core lines counted once, companion register/memory lines excluded; includes boot, loops and trap handlers, all saved harts. No PC deduplication for retired count.'))
    with (out/'instructions.csv').open('w',newline='') as f:
        w=csv.DictWriter(f,fieldnames=['test','static_instructions','static_encoded_entries','undecoded_executable_entries','static_rvc','dynamic_retired','dynamic_rvc','dynamic_unique_hart_pc','dut_completed','elf','dut_result'],extrasaction='ignore');w.writeheader();w.writerows(rows)
    print(json.dumps(dict(E1_tests=len(rows),summary=summary)),flush=True)
def execute(elf,out,pins):
    assert elf.read_bytes()[:6]==b'\x7fELF\x02\x01'
    assert int.from_bytes(elf.read_bytes()[24:32],'little')==0x80000000
    syms=subprocess.check_output(['riscv64-unknown-elf-nm',str(elf)],text=True)
    addresses=re.findall(r'^([0-9a-fA-F]+)\s+\w\s+tohost$',syms,re.M)
    assert len(addresses)==1
    shared=[C/'logs/round1b/coverage_smoke.dat',C/'trace_hart_0.dasm',C/'trace_rvfi_hart_00.dasm']
    cmd=['script','-q','-e','-c',shlex.join(['timeout','-k','5s','120s',str(BINARY),'--max-cycles=30000',str(elf),'+tohost_addr=0x'+addresses[0]]),'/dev/null']
    save(out/'dut_command.json',dict(command=cmd,cwd=str(C),elf_sha256=sha(elf),tohost=addresses[0]))
    with (C/'.fusiondv-dut-worker.lock').open('a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX)
        assert subprocess.run(['pgrep','-f','^'+re.escape(str(BINARY))+'( |$)'],capture_output=True).returncode==1
        for p,h in pins.items():assert sha(p)==h, 'pin drift: '+p
        old={}
        for p in shared:
            assert not p.is_symlink()
            old[p]=p.exists()
            if p.exists():shutil.copy2(p,out/('preexisting_'+p.name));p.unlink()
        try:run(cmd,C,out/'dut.log',140)
        finally:
            for p in shared:
                if p.exists():shutil.copy2(p,out/('coverage_isolated.dat' if p.suffix=='.dat' else p.name));p.unlink()
                if old[p]:shutil.copy2(out/('preexisting_'+p.name),p)
        assert sha(BASE)==EXPECTED
    log=(out/'dut.log').read_text(errors='replace')
    assert re.search(r'\*\*\* SUCCESS \*\*\* \(tohost = 0\)',log), 'completion not proven'
    return instructions(elf,sorted(out.glob('trace_rvfi_hart_*.dasm')),out/'program.objdump')
def report(root,rows,base,bins):
    u=set();elapsed=0;totalinst=0;trajectory=[]
    for row in rows:
        elapsed+=row['wall_seconds']
        if row.get('dut_completed'):u.update(row['hit_bins']);totalinst+=row['instructions']['dynamic_retired'] or 0
        trajectory.append(dict(test=row['test'],seconds=elapsed,retired_instructions=totalinst,e0_only=len(u),common_baseline_union=len(u|base)))
    groups={}
    for k in bins:
        g=k.split('.')[0];v=groups.setdefault(g,dict(total=0,e0_observed=0,common_union=0,unobserved=[]));v['total']+=1;v['e0_observed']+=k in u;v['common_union']+=k in u|base
        if k not in u|base:v['unobserved'].append(k)
    summary=dict(attempts=len(rows),dut_completed=sum(r.get('dut_completed',0) for r in rows),e0_only_hit=len(u),common_baseline_union=len(u|base),new_over_common_baseline=len(u-base),total=2275,wall_seconds=elapsed,retired_instructions=totalinst,coverage_merge='NOT_RUN',architectural_equivalence='NOT_CHECKED',unreachable='NOT_PROVEN; unobserved bins need sampling and configuration review')
    save(root/'results.json',dict(summary=summary,rows=rows,trajectory=trajectory,covergroups=groups))
    with (root/'coverage_curve.csv').open('w',newline='') as f:
        w=csv.DictWriter(f,fieldnames=list(trajectory[0]) if trajectory else ['test']);w.writeheader();w.writerows(trajectory)
    body=['# E0 RISCV-DV/PyFlow — kết quả đo thực tế','',json.dumps(summary,ensure_ascii=False,indent=2),'','E0-only là union native của riêng E0. Common baseline union là E0 cộng baseline 506 bin không xác định thuần riscv-dv. Không trộn lịch sử E1/E2. DUT completion không chứng minh tương đương Spike. Unobserved không đồng nghĩa unreachable. Mục tiêu 70–80% chưa được bảo đảm.','','|Covergroup|Total|E0-only|Common union|','|---|---:|---:|---:|']
    body += [f'|{g}|{v["total"]}|{v["e0_observed"]}|{v["common_union"]}|' for g,v in sorted(groups.items())]
    (root/'REPORT_VI.md').write_text('\n'.join(body))
    return summary
def campaign(a):
    root=a.out.resolve();root.mkdir(parents=True,exist_ok=True)
    br=bridge();bins=br.read_covergroups(BASE)
    assert sha(BASE)==EXPECTED and br.fingerprint(bins)=='cva6_cov_8006298144a3ce6c' and len(bins)==2275
    base={k for k,v in bins.items() if v>0};assert len(base)==506
    profile=json.loads((R/os.environ['FUSION_E0_PROFILE']).read_text())
    pins={str(BINARY):sha(BINARY),str(BASE):EXPECTED,str(C/'tests/round1e/cva6_verilator_bridge.py'):sha(C/'tests/round1e/cva6_verilator_bridge.py'),str(Path(__file__).resolve()):sha(__file__)}
    pins.update(profile['pins'])
    for p,h in pins.items():assert sha(p)==h,'source pin mismatch: '+p
    manifest=dict(generator='chipsalliance/riscv-dv PyFlow',head=subprocess.check_output(['git','-C',str(D),'rev-parse','HEAD'],text=True).strip(),local_modifications=subprocess.check_output(['git','-C',str(D),'status','--porcelain','--untracked-files=no'],text=True),pins=pins,target='rv64imafdc',isa='rv64imafdc',abi='lp64d',boot='M',random_instruction_count=1000,harts=1,seed_start=int(os.environ['FUSION_E0_SEED_START']),budget=dict(tests=a.tests,seconds=a.seconds),comparison='E0-only and common 506 baseline union separately; no historical candidate data')
    if (root/'manifest.json').exists():
        prior=json.loads((root/'manifest.json').read_text());assert prior['pins']==pins
    else:save(root/'manifest.json',manifest)
    rows=json.loads((root/'results.json').read_text())['rows'] if (root/'results.json').exists() else []
    # Revalidate saved evidence rather than trusting checkpoint hit lists.
    for row in rows:
        if row.get('dut_completed'):
            native=Path(row['native']);assert sha(native)==row['native_sha256'];x=br.read_covergroups(native);assert sorted(k for k,v in x.items() if v>0)==row['hit_bins']
    started=time.monotonic();prior_seconds=sum(r['wall_seconds'] for r in rows)
    env=os.environ.copy();env.update(PATH=str(Path(PY).parent)+':'+env.get('PATH',''),RISCV_GCC='/usr/bin/riscv64-unknown-elf-gcc',RISCV_OBJCOPY='/usr/bin/riscv64-unknown-elf-objcopy')
    for i in range(len(rows),a.tests):
        if prior_seconds+time.monotonic()-started>=a.seconds:break
        out=root/f'test{i:05d}';t=time.monotonic();row=dict(test=i+1,seed=int(os.environ['FUSION_E0_SEED_START'])+i,dut_completed=0)
        if out.exists():
            row.update(error='INTERRUPTED_RESERVATION_PRESERVED',wall_seconds=0);rows.append(row);report(root,rows,base,bins);continue
        out.mkdir();cmd=[PY,str(D/'run.py'),'--target','rv64imafdc','--isa','rv64imafdc','--mabi','lp64d','--simulator','pyflow','--testlist',profile['testlist'],'--test','riscv_rand_instr_test','--iterations','1','--seed',str(row['seed']),'--steps','gen,gcc_compile','--output',str(out/'pyflow')]
        save(out/'generation_command.json',dict(command=cmd,cwd=str(D)))
        try:
            run(cmd,D,out/'generation.log',180,env)
            asm=out/'pyflow/asm_test/riscv_rand_instr_test_0.S';elf=out/'pyflow/asm_test/riscv_rand_instr_test_0.o'
            assert asm.is_file() and elf.is_file()
            row['instructions']=execute(elf,out,pins)
            native=out/'coverage_isolated.dat';x=br.read_covergroups(native)
            assert x.keys()==bins.keys() and br.fingerprint(x)=='cva6_cov_8006298144a3ce6c'
            row.update(dut_completed=1,hit_bins=sorted(k for k,v in x.items() if v>0),native=str(native),native_sha256=sha(native),asm_sha256=sha(asm))
        except Exception as exc:row['error']=repr(exc)
        row['wall_seconds']=time.monotonic()-t;save(out/'measurement.json',row);rows.append(row);summary=report(root,rows,base,bins);print(json.dumps(dict(last_test=row['test'],error=row.get('error'),**summary)),flush=True)
        # Smoke failures require investigation before sustained execution.
        if not row['dut_completed']:break
    save(root/'run_state.json',dict(status='BUDGET_OR_BATCH_FINISHED',pid=os.getpid(),summary=report(root,rows,base,bins)))
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--count-e1',action='store_true');ap.add_argument('--out',type=Path,default=R/'experiments/benchmark_v121/e0_riscvdv_v124');ap.add_argument('--tests',type=int,default=100);ap.add_argument('--seconds',type=int,default=7200);a=ap.parse_args()
    if a.count_e1:count_e1()
    else:campaign(a)
