from pathlib import Path
import json, csv, hashlib, re, importlib.util, subprocess, collections, datetime, shutil
R=Path.home()/'fusiondv-cva6-integration-v110'
C=Path.home()/'riscv-tools/cva6-pulp-v1.0.0'
A=R/'experiments/atomic_arch_20261027'
O=R/'experiments'/('coverage_campaign_merge_'+datetime.datetime.now().strftime('%Y%m%dT%H%M%S'))
O.mkdir()
EXPORT=Path(__file__).resolve().parent/O.name
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def save(name,x): (O/name).write_text(json.dumps(x,indent=2,ensure_ascii=False)+'\n')
def csvout(name,rows,fields=None):
    with (O/name).open('w',newline='') as f:
        w=csv.DictWriter(f,fieldnames=fields or list(rows[0]));w.writeheader();w.writerows(rows)
spec=importlib.util.spec_from_file_location('bridge',C/'tests/round1e/cva6_verilator_bridge.py')
b=importlib.util.module_from_spec(spec);spec.loader.exec_module(b)
basepath=C/'logs/round1g/coverage_round1g_merged.dat'
base=b.read_covergroups(basepath);U=set(base);assert len(U)==2275
def independent(p):
    d={}
    for line in p.read_text().splitlines()[1:]:
        if not line:continue
        meta,count=line.rsplit("' ",1)
        name=meta.split('\x01h\x02',1)[1]
        assert name not in d
        d[name]=int(count)
    return d
assert independent(basepath)==base
def metadata(p):return hashlib.sha256('\n'.join(sorted(x.rsplit("' ",1)[0] for x in p.read_text().splitlines()[1:] if x)).encode()).hexdigest()
cache={};inventory=[]
print('Inventory native .dat...',flush=True)
paths=sorted(set(R.rglob('*.dat'))|set(C.rglob('*.dat')))
for p in paths:
    row=dict(path=str(p),bytes=p.stat().st_size,sha256=sha(p),parse='ERROR',bins='',hit='',universe_match=False,metadata_sha256='',role='unclassified_not_official')
    try:
        d=b.read_covergroups(p);assert independent(p)==d;cache[str(p)]=d
        row.update(parse='NATIVE_COVERGROUP',bins=len(d),hit=sum(v>0 for v in d.values()),universe_match=set(d)==U,metadata_sha256=metadata(p))
    except Exception as e:row['parse']=str(e)[:250]
    s=str(p)
    if '/atomic_arch_20261027/tests/' in s:row['role']='architectural_per_test'
    elif '/e0_' in s:row['role']='E0_candidate_observation_requires_validation'
    elif '/round1g/' in s:row['role']='historical_round1g_incomplete_provenance'
    elif '/benchmark_' in s:row['role']='benchmark_other_arm_or_snapshot_not_CR_baseline'
    elif '/preexisting_' in s:row['role']='preexisting_snapshot_not_independent_test'
    inventory.append(row)
csvout('native_dat_inventory.csv',inventory)
save('inventory_summary.json',dict(files=len(paths),roles=dict(collections.Counter(x['role'] for x in inventory)),native=sum(x['parse']=='NATIVE_COVERGROUP' for x in inventory),universe_matching=sum(x['universe_match'] for x in inventory)))
meta0=metadata(basepath)
def cov(p):
    d=cache.get(str(p)) or b.read_covergroups(p)
    assert set(d)==U,(str(p),'universe mismatch')
    assert independent(p)==d
    assert metadata(p)==meta0,(str(p),'native metadata mismatch')
    return d
sources=[];arch=[];archrows=[];seen=set()
results=json.loads((A/'results.json').read_text())
for x in results:
    d=A/'tests'/x['name'];p=d/'logs/round1b/coverage_smoke.dat'
    row=dict(test=x['name'],seed=x.get('seed'),status=x['status'],asm_sha256=x.get('source_sha256'),elf_sha256=x.get('elf_sha256'),coverage=str(p),included=False,reason=x.get('reason',''))
    if x['status']=='PASS' and x['coverage_merge']=='INCLUDED':
        assert sha(d/'test.elf')==x['elf_sha256']
        assert sha(d/'source.S')==x['source_sha256']
        assert sha(d/'trace_rvfi_hart_00.dasm')==x['trace_sha256']
        assert x['signature_match'] and x['cycles']>10 and x['retired']>0 and 1 in x['tohost_writes']
        assert x['dut']['returncode']==x['reference']['returncode']==0
        assert (d/'dut.signature').read_text().split()==(d/'spike.signature').read_text().split()
        assert not re.search(r'\[DEVIATION\].*DEV_\d+', (d/'dut.log').read_text())
        key=(x.get('seed'),x['source_sha256'],x['elf_sha256'])
        assert key not in seen;seen.add(key)
        cov(p);arch.append(p);row.update(included=True,reason='Rehashed ELF/ASM/trace; direct SRAM signature matches Spike; no deviation')
        sources.append(dict(campaign='architectural_valid',test=x['name'],seed=x.get('seed'),asm_sha256=x['source_sha256'],elf_sha256=x['elf_sha256'],coverage=str(p)))
    archrows.append(row)
