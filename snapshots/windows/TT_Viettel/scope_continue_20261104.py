#!/usr/bin/env python3
"""Resumable scoped replay, isolated signature harness, and directed extension."""
import ast, collections, concurrent.futures, hashlib, importlib.util, json, os, re, shlex, subprocess, time
from pathlib import Path
R=Path.home()/'fusiondv-cva6-integration-v110'
C=Path.home()/'riscv-tools/cva6-pulp-v1.0.0'
O=R/'reports/scope_continue_20261104'
E=R/'experiments/e0_fresh_20261028/E0_arch_atomic_replay_v1'
B=C/'work-ver-cov-scoped-hpdcfg'
SPIKE=Path.home()/'riscv-tools/cva6-pulp-v2/tools/spike/bin/spike'
def sha(p): return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def save(p,x):
    p=Path(p); p.parent.mkdir(parents=True,exist_ok=True)
    t=p.with_suffix(p.suffix+'.tmp');t.write_text(json.dumps(x,indent=2,ensure_ascii=False)+'\n');t.replace(p)
def load(p): return json.loads(Path(p).read_text())
def module(p,name):
    s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
br=module(C/'tests/round1e/cva6_verilator_bridge.py','bridge')
ENV={**os.environ,'LD_LIBRARY_PATH':str(SPIKE.parent.parent/'lib')+':'+os.environ.get('LD_LIBRARY_PATH',''),'OMP_NUM_THREADS':'1'}
def call(cmd,d,log,env=None,timeout=180):
    cmd=list(map(str,cmd));start=time.monotonic()
    with (d/log).open('x') as f:
        try: rc=subprocess.run(cmd,cwd=d,env=env or ENV,stdout=f,stderr=subprocess.STDOUT,timeout=timeout).returncode
        except subprocess.TimeoutExpired:rc=124
    return {'command':cmd,'returncode':rc,'seconds':round(time.monotonic()-start,3)}
def harness():
    d=O/'harness';d.mkdir(parents=True,exist_ok=True)
    if (d/'pins.json').exists():
        assert all(sha(p)==h for p,h in load(d/'pins.json').items());return d/'Variane_native_signature'
    code=(E/'code_v1/atomic_arch_diagnostic.py').read_text(encoding='utf-8-sig')
    ns={'root':C,'out':d};exec(code[code.index('src = '):code.index('p = out/')],ns)
    (d/'ariane_tb_diag.cpp').write_text(ns['src'])
    tree=ast.parse((E/'code_v1/atomic_native_signature_build.py').read_text(encoding='utf-8-sig'))
    body=[n for n in tree.body if not isinstance(n,ast.Assign) or not any(isinstance(t,ast.Name) and t.id in ('r','o','b') for t in n.targets)]
    exec(compile(ast.Module(body=body,type_ignores=[]),'<isolated scoped harness>','exec'),{'r':C,'o':d,'b':B})
    save(d/'pins.json',{str(p):sha(p) for p in [d/'Variane_native_signature',d/'ariane_tb_native_signature.cpp',B/'Variane_testharness__ALL.a']})
    return d/'Variane_native_signature'
def symbols(elf):
    txt=subprocess.check_output(['riscv64-unknown-elf-nm',str(elf)],text=True)
    return {m[2]:int(m[0],16) for l in txt.splitlines() if len(m:=l.split())==3 and re.fullmatch('[0-9a-fA-F]+',m[0])}
def commits(path,tohost):
    result=[];ended=False
    if not path.exists():return result,ended
    for l in path.read_text(errors='replace').splitlines():
        l=re.sub(r'^core\s+0:\s+','',l)
        m=re.match(r'([0-3])\s+0x([0-9a-f]+)\s+\(0x([0-9a-f]+)\)',l)
        if not m:continue
        mode,pc,op=(int(x,16) for x in m.groups())
        if pc<0x80000000:continue
        if op&3!=3:op &= 65535
        w={k+str(int(n)):int(v,16) for k,n,v in re.findall(r'\b([xf])\s*(\d+)\s+0x([0-9a-f]+)',l) if k!='x' or int(n)!=0}
        result.append(dict(pc=hex(pc),opcode=hex(op),privilege=mode,writes=w))
        st=re.search(r'\bmem\s+0x([0-9a-f]+)\s+0x([0-9a-f]+)',l)
        if st and int(st[1],16)==tohost and int(st[2],16)==1:ended=True;break
    return result,ended
