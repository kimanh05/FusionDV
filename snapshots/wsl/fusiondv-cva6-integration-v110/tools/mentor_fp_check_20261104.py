#!/usr/bin/env python3
"""Isolated opcode/operand/fflags checks for seven mentor coverage groups."""
import collections,concurrent.futures,csv,importlib.util,json,re,shutil,subprocess,sys
from pathlib import Path
R=Path.home()/'fusiondv-cva6-integration-v110';C=Path.home()/'riscv-tools/cva6-pulp-v1.0.0';OLD=R/'reports/scope_continue_20261104';O=R/'reports/mentor_fp_check_20261104'
sp=importlib.util.spec_from_file_location('runner',R/'tools/scope_continue_20261104.py');m=importlib.util.module_from_spec(sp);sp.loader.exec_module(m);m.O=O
GROUPS=['cg_f_ext_misc','cg_d_ext_misc','cg_f_ext_arith','cg_d_ext_arith','cg_f_ext_fma','cg_d_ext_fma','cg_rv64i_mem']
RM=['rne','rtz','rdn','rup','rmm']
S={'pz':0,'nz':0x80000000,'one':0x3f800000,'negone':0xbf800000,'pi':0x7f800000,'ni':0xff800000,'qn':0x7fc00001,'sn':0x7f800001,'sub':1,'max':0x7f7fffff,'half':0x3f000000,'two':0x40000000}
D={'pz':0,'nz':0x8000000000000000,'one':0x3ff0000000000000,'negone':0xbff0000000000000,'pi':0x7ff0000000000000,'ni':0xfff0000000000000,'qn':0x7ff8000000000001,'sn':0x7ff0000000000001,'sub':1,'max':0x7fefffffffffffff,'half':0x3fe0000000000000,'two':0x4000000000000000}
def box(v,p):return v|0xffffffff00000000 if p=='s' else v
def case(op,p,a,b=None,c=None,rm=None,label=None,raw=False):
    return dict(op=op+'.'+p,precision=p,inputs=[hex(v if raw else box(v,p)) for v in (a,b,c) if v is not None],rm=rm,label=label or op)
def inventory():
    tests=[]
    for p,vals in [('s',S),('d',D)]:
        common=['pz','nz','one','negone','pi','ni','qn','sn','sub']
        for op in ['feq','flt','fle','fclass','fmin','fmax','fsgnj','fsgnjn','fsgnjx']:
            cases=[case(op,p,vals[k],None if op=='fclass' else vals['one'],label=k) for k in common]
            tests.append(dict(name=op+'_'+p,cases=cases,kind='MISC_MATRIX'))
        for op in ['fadd','fsub','fmul','fdiv','fsqrt']:
            cases=[]
            for rm in RM:
                for k in common:cases.append(case(op,p,vals[k],None if op=='fsqrt' else vals['one'],rm=rm,label=k))
                if op in ('fadd','fmul'):cases.append(case(op,p,vals['max'],vals['max'],rm=rm,label='overflow'))
                if op in ('fmul','fdiv'):cases.append(case(op,p,vals['sub'],vals['half'] if op=='fmul' else vals['two'],rm=rm,label='underflow'))
                if op=='fdiv':cases.append(case(op,p,vals['one'],vals['pz'],rm=rm,label='divide_zero'))
                if op=='fsqrt':cases.append(case(op,p,vals['two'],rm=rm,label='inexact_sqrt2'))
            tests.append(dict(name=op+'_'+p,cases=cases,kind='ARITH_MATRIX'))
        a,b=(0x3f800001,0x3f7ffffe) if p=='s' else (0x3ff0000000000001,0x3feffffffffffffe)
        for op in ['fmadd','fmsub','fnmsub','fnmadd']:
            cases=[]
            for rm in RM:
                cc=vals['one'] if op in ('fmsub','fnmsub') else vals['negone']
                cases.append(case(op,p,a,b,cc,rm=rm,label='fused_cancellation'))
                for k in common:cases.append(case(op,p,vals[k],vals['one'],vals['one'],rm=rm,label=k))
            tests.append(dict(name=op+'_'+p,cases=cases,kind='FMA_MATRIX'))
        tests.append(dict(name='fsqrt_'+p+'_exact_control',cases=[case('fsqrt',p,vals['one'],rm=rm,label='sqrt1_exact') for rm in RM],kind='POSITIVE_CONTROL'))
    tests += [dict(name='repro_fsqrt_d_rmm',cases=[case('fsqrt','d',0x00007fefffffffff,rm='dyn',label='original_seed5131',raw=True)],kind='HISTORICAL_MISMATCH_REPRO'),dict(name='repro_fsqrt_s_unboxed_5132',cases=[case('fsqrt','s',0x00007ff800000000,rm='rne',label='original_seed5132',raw=True)],kind='HISTORICAL_MISMATCH_REPRO'),dict(name='repro_fsqrt_s_unboxed_5133',cases=[case('fsqrt','s',0x0000fff000000000,rm='rne',label='original_seed5133',raw=True)],kind='HISTORICAL_MISMATCH_REPRO'),dict(name='memory_half_offset6',cases=[],kind='MEMORY_SELFCHECK')]
    return tests
