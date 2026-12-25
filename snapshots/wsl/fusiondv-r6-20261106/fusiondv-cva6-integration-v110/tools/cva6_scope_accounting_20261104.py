#!/usr/bin/env python3
"""Audit pinned E0 without modifying historical evidence. Optional isolated replay."""
import argparse, concurrent.futures, collections, difflib, hashlib, importlib.util, json, os, re, subprocess, time
from pathlib import Path
CVA=Path.home()/'riscv-tools/cva6-pulp-v1.0.0'
ROOT=Path.home()/'fusiondv-cva6-integration-v110'
E0=ROOT/'experiments/e0_fresh_20261028/E0_arch_atomic_replay_v1'
BRPATH=CVA/'tests/round1e/cva6_verilator_bridge.py'
spec=importlib.util.spec_from_file_location('bridge',BRPATH);br=importlib.util.module_from_spec(spec);spec.loader.exec_module(br)
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def save(p,d):p.write_text(json.dumps(d,indent=2,ensure_ascii=False)+'\n')
def load(p):return json.loads(p.read_text())
def candidate(bins):
    reasons={}
    for bid in bins:
        if bid.startswith('cg_atomic.cross_atomic_kind_region.') and bid.endswith('_x_BootROM_no_AMO_no_LRSC'):
            reasons[bid]='CVA6_ATOMIC_BOOTROM_CROSS: atomic_cov.sv explicit ignore intent; Verilator COVERIGN'
        elif bid.startswith('cg_atomic.cross_aq_rl_main_ram.') and not bid.endswith('_x_main_RAM_LRSC_AMO'):
            reasons[bid]='REVIEW: atomic_cov.sv not_ram ignore intent; not applied automatically'
    return reasons

def audit(out):
    base=E0/'e0_observed_plus_validated_arch.dat'
    assert sha(base)=='0689c9d26cdb4b234ee468c03f4b45881ba3530c3badafc4d0217c27c7057836'
    originals=[base,E0/'manifest.json',E0/'inventory.json',E0/'results.json',E0/'e0_baseline_manifest.json',E0/'E0_baseline_652_native.dat']
    historical_manifest=load(E0/'manifest.json')
    old_binary=CVA/'work-ver-cov/Variane_testharness'
    assert sha(old_binary)==historical_manifest['protected'][str(old_binary)],'Historical binary changed'
    originals.append(old_binary)
    m=load(E0/'e0_baseline_manifest.json');native=[];tests=[]
    for row in m['input_files']:
        p=Path(row['path']);assert sha(p)==row['sha256'],str(p)
        originals.append(p);native.append(br.read_covergroups(p))
        parent=p.parents[3]
        elfs=[x for x in parent.rglob('*.o') if x.read_bytes()[:4]==b'\x7fELF']
        if len(elfs)!=1:raise ValueError(f'Ambiguous original ELF: {p}: {elfs}')
        tests.append(dict(origin='E0_652_filelist',elf=str(elfs[0]),elf_sha256=sha(elfs[0]),coverage=str(p)))
    reconstructed=br.merge_covergroups(native)
    assert reconstructed==br.read_covergroups(E0/'E0_baseline_652_native.dat')
    statuses=collections.Counter()
    for item in load(E0/'results.json'):
        statuses[item['status']]+=1
        checkpoint=E0/'tests'/item['name']/'checkpoint.json';cp=load(checkpoint)
        d=checkpoint.parent/cp['attempt'];originals.append(checkpoint)
        if item['coverage_merge']=='INCLUDED':
            p=d/'logs/round1b/coverage_smoke.dat';assert sha(p)==cp['evidence']['logs/round1b/coverage_smoke.dat']
            elf=d/'test.elf';assert sha(elf)==item['elf_sha256']
            originals.extend([p,elf]);native.append(br.read_covergroups(p))
            tests.append(dict(origin='E0_arch_INCLUDED',name=item['name'],elf=str(elf),elf_sha256=sha(elf),coverage=str(p),historical_status=item['status']))
    bins=br.read_covergroups(base);assert br.merge_covergroups(native)==bins
    pins={str(p):sha(p) for p in originals}
    smoke=CVA/'logs/coverage_scope_smoke_retry_20261104/logs/round1b/coverage_smoke.dat'
    current=br.read_covergroups(smoke)
    reports={}
    for label,x,path in [('frozen_e0',bins,base),('scoped_smoke',current,smoke)]:
        report=br.make_report(bins=x,path=path,run_id=label,config='cv64a6_imafdc_sv39',model_id=br.fingerprint(x),result='UNKNOWN')
        save(out/(label+'.json'),report)
        policy=candidate(x);save(out/(label+'_exclusion_candidates.json'),policy)
        boot={k:v for k,v in policy.items() if 'REVIEW:' not in v};assert len(boot)==3
        rows=br.scope_rows(x,boot)
        save(out/(label+'_candidate_applicable.json'),dict(status='CANDIDATE_POLICY_NOT_NATIVE_IGNORE',accounting=br.accounting(rows),bins=rows))
        reports[label]=dict(native=report['accounting'],candidate_bootrom=br.accounting(rows),universe=br.fingerprint(x),model=br.model_fingerprint(x))
    try:br.merge_covergroups([bins,current]);raise AssertionError('mixed model accepted')
    except ValueError:pass
    save(out/'protected_sha256.json',pins);save(out/'replay_inventory.json',tests)
    summary=dict(baseline=str(base),baseline_sha256=sha(base),reconstructed_exact_counts=True,filelist_inputs=len(m['input_files']),arch_inventory=205,arch_statuses=dict(statuses),replay_units=len(tests),reports=reports,caveats=['E0 652 component observational; not Spike validated','Arch 201 PASS, four failures excluded historically; no failures waived','Native ignore automatically disabled; checker-failure bins remain diagnostic evidence, never a bug waiver; BootROM cross exclusion candidate reported separately','aq/rl non-RAM crosses remain enabled pending scope review','No known issue or MODEL_OR_NA blanket exclusion','Old and scoped models cannot be merged; smoke is not E0 regression'])
    save(out/'audit_summary.json',summary)
    backup=BRPATH.parent/'scope_accounting_backup_20261104'/BRPATH.name
    (out/'bridge.patch').write_text(''.join(difflib.unified_diff(backup.read_text().splitlines(True),BRPATH.read_text().splitlines(True),fromfile=str(backup),tofile=str(BRPATH))))
    return tests,pins,summary