def run(pair):
    i,t=pair;parent=O/'runs'/f'{i:03d}';parent.mkdir(parents=True,exist_ok=True)
    cp=parent/'checkpoint.json'
    if cp.exists():
        x=load(cp);assert all(sha(p)==v for p,v in x['evidence'].items());return x['result']
    d=parent/('attempt-'+str(time.time_ns()));(d/'logs/round1b').mkdir(parents=True)
    elf=Path(t['elf']);assert sha(elf)==t['elf_sha256'];sy=symbols(elf)
    x={**t,'index':i,'directory':str(d),'validation':'UNKNOWN','coverage_eligible':False}
    try:
        signature=t['origin']=='E0_arch_INCLUDED' or t.get('signature_validation',False)
        env=ENV.copy();binary=Path(t.get('simulator',B/'Variane_testharness'))
        if signature:
            a,b=sy['begin_signature'],sy['end_signature'];assert 0x80000000<=a<b<0x81000000 and (b-a)%4==0
            env.update(SIG_START=hex(a),SIG_END=hex(b));binary=O/'harness/Variane_native_signature'
            cmd=[SPIKE,'--isa=rv64gc_zba_zbb_zbs_zbc_zicsr_zifencei','+signature='+str(d/'spike.signature'),'+signature-granularity=4',elf]
            x['spike']=call(cmd,d,'spike.log',timeout=30)
        x['dut']=call([binary,'--seed=20261028','--max-cycles=200000','+debug_disable=1',elf,'+tohost_addr='+format(sy['tohost'],'x'),'+time_out=200000'],d,'dut.log',env)
        txt=(d/'dut.log').read_text(errors='replace');cov=d/'logs/round1b/coverage_smoke.dat'
        x['dut_completion']=x['dut']['returncode']==0 and '*** SUCCESS ***' in txt
        x['deviations']=sorted(set(re.findall(r'(?m)^\[CVA6_COV\]\[DEVIATION\]\s+(DEV_\w+)',txt)))
        x['coverage_output']=str(cov) if cov.exists() else None
        x['coverage_eligible']=bool(x['dut_completion'] and cov.exists())
        if signature:
            def words(p):
                v=p.read_text().lower().split();assert len(v)==(b-a)//4 and all(re.fullmatch('[0-9a-f]{8}',z) for z in v);return v
            x['signature_match']=words(d/'dut.signature')==words(d/'spike.signature')
            x['validation']='SIGNATURE_MATCH' if x['dut_completion'] and x['spike']['returncode']==0 and x['signature_match'] else 'SIGNATURE_FAIL'
        elif t['origin']=='POST_E0_DIRECTED':
            cmd=t['spike_command'];x['spike']=call(cmd,d,'spike.log',timeout=30)
            u,ue=commits(d/'trace_rvfi_hart_00.dasm',sy['tohost']);v,ve=commits(d/'spike.log',sy['tohost'])
            save(d/'normalized.json',{'rtl':u,'spike':v})
            x['trace_commits']=[len(u),len(v)];x['first_mismatch']=next(({'index':j,'rtl':p,'spike':q} for j,(p,q) in enumerate(zip(u,v)) if p!=q),None)
            complete=bool(u and v and ue and ve and u[0]['pc']==v[0]['pc']=='0x80000000')
            x['validation']='MATCH_SCOPED' if complete and u==v and x['dut_completion'] and x['spike']['returncode']==0 else 'MISMATCH_OR_RUN_FAILURE'
            x['validation_scope']='Ordered PC/opcode/privilege/GPR/FPR through tohost; no full memory/CSR/trap equivalence'
        x['validated_eligible']=bool(x['coverage_eligible'] and x['validation'] in ('SIGNATURE_MATCH','MATCH_SCOPED') and not x['deviations'])
    except Exception as e:
        x['error']=repr(e);x['validated_eligible']=False
        if x['validation']=='UNKNOWN':x['validation']='INCOMPLETE_VALIDATION'
    save(d/'result.json',x)
    save(cp,{'result':x,'evidence':{str(p):sha(p) for p in d.rglob('*') if p.is_file()}})
    print(i,t.get('name',elf.name),x.get('dut_completion'),x['validation'],flush=True)
    return x
