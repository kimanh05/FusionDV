"""Replay one preserved ELF; compare ordered RVFI/Spike commits through tohost."""
import argparse, pathlib as P, subprocess as S, os, re, json, hashlib
p=argparse.ArgumentParser();p.add_argument('--elf',type=P.Path,required=True);p.add_argument('--out',type=P.Path,required=True);p.add_argument('--spike-profile',type=P.Path);a=p.parse_args()
a.out.mkdir(parents=True,exist_ok=False);a.elf=a.elf.resolve()
home=P.Path.home();cva=home/'riscv-tools/cva6-pulp-v1.0.0';spike=home/'riscv-tools/cva6-pulp-v2/tools/spike/bin/spike'
env=os.environ.copy();env['LD_LIBRARY_PATH']=str(spike.parent.parent/'lib')+':'+env.get('LD_LIBRARY_PATH','');env['OMP_NUM_THREADS']='1'
nm=S.run(['riscv64-unknown-elf-nm',str(a.elf)],capture_output=True,text=True,check=True).stdout
assert re.search(r'^0*80004000\s+\w\s+tohost$',nm,re.M),'tohost must be 0x80004000'
(a.out/'logs/round1b').mkdir(parents=True)
profile=json.loads(a.spike_profile.read_text()) if a.spike_profile else {'isa':'rv64gc','params':{}}
spike_opts=['--isa='+profile['isa']]
for key,val in profile.get('params',{}).items():spike_opts += ['--param',key+':'+val]
if a.spike_profile:(a.out/'spike_profile.json').write_bytes(a.spike_profile.read_bytes())
cmds=[[str(spike),'-l','--log-commits']+spike_opts+[str(a.elf)],[str(cva/'work-ver-cov/Variane_testharness'),'--max-cycles=200000',str(a.elf),'+tohost_addr=80004000']]
rc=[]
for cmd,log in zip(cmds,['spike.log','rtl.log']):
 with (a.out/log).open('w') as f:
  try:rc.append(S.run(cmd,cwd=a.out,env=env,stdout=f,stderr=S.STDOUT,timeout=90).returncode)
  except S.TimeoutExpired:rc.append(124)
ended={}
def parse(file,iss):
 ended[str(file)]=False
 result=[]
 for line in file.read_text(errors='replace').splitlines():
  if iss:line=re.sub(r'^core\s+0:\s+','',line)
  m=re.match(r'([0-3])\s+0x([0-9a-f]+)\s+\(0x([0-9a-f]+)\)',line)
  if not m:continue
  mode,pc,op=map(lambda x:int(x,16),m.groups())
  if pc<0x80000000:continue
  if op&3!=3:op&=65535
  w={k+str(int(n)):int(v,16) for k,n,v in re.findall(r'\b([xf])\s*(\d+)\s+0x([0-9a-f]+)',line) if k!='x' or int(n)!=0}
  result.append(dict(pc=hex(pc),opcode=hex(op),privilege=mode,writes=w))
  if re.search(r'\bmem\s+0x0*80004000\s+0x0*1\b',line):
   ended[str(file)]=True
   break
 return result
rtl=a.out/'trace_rvfi_hart_00.dasm';x=parse(rtl,False) if rtl.exists() else [];y=parse(a.out/'spike.log',True)
for name,rows in [('rtl',x),('spike',y)]:(a.out/(name+'_normalized.json')).write_text(json.dumps(rows,indent=2))
first=next((dict(index=i,rtl=u,spike=v) for i,(u,v) in enumerate(zip(x,y)) if u!=v),None)
if first is None and len(x)!=len(y):first=dict(index=min(len(x),len(y)),reason='length mismatch')
complete=all(ended.values()) and len(ended)==2 and x and y and x[0]['pc']==y[0]['pc']=='0x80000000' and '*** SUCCESS *** (tohost = 0)' in (a.out/'rtl.log').read_text()
res=dict(status='MATCH_SCOPED' if complete and x==y and rc==[0,0] else 'MISMATCH_OR_RUN_FAILURE',rtl_commits=len(x),spike_commits=len(y),first_mismatch=first,return_codes=rc,complete_through_tohost=bool(complete),commands=cmds,elf=str(a.elf),elf_sha256=hashlib.sha256(a.elf.read_bytes()).hexdigest(),scope='PC/opcode/privilege/GPR/FPR from program entry through tohost; no full CSR/PTE/memory/trap equivalence')
(a.out/'comparison.json').write_text(json.dumps(res,indent=2));print(json.dumps(res,indent=2))
