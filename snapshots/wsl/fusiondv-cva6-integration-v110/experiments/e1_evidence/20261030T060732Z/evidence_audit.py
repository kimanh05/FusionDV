import pathlib as P, json, re, hashlib, subprocess as S, os, csv, datetime, collections, sys
root=P.Path.home()/'fusiondv-cva6-integration-v110'
cva=P.Path.home()/'riscv-tools/cva6-pulp-v1.0.0'
out=root/P.Path('/tmp/e1_evidence_current').read_text().strip()
def sha(p):
 h=hashlib.sha256()
 with P.Path(p).open('rb') as f:
  for b in iter(lambda:f.read(1048576),b''): h.update(b)
 return h.hexdigest()
def table(headers,rows):
 def esc(x): return str(x).replace('|','\\|').replace('\n',' ')
 return '| '+' | '.join(headers)+' |\n| '+' | '.join(['---']*len(headers))+' |\n'+''.join('| '+' | '.join(map(esc,r))+' |\n' for r in rows)
def run(cmd,wd,log,timeout=60):
 env=os.environ.copy(); env['LD_LIBRARY_PATH']=str(P.Path.home()/'riscv-tools/cva6-pulp-v2/tools/spike/lib')+':'+env.get('LD_LIBRARY_PATH','');env['OMP_NUM_THREADS']='1'
 with log.open('w') as f:
  try:return S.run(cmd,cwd=wd,env=env,stdout=f,stderr=S.STDOUT,timeout=timeout).returncode
  except S.TimeoutExpired:return 124
def commits(p,spike):
 rows=[]
 for line in p.read_text(errors='replace').splitlines():
  if spike:line=re.sub(r'^core\s+0:\s+','',line)
  m=re.match(r'([0-3])\s+0x([0-9a-f]+)\s+\(0x([0-9a-f]+)\)',line)
  if not m:continue
  mode,pc,op=[int(x,16) for x in m.groups()]
  if pc<0x80000000:continue
  if op&3!=3:op &=65535
  writes={k+str(int(n)):int(v,16) for k,n,v in re.findall(r'\b([xf])\s*(\d+)\s+0x([0-9a-f]+)',line) if not(k=='x' and int(n)==0)}
  rows.append(dict(pc=hex(pc),opcode=hex(op),privilege=mode,writes=writes))
  if re.search(r'\bmem\s+0x0*80004000\s+0x0*1\b',line):break
 return rows
cases=[('E1_20261029T092618_867398_seed20261029','memory_000_8b'),('E1_20261029T092618_867398_seed20261029','csr_000_csrrw'),('E1_20261029T173946_515543_seed20261033','fl_vm_001_sfence_mapping'),('E1_20261029T173946_515543_seed20261033','fl_vm_002_ad_data_fault_retry')]
trace=[]
spike=P.Path.home()/'riscv-tools/cva6-pulp-v2/tools/spike/bin/spike'
for campaign,name in cases:
 job=root/'experiments/e1_python_directed'/campaign/name; elf=job/(name+'.elf'); dest=out/name; dest.mkdir(exist_ok=True);(dest/'logs/round1b').mkdir(parents=True,exist_ok=True)
 nm=S.run(['riscv64-unknown-elf-nm',str(elf)],capture_output=True,text=True)
 assert re.search(r'^0*80004000\s+\w\s+tohost$',nm.stdout,re.M),'bad tohost'
 sc=[str(spike),'-l','--log-commits','--isa=rv64gc',str(elf)]
 rc=[str(cva/'work-ver-cov/Variane_testharness'),'--max-cycles=200000',str(elf),'+tohost_addr=80004000']
 if (dest/'comparison.json').exists():
  prev=json.loads((dest/'comparison.json').read_text());sr=prev['spike_rc'];rr=prev['rtl_rc']
 else:sr=run(sc,dest,dest/'spike.log',40);rr=run(rc,dest,dest/'rtl.log',90)
 rtltrace=dest/'trace_rvfi_hart_00.dasm'
 a=commits(rtltrace,False) if rtltrace.exists() else [];b=commits(dest/'spike.log',True)
 # No sequence resynchronization, skipped mismatches, or CSR masking.
 mismatch=next((dict(index=i,rtl=x,spike=y) for i,(x,y) in enumerate(zip(a,b)) if x!=y),None)
 if mismatch is None and len(a)!=len(b):mismatch=dict(index=min(len(a),len(b)),reason='length mismatch',rtl=a[min(len(a),len(b)):][:1],spike=b[min(len(a),len(b)):][:1])
 for label,records in [('rtl',a),('spike',b)]: (dest/(label+'_normalized.json')).write_text(json.dumps(records,indent=2))
 result=dict(test=name,source=str(elf),elf_sha256=sha(elf),rtl_rc=rr,spike_rc=sr,rtl_commits=len(a),spike_commits=len(b),first_mismatch=mismatch,commit_match=bool(a) and a==b,rtl_selfcheck='*** SUCCESS *** (tohost = 0)' in (dest/'rtl.log').read_text(),status='MATCH_SCOPED' if a and a==b else 'MISMATCH_OR_MISSING',unsupported=['full CSR writes','PTE/memory equivalence','complete trap cause/tval'],commands=[sc,rc])
 (dest/'comparison.json').write_text(json.dumps(result,indent=2));trace.append(result);print(json.dumps(result),flush=True)