assert len(arch)==201
csvout('architectural_tests.csv',archrows)
e0groups={};e0rows=[];e0valid=[];e0seen=set()
roots=[R/'experiments/e0_riscvdv',R/'experiments/benchmark_v121/e0_riscvdv_v124',R/'experiments/benchmark_v121/e0_official_v125']
for root in roots:
    if not root.exists():continue
    for m in sorted(root.rglob('measurement.json')):
        x=json.loads(m.read_text());d=m.parent;p=d/'coverage_isolated.dat'
        label=str(d.parent.relative_to(R/'experiments'))
        g=e0groups.setdefault(label,[])
        log=(d/'dut.log').read_text(errors='replace') if (d/'dut.log').exists() else ''
        dev=sorted(set(re.findall(r'DEV_\d+_\w+',log)))
        elf=list((d/'pyflow/asm_test').glob('*.o'));asm=list((d/'pyflow/asm_test').glob('*.S'))
        eh=sha(elf[0]) if len(elf)==1 else '';ah=sha(asm[0]) if len(asm)==1 else ''
        checks=[]
        if p.exists():
            cov(p)
            if x.get('native_sha256'):assert sha(p)==x['native_sha256']
            if x.get('hit_bins') is not None:assert set(x['hit_bins'])=={k for k,v in cov(p).items() if v>0}
            if x.get('asm_sha256'):assert ah==x['asm_sha256']
            if x.get('instructions',{}).get('elf_sha256'):assert eh==x['instructions']['elf_sha256']
            for t,h in x.get('instructions',{}).get('trace_sha256',{}).items():assert sha(Path(t))==h
            key=(x.get('seed'),ah,eh)
            duplicate=key in e0seen;e0seen.add(key)
            if not duplicate and x.get('dut_completed'):g.append(p)
            if duplicate:checks.append('DEDUPLICATED_SEED_ASM_ELF')
        else:checks.append('NO_NATIVE_DAT')
        if dev:checks.append('BUG_OBSERVED:'+','.join(dev))
        if not x.get('dut_completed'):checks.append('GENERATOR_BUILD_OR_DUT_ERROR:'+str(x.get('error','not completed')))
        # Existing E0 collector has no Spike oracle; do not promote completion to PASS.
        if x.get('signature_match') is not True and x.get('trace_match') is not True:checks.append('SIGNATURE_TRACE_VALIDATION_MISSING')
        if not checks:e0valid.append(p)
        row=dict(campaign=label,test=d.name,seed=x.get('seed'),dut_completed=x.get('dut_completed',0),asm_sha256=ah,elf_sha256=eh,coverage=str(p),raw_hit=sum(v>0 for v in cov(p).values()) if p.exists() else 0,deviations=','.join(dev),included_official=not checks,reason='; '.join(checks),measurement=str(m))
        e0rows.append(row)
        if p.exists():sources.append(dict(campaign=label,test=d.name,seed=x.get('seed'),asm_sha256=ah,elf_sha256=eh,coverage=str(p)))
csvout('constrained_random_tests.csv',e0rows)
save('e0_validation_summary.json',dict(measurements=len(e0rows),completed=sum(bool(x['dut_completed']) for x in e0rows),bug_observed=sum(bool(x['deviations']) for x in e0rows),validated=len(e0valid),campaigns={k:len(v) for k,v in e0groups.items()}))
merger=Path.home()/'riscv-tools/tools/verilator-v5.052/bin/verilator_coverage'
def merge(label,ps):
    total={k:0 for k in U};hit=set()
    for p in ps:
        z=cov(p)
        for k,v in z.items():total[k]+=v
        hit|={k for k,v in independent(p).items() if v>0}
    target=O/(label+'.dat')
    if ps:
        proc=subprocess.run([str(merger),'--write',str(target),*map(str,ps)],capture_output=True,text=True)
        (O/(label+'_native.log')).write_text(proc.stdout+proc.stderr);assert proc.returncode==0
        assert b.read_covergroups(target)==total
        assert {k for k,v in independent(target).items() if v>0}==hit
    return total,hit