def compile_test(t):
    d=O/'tests'/t['name'];d.mkdir(parents=True,exist_ok=True);src=d/'test.S';elf=d/'test.elf'
    lines=['.section .text.init,"ax",@progbits','.option norvc','.option norelax','.globl _start','_start:','la t0,fail','csrw mtvec,t0','li t0,0x6000','csrs mstatus,t0','csrw fcsr,zero']
    for i,c in enumerate(t['cases']):
        lines+=['csrw fflags,zero']
        if c['rm']=='dyn':lines+=['csrwi frm,4']
        for j,v in enumerate(c['inputs']):lines+=['li t0,'+v,f'fmv.d.x f{j if j<2 else 3},t0']
        op=c['op'];rd='t3' if op.startswith(('feq.','flt.','fle.','fclass.')) else 'f2'
        args=[rd,'f0']
        if not op.startswith(('fclass.','fsqrt.')):args+=['f1']
        if op.startswith(('fmadd.','fmsub.','fnmsub.','fnmadd.')):args+=['f3']
        if c['rm']:args+=[c['rm']]
        lines+=[f'case_{i}:',op+' '+','.join(args),f'flags_{i}:','csrr t6,fflags']
        if rd=='f2':lines+=['fmv.x.d t3,f2']
    if t['kind']=='MEMORY_SELFCHECK':
        lines+=['la t0,scratch','li t1,0x8123','sh t1,6(t0)','lhu t2,6(t0)','bne t1,t2,fail','lh t2,6(t0)','li t1,-32477','bne t1,t2,fail','ld t2,0(t0)','li t1,0x8123000000000000','bne t1,t2,fail']
    lines+=['li a0,1','j finish','fail: li a0,3','finish:','la t0,tohost','sd a0,0(t0)','fence rw,rw','halt: j halt','.section .data,"aw",@progbits','.balign 8','scratch: .dword 0,0','.section .tohost,"aw",@progbits','.balign 64','.globl tohost','tohost: .dword 0','.balign 64','.globl fromhost','fromhost: .dword 0']
    text='\n'.join(lines)+'\n'
    if src.exists():assert src.read_text()==text
    else:src.write_text(text)
    cmd=['riscv64-unknown-elf-gcc','-march=rv64imafdc_zicsr_zifencei','-mabi=lp64d','-mcmodel=medany','-nostdlib','-nostartfiles','-Wl,--no-relax','-Wl,--build-id=none','-T',str(O/'test.ld'),str(src),'-o',str(elf)]
    if not elf.exists():
        with (d/'compile.log').open('w') as log:subprocess.run(cmd,stdout=log,stderr=subprocess.STDOUT,check=True)
    m.save(d/'compile_command.json',cmd);sy=m.symbols(elf)
    for i,c in enumerate(t['cases']):c.update(pc=hex(sy['case_'+str(i)]),flags_pc=hex(sy['flags_'+str(i)]))
    return {**t,'origin':'POST_E0_DIRECTED','elf':str(elf),'elf_sha256':m.sha(elf),'spike_command':[str(m.SPIKE),'-l','--log-commits','--isa=rv64gc',str(elf)],'simulator':str(OLD/'harness/Variane_native_signature')}