(out/'trace_results.json').write_text(json.dumps(trace,indent=2))
rows=[];inventory=[]
for report in sorted((root/'experiments/e1_python_directed').glob('E1_*/summary.json')):
 data=json.loads(report.read_text());mf=data.get('manifest',{});mapping=report.parent/'fl_mapping.json'
 mp=json.loads(mapping.read_text()) if mapping.exists() else {}
 for r in data.get('results',[]):
  job=report.parent/r['test'];files=list(job.glob('*.S'))+list(job.glob('*.elf'))+list(job.glob('*.log'))+list(job.rglob('*.dat'))
  rec=dict(run=report.parent.name,seed=mf.get('seed','UNKNOWN'),**r,inputs=[dict(path=str(f),sha256=sha(f)) for f in files],mapping=str(mapping) if mapping.exists() else 'UNKNOWN')
  inventory.append(rec)
  fl=sorted(set(re.findall(r'FL-\d+',json.dumps(r.get('parameters',{})))))
  rows.append([report.parent.name,mf.get('seed','UNKNOWN'),r['test'],r.get('status'),','.join(fl) or 'UNKNOWN; see mapping',r.get('potential_new_bins','?'),len(r.get('incremental_bin_names_vs_prior_e1',[])),str(job)])
(out/'test_inventory.json').write_text(json.dumps(inventory,indent=2))
(out/'test_inventory.md').write_text('# E1 test inventory\n\nPotential bins are vs E0; incremental bins follow historical run order and must not be summed across reruns. Full input/log/coverage SHA256: test_inventory.json. FL unknown is deliberately not inferred.\n\n'+table(['Run','Seed','Test','Status','FL-ID','Bins vs E0','Incremental vs prior','Input/log directory'],rows))
groups=list(csv.DictReader((root/'experiments/e1_python_directed/E1_CUMULATIVE_OBSERVED/per_group.tsv').open(),delimiter='\t'))
assert len(groups)==38
(out/'coverage_by_group.md').write_text('# All 38 covergroups — RTL observed only\n\n'+table(['Group','E0','E0+E1','Total','Remaining','%'],[[r[k] for k in ['group','E0_hit','E1_hit','total','remaining','percentage']] for r in groups]))
arch=root/'experiments/e0_fresh_20261028/E0_arch_atomic_replay_v1'; results=json.loads((arch/'results.json').read_text());(out/'arch_results_snapshot.json').write_text(json.dumps(results,indent=2))
ar=results if isinstance(results,list) else results.get('results',[])
nonpass=[r for r in ar if r.get('status')!='PASS']
(out/'architectural_inventory.md').write_text('# Architectural inventory\n\n'+table(['Name','Status','Evidence'],[[r.get('name',r.get('test','?')),r.get('status'),json.dumps(r)] for r in nonpass])+'\nAll attempted results: arch_results_snapshot.json. These are I/M/A/F/D/C tests and directed LR/SC; no claim that this inventory validates standard MMU/PMP/privilege suites.\n')
(out/'trace_diff_report.md').write_text('# Instruction trace comparison\n\nReplayed original ELF without regeneration. Boot ROM excluded by PC < 0x80000000; stop immediately after successful tohost store at 0x80004000 (RTL may retire a trailing loop before termination). No in-program resynchronization. Compare ordered PC/opcode, privilege, GPR/FPR writes; compressed opcode masked to 16 bits. x0 writes excluded. Register values remain exact, including CSR reads. Full CSR writes, PTE effects and complete trap cause/tval equivalence unavailable. MATCH_SCOPED does not mean architectural signoff.\n\n'+table(['Test','RTL rc','Spike rc','RTL commits','Spike commits','Result','First mismatch'],[[r['test'],r['rtl_rc'],r['spike_rc'],r['rtl_commits'],r['spike_commits'],r['status'],json.dumps(r['first_mismatch'])] for r in trace])+'\nMachine-readable normalized streams, exact commands, ELF hashes and raw logs are in each test directory.\n')
manifest=dict(created_utc=datetime.datetime.now(datetime.timezone.utc).isoformat(),root=str(root),backup='source_and_runs.tar.gz',backup_sha256=sha(out/'source_and_runs.tar.gz'),original_manifest='original_files.sha256',trace=trace,groups=len(groups),e0=856,e1_observed=1240,remaining=1035,nonpass=nonpass)
(out/'manifest.json').write_text(json.dumps(manifest,indent=2))
print('REPORTS',out,flush=True)