ac,aset=merge('architectural_valid',arch);assert len(aset)==661
scenarios={};sets={};counts={}
def scenario(label,ps,classification):
    bc,bs=merge(label+'_baseline',ps)
    mc,ms=merge(label+'_plus_arch',ps+arch)
    s=dict(classification=classification,baseline_tests=len(ps),baseline_hit=len(bs),architectural_hit=len(aset),intersection=len(bs&aset),new_unique_architectural=len(aset-bs),merged_hit=len(ms),percent=100*len(ms)/2275,missing_to_1138=max(0,1138-len(ms)),native_sum_and_independent_union_equal=True)
    scenarios[label]=s;sets[label]=ms;counts[label]=mc
    csvout(label+'_bins.csv',[dict(covergroup=k.split('.')[0],bin=k,baseline_count=bc[k],baseline_status='HIT' if k in bs else 'MISS',architectural_count=ac[k],architectural_status='HIT' if k in aset else 'MISS',overlap=k in bs&aset,new_architectural=k in aset-bs,merged_count=mc[k],merged_status='HIT' if k in ms else 'MISS') for k in sorted(U)])
    csvout(label+'_covergroups.csv',[dict(covergroup=g,total=len(ks),baseline_hit=len(ks&bs),architectural_hit=len(ks&aset),intersection=len(ks&bs&aset),new_architectural=len(ks&(aset-bs)),merged_hit=len(ks&ms),miss=len(ks-ms),percent=100*len(ks&ms)/len(ks)) for g in sorted({k.split('.')[0] for k in U}) for ks in [{k for k in U if k.split('.')[0]==g}]])
scenario('official_validated',e0valid,'OFFICIAL: only validated PASS; no historical or unvalidated E0')
scenario('historical_round1g',[basepath],'HISTORICAL ONLY: incomplete testcase provenance; not official constrained random')
for i,(name,ps) in enumerate(sorted(e0groups.items())):
    if ps:scenario('e0_observational_'+str(i),ps,'DIAGNOSTIC ONLY: '+name+'; BUG_OBSERVED/unvalidated inputs excluded from official')
all_e0=[p for ps in e0groups.values() for p in ps]
if all_e0:scenario('e0_all_observational',all_e0,'DIAGNOSTIC ONLY: all deduplicated completed E0, not validated PASS')
save('summary.json',dict(universe=2275,fingerprint=b.fingerprint(U),metadata_sha256=meta0,architectural_valid_tests=len(arch),constrained_random_valid_tests=len(e0valid),scenarios=scenarios))
csvout('bin_source_test_seed.csv',[dict(bin=k,**s) for s in sources for k,v in cov(Path(s['coverage'])).items() if v>0])
# Snapshot checks establish source artifacts were not changed by this analysis.
for row in inventory:assert sha(Path(row['path']))==row['sha256']
save('input_preservation.json',dict(all_native_input_hashes_unchanged=True,files=len(inventory)))
pre=C/'logs/round1g/preexisting_1792741960.dat';py=C/'logs/round1g/coverage_pyflow_compressed.dat'
prov=dict(round1g_sha256=sha(basepath),round1g_hit=sum(v>0 for v in base.values()),status='INCOMPLETE_PROVENANCE: not certified riscv-dv-only or correctness-validated',preexisting=str(pre),pyflow=str(py))
if pre.exists() and py.exists():
    pc,ph=merge('round1g_candidate_reconstruction',[pre,py]);prov.update(preexisting_hit=sum(v>0 for v in cov(pre).values()),pyflow_hit=sum(v>0 for v in cov(py).values()),candidate_exact_count_reconstruction=pc==base,candidate_same_hit_set=ph=={k for k,v in base.items() if v>0})
save('round1g_provenance.json',prov)
shutil.copy2(__file__,O/Path(__file__).name)
print(json.dumps(dict(output=str(O),scenarios=scenarios,e0_rows=len(e0rows),e0_bugs=sum(bool(x['deviations']) for x in e0rows),inventory=len(inventory),round1g=prov),indent=2),flush=True)
(O/'EXPORT_LOCATION.txt').write_text(str(EXPORT))
EXPORT.mkdir();shutil.copytree(O,EXPORT,dirs_exist_ok=True)