def parse(path,tohost):
    rows=[];active=False;first=None
    for l in path.read_text(errors='replace').splitlines():
        l=re.sub(r'^core\s+0:\s+','',l);mch=re.match(r'([0-3])\s+0x([0-9a-f]+)\s+\(0x([0-9a-f]+)\)',l)
        if not mch:continue
        priv,pc,op=(int(z,16) for z in mch.groups())
        if pc==0x80000000:active=True
        if not active:continue
        if op&3!=3:op&=65535
        writes={k+str(int(n)):int(v,16) for k,n,v in re.findall(r'\b([xf])\s*(\d+)\s+0x([0-9a-f]+)',l) if k!='x' or int(n)!=0}
        rows.append(dict(pc=hex(pc),opcode=hex(op),privilege=priv,writes=writes))
        st=re.search(r'\bmem\s+0x([0-9a-f]+)\s+0x([0-9a-f]+)',l)
        if st and int(st[1],16)==tohost:first=int(st[2],16);break
    return rows,first
def run(pair):
    i,t=pair;x=m.run((i,t));d=Path(x['directory']);th=m.symbols(Path(t['elf']))['tohost']
    a,at=parse(d/'trace_rvfi_hart_00.dasm',th);b,bt=parse(d/'spike.log',th)
    aa={r['pc']:r for r in a};bb={r['pc']:r for r in b};checks=[]
    for c in t['cases']:
        u,v=aa.get(c['pc']),bb.get(c['pc']);uf,vf=aa.get(c['flags_pc']),bb.get(c['flags_pc'])
        status='MATCH_RESULT_AND_FFLAGS' if u and v and uf and vf and u==v and uf==vf else 'MISMATCH' if u and v and uf and vf else 'MISSING_EXECUTION'
        checks.append({**c,'test':t['name'],'status':status,'rtl':u,'spike':v,'rtl_fflags':uf,'spike_fflags':vf})
    ok=bool(a and b and at==bt==1 and x.get('dut_completion') and x['spike']['returncode']==0 and a==b and not x['deviations'] and all(c['status']=='MATCH_RESULT_AND_FFLAGS' for c in checks))
    first=next(({'index':j,'rtl':u,'spike':v} for j,(u,v) in enumerate(zip(a,b)) if u!=v),None)
    result={**x,'strict_pass':ok,'strict_first_tohost':[at,bt],'strict_commit_counts':[len(a),len(b)],'strict_first_mismatch':first,'case_checks':checks,'validation_scope':'Whole ordered PC/opcode/privilege/GPR/FPR from entry through FIRST tohost write; explicit fflags CSR read per case. No PC masking after entry.'}
    m.save(d/'strict_result.json',result);print('STRICT',t['name'],ok,dict(collections.Counter(c['status'] for c in checks)),flush=True);return result
