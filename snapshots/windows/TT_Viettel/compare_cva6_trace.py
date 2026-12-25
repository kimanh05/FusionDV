import re,json,collections
from pathlib import Path
R=Path('/home/kiman/fusiondv-cva6-integration-v110');out=R/'experiments/cva6_closure/audit_campaign_1aab56780ef8';e=json.loads((out/'evidence.json').read_text());rows=[]
def writes(text,spike=False):
 result={};seen=collections.Counter()
 for line in text.splitlines():
  if spike:line=re.sub(r'^core\s+0:\s+','',line)
  m=re.match(r'3\s+(0x[\da-f]+)\s+\((0x[\da-f]+)\)',line)
  if not m:continue
  pc,raw=[int(x,16) for x in m.groups()]
  if not 0x80000000<=pc<0x80001000:continue
  key=(hex(pc),hex(raw));n=seen[key];seen[key]+=1
  result[(*key,n)]={kind+a:int(b,16) for kind,a,b in re.findall(r'\b([xf])\s*(\d+)\s+(0x[\da-f]+)',line)}
 return result
for row in e['rounds']:
 i=row['round'];run=Path(row['dut_result']).parent
 a=writes((run/'trace_rvfi_hart_00.dasm').read_text());b=writes((out/f'spike_round{i}.log').read_text(),True)
 overlap=a.keys()&b.keys();diff=[dict(key=k,dut=a[k],spike=b[k]) for k in sorted(overlap) if a[k]!=b[k]]
 row=dict(round=i,method='GPR/FPR write comparison at matching PC/raw/occurrence; excludes boot PCs below 0x80000000. No CSR/memory equivalence assertion; trap instruction streams not proven aligned.',matched_keys=len(overlap),dut_only_keys=len(a.keys()-b.keys()),spike_only_keys=len(b.keys()-a.keys()),register_write_differences=diff)
 rows.append(row);print(json.dumps(row)[:3500])
(out/'limited_trace_comparison.json').write_text(json.dumps(dict(rounds=rows,architectural_equivalence='NOT_ESTABLISHED'),indent=2))