def replay(tests,out,pins,limit,offset=0,workers=1):
    binary=CVA/'work-ver-cov-scoped-hpdcfg/Variane_testharness'
    source_pins={str(binary):sha(binary),str(BRPATH):sha(BRPATH)}
    for p in (CVA/'src/cov').rglob('*'):
        if p.is_file():source_pins[str(p)]=sha(p)
    save(out/'replay_model_pins.json',source_pins)
    env=os.environ.copy();env['LD_LIBRARY_PATH']=str(Path.home()/'riscv-tools/cva6-pulp-v2/tools/spike/lib')+':'+env.get('LD_LIBRARY_PATH','');env['OMP_NUM_THREADS']='1'
    def execute(pair):
        i,t=pair;d=out/f'replay/{i:03d}';(d/'logs/round1b').mkdir(parents=True)
        elf=Path(t['elf']);assert sha(elf)==t['elf_sha256']
        sy=subprocess.check_output(['riscv64-unknown-elf-nm',str(elf)],text=True)
        m=re.search(r'^([0-9a-fA-F]+)\s+\S\s+tohost$',sy,re.M)
        if not m:return dict(index=i,**t,status='MISSING_TOHOST')
        cmd=[str(binary),'--seed=20261028','--max-cycles=200000','+debug_disable=1',str(elf),'+tohost_addr='+m[1],'+time_out=200000']
        start=time.monotonic()
        with (d/'simulation.log').open('x') as log:
            try:rc=subprocess.run(cmd,cwd=d,env=env,stdout=log,stderr=subprocess.STDOUT,timeout=120).returncode
            except subprocess.TimeoutExpired:rc=124
        text=(d/'simulation.log').read_text(errors='replace');p=d/'logs/round1b/coverage_smoke.dat'
        ok=rc==0 and '*** SUCCESS ***' in text and p.is_file()
        row=dict(index=i,**t,status='DUT_COMPLETION_ONLY' if ok else 'FAILED_OR_TIMEOUT',returncode=rc,seconds=round(time.monotonic()-start,3),command=cmd,coverage_output=str(p) if p.is_file() else None,deviations=re.findall(r'(?m)^\[CVA6_COV\]\[DEVIATION\]\s+(DEV_\w+)',text),coverage_eligible=ok)
        if p.is_file():row['coverage_sha256']=sha(p)
        save(d/'result.json',row);print(i,row['status'],row['seconds'],flush=True);return row
    selected=tests[offset:offset+limit] if limit else tests[offset:]
    with concurrent.futures.ThreadPoolExecutor(max_workers=workers) as pool:results=list(pool.map(execute,enumerate(selected,offset)))
    save(out/'replay_results.json',results)
    native=[br.read_covergroups(Path(r['coverage_output'])) for r in results if r['coverage_eligible']]
    if native:
        merged=br.merge_covergroups(native)
        template=Path(next(r['coverage_output'] for r in results if r['coverage_eligible']))
        # Write native merged data using exact original metadata, not historical model.
        lines=template.read_text().splitlines();merged_lines=[lines[0]]
        for line in lines[1:]:
            match=br.C_RE.fullmatch(line)
            if match:
                meta=match[1];bid=dict(s.split('\x02',1) for s in meta.split('\x01')[1:])['h'];merged_lines.append("C '"+meta+"' "+str(merged[bid]))
        mp=out/'replay_merged.dat';mp.write_text('\n'.join(merged_lines)+'\n');assert br.read_covergroups(mp)==merged
        report=br.make_report(bins=merged,path=mp,run_id=out.name,config='cv64a6_imafdc_sv39',model_id=br.model_fingerprint(merged),result='UNKNOWN')
        save(out/'replay_coverage.json',report)
    else:report=None
    unchanged=all(sha(p)==h for p,h in {**pins,**source_pins}.items());assert unchanged,'Pinned evidence/model changed'
    summary=dict(attempted=len(results),inventory_total=len(tests),full_inventory_attempted=offset==0 and len(results)==len(tests),statuses=dict(collections.Counter(r['status'] for r in results)),originals_unchanged=unchanged,accounting=report['accounting'] if report else None,caveat='DUT completion only; replay does not repeat historical Spike signature validation. Incomplete subsets are not full E0 baseline. No historical coverage is merged into scoped runs.')
    save(out/'replay_summary.json',summary);print(json.dumps(summary),flush=True)

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--out',type=Path,required=True);ap.add_argument('--replay',action='store_true');ap.add_argument('--limit',type=int,default=0);ap.add_argument('--offset',type=int,default=0);ap.add_argument('--workers',type=int,choices=[1,2],default=1);a=ap.parse_args();a.out.mkdir(parents=True,exist_ok=False)
    tests,pins,summary=audit(a.out);print(json.dumps(summary),flush=True)
    if a.replay:replay(tests,a.out,pins,a.limit,a.offset,a.workers)
if __name__=='__main__':main()