def merge(rows,name):
    paths=[];seen=set()
    for x in rows:
        if x['elf_sha256'] in seen:continue
        seen.add(x['elf_sha256']);paths.append(Path(x['coverage_output']))
    if not paths:return None
    bins=br.merge_covergroups([br.read_covergroups(p) for p in paths]);template=paths[0].read_text().splitlines();lines=[template[0]]
    for l in template[1:]:
        m=br.C_RE.fullmatch(l)
        if m:
            meta=m[1];bid=dict(s.split('\x02',1) for s in meta.split('\x01')[1:])['h'];lines.append("C '"+meta+"' "+str(bins[bid]))
    p=O/(name+'.dat');p.write_text('\n'.join(lines)+'\n');assert br.read_covergroups(p)==bins
    report=br.make_report(bins=bins,path=p,run_id=name,config='cv64a6_imafdc_sv39',model_id=br.model_fingerprint(bins),result='UNKNOWN')
    report['evidence']['known_deviations']=sorted({d for x in rows for d in x.get('deviations',[])})
    report['evidence']['test_result_semantics']='See per-run completion/signature/scoped trace gate; union is not full architectural signoff'
    save(O/(name+'.json'),report)
    return report['accounting']
def main():
    O.mkdir(parents=True,exist_ok=True)
    inv=load(R/'reports/scope_e0_full_20261104/replay_inventory.json')
    pins=load(R/'reports/scope_e0_full_20261104/protected_sha256.json')
    pins.update(load(R/'reports/scope_e0_full_20261104/replay_model_pins.json'))
    assert all(sha(p)==h for p,h in pins.items());save(O/'protected_sha256.json',pins)
    harness()
    # Existing completed E0 native runs are reused as DUT-only, never relabeled validated.
    inherited=[]
    for p in sorted((R/'reports/scope_e0_full_20261104/replay').glob('*/result.json')):
        x=load(p)
        if not x['coverage_eligible']:continue
        assert sha(x['coverage_output'])==x['coverage_sha256']
        inherited.append({**x,'validation':'UNKNOWN','validated_eligible':False,'dut_completion':True,'adopted_checkpoint':str(p)})
    done={x['index'] for x in inherited}
    # All existing directed ELFs with an explicit reproducible Spike recipe, deduplicated by ELF.
    seen={x['elf_sha256'] for x in inv};directed=[]
    for p in sorted((R/'experiments/manual_directed').rglob('comparison.json')):
        q=load(p);elf=Path(q.get('elf',''))
        if not elf.is_file() or not q.get('commands'):continue
        h=sha(elf)
        if h in seen:continue
        sy=symbols(elf)
        if 'tohost' not in sy:continue
        seen.add(h);cmd=q['commands'][0]
        assert str(SPIKE)==cmd[0] and str(elf)==cmd[-1]
        directed.append(dict(origin='POST_E0_DIRECTED',name=elf.stem,elf=str(elf),elf_sha256=h,spike_command=cmd,recipe_source=str(p),simulator=str(O/'harness/Variane_native_signature')))
    inventory=inv+directed;save(O/'inventory.json',inventory)
    with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:
        results=inherited+list(pool.map(run,[(i,t) for i,t in enumerate(inventory) if i not in done]))
    results.sort(key=lambda x:x['index']);save(O/'results.json',results)
    summary={'inventory_total':len(inventory),'E0_units':len(inv),'post_E0_units':len(directed),'statuses':dict(collections.Counter(x['validation'] for x in results)),'dut_completed':sum(x.get('dut_completion',False) for x in results),'full_inventory_attempted':len(results)==len(inventory)}
    for label,rows in [('E0_scoped_observed',[x for x in results if x['index']<240 and x['coverage_eligible']]),('post_E0_scoped_observed',[x for x in results if x['index']>=240 and x['coverage_eligible']]),('cumulative_scoped_observed',[x for x in results if x['coverage_eligible']]),('cumulative_scoped_validated',[x for x in results if x.get('validated_eligible')])]:summary[label]=merge(rows,label)
    summary['originals_unchanged']=all(sha(p)==h for p,h in pins.items());assert summary['originals_unchanged']
    save(O/'summary.json',summary);print(json.dumps(summary),flush=True)
if __name__=='__main__':main()