def main():
    O.mkdir(parents=True,exist_ok=True);shutil.copy2(R/'tests/manual_directed/pmp_directed/test.ld',O/'test.ld')
    pins=m.load(OLD/'protected_sha256.json');pins.update(m.load(OLD/'harness/pins.json'));assert all(m.sha(p)==h for p,h in pins.items());m.save(O/'protected_sha256.json',pins)
    tests=[compile_test(t) for t in inventory()];m.save(O/'inventory.json',tests)
    with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:results=list(pool.map(run,enumerate(tests)))
    m.save(O/'results.json',results);cases=[c for r in results for c in r['case_checks']];m.save(O/'case_results.json',cases)
    with (O/'case_results.tsv').open('w',newline='') as f:
        keys=['test','op','precision','inputs','rm','label','pc','status','rtl','spike','rtl_fflags','spike_fflags'];w=csv.DictWriter(f,fieldnames=keys,delimiter='\t',extrasaction='ignore');w.writeheader();w.writerows(cases)
    before=m.br.read_covergroups(OLD/'cumulative_scoped_validated.dat');passed=[r for r in results if r['strict_pass']]
    if passed:after=m.br.merge_covergroups([before]+[m.br.read_covergroups(Path(r['coverage_output'])) for r in passed])
    else:after=before
    groups=[]
    for g in GROUPS:
        ids=[bid for bid in before if bid.startswith(g+'.')];new=[bid for bid in ids if not before[bid] and after[bid]]
        groups.append(dict(group=g,total=len(ids),validated_before=sum(before[k]>0 for k in ids),validated_after=sum(after[k]>0 for k in ids),new_validated_bins=new,still_missing=[k for k in ids if not after[k]]))
    m.save(O/'group_results.json',groups)
    summary=dict(tests=len(results),strict_pass=sum(r['strict_pass'] for r in results),cases=len(cases),case_statuses=dict(collections.Counter(c['status'] for c in cases)),groups=groups,before_validated=sum(v>0 for v in before.values()),after_validated=sum(v>0 for v in after.values()),unchanged=all(m.sha(p)==h for p,h in pins.items()))
    assert summary['unchanged'];m.save(O/'summary.json',summary)
    print(json.dumps(summary),flush=True)
def analyze():
    cases=m.load(O/'case_results.json');bad=[c for c in cases if c['status']!='MATCH_RESULT_AND_FFLAGS']
    for c in bad:
        print(json.dumps(dict(test=c['test'],label=c['label'],rm=c['rm'],inputs=c['inputs'],rtl=c.get('rtl',{}).get('writes'),spike=c.get('spike',{}).get('writes'),rtl_flags=c.get('rtl_fflags',{}).get('writes'),spike_flags=c.get('spike_fflags',{}).get('writes'))))
def isolate():
    original=m.load(O/'results.json');bad=[c for r in original for c in r['case_checks'] if c['status']=='MISMATCH'];tests=[]
    for i,c in enumerate(bad):
        v={k:c[k] for k in ('op','precision','inputs','rm','label')};tests.append(compile_test(dict(name=f'isolated_{i:02d}_{c["op"].replace(".","_")}_{c["rm"]}',cases=[v],kind='ISOLATED_PREVIOUS_MISMATCH',matrix_source=c['test'])))
    for p,v in [('s',S),('d',D)]:
        cs=[case('fdiv',p,v['one'],v[k],rm=rm,label='exact_one_over_'+k) for rm in RM for k in ('one','pz')]
        tests.append(compile_test(dict(name='fdiv_'+p+'_exact_dz_control',cases=cs,kind='POSITIVE_CONTROL')))
    m.save(O/'isolated_inventory.json',tests)
    with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:results=list(pool.map(run,enumerate(tests,100)))
    m.save(O/'isolated_results.json',results)
    print(json.dumps({'isolated_mismatch_cases':len(bad),'reproduced':sum(r['case_checks'][0]['status']=='MISMATCH' for r in results if r['kind']=='ISOLATED_PREVIOUS_MISMATCH'),'controls_passed':sum(r['strict_pass'] for r in results if r['kind']=='POSITIVE_CONTROL')}),flush=True)
if __name__=='__main__':
    if '--analyze' in sys.argv:analyze()
    elif '--isolate' in sys.argv:isolate()
    else:main()
