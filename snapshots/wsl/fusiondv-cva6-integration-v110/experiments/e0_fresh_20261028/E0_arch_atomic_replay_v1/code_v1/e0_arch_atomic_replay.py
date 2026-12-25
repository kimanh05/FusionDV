"""Offline-prepared WSL runner. No historical execution evidence is consumed."""
from pathlib import Path
import ast, collections, fcntl, hashlib, importlib.util, json, os, re
import shlex, shutil, signal, subprocess, sys, time

HOME = Path.home()
R = HOME/'riscv-tools/cva6-pulp-v1.0.0'
BASE = HOME/'fusiondv-cva6-integration-v110/experiments/e0_fresh_20261028'
O = BASE/'E0_arch_atomic_replay_v1'
SRC = Path(__file__).resolve().parent

def sha(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()

def save(p, value):
    tmp = p.with_suffix(p.suffix+'.tmp')
    tmp.write_text(json.dumps(value, indent=2)+'\n')
    tmp.replace(p)

def run(args, cwd, log, timeout=120, env=None):
    with log.open('w') as f:
        p = subprocess.Popen(list(map(str,args)), cwd=cwd, stdout=f,
                             stderr=subprocess.STDOUT, env=env, start_new_session=True)
        try:
            return p.wait(timeout=timeout)
        except BaseException as e:
            os.killpg(p.pid, signal.SIGKILL)
            p.wait()
            if isinstance(e, subprocess.TimeoutExpired):
                return 124
            raise

def library():
    # Compile definitions only: the old configuration and main are never executed.
    tree = ast.parse((SRC/'atomic_arch_campaign.py').read_text(encoding='utf-8-sig'))
    nodes = [n for n in tree.body if isinstance(n, (ast.Import, ast.ImportFrom))
             or isinstance(n, ast.FunctionDef) and n.name in
             ('elf_info','trace_info','inventory')]
    c = {'__file__':str(SRC/'atomic_arch_campaign.py'), 'R':R, 'O':O,
         'S':R/'verif/tests/riscv-arch-test', 'sha':sha}
    exec(compile(ast.Module(body=nodes,type_ignores=[]), '<definitions>', 'exec'),c)
    return c

def main():
    O.mkdir(parents=True, exist_ok=True)
    lock = (R/'.fusiondv-dut-worker.lock').open('a')
    fcntl.flock(lock, fcntl.LOCK_EX|fcntl.LOCK_NB)
    c = library(); S = c['S']
    spike = HOME/'riscv-tools/cva6-pulp-v2/tools/spike/bin/spike'
    merger = HOME/'riscv-tools/tools/verilator-v5.052/bin/verilator_coverage'
    native = R/'work-ver-cov/Variane_testharness'
    harness = O/'Variane_native_signature'
    isa = 'rv64gc_zba_zbb_zbs_zbc_zicsr_zifencei'
    for exe in ('riscv64-unknown-elf-gcc','riscv64-unknown-elf-nm','g++','make'):
        if not shutil.which(exe): raise RuntimeError('Missing executable: '+exe)
    for p in (spike,merger,native):
        if not p.is_file(): raise RuntimeError('Missing: '+str(p))
    spec = importlib.util.spec_from_file_location('bridge',R/'tests/round1e/cva6_verilator_bridge.py')
    bridge = importlib.util.module_from_spec(spec); spec.loader.exec_module(bridge)
    read = bridge.read_covergroups
    baseline = O/'e0_652_snapshot.dat'
    if not (O/'manifest.json').exists():
        # Only the latest E0 expansion is eligible; never search historical runs.
        search = BASE/'E0_expand_3000x5_v1'
        explicit = os.environ.get('E0_BASELINE')
        candidates = [Path(explicit).resolve()] if explicit else sorted(search.rglob('*.dat'))
        found = []
        for p in candidates:
            if not p.resolve().is_relative_to(search.resolve()):
                raise RuntimeError('E0_BASELINE must be inside '+str(search))
            try: bins = read(p)
            except Exception: continue
            if len(bins)==2275 and sum(v>0 for v in bins.values())==652:
                found.append((p,bins))
        if not found: raise RuntimeError('No E0 expansion union with exactly 652/2275; set E0_BASELINE to its .dat path')
        if any(b != found[0][1] for _,b in found):
            raise RuntimeError('Ambiguous E0 baseline; set E0_BASELINE to the actual current union .dat')
        shutil.copyfile(found[0][0],baseline)
        save(O/'baseline_origin.json',{'source':str(found[0][0]),'sha256':sha(baseline),
             'semantics':'E0 observed 652/2275; Spike validation remains pending'})
    before = read(baseline)
    assert len(before)==2275 and sum(v>0 for v in before.values())==652
    items = c['inventory']()
    seen = {x['source'] for x in items}
    for group in ('I','M','A','F','D','C'):
        for src in sorted((S/f'riscv-test-suite/rv64i_m/{group}/src').glob('*.S')):
            if str(src) not in seen:
                items.append({'name':f'extra-rv64-{group}-'+src.stem,'source':str(src),
                    'source_sha256':sha(src),'group':group,
                    'gcc_opts':f'-DXLEN=64 -DTEST_CASE_1=True -static -mcmodel=medany -fvisibility=hidden -nostdlib -nostartfiles -I{S}/riscv-test-suite/env -I{S}/riscv-target/spike'})
    # Regenerate the supplemental ordering/alias ASM from reviewed generator code.
    code = (SRC/'atomic_ordering_supplement.py').read_text(encoding='utf-8-sig')
    g = {}; exec(code[code.index("lines=['.section"):code.index("src=d/")],g)
    ordering = O/'ordering.S'
    text = '\n'.join(g['lines'])+'\n'
    if ordering.exists() and ordering.read_text()!=text: raise RuntimeError('Ordering source changed')
    ordering.write_text(text)
    items.append({'name':'directed-amo-ordering-alias','source':str(ordering),
        'source_sha256':sha(ordering),'group':'A','gcc_opts':'-static -mcmodel=medany -nostdlib -nostartfiles'})
    unique = {}; clean = []
    for x in items:
        x.pop('skip_reason',None)
        x['gcc_opts'] = x['gcc_opts'].replace('True-static','True -static')
        if x['group'] in ('F','D') and '-DFLEN=' not in x['gcc_opts']:
            x['gcc_opts'] += ' -DFLEN=64'
        if not x.get('source_sha256'): raise RuntimeError('Missing source: '+x['source'])
        key = (x['source_sha256'],x['gcc_opts'])
        if key not in unique: unique[key]=x; clean.append(x)
    items = clean
    if len({x['name'] for x in items})!=len(items): raise RuntimeError('Duplicate output names')
    protected = [native, R/'work-ver-cov/Variane_testharness__ALL.a',
                 *sorted((R/'work-ver-cov').glob('*.o'))]
    fingerprints = {str(p):sha(p) for p in protected}
    inputs = [Path(__file__), SRC/'atomic_arch_campaign.py',SRC/'atomic_lrsc_directed.S',
              SRC/'atomic_arch_diagnostic.py',SRC/'atomic_native_signature_build.py',
              SRC/'atomic_ordering_supplement.py',spike,merger,
              Path(shutil.which('riscv64-unknown-elf-gcc')),
              Path(shutil.which('riscv64-unknown-elf-nm')),
              R/'tests/round1e/cva6_verilator_bridge.py',R/'corev_apu/tb/ariane_tb.cpp',
              *sorted((HOME/'riscv-tools/cva6-pulp-v2/tools/spike/lib').glob('*.so*')),
              R/'verif/tests/testlist_riscv-arch-test-cv64a6_imafdc_sv39.yaml',
              *sorted((S/'riscv-test-suite/env').rglob('*')),
              *sorted((S/'riscv-target/spike').rglob('*'))]
    manifest = {'version':1,'baseline_sha256':sha(baseline),'isa':isa,
                'inputs':{str(p):sha(p) for p in inputs if p.is_file()},
                'protected':fingerprints,'inventory':items}
    mp = O/'manifest.json'
    if mp.exists():
        if json.loads(mp.read_text())!=manifest: raise RuntimeError('Inputs changed; refuse unsafe resume')
    else:
        if (O/'tests').exists(): raise RuntimeError('Unowned existing tests directory; refuse adoption')
        save(mp,manifest)
    for x in items:
        if sha(x['source'])!=x['source_sha256']: raise RuntimeError('Source changed: '+x['source'])
    save(O/'inventory.json',items)
    if not (O/'harness.json').exists():
        # Regenerate SRAM-dump harness from current C++ source, no old ELF/pilot/signature.
        code = (SRC/'atomic_arch_diagnostic.py').read_text(encoding='utf-8-sig')
        ns = {'root':R,'out':O}
        exec(code[code.index('src = '):code.index('p = out/')],ns)
        (O/'ariane_tb_diag.cpp').write_text(ns['src'])
        tree = ast.parse((SRC/'atomic_native_signature_build.py').read_text(encoding='utf-8-sig'))
        # Replace just the builder's root/output assignments with this campaign's paths.
        body = [n for n in tree.body if not isinstance(n,ast.Assign) or
                not any(isinstance(t,ast.Name) and t.id in ('r','o','b') for t in n.targets)]
        ns = {'r':R,'o':O,'b':R/'work-ver-cov'}
        exec(compile(ast.Module(body=body,type_ignores=[]),'<fresh harness builder>','exec'),ns)
        save(O/'harness.json',{'sha256':sha(harness)})
    if sha(harness)!=json.loads((O/'harness.json').read_text())['sha256']:
        raise RuntimeError('Harness changed')
    cumulative = {k:0 for k in before}; valid=[]; hashes=set(); results=[]
    for index,item in enumerate(items,1):
        if not re.fullmatch(r'[A-Za-z0-9_.-]+',item['name']): raise RuntimeError('Unsafe test name')
        parent = O/'tests'/item['name']; parent.mkdir(parents=True,exist_ok=True)
        checkpoint = parent/'checkpoint.json'; x = None
        if checkpoint.exists():
            old = json.loads(checkpoint.read_text()); d = parent/old['attempt']
            if all((d/p).is_file() and sha(d/p)==h for p,h in old['evidence'].items()):
                x=old['result']
            else: raise RuntimeError('Checkpoint evidence changed: '+str(parent))
        if x is None:
            d = parent/('attempt-'+str(time.time_ns())); d.mkdir()
            (d/'logs/round1b').mkdir(parents=True)
            elf = d/'test.elf'; x={**item,'status':'UNKNOWN','coverage_merge':'EXCLUDED'}
            try:
                rc=run(['riscv64-unknown-elf-gcc','-march='+isa,'-mabi=lp64d',
                    *shlex.split(item['gcc_opts']),'-T',S/'riscv-target/spike/link.ld',item['source'],'-o',elf],d,d/'compile.log')
                x['compile_rc']=rc
                if rc: x['status']='BUILD_ERROR'
                else:
                    sy,initial=c['elf_info'](elf); a,b=sy['begin_signature'],sy['end_signature']
                    if not (0x80000000<=a<b<0x81000000 and (b-a)%4==0): raise ValueError('Invalid signature range')
                    x['elf_sha256']=sha(elf)
                    x['spike_rc']=run([spike,'--isa='+isa,'+signature='+str(d/'spike.signature'),'+signature-granularity=4',elf],d,d/'spike.log',30)
                    x['dut_rc']=run([harness,'--seed=20261028','--max-cycles=200000','+debug_disable=1',elf,
                        '+tohost_addr='+format(sy['tohost'],'x'),'+time_out=200000'],d,d/'dut.log',60,
                        env={**os.environ,'SIG_START':hex(a),'SIG_END':hex(b)})
                    info,_=c['trace_info'](d/'trace_rvfi_hart_00.dasm',initial,a,b,sy['tohost']); x.update(info)
                    def signature(p):
                        words=p.read_text().lower().split()
                        if len(words)!=(b-a)//4 or not all(re.fullmatch('[0-9a-f]{8}',w) for w in words):
                            raise ValueError('Incomplete/malformed signature: '+str(p))
                        return words
                    x['signature_match']=signature(d/'dut.signature')==signature(d/'spike.signature')
                    log=(d/'dut.log').read_text(errors='replace')
                    cycles=re.findall(r'after (\d+) cycles',log)
                    x['cycles']=int(cycles[-1]) if cycles else 0
                    x['deviations']=re.findall(r'(?m)^\[CVA6_COV\]\[DEVIATION\]\s+(DEV_[A-Za-z0-9_]+)(?=\s|$)',log)
                    ok=(x['compile_rc']==x['spike_rc']==x['dut_rc']==0 and x['signature_match']
                        and info['retired']>0 and info['signature_stores']>0 and 1 in info['tohost_writes']
                        and 10<x['cycles']<200000 and '*** SUCCESS ***' in log and not x['deviations']
                        and (item['group']!='A' or info['atomic_retired']>0))
                    if item['name']=='directed-lrsc-w-d-aqrl': ok=ok and info['lr_retired']>0 and info['sc_retired']>0
                    if item['name']=='directed-amo-ordering-alias': ok=ok and info['atomic_retired']==80
                    x['status']='PASS' if ok else 'VALIDATION_FAILED'
                    if x['status']=='PASS':
                        bins=read(d/'logs/round1b/coverage_smoke.dat')
                        if set(bins)!=set(before): raise ValueError('Coverage universe mismatch')
            except Exception as e: x.update(status='INFRA_ERROR',reason=repr(e))
            save(d/'result.json',x)
            evidence={str(p.relative_to(d)):sha(p) for p in d.rglob('*') if p.is_file()}
            save(checkpoint,{'attempt':d.name,'evidence':evidence,'result':x})
        if x['status']=='PASS' and x['elf_sha256'] not in hashes:
            cov=d/'logs/round1b/coverage_smoke.dat'; bins=read(cov)
            if set(bins)!=set(before): raise RuntimeError('Coverage universe mismatch')
            for k in bins: cumulative[k]+=bins[k]
            hashes.add(x['elf_sha256']); valid.append(cov); x={**x,'coverage_merge':'INCLUDED'}
        results.append(x); save(O/'results.json',results)
        print(f'[{index}/{len(items)}] {item["name"]}: {x["status"]}',flush=True)
    for p,h in fingerprints.items():
        if sha(p)!=h: raise RuntimeError('Protected model changed: '+p)
    def merge(paths,out,expected):
        if out.exists(): out.unlink()
        rc=run([merger,'--write',out,*paths],O,out.with_suffix('.log'),180)
        if rc or read(out)!=expected: raise RuntimeError('Native merge failed or counts differ: '+str(out))
    if valid: merge(valid,O/'validated_only_merged.dat',cumulative)
    union={k:before[k]+cumulative[k] for k in before}
    merge([baseline,*valid],O/'e0_observed_plus_validated_arch.dat',union)
    summary={'completed':len(results),'total':len(items),'statuses':dict(collections.Counter(x['status'] for x in results)),
        'e0_observed_baseline_hit':652,'total_bins':2275,
        'fresh_spike_validated_arch_hit':sum(v>0 for v in cumulative.values()),
        'new_over_e0':sum(cumulative[k]>0 and before[k]==0 for k in before),
        'combined_observed_hit':sum(v>0 for v in union.values()),
        'baseline_spike_validated':False,'all_tests_passed':all(x['status']=='PASS' for x in results),
        'scope':'Target testlist + missing RV64 I/M/A/F/D/C + directed LRSC + ordering/alias',
        'note':'COMPLETE means all inventory entries attempted; inspect excluded failures. E0 baseline remains observational.'}
    save(O/'summary.json',summary); (O/'COMPLETE').write_text('All inventory entries attempted; see summary.json\n')
    print(json.dumps(summary,indent=2),flush=True)

if __name__=='__main__': main()
